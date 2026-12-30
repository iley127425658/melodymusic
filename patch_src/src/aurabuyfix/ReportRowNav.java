package aurabuyfix;

import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * M2 排行行点击跳转：歌曲行 -> song_credits:<mediaId>，歌手行 -> artistInfo:<mid>（经宿主 FavNav.openRoute）。
 * 找不到参数/异常时 try/catch 静默降级（Toast 提示或回落），不 crash。
 */
public final class ReportRowNav {
    private static final int TAG_NAV_KEY = 0x51F30001;
    private static Method sOpenRouteM;

    private ReportRowNav() {
    }

    public static void attach(ViewGroup content, Object ctrl) {
        try {
            if (content == null || ctrl == null) return;
            Object st = getStats(ctrl);
            if (st == null) return;
            List<?> topSongs = (List<?>) st.getClass().getField("topSongs").get(st);
            List<?> artists = (List<?>) st.getClass().getField("artists").get(st);
            int[] headerLoc = new int[2];
            int artistHeaderY = findTextScreenY(content, "常听歌手");
            final List<String> songTitles = new ArrayList<String>();
            final List<String> artistNames = new ArrayList<String>();
            if (topSongs != null) {
                for (Object o : topSongs) {
                    Object t = o.getClass().getField("title").get(o);
                    if (t != null) songTitles.add(String.valueOf(t).trim());
                }
            }
            if (artists != null) {
                for (Object o : artists) {
                    Object n = o.getClass().getField("name").get(o);
                    if (n != null) artistNames.add(String.valueOf(n).trim());
                }
            }
            scan(content, songTitles, artistNames, artistHeaderY, topSongs, artists, ctrl);
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
    }

    private static void scan(ViewGroup g, List<String> songTitles, List<String> artistNames, int artistHeaderY,
                             List<?> topSongs, List<?> artists, final Object ctrl) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View ch = g.getChildAt(i);
            if (ch == null) continue;
            if (ch.getTag(TAG_NAV_KEY) != null) continue;
            if (ch instanceof TextView) {
                String txt = String.valueOf(((TextView) ch).getText()).trim();
                if (txt.length() > 0 && txt.length() <= 60) {
                    int[] loc = new int[2];
                    ch.getLocationOnScreen(loc);
                    final String kind;
                    final String payload;
                    try {
                    if (matchIn(txt, artistNames) != null && (artistHeaderY <= 0 || loc[1] >= artistHeaderY - 8)) {
                        int ai = matchIndex(txt, artistNames);
                        String name = artistNames.get(ai);
                        String mid = "";
                        if (artists != null && ai < artists.size()) {
                            Object mv = artists.get(ai).getClass().getField("mid").get(artists.get(ai));
                            if (mv != null) mid = String.valueOf(mv).trim();
                        }
                        if (mid.length() == 0) mid = lookupMemArtistMid(name);
                        kind = "artist";
                        payload = mid + "\n" + name;
                    } else {
                        int si = matchIndex(txt, songTitles);
                        if (si >= 0 && topSongs != null && si < topSongs.size()) {
                            Object sObj = topSongs.get(si);
                            String key = String.valueOf(sObj.getClass().getField("songKey").get(sObj));
                            String title = String.valueOf(sObj.getClass().getField("title").get(sObj));
                            // mediaId 可能存于 songKey 或我们通过 s 对象的其他字段找不到时回落
                            String mediaId = extractMediaId(sObj, key, ctrl, si);
                            kind = "song";
                            payload = mediaId + "\n" + title;
                        } else {
                            kind = null; payload = null;
                        }
                    }
                    if (kind != null) {
                        View row = findRowContainer(ch);
                        if (row != null) {
                            String tagVal = kind + "|" + payload;
                            Object curTag = row.getTag(TAG_NAV_KEY);
                            if (!tagVal.equals(curTag)) {
                                row.setTag(TAG_NAV_KEY, tagVal);
                                row.setClickable(true);
                                row.setOnClickListener(new View.OnClickListener() {
                                    @Override public void onClick(View v) {
                                        Object tg = v.getTag(TAG_NAV_KEY);
                                        if (tg instanceof String) handleClick(v, (String) tg);
                                    }
                                });
                            }
                        }
                    }
                    } catch (Throwable ignored) {}
                }
            } else if (ch instanceof ViewGroup) {
                scan((ViewGroup) ch, songTitles, artistNames, artistHeaderY, topSongs, artists, ctrl);
            }
        }
    }

    private static String extractMediaId(Object sObj, String fallbackKey, Object ctrl, int indexInTop) {
        // 优先使用 StatExtra 缓存中的精确 mediaId
        try {
            // 反射调 ReportData$SongAgg 的 title/artist 在 ListenStatEngine 缓存中映射不可靠，先看 songKey 是否本身已是 mediaId
            if (fallbackKey != null && (fallbackKey.startsWith("cloud:") || fallbackKey.startsWith("local:"))) return fallbackKey;
            // SongAgg.songKey 非 mediaId 时：通过 matchSong 匹配 title+artist 查 SQLite 最新事件的 mid(mediaId)
            String title = String.valueOf(sObj.getClass().getField("title").get(sObj));
            String artist = String.valueOf(sObj.getClass().getField("artist").get(sObj));
            String found = findMediaIdFromDb(ctrl, title, artist);
            if (found != null) return found;
        } catch (Throwable ignored) {}
        return fallbackKey != null ? fallbackKey : "";
    }

    private static String findMediaIdFromDb(Object ctrl, String title, String artist) {
        try {
            Object ctxObj = ctrl.getClass().getField("ctx").get(ctrl);
            if (!(ctxObj instanceof android.content.Context)) return null;
            List<ListenStatStore.Ev> evs = ListenStatStore.queryAll((android.content.Context) ctxObj);
            String wantKey = StatDedupe.songKey(title, artist);
            for (int i = evs.size() - 1; i >= 0; i--) {
                ListenStatStore.Ev e = evs.get(i);
                if (wantKey.equals(e.songKey) && e.mid != null && (e.mid.startsWith("cloud:") || e.mid.startsWith("local:"))) {
                    return e.mid;
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static String lookupMemArtistMid(String name) {
        try {
            Class<?> rdCls = Class.forName("aurabuyfix.ReportData");
            Field f = rdCls.getDeclaredField("memArtistMid");
            f.setAccessible(true);
            Object mObj = f.get(null);
            if (mObj instanceof Map) {
                Map<?, ?> map = (Map<?, ?>) mObj;
                Object direct = map.get(name);
                if (direct != null && String.valueOf(direct).length() > 0) return String.valueOf(direct);
                for (Map.Entry<?, ?> en : map.entrySet()) {
                    if (name.equals(String.valueOf(en.getKey())) && en.getValue() != null) return String.valueOf(en.getValue());
                }
            }
        } catch (Throwable ignored) {}
        return "";
    }

    private static void handleClick(View v, String tagVal) {
        try {
            int bar = tagVal.indexOf('|');
            if (bar < 0) return;
            String kind = tagVal.substring(0, bar);
            String[] parts = tagVal.substring(bar + 1).split("\n", 2);
            String arg = parts.length > 0 ? parts[0] : "";
            String label = parts.length > 1 ? parts[1] : "";
            if ("song".equals(kind)) {
                if (arg.startsWith("cloud:") || arg.startsWith("local:")) {
                    openRoute("song_credits:" + arg);
                } else {
                    Toast.makeText(v.getContext(), label, Toast.LENGTH_SHORT).show();
                }
            } else {
                String num = numericOnly(arg);
                if (num != null) {
                    openRoute("artistInfo:" + num);
                } else {
                    // 无数字歌手 id 时静默降级（不跳空白页）
                    Toast.makeText(v.getContext(), label, Toast.LENGTH_SHORT).show();
                }
            }
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        }
    }

    private static String numericOnly(String s) {
        if (s == null) return null;
        String t = s.trim();
        try { Long.parseLong(t); return t; } catch (Throwable e) { return null; }
    }

    private static void openRoute(String route) throws Exception {
        if (sOpenRouteM == null) {
            Class<?> c = Class.forName("aurabuyfix.FavNav");
            sOpenRouteM = c.getMethod("openRoute", String.class);
        }
        sOpenRouteM.invoke(null, route);
    }

    private static View findRowContainer(View v) {
        View cur = v;
        for (int depth = 0; depth < 4; depth++) {
            if (!(cur.getParent() instanceof ViewGroup)) break;
            ViewGroup p = (ViewGroup) cur.getParent();
            ViewGroup.LayoutParams plp = cur.getLayoutParams();
            boolean weightChild = plp instanceof LinearLayout.LayoutParams && ((LinearLayout.LayoutParams) plp).weight > 0f;
            if (cur != v && cur.getHeight() >= dp(v, 34) && cur.getHeight() <= dp(v, 120) && p.getChildCount() >= 4 && !weightChild) {
                return cur;
            }
            cur = p;
        }
        return null;
    }

    private static int matchIndex(String txt, List<String> names) {
        if (names == null) return -1;
        for (int i = 0; i < names.size(); i++) {
            String n = names.get(i);
            if (n.length() == 0) continue;
            if (txt.equals(n)) return i;
            if (txt.endsWith(n) && txt.length() - n.length() <= 5) return i;
        }
        return -1;
    }

    private static String matchIn(String txt, List<String> names) {
        int i = matchIndex(txt, names);
        return i >= 0 ? names.get(i) : null;
    }

    private static int findTextScreenY(ViewGroup g, String exact) {
        for (int i = 0; i < g.getChildCount(); i++) {
            View ch = g.getChildAt(i);
            if (ch instanceof TextView && exact.contentEquals(((TextView) ch).getText())) {
                int[] loc = new int[2]; ch.getLocationOnScreen(loc);
                return loc[1];
            }
            if (ch instanceof ViewGroup) {
                int y = findTextScreenY((ViewGroup) ch, exact);
                if (y > 0) return y;
            }
        }
        return -1;
    }

    private static Object getStats(Object ctrl) {
        try { return ctrl.getClass().getField("lastStats").get(ctrl); }
        catch (Throwable t) {
            try { Field f = ctrl.getClass().getDeclaredField("lastStats"); f.setAccessible(true); return f.get(ctrl); }
            catch (Throwable e) { return null; }
        }
    }

    private static float dp(View v, float x) { return x * v.getResources().getDisplayMetrics().density; }
}

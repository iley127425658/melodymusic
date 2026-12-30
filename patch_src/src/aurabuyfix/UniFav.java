package aurabuyfix;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * 收藏页三平台歌单合并（QQ / 网易云 / 酷狗）与封面半透明角标。
 * 入口：le0.G 中原本 invoke-static LikePl;->wrapGrid(...) 改为 UniFav;->wrapGrid(...)（同签名）。
 * 严格遵循 docs/收藏页三平台歌单合并方案.md。
 */
public final class UniFav {
    private static final String TAG = "UniFav";
    private static final String PL_QQ = "qq", PL_NETEASE = "netease", PL_KUGOU = "kugou";
    private static final String[] ORDER = {PL_QQ, PL_NETEASE, PL_KUGOU};
    private static final String KEY_PREFIX = "playlist:";
    private static final String LIKE_LOCAL_KEY = "playlist:aura_like_local:like";
    private static final long EMPTY_RETRY_MS = 30000L;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Map<String, Long> sLastKick = new HashMap<String, Long>();
    private static final Object STATE_LOCK = new Object();
    private static long sLastBumpAt;
    private static long sLastLogAt;
    private static volatile boolean sBannerIsQq;
    private static Object sComposeState;
    private static int sComposeVer;
    private static Constructor<?> sF32Ctor5, sF32Ctor6;
    private static Class<?> sWw0, sLc2, sZ6, sF32, sKf4, sNc2, sRj0;
    private static Method sDrawWithContent, sNativeCanvas;

    private UniFav() {}

    // ==================== 入口 ====================

    public static ArrayList wrapGrid(ArrayList list, Object model, String source, Object nav, int tab) {
        try {
            readComposeState();
            ArrayList base = LikePl.wrapGrid(list, model, source, nav, tab); // 保留本地「喜欢」卡及 LikePl 初始化副作用
            if (base == null) return base;
            if (tab == 2) {                                                  // 收藏专辑：三平台合并、去重、不标来源
                if (model == null) return base;
                return wrapAlbums(base, model);
            }
            if (tab < 0 || tab > 1) return base;
            if (model == null) return base;
            String cur = norm(source);
            kickRefresh(model);

            // 账号 ID（与宿主 le0.G 完全一致）：QQ uin 取 M1().a()，否则解析 app.t().x()；网易云 uid 取 L0().a()
            long qqUin = qqUin(model);
            Object neAcc = callNoArgSafe(model, "L0");
            long neUid = neAcc != null ? longCall(neAcc, "a", Long.MIN_VALUE) : Long.MIN_VALUE;

            ArrayList out = new ArrayList(base.size() + 16);
            // 1) 本地「喜欢」卡（唯一使用特定粉色爱心封面的卡片）永远第一位
            for (int i = 0; i < base.size(); i++) {
                Object e = base.get(i);
                String k = strFld(e, "a");
                if (LIKE_LOCAL_KEY.equals(k) || k.startsWith("playlist:aura_like_local:")) {
                    if (out.isEmpty()) out.add(e);
                    break;
                }
            }
            // 2) 固定平台顺序 QQ → 网易云 → 酷狗（仅已登录平台；QQ 喜欢进顶部横幅，网易云喜欢放下面网格）
            Set<String> seen = new HashSet<String>();
            StringBuilder dbgRaw = new StringBuilder();
            StringBuilder dbgLogin = new StringBuilder();
            for (int i = 0; i < ORDER.length; i++) {
                String p = ORDER[i];
                boolean li = loggedIn(model, p);
                dbgLogin.append(p).append('=').append(li).append(' ');
                if (dbgRaw.length() > 0) dbgRaw.append(',');
                List<Object> ws = playlists(model, p);
                dbgRaw.append(p).append('=').append(ws.size());
                if (!li) continue;

                // 找本平台喜欢歌单 ww0（specialType==5）
                Object likedW = null;
                long likedId = 0L;
                for (int j = 0; j < ws.size(); j++) {
                    Object x = ws.get(j);
                    if (x != null && specialType(x) == 5) { likedW = x; likedId = longFld(x, "a"); break; }
                }
                // 网易云的我喜欢歌单放在下面「自建歌单」网格的网易云分组最前面
                if (PL_NETEASE.equals(p) && tab == 0 && likedW != null) {
                    String nk = KEY_PREFIX + p + ":" + likedId + ":" + strFld(likedW, "b");
                    if (seen.add(nk)) {
                        try { out.add(makePlatformCard(model, likedW, nk, nav)); }
                        catch (Throwable t) { Log.w(TAG, "build ne liked card failed", t); }
                    }
                }

                for (int j = 0; j < ws.size(); j++) {
                    try {
                        Object w = ws.get(j);
                        if (w == null || specialType(w) == 5) continue; // specialType==5 不重复进普通循环
                        if (likedW != null && longFld(w, "a") == likedId) continue;
                        if (!matchesTab(tab, model, p, w, qqUin, neAcc, neUid)) continue;
                        long id = longFld(w, "a");
                        String newKey = KEY_PREFIX + p + ":" + id + ":" + strFld(w, "b");
                        if (!seen.add(newKey)) continue;
                        out.add(makePlatformCard(model, w, newKey, nav));
                    } catch (Throwable t) {
                        Log.w(TAG, "build card failed " + p, t);
                    }
                }
            }
            long nowLog = SystemClock.uptimeMillis();
            if (nowLog - sLastLogAt > 1500L) {
                sLastLogAt = nowLog;
                Log.i(TAG, "merge tab=" + tab + " cur=" + cur + " localFirst=" + (out.size() > 0 ? strFld(out.get(0), "a") : "")
                        + " login=[" + dbgLogin.toString().trim() + "] raw=[" + dbgRaw.toString()
                        + "] uins=[" + qqUin + "/" + neUid + "] out=" + out.size());
            }
            return out;
        } catch (Throwable t) {
            Log.w(TAG, "wrapGrid err", t);
            return list;
        }
    }

    /** 顶部横幅默认使用 QQ 的我喜欢歌单（QQ 已登录且 Q1() 已含 specialType==5 项时），否则回退宿主原歌单。 */
    public static Object bannerLiked(Object model, Object origWw0, boolean origLogin) {
        try {
            sBannerIsQq = false;
            if (model != null && loggedIn(model, PL_QQ)) {
                List<Object> ws = playlists(model, PL_QQ);
                long uin = qqUin(model);
                Object found = null;
                for (int i = 0; i < ws.size(); i++) {
                    Object w = ws.get(i);
                    if (w != null && specialType(w) == 5) {
                        found = w;
                        if (uin > 0L && longFld(w, "f") == uin) break;
                    }
                }
                if (found != null) {
                    sBannerIsQq = true;
                    return found;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "bannerLiked fallback", t);
        }
        return origWw0;
    }

    public static boolean bannerLikedLogin(boolean origLogin) {
        return sBannerIsQq ? true : origLogin;
    }

    // ==================== 收藏专辑（tab==2）：三平台合并、去重、无来源角标 ====================

    private static volatile Class<?> sBk0;

    private static Class<?> bk0c() throws Exception {
        if (sBk0 == null) sBk0 = Class.forName("bk0");
        return sBk0;
    }

    private static ArrayList wrapAlbums(ArrayList base, Object model) {
        try {
            kickAlbumRefresh(model);
            ArrayList out = new ArrayList();
            Set<String> seen = new HashSet<String>();
            for (int i = 0; i < ORDER.length; i++) {
                String p = ORDER[i];
                try {
                    if (!loggedIn(model, p)) continue;
                    List<Object> albums = platformAlbums(model, p);
                    for (int j = 0; j < albums.size(); j++) {
                        Object a = albums.get(j);
                        if (a == null) continue;
                        String title = strFld(a, "b"); // bk0.b: 专辑名（与宿主卡片标题一致）
                        if (title == null || title.trim().length() == 0) continue;
                        String artist = callStr(a, "b"); // bk0.b() -> e: 歌手/副标题（宿主卡片副标题）
                        String key = albumNorm(title) + "|" + albumNorm(artist);
                        if (!seen.add(key)) continue;

                        String cover = callStr(a, "c"); // bk0.c() -> c: 封面（与宿主卡片一致）
                        long id = longFld(a, "a");
                        // key 以 album: 开头，platformOfKey 返回 null -> 不画来源角标
                        String cardKey = "album:" + p + ":" + id + ":" + title;
                        Object card = f32Ctor5().newInstance(cardKey, title, artist, cover, makeAlbumClick(model, a));
                        out.add(card);
                    }
                } catch (Throwable pt) {
                    Log.w(TAG, "merge platform albums failed " + p, pt);
                }
            }
            long nowLog = SystemClock.uptimeMillis();
            if (nowLog - sLastLogAt > 1500L) {
                sLastLogAt = nowLog;
                Log.i(TAG, "album merge out=" + out.size());
            }
            return out;
        } catch (Throwable t) {
            Log.w(TAG, "wrapAlbums fallback to base", t);
            return base;
        }
    }

    /** 跨平台去重键归一化：去空白（含全角空格）并转小写。 */
    private static String albumNorm(String s) {
        if (s == null) return "";
        return s.replace("\u3000", " ").replaceAll("\\s+", "").toLowerCase();
    }

    /** 获取某平台收藏专辑 bk0 列表：QQ=W2 StateFlow；网易云=n2()；酷狗=C1()(过滤 d()=="kugou") + B3 StateFlow 并按 e()/id 去重。 */
    private static List<Object> platformAlbums(Object model, String p) throws Exception {
        if (PL_QQ.equals(p)) return b55List(fieldAny(model, "W2"));
        if (PL_NETEASE.equals(p)) {
            Object r = callNoArg(model, "n2");
            return r instanceof List ? (List<Object>) r : Collections.<Object>emptyList();
        }
        // 酷狗：与宿主 le0.G 7177-7339 完全一致的合并与去重口径
        ArrayList<Object> all = new ArrayList<Object>();
        Object c1 = callNoArg(model, "C1");
        if (c1 instanceof List) {
            List<?> l = (List<?>) c1;
            for (int i = 0; i < l.size(); i++) {
                Object w = l.get(i);
                if (w != null && "kugou".equals(callStr(w, "d"))) all.add(w);
            }
        }
        List<Object> b3 = b55List(fieldAny(model, "B3"));
        all.addAll(b3);

        Set<String> localSeen = new HashSet<String>();
        ArrayList<Object> dedup = new ArrayList<Object>();
        for (int i = 0; i < all.size(); i++) {
            Object w = all.get(i);
            if (w == null) continue;
            String dk = callStr(w, "e"); // bk0.e() -> l: 宿主去重键
            if (dk.trim().length() == 0) dk = String.valueOf(longFld(w, "a"));
            if (localSeen.add(dk)) dedup.add(w);
        }
        return dedup;
    }

    private static Object fieldAny(Object o, String name) throws Exception {
        try {
            return fld(o, name);
        } catch (NoSuchFieldException nsf) {
            Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            return f.get(o);
        }
    }

    private static List<Object> b55List(Object b55) {
        if (b55 == null) return Collections.<Object>emptyList();
        Object v = callNoArgSafe(b55, "getValue");
        if (v instanceof List) return (List<Object>) v;
        return Collections.<Object>emptyList();
    }

    private static String callStr(Object o, String method) {
        Object r = callNoArgSafe(o, method);
        return r instanceof String ? (String) r : "";
    }

    private static Object makeAlbumClick(final Object v50, final Object bk) throws Exception {
        // 与宿主 xv0 索引 0(:pswitch_1c) 完全一致：v50.i3(bk0, true)，原生打开专辑
        return CRef.f0(new CRef.Cb0() {
            @Override public Object run() throws Throwable {
                v50.getClass().getMethod("i3", bk0c()).invoke(v50, bk, Boolean.TRUE);
                return CRef.unit();
            }
        });
    }

    private static void kickAlbumRefresh(Object v50) {
        long now = SystemClock.uptimeMillis();
        try {
            if (loggedIn(v50, PL_QQ) && b55List(fieldAny(v50, "W2")).isEmpty() && allow("alb_qq", now)) {
                callNoArg(v50, "k4");
                bumpLater();
            }
        } catch (Throwable ignored) {}
        try {
            if (loggedIn(v50, PL_NETEASE)) {
                Object r = callNoArgSafe(v50, "n2");
                boolean empty = (r instanceof List) && ((List<?>) r).isEmpty();
                if (empty && allow("alb_ne", now)) {
                    callNoArg(v50, "T3");
                    bumpLater();
                }
            }
        } catch (Throwable ignored) {}
        try {
            if (loggedIn(v50, PL_KUGOU) && platformAlbums(v50, PL_KUGOU).isEmpty() && allow("alb_kg", now)) {
                callBool(v50, "b4", false);
                bumpLater();
            }
        } catch (Throwable ignored) {}
    }

    private static Object makePlatformCard(Object v50, Object w, String newKey, Object nav) throws Exception {
        String realCover = strFld(w, "d"); // 云端歌单始终用真实封面，只有本地喜欢卡用特定爱心封面
        try {
            Class<?> v50c = Class.forName("v50");
            Class<?> ik4c = Class.forName("ik4");
            Method m = Class.forName("le0").getMethod("M", boolean.class, v50c, nc2(), ik4c, ww0());
            Object card = m.invoke(null, Boolean.FALSE, v50, nav, null, w);
            if (card != null) return f32Ctor5().newInstance(newKey, strFld(card, "b"), strFld(card, "c"), realCover, fld(card, "e"));
        } catch (Throwable t) {
            Log.w(TAG, "le0.M build fallback", t);
        }
        return makeCard(v50, w, newKey, nav);
    }

    private static Object makeCard(final Object v50, final Object w, String newKey, final Object nav) throws Exception {
        Object onClick = CRef.f0(new CRef.Cb0() {
            @Override public Object run() throws Throwable {
                openPlaylist(v50, w, nav);
                return CRef.unit();
            }
        });
        int cnt = intFld(w, "c");
        String name = strFld(w, "b");
        String sub = cnt > 0 ? (cnt + " \u9996") : "";
        return f32Ctor5().newInstance(newKey, name, sub, strFld(w, "d"), onClick);
    }

    // ==================== 数据 ====================

    private static List<Object> playlists(Object v50, String p) {
        try {
            Object r = callNoArg(v50, PL_QQ.equals(p) ? "Q1" : PL_NETEASE.equals(p) ? "U0" : "x1");
            if (r instanceof List) return (List<Object>) r;
            // 防御：若未来版本改为 StateFlow/b55，则取 getValue()
            if (r != null) {
                Object v = r.getClass().getMethod("getValue").invoke(r);
                if (v instanceof List) return (List<Object>) v;
            }
            return Collections.emptyList();
        } catch (Throwable t) { return Collections.emptyList(); }
    }

    /** 与宿主 le0.G 逐字一致的「自建 vs 收藏」判定。 */
    private static boolean matchesTab(int tab, Object v50, String p, Object w,
                                      long qqUin, Object neAcc, long neUid) throws Exception {
        long creatorId = longFld(w, "f"); // ww0.c() -> f:J
        if (PL_QQ.equals(p)) {
            return tab == 0 ? (qqUin <= 0L || creatorId == qqUin) : (qqUin > 0L && creatorId != qqUin);
        }
        if (PL_NETEASE.equals(p)) {
            if (neAcc == null) return false;
            return tab == 0 ? (creatorId == neUid) : (creatorId != neUid);
        }
        // 酷狗：宿主用 t2(ww0) 区分自建/收藏
        boolean t2 = Boolean.TRUE.equals(v50.getClass().getMethod("t2", ww0()).invoke(v50, w));
        return tab == 0 ? t2 : !t2;
    }

    /** 与宿主 le0.G 一致的 QQ uin：M1()!=null ? M1().a() : parseLong(app.t().x())。 */
    private static long qqUin(Object v50) {
        try {
            Object m1 = callNoArg(v50, "M1");
            if (m1 != null) return longCall(m1, "a", 0L);
            Object app = fld(v50, "b");
            Object sq5 = callNoArg(app, "t");
            Object x = sq5 != null ? callNoArg(sq5, "x") : null;
            if (x instanceof String) return Long.parseLong(((String) x).trim());
        } catch (Throwable ignored) {}
        return 0L;
    }

    private static int specialType(Object w) {
        try { return intFld(w, "e"); } catch (Throwable t) { return 0; }
    }

    /** 与宿主 le0.G 登录门一致：QQ=M1()!=null || !isBlank(app.u()) || !isBlank(app.P)；网易云=L0()!=null；酷狗=r1() || L 非空。 */
    private static boolean loggedIn(Object v50, String p) {
        try {
            Object app = fld(v50, "b"); // AuraApplication
            if (PL_QQ.equals(p)) {
                if (callNoArgSafe(v50, "M1") != null) return true;
                Object u = app != null ? callNoArgSafe(app, "u") : null;
                if (nonBlank(u)) return true;
                return app != null && nonBlank(fld(app, "P"));
            }
            if (PL_KUGOU.equals(p)) {
                Object r = callNoArgSafe(v50, "r1");
                if (Boolean.TRUE.equals(r)) return true;
                return app != null && nonBlank(fld(app, "L"));
            }
            return callNoArgSafe(v50, "L0") != null;
        } catch (Throwable t) { return false; }
    }

    // ==================== 补刷新 ====================

    private static void kickRefresh(Object v50) {
        long now = SystemClock.uptimeMillis();
        try {
            if (loggedIn(v50, PL_NETEASE) && playlists(v50, PL_NETEASE).isEmpty() && allow(PL_NETEASE, now)) {
                callNoArg(v50, "T3"); // refreshCloud：重拉网易云并顺带 k4 刷 QQ
                sLastKick.put(PL_QQ, now);
                bumpLater();
            }
        } catch (Throwable t) { Log.w(TAG, "kick netease failed", t); }
        try {
            if (loggedIn(v50, PL_QQ) && playlists(v50, PL_QQ).isEmpty() && allow(PL_QQ, now)) {
                callNoArg(v50, "k4");
                bumpLater();
            }
        } catch (Throwable t) { Log.w(TAG, "kick qq failed", t); }
        try {
            if (loggedIn(v50, PL_KUGOU) && playlists(v50, PL_KUGOU).isEmpty() && allow(PL_KUGOU, now)) {
                callBool(v50, "b4", false); // refreshKugou(false)，宿主自带 5 分钟节流
                bumpLater();
            }
        } catch (Throwable t) { Log.w(TAG, "kick kugou failed", t); }
    }

    private static boolean allow(String p, long now) {
        Long last = sLastKick.get(p);
        if (last != null && now - last.longValue() < EMPTY_RETRY_MS) return false;
        sLastKick.put(p, Long.valueOf(now));
        return true;
    }

    /** 宿主只订阅「当前音源」的 StateFlow，别的平台列表到位不会触发重组 → 合并节流地补几次 bump。 */
    private static void bumpLater() {
        long now = SystemClock.uptimeMillis();
        if (now - sLastBumpAt < 4000L) return;
        sLastBumpAt = now;
        long[] delays = {350L, 800L, 1500L, 2600L, 4200L, 6500L, 9000L};
        for (int i = 0; i < delays.length; i++) {
            MAIN.postDelayed(new Runnable() {
                @Override public void run() { bumpComposeState(); }
            }, delays[i]);
        }
    }

    // ==================== 建卡 / 重写 key / 点击 ====================

    /** 复制宿主卡，只换 key（f32 字段 final）。f 字段类型为 lc2，6 参构造器第 6 参为 z6，需按真实类型回退。 */
    private static Object rekey(Object e, String newKey) throws Exception {
        String b = strFld(e, "b"), c = strFld(e, "c"), d = strFld(e, "d");
        Object onClick = fld(e, "e");
        Object fVal = fld(e, "f");
        if (fVal == null) {
            return f32Ctor6().newInstance(newKey, b, c, d, onClick, null);
        }
        if (z6().isInstance(fVal)) {
            return f32Ctor6().newInstance(newKey, b, c, d, onClick, fVal);
        }
        // 非 z6 的 lc2 长按回调：用 5 参构造器保证类型安全与 seamless=true、点击回调不变
        return f32Ctor5().newInstance(newKey, b, c, d, onClick);
    }

    /** 完全复刻宿主 ko switch 13 的点击路径（全同步、原栈内导航，保证一镜展开）。 */
    private static void openPlaylist(Object v50, Object w, Object nav) throws Throwable {
        Object z45 = fld(v50, "h2"); // 活跃歌单 id 持有者
        Method h = z45.getClass().getMethod("h");
        h.setAccessible(true);
        long before = ((Number) h.invoke(z45)).longValue();
        v50.getClass().getMethod("l3", ww0()).invoke(v50, w); // openCloudPlaylist(ww0)
        long after = ((Number) h.invoke(z45)).longValue();
        if (after != before && nav != null) {
            String route = "collection:" + after;
            try {
                Method m = Class.forName("nc2").getMethod("b", Object.class);
                m.invoke(nav, route);
            } catch (NoSuchMethodException nsme) {
                Method m = nav.getClass().getMethod("b", Object.class);
                m.invoke(nav, route);
            }
        }
    }

    // ==================== Compose state ====================

    private static void readComposeState() {
        try {
            if (sComposeState == null) sComposeState = CRef.mutableState(Integer.valueOf(0));
            CRef.stGet(sComposeState);
        } catch (Throwable ignored) {}
    }

    private static void bumpComposeState() {
        try {
            if (sComposeState == null) sComposeState = CRef.mutableState(Integer.valueOf(0));
            int v;
            synchronized (STATE_LOCK) { v = ++sComposeVer; }
            CRef.stSet(sComposeState, Integer.valueOf(v));
        } catch (Throwable ignored) {}
    }

    // ==================== 角标 ====================

    /** 从 key 取平台：playlist:<qq|netease|kugou>:<id>:<name>；其它返回 null。 */
    public static String platformOfKey(String key) {
        if (key == null || !key.startsWith(KEY_PREFIX)) return null;
        int s = KEY_PREFIX.length();
        int e = key.indexOf(':', s);
        if (e < 0) return null;
        String p = key.substring(s, e);
        return (PL_QQ.equals(p) || PL_NETEASE.equals(p) || PL_KUGOU.equals(p)) ? p : null;
    }

    /**
     * le0.p 中接在 Artwork modifier 末尾：非平台 key 原样返回；平台 key 包一层宿主 drawWithContent。
     * 宿主 d9.H(Lkf4;Lnc2;)Lkf4; 即 Modifier.drawWithContent（非挂起 Function1），
     * ContentDrawScope 实例为 ge3，drawContent() 为 ge3.c()V。
     */
    public static Object badgeModifier(Object mod, Object entry) {
        try {
            String entryKey = entry instanceof String ? (String) entry : strFld(entry, "a");
            final String plat = platformOfKey(entryKey);
            if (plat == null || mod == null) return mod;
            Object lambda = CRef.f1(new CRef.Cb1() {
                @Override public Object run(Object scope) throws Throwable {
                    if (scope != null) {
                        // 先画封面/内容本体，再把角标叠画在其上
                        try {
                            callNoArg(scope, "c"); // ContentDrawScope.drawContent() -> ge3.c()V
                        } catch (Throwable dcErr) {
                            Log.w(TAG, "drawContent call failed", dcErr);
                        }
                        drawBadge(scope, plat);
                    }
                    return CRef.unit();
                }
            });
            return dwMethod().invoke(null, mod, lambda);
        } catch (Throwable t) {
            Log.w(TAG, "badgeModifier fallback to original modifier", t);
            return mod;
        }
    }

    private static Method dwMethod() throws Exception {
        if (sDrawWithContent == null) {
            sDrawWithContent = Class.forName("d9").getMethod("H", kf4(), nc2());
        }
        return sDrawWithContent;
    }

    private static Method nativeCanvasMethod() throws Exception {
        if (sNativeCanvas == null) {
            sNativeCanvas = Class.forName("z7").getMethod("a", rj0());
        }
        return sNativeCanvas;
    }

    private static Canvas nativeCanvas(Object composeCanvas) throws Exception {
        if (composeCanvas == null) return null;
        Object c = nativeCanvasMethod().invoke(null, composeCanvas);
        return c instanceof Canvas ? (Canvas) c : null;
    }

    private static void drawBadge(Object scope, String plat) {
        try {
            long size = ((Number) callNoArg(scope, "b")).longValue(); // DrawScope.getSize() -> ge3.b()J
            float w = Float.intBitsToFloat((int) (size >> 32));
            float h = Float.intBitsToFloat((int) (size & 0xffffffffL));
            float d = ((Number) callNoArg(scope, "a")).floatValue();    // Density.getDensity() -> ge3.a()F
            Object dc = callNoArg(scope, "D0");                         // getDrawContext() -> ge3.D0()Lkh;
            Object composeCanvas = callNoArg(dc, "L");                  // getCanvas() -> kh.L()Lrj0;
            Canvas c = nativeCanvas(composeCanvas);                     // z7.a(Lrj0;)Landroid/graphics/Canvas;
            if (c == null || w <= 0 || h <= 0 || d <= 0f) return;

            String label = PL_QQ.equals(plat) ? "QQ\u97f3\u4e50" : PL_NETEASE.equals(plat) ? "\u7f51\u6613\u4e91" : "\u9177\u72d7";
            int color = PL_QQ.equals(plat) ? 0xFF3FD698 : PL_NETEASE.equals(plat) ? 0xFFFF6F82 : 0xFF55B0FF;

            Paint tp = new Paint(Paint.ANTI_ALIAS_FLAG);
            tp.setColor(0xFFFFFFFF); tp.setTextSize(8f * d); tp.setFakeBoldText(true);
            float padH = 4.5f * d, bh = 15f * d, m = 6f * d, dot = 5f * d, gap = 3f * d;
            float bw = padH + dot + gap + tp.measureText(label) + padH;
            RectF r = new RectF(m, h - m - bh, m + bw, h - m); // 封面左下角
            // 半透明深色胶囊底（黑，40% 不透明）
            Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG);
            bg.setColor(0x66000000);
            float rad = bh / 2f; // 半高圆角 = 胶囊形
            c.drawRoundRect(r, rad, rad, bg);
            // 左侧平台色小圆点（彩色只留在这一个点上）
            Paint dp = new Paint(Paint.ANTI_ALIAS_FLAG);
            dp.setColor(color);
            c.drawCircle(r.left + padH + dot / 2f, r.centerY(), dot / 2f, dp);
            // 平台短名白字
            Paint.FontMetrics fm = tp.getFontMetrics();
            float base = r.centerY() - (fm.ascent + fm.descent) / 2f;
            c.drawText(label, r.left + padH + dot + gap, base, tp);
        } catch (Throwable ignored) {}
    }

    // ==================== 反射小工具 ====================

    private static String norm(String s) {
        s = s == null ? "" : s.toLowerCase();
        if (s.contains("qq")) return PL_QQ;
        if (s.contains("kugou")) return PL_KUGOU;
        return PL_NETEASE;
    }

    private static boolean nonEmpty(Object o) { return o instanceof String && ((String) o).length() > 0; }
    private static boolean nonBlank(Object o) { return o instanceof String && ((String) o).trim().length() > 0; }

    private static long longCall(Object o, String name, long defVal) {
        try {
            Object r = callNoArg(o, name);
            return r instanceof Number ? ((Number) r).longValue() : defVal;
        } catch (Throwable t) { return defVal; }
    }

    private static Object callNoArgSafe(Object o, String name) {
        if (o == null) return null;
        try { return callNoArg(o, name); } catch (Throwable t) { return null; }
    }

    private static Class<?> ww0() throws Exception { if (sWw0 == null) sWw0 = Class.forName("ww0"); return sWw0; }
    private static Class<?> lc2() throws Exception { if (sLc2 == null) sLc2 = Class.forName("lc2"); return sLc2; }
    private static Class<?> z6()  throws Exception { if (sZ6  == null) sZ6  = Class.forName("z6");  return sZ6; }
    private static Class<?> f32() throws Exception { if (sF32 == null) sF32 = Class.forName("f32"); return sF32; }
    private static Class<?> kf4() throws Exception { if (sKf4 == null) sKf4 = Class.forName("kf4"); return sKf4; }
    private static Class<?> nc2() throws Exception { if (sNc2 == null) sNc2 = Class.forName("nc2"); return sNc2; }
    private static Class<?> rj0() throws Exception { if (sRj0 == null) sRj0 = Class.forName("rj0"); return sRj0; }

    private static Constructor<?> f32Ctor5() throws Exception {
        if (sF32Ctor5 == null) sF32Ctor5 = f32().getConstructor(String.class, String.class, String.class, String.class, lc2());
        return sF32Ctor5;
    }
    private static Constructor<?> f32Ctor6() throws Exception {
        if (sF32Ctor6 == null) sF32Ctor6 = f32().getConstructor(String.class, String.class, String.class, String.class, lc2(), z6());
        return sF32Ctor6;
    }

    private static Object fld(Object o, String name) throws Exception {
        Field f = o.getClass().getField(name);
        return f.get(o);
    }
    private static String strFld(Object o, String name) {
        try { Object v = fld(o, name); return v instanceof String ? (String) v : ""; } catch (Throwable t) { return ""; }
    }
    private static long longFld(Object o, String name) {
        try { Object v = fld(o, name); return v instanceof Number ? ((Number) v).longValue() : 0L; } catch (Throwable t) { return 0L; }
    }
    private static int intFld(Object o, String name) {
        try { Object v = fld(o, name); return v instanceof Number ? ((Number) v).intValue() : 0; } catch (Throwable t) { return 0; }
    }
    private static Object callNoArg(Object o, String name) throws Exception {
        Method m = o.getClass().getMethod(name);
        try { m.setAccessible(true); } catch (Throwable ignored) {}
        return m.invoke(o);
    }
    private static void callBool(Object o, String name, boolean b) throws Exception {
        Method m = o.getClass().getMethod(name, boolean.class);
        try { m.setAccessible(true); } catch (Throwable ignored) {}
        m.invoke(o, Boolean.valueOf(b));
    }
}

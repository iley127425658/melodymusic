package aurabuyfix;

import android.util.Log;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.regex.Pattern;

/**
 * Smart source-switch scoring and shortlist engine (#34 & #35).
 * Strict version fidelity (Live <-> studio never swap, instrumental/DJ/cover mismatch never swap,
 * unmatched artist never passes threshold), global score ranking across sources (top 6, <=2 per host
 * first so different sources both get chances without letting one source's poor matches dominate).
 *
 * Only reads existing instances via reflection on public fields; never constructs ha5/nk6/aa4.
 */
public final class SmartSwapEngine {
    public static Object sOrigAa4;

    private static final String TAG = "SMART";
    private static final int THRESHOLD = 110;

    private static volatile boolean sFieldsInit = false;
    private static Field fAa4Title, fAa4Artist, fAa4Album, fAa4Dur;
    private static Field fNkTitle, fNkArtist, fNkAlbum, fNkDur, fNkUrl, fNkArtists;

    private static final Pattern P_LIVE_EN = Pattern.compile("(?i)(?<![a-z0-9])live(?![a-z0-9])");
    private static final Pattern P_INST = Pattern.compile("(?i)(伴奏|纯音乐|无人声|instrumental|karaoke|off[\\s-]?vocal|backing[\\s-]?track)");
    private static final Pattern P_DJ = Pattern.compile("(?i)((?<![a-z0-9])dj(?![a-z0-9])|dj版|电音)");
    private static final Pattern P_COVER = Pattern.compile("(?i)(翻唱|cover)");

    // Words inside brackets that mark a version tag rather than an integral song name
    private static final Pattern P_TAG_BRACKET = Pattern.compile(
            "(?i)(live|现场|演唱会|巡演|版|version|remix|remaster|dj|伴奏|纯音乐|翻唱|cover|消音|剪辑|完整|原唱|原声|弹唱|吉他|钢琴|清唱|电台|修复|录音室|专辑|音质|无损|hq|sq|ktv|男声|女声|独唱|合唱|国语|粤语|英文|日语|韩文|demo|试听|片段|剪辑)");

    private SmartSwapEngine() {}

    private static synchronized void initFields(Object aa4Sample, Object nkSample) {
        if (sFieldsInit) return;
        try {
            if (aa4Sample != null) {
                Class<?> c = aa4Sample.getClass();
                fAa4Title = c.getField("a"); fAa4Title.setAccessible(true);
                fAa4Artist = c.getField("b"); fAa4Artist.setAccessible(true);
                fAa4Album = c.getField("c"); fAa4Album.setAccessible(true);
                fAa4Dur = c.getField("h"); fAa4Dur.setAccessible(true);
            }
            if (nkSample != null) {
                Class<?> c = nkSample.getClass();
                fNkTitle = c.getField("b"); fNkTitle.setAccessible(true);
                fNkArtist = c.getField("c"); fNkArtist.setAccessible(true);
                fNkAlbum = c.getField("d"); fNkAlbum.setAccessible(true);
                fNkDur = c.getField("g"); fNkDur.setAccessible(true);
                fNkUrl = c.getField("h"); fNkUrl.setAccessible(true);
                try {
                    fNkArtists = c.getField("s"); fNkArtists.setAccessible(true);
                } catch (Throwable ignored) {
                    fNkArtists = null;
                }
            }
            if (fAa4Title != null || aa4Sample == null) {
                if (fNkTitle != null || nkSample == null) sFieldsInit = true;
            }
        } catch (Throwable t) {
            Log.w(TAG, "SmartSwapEngine field init warn: " + t);
        }
    }

    private static String strOf(Object o) {
        return o == null ? "" : o.toString();
    }

    private static long longOf(Object o) {
        if (o instanceof Number) return ((Number) o).longValue();
        return 0L;
    }

    private static String norm(String s) {
        if (s == null || s.isEmpty()) return "";
        StringBuilder sb = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c >= '\uFF01' && c <= '\uFF5E') c = (char) (c - 0xFEE0);
            if (Character.isLetterOrDigit(c)) {
                sb.append(Character.toLowerCase(c));
            }
        }
        return sb.toString();
    }

    private static String stripTags(String raw) {
        if (raw == null) return "";
        String s = raw.trim();
        // Repeatedly strip trailing bracketed version tags like "(Live)", "（现场版）", "[DJ版]"
        boolean changed = true;
        int guard = 0;
        while (changed && guard++ < 6) {
            changed = false;
            String trimmed = s.replaceAll("[\\s\\-—_]+$", "").trim();
            java.util.regex.Matcher m = Pattern.compile("(?:\\(|（|\\[|【|\\{)([^\\)\\]】）\\}]*)[\\)\\]】）\\}]\\s*$").matcher(trimmed);
            if (m.find()) {
                String inner = m.group(1) == null ? "" : m.group(1);
                if (P_TAG_BRACKET.matcher(inner).find() || inner.trim().length() <= 6) {
                    s = trimmed.substring(0, m.start());
                    changed = true;
                }
            }
            // Also strip bare trailing version suffixes (" - Live", " 现场版", " Live")
            String s2 = s.replaceAll("(?i)[\\s\\-—_:：]*((live|现场|演唱会|纯音乐|伴奏|dj|remix|cover)(版)?)\\s*$", "").trim();
            if (!s2.equals(s) && s2.length() >= 1) {
                s = s2;
                changed = true;
            }
        }
        return s;
    }

    private static boolean isLive(String title, String album) {
        String t = title == null ? "" : title;
        String al = album == null ? "" : album;
        if (P_LIVE_EN.matcher(t).find()) return true;
        if (t.contains("现场") || t.contains("演唱会") || t.contains("巡演") || t.contains("音乐节现场")) return true;
        // Album-level live concert indicator (e.g. track titled simply "晴天" on "周杰伦无与伦比演唱会")
        if (al.contains("演唱会") || al.contains("现场专辑")) return true;
        if (P_LIVE_EN.matcher(al).find() && (al.contains("concert") || al.contains("live") && (al.toLowerCase().contains(" at ") || al.toLowerCase().contains(" in ")))) {
            return true;
        }
        return false;
    }

    private static boolean isInst(String title) {
        return title != null && P_INST.matcher(title).find();
    }

    private static boolean isDj(String title) {
        return title != null && P_DJ.matcher(title).find();
    }

    private static boolean isCover(String title, String album) {
        String both = (title == null ? "" : title) + " " + (album == null ? "" : album);
        return P_COVER.matcher(both).find();
    }

    private static boolean artistMatches(String origArt, String candArt, List candList, long durDiffIgnore) {
        String oa = norm(origArt);
        String ca = norm(candArt);
        if (oa.length() == 0 || ca.length() == 0) return true; // unknown artist: do not hard-reject
        if (oa.equals(ca)) return true;
        if (oa.length() >= 2 && oa.contains(ca)) return true;
        if (ca.length() >= 2 && ca.contains(oa)) return true;
        // Token overlap (multi-artist names separated by / 、 , & space)
        String[] ot = origArt.split("[/\\\\、,，&;；\\s]+");
        List<String> ct = new ArrayList<>();
        if (candArt != null) {
            String[] parts = candArt.split("[/\\\\、,，&;；\\s]+");
            for (String p : parts) ct.add(p);
        }
        if (candList != null) {
            for (Object item : candList) {
                if (item != null) ct.add(item.toString());
            }
        }
        for (String a : ot) {
            String na = norm(a);
            if (na.length() < 2) continue;
            for (String b : ct) {
                String nb = norm(b);
                if (nb.length() >= 2 && (na.equals(nb) || (na.length() >= 3 && nb.contains(na)) || (nb.length() >= 3 && na.contains(nb)))) {
                    return true;
                }
            }
        }
        return false;
    }

    public static int scoreOne(Object origAa4, String host, Object nk6Obj) {
        if (origAa4 == null || nk6Obj == null) return -1;
        try {
            initFields(origAa4, nk6Obj);
            if (fNkTitle == null) return -1;

            String origTitle = fAa4Title != null ? strOf(fAa4Title.get(origAa4)) : "";
            String origArtist = fAa4Artist != null ? strOf(fAa4Artist.get(origAa4)) : "";
            String origAlbum = fAa4Album != null ? strOf(fAa4Album.get(origAa4)) : "";
            long origDurMs = fAa4Dur != null ? longOf(fAa4Dur.get(origAa4)) : 0L;

            String candTitle = strOf(fNkTitle.get(nk6Obj));
            String candArtist = fNkArtist != null ? strOf(fNkArtist.get(nk6Obj)) : "";
            String candAlbum = fNkAlbum != null ? strOf(fNkAlbum.get(nk6Obj)) : "";
            long candDurMs = fNkDur != null ? fNkDur.getLong(nk6Obj) : 0L;
            String url = fNkUrl != null ? strOf(fNkUrl.get(nk6Obj)) : "";

            List candArtists = null;
            if (fNkArtists != null) {
                Object o = fNkArtists.get(nk6Obj);
                if (o instanceof List) candArtists = (List) o;
            }

            boolean origLive = isLive(origTitle, origAlbum);
            boolean candLive = isLive(candTitle, candAlbum);
            int score;
            String rejectReason = null;

            // #35 HARD RULE: Live and studio album versions NEVER cross-swap in either direction.
            if (origLive != candLive) {
                rejectReason = origLive ? "origLive_to_nonLive" : "origNonLive_to_Live";
                score = -1;
            } else {
                boolean origInst = isInst(origTitle);
                boolean candInst = isInst(candTitle);
                if (origInst != candInst) {
                    rejectReason = "inst_mismatch";
                    score = -1;
                } else {
                    boolean origDj = isDj(origTitle);
                    boolean candDj = isDj(candTitle);
                    if (origDj != candDj) {
                        rejectReason = "dj_mismatch";
                        score = -1;
                    } else {
                        boolean origCover = isCover(origTitle, origAlbum);
                        boolean candCover = isCover(candTitle, candAlbum);
                        if (!origCover && candCover) {
                            rejectReason = "candidate_is_cover";
                            score = -1;
                        } else {
                            // Base title comparison after stripping version tags
                            String baseO = norm(stripTags(origTitle));
                            String baseC = norm(stripTags(candTitle));
                            String fullO = norm(origTitle);
                            String fullC = norm(candTitle);
                            int baseScore = -1;

                            if (baseO.length() > 0 && baseO.equals(baseC)) {
                                baseScore = 110;
                            } else if (fullO.length() > 0 && fullO.equals(fullC)) {
                                baseScore = 120;
                            } else if (baseO.length() >= 2 && baseC.length() >= 2 && (baseC.contains(baseO) || baseO.contains(baseC))) {
                                int minL = Math.min(baseO.length(), baseC.length());
                                int maxL = Math.max(baseO.length(), baseC.length());
                                float ratio = (float) minL / (float) maxL;
                                if (ratio >= 0.6f) baseScore = 85;
                                else if (ratio >= 0.45f) baseScore = 55;
                            } else if (fullO.length() >= 2 && fullC.length() >= 2 && (fullC.contains(fullO) || fullO.contains(fullC))) {
                                int minL = Math.min(fullO.length(), fullC.length());
                                int maxL = Math.max(fullO.length(), fullC.length());
                                if ((float) minL / (float) maxL >= 0.75f) baseScore = 80;
                            }

                            if (baseScore < 0) {
                                rejectReason = "title_mismatch";
                                score = -1;
                            } else {
                                score = baseScore;
                                if (origLive) score += 30;

                                boolean artistOk = artistMatches(origArtist, candArtist, candArtists, 0L);
                                if (artistOk) {
                                    String oa = norm(origArtist), ca = norm(candArtist);
                                    if (oa.length() > 0 && oa.equals(ca)) score += 55;
                                    else if (oa.length() > 0 && ca.length() > 0) score += 40;
                                    else score += 15; // one side missing artist metadata
                                } else {
                                    score -= 40;
                                }

                                if (origDurMs > 0L && candDurMs > 0L) {
                                    long diff = Math.abs(origDurMs - candDurMs);
                                    if (origLive) {
                                        if (diff <= 8000L) score += 25;
                                        else if (diff <= 25000L) score += 10;
                                        else if (diff <= 50000L) score -= 5;
                                        else if (diff <= 90000L) score -= 25;
                                        else { rejectReason = "live_dur_diff_gt_90s"; score = -1; }
                                    } else {
                                        if (diff <= 3000L) score += 30;
                                        else if (diff <= 10000L) score += 15;
                                        else if (diff <= 20000L) score += 0;
                                        else if (diff <= 40000L) score -= 35;
                                        else { rejectReason = "dur_diff_gt_40s"; score = -1; }
                                    }
                                }

                                String oal = norm(origAlbum), cal = norm(candAlbum);
                                if (oal.length() > 0 && cal.length() > 0) {
                                    if (oal.equals(cal)) score += 15;
                                    else if (oal.length() >= 3 && cal.length() >= 3 && (oal.contains(cal) || cal.contains(oal))) score += 8;
                                }

                                if (url != null && url.trim().length() > 0) score += 5;

                                // Unmatched artist cap: even a popular title must never swap to another singer's version.
                                if (!artistOk && score > 85) score = 85;
                            }
                        }
                    }
                }
            }

            // Log version-relevant decisions for post-install diagnosis without flooding logcat.
            if (origLive || candLive || rejectReason != null) {
                if (origLive || candLive) {
                    Log.i(TAG, "LiveScore orig=" + origTitle + " | cand=" + candTitle
                            + " origLive=" + origLive + " candLive=" + candLive
                            + " host=" + host + " score=" + score + (rejectReason != null ? " why=" + rejectReason : ""));
                }
            }
            return score;
        } catch (Throwable t) {
            Log.w(TAG, "scoreOne err: " + t);
            // On internal reflection failure, do not break switching entirely: allow modest fallback score
            return 115;
        }
    }

    private static int readHa5Score(Object ha5Obj, Field[] ha5Fields) {
        try {
            if (ha5Fields[0] != null) return ha5Fields[0].getInt(ha5Obj);
        } catch (Throwable ignored) {
        }
        return 0;
    }

    private static String readHa5Url(Object ha5Obj, Field[] ha5Fields) {
        try {
            Object nk = ha5Fields[2] != null ? ha5Fields[2].get(ha5Obj) : null;
            initFields(null, nk);
            if (nk != null && fNkUrl != null) return strOf(fNkUrl.get(nk));
        } catch (Throwable ignored) {
        }
        return "";
    }

    private static String readHa5Host(Object ha5Obj, Field[] ha5Fields) {
        try {
            if (ha5Fields[1] != null) return strOf(ha5Fields[1].get(ha5Obj));
        } catch (Throwable ignored) {
        }
        return "";
    }

    public static List shortlist(List raw) {
        ArrayList result = new ArrayList();
        if (raw == null || raw.isEmpty()) return result;
        try {
            Field fa = null, fb = null, fc = null;
            Object first = raw.get(0);
            if (first != null) {
                fa = first.getClass().getField("a"); fa.setAccessible(true);
                fb = first.getClass().getField("b"); fb.setAccessible(true);
                fc = first.getClass().getField("c"); fc.setAccessible(true);
            }
            Field[] ha5Fields = new Field[]{fa, fb, fc};

            // Build deduped list preserving best (first/highest) score per url.
            ArrayList uniq = new ArrayList();
            ArrayList uniqScores = new ArrayList();
            HashSet seenUrls = new HashSet();
            for (int i = 0; i < raw.size(); i++) {
                Object item = raw.get(i);
                if (item == null) continue;
                String u = readHa5Url(item, ha5Fields);
                String h = readHa5Host(item, ha5Fields);
                String key = u.length() > 0 ? (h + "|" + u) : (h + "|idx" + i);
                if (seenUrls.contains(key)) continue;
                seenUrls.add(key);
                uniq.add(item);
                uniqScores.add(Integer.valueOf(readHa5Score(item, ha5Fields)));
            }

            // Insertion sort descending by score (no anonymous Comparator -> only SmartSwapEngine.class produced)
            int n = uniq.size();
            for (int i = 1; i < n; i++) {
                Object curItem = uniq.get(i);
                Integer curScoreObj = (Integer) uniqScores.get(i);
                int curScore = curScoreObj.intValue();
                int j = i - 1;
                while (j >= 0 && ((Integer) uniqScores.get(j)).intValue() < curScore) {
                    uniq.set(j + 1, uniq.get(j));
                    uniqScores.set(j + 1, uniqScores.get(j));
                    j--;
                }
                uniq.set(j + 1, curItem);
                uniqScores.set(j + 1, curScoreObj);
            }

            // Greedy top 6 with at most 2 per host in first pass; fill remainder up to 6 in second pass.
            java.util.HashMap counts = new java.util.HashMap();
            boolean[] used = new boolean[n];
            int picked = 0;
            for (int pass = 0; pass < 2 && picked < 6; pass++) {
                for (int i = 0; i < n && picked < 6; i++) {
                    if (used[i]) continue;
                    Object item = uniq.get(i);
                    String h = readHa5Host(item, ha5Fields);
                    int cnt = counts.containsKey(h) ? ((Integer) counts.get(h)).intValue() : 0;
                    if (pass == 0 && cnt >= 2) continue;
                    used[i] = true;
                    counts.put(h, Integer.valueOf(cnt + 1));
                    result.add(item);
                    picked++;
                }
            }

            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < result.size(); i++) {
                if (i > 0) sb.append(",");
                int sc = 0;
                try { sc = fa != null ? fa.getInt(result.get(i)) : 0; } catch (Throwable ignored) {}
                sb.append(readHa5Host(result.get(i), ha5Fields)).append(":").append(sc);
            }
            Log.i(TAG, "SmartSwap shortlist size=" + result.size() + " [" + sb + "]");
        } catch (Throwable t) {
            Log.w(TAG, "shortlist err: " + t);
            int lim = raw.size() < 6 ? raw.size() : 6;
            for (int i = 0; i < lim; i++) result.add(raw.get(i));
        }
        return result;
    }
}

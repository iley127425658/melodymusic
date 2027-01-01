package aurabuyfix;

import android.util.Log;
import android.webkit.CookieManager;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * QQ vkey 解析：按上游 AliveSmusic 的 QqSession + OfficialQqClient.musicu 规则自行构造请求，
 * 复用改包 WebView / CookieManager 里的 y.qq.com 登录态（qm_keyst / qqmusic_key / skey ...）。
 * 返回 {"req_0":{"data": <CgiGetVkey data>}} 供 sq5.u 原有解析逻辑消费；失败返回 null。
 */
public final class QqVkeyBridge {
    private static final String TAG = "AuraPlaybackDiag";
    private static final String UA = "Mozilla/5.0 (Linux; Android 14; Mobile) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Mobile Safari/537.36";

    private QqVkeyBridge() { }

    public static JSONObject musicu(Map map) {
        try {
            JSONObject req = (JSONObject) map.get("req_0");
            if (req == null) return null;
            String module = req.optString("module");
            String method = req.optString("method");
            JSONObject param = req.optJSONObject("param");
            if (param == null) return null;
            String paramStr0 = param.toString();

            Map<String, String> cookies = new LinkedHashMap<String, String>();
            String[] origins = {"https://y.qq.com", "https://u.y.qq.com", "https://c.y.qq.com"};
            String[] cookiesRaw = new String[origins.length];
            CookieManager cm = CookieManager.getInstance();
            for (int i = 0; i < origins.length; i++) {
                String c = null;
                try { c = cm.getCookie(origins[i]); } catch (Throwable t) { }
                cookiesRaw[i] = c == null ? "" : c;
                parseInto(cookies, cookiesRaw[i]);
            }
            StringBuilder sb = new StringBuilder();
            for (Map.Entry<String, String> e : cookies.entrySet()) {
                if (sb.length() > 0) sb.append("; ");
                sb.append(e.getKey()).append("=").append(e.getValue());
            }
            String cookieHeader = sb.toString();

            String cookieUin = pickUin(cookies);
            String paramUin = normalizeUin(param.optString("uin", ""));
            String effUin = cookieUin.length() > 0 ? cookieUin : paramUin;
            if (effUin.length() == 0) effUin = "0";
            long gtkLegacy = gtk(cookies, new String[]{"skey", "qqmusic_key", "qm_keyst"});
            long gtkModern = gtk(cookies, new String[]{"qqmusic_key", "qm_keyst", "p_skey", "skey", "p_lskey", "lskey"});

            Log.i(TAG, "[QQB] req " + module + "." + method + " param=" + paramStr0);
            Log.i(TAG, "[QQB] cookieLens=" + cookiesRaw[0].length() + "/" + cookiesRaw[1].length() + "/" + cookiesRaw[2].length()
                    + " keys=" + cookies.keySet() + " cookieUin=" + cookieUin + " paramUin=" + paramUin
                    + " gtk=" + gtkLegacy + "," + gtkModern);

            param.put("uin", effUin);

            JSONObject comm = new JSONObject();
            comm.put("ct", 24);
            comm.put("cv", 0);
            comm.put("format", "json");
            comm.put("uin", effUin);
            comm.put("g_tk", gtkLegacy);
            comm.put("g_tk_new_20200303", gtkModern);
            JSONObject req0 = new JSONObject();
            req0.put("module", module);
            req0.put("method", method);
            req0.put("param", param);
            JSONObject payload = new JSONObject();
            payload.put("comm", comm);
            payload.put("req_0", req0);

            HttpURLConnection conn = null;
            try {
                URL url = new URL("https://u.y.qq.com/cgi-bin/musicu.fcg");
                conn = (HttpURLConnection) url.openConnection();
                conn.setRequestMethod("POST");
                conn.setDoOutput(true);
                conn.setConnectTimeout(6500);
                conn.setReadTimeout(6000);
                conn.setRequestProperty("Content-Type", "application/json; charset=utf-8");
                conn.setRequestProperty("User-Agent", UA);
                conn.setRequestProperty("Referer", "https://y.qq.com/");
                conn.setRequestProperty("Origin", "https://y.qq.com");
                if (cookieHeader.length() > 0) conn.setRequestProperty("Cookie", cookieHeader);
                byte[] body = payload.toString().getBytes("UTF-8");
                OutputStream os = conn.getOutputStream();
                os.write(body);
                os.flush();
                os.close();
                int status = conn.getResponseCode();
                InputStream is = (status >= 200 && status < 300) ? conn.getInputStream() : conn.getErrorStream();
                String text = readAll(is);
                Log.i(TAG, "[QQB] http=" + status + " bodyLen=" + text.length());
                if (status < 200 || status >= 300 || text.length() == 0) return null;
                JSONObject json = new JSONObject(text);
                int topCode = json.optInt("code", 0);
                JSONObject r0 = json.optJSONObject("req_0");
                if (r0 == null) { Log.i(TAG, "[QQB] no req_0 topCode=" + topCode); return null; }
                int code = r0.optInt("code", -1);
                JSONObject data = r0.optJSONObject("data");
                if (code != 0 || data == null) {
                    Log.i(TAG, "[QQB] reqCode=" + code + " topCode=" + topCode + " msg=" + r0.optString("msg", ""));
                    return null;
                }
                JSONObject info = null;
                try {
                    org.json.JSONArray arr = data.optJSONArray("midurlinfo");
                    if (arr != null && arr.length() > 0) info = arr.optJSONObject(0);
                } catch (Throwable t) { }
                Log.i(TAG, "[QQB] ok dataUin=" + data.optString("uin", "") + " retcode=" + data.optInt("retcode", -1)
                        + " result=" + (info == null ? "none" : info.optString("result", ""))
                        + " purlLen=" + (info == null ? 0 : info.optString("purl", "").length())
                        + " sip=" + data.optJSONArray("sip"));
                String ds = data.toString();
                Log.i(TAG, "[QQB] data=" + (ds.length() > 1400 ? ds.substring(0, 1400) : ds));
                JSONObject wrapper = new JSONObject();
                JSONObject wreq = new JSONObject();
                wreq.put("data", data);
                wrapper.put("req_0", wreq);
                return wrapper;
            } finally {
                if (conn != null) {
                    try { conn.disconnect(); } catch (Throwable t) { }
                }
            }
        } catch (Throwable t) {
            Log.i(TAG, "[QQB] err " + t);
            return null;
        }
    }

    private static void parseInto(Map<String, String> out, String cookie) {
        if (cookie == null || cookie.length() == 0) return;
        String[] parts = cookie.split(";");
        for (int i = 0; i < parts.length; i++) {
            String part = parts[i];
            int eq = part.indexOf('=');
            if (eq <= 0) continue;
            String k = part.substring(0, eq).trim();
            String v = part.substring(eq + 1).trim();
            if (k.length() > 0 && v.length() > 0 && !out.containsKey(k)) out.put(k, v);
        }
    }

    private static String pickUin(Map<String, String> cookies) {
        boolean wechat = "2".equals(cookies.get("login_type")) || nonBlank(cookies.get("wxopenid"));
        String[] keys = wechat
                ? new String[]{"wxuin", "uin", "p_uin", "qqmusic_uin"}
                : new String[]{"uin", "p_uin", "qqmusic_uin", "wxuin"};
        for (int i = 0; i < keys.length; i++) {
            String v = normalizeUin(cookies.get(keys[i]));
            if (v.length() > 0) return v;
        }
        return "";
    }

    private static boolean nonBlank(String s) {
        return s != null && s.trim().length() > 0;
    }

    private static String normalizeUin(String raw) {
        if (raw == null) return "";
        String s = raw.trim();
        if (s.startsWith("o") || s.startsWith("O")) s = s.substring(1);
        if (s.length() == 0) return "";
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (ch < '0' || ch > '9') return "";
        }
        int k = 0;
        while (k < s.length() - 1 && s.charAt(k) == '0') k++;
        return s.substring(k);
    }

    private static long gtk(Map<String, String> cookies, String[] keys) {
        String key = "";
        for (int i = 0; i < keys.length; i++) {
            String v = cookies.get(keys[i]);
            if (nonBlank(v)) { key = v; break; }
        }
        long hash = 5381L;
        for (int i = 0; i < key.length(); i++) {
            hash += (hash << 5) + key.charAt(i);
        }
        return hash & 0x7fffffffL;
    }

    private static String readAll(InputStream is) throws Exception {
        if (is == null) return "";
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = is.read(buf)) > 0) bos.write(buf, 0, n);
        is.close();
        return new String(bos.toByteArray(), "UTF-8");
    }
}

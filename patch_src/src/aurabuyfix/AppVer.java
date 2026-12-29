package aurabuyfix;

import android.content.Context;
import android.content.pm.PackageManager;

/**
 * Dynamic package naming format: "MelodyMusic" + versionName + "-qq".
 * Tracks versionName automatically (e.g. V4.0.2-qq -> MelodyMusicV4.0.2-qq.apk).
 */
public final class AppVer {
    private AppVer() {}

    public static String currentVersionName(Context ctx) {
        String ver = "V4.0.2-qq";
        try {
            PackageManager pm = ctx.getPackageManager();
            String vn = pm.getPackageInfo(ctx.getPackageName(), 0).versionName;
            if (vn != null && vn.trim().length() > 0) ver = vn.trim();
        } catch (Exception ignored) {}
        return ver;
    }

    public static long currentVersionCode(Context ctx) {
        try {
            PackageManager pm = ctx.getPackageManager();
            return pm.getPackageInfo(ctx.getPackageName(), 0).versionCode;
        } catch (Exception ignored) {}
        return 3000206L;
    }

    private static String normalizeBase(String rawVer) {
        String ver = rawVer == null ? "" : rawVer.trim().replace(' ', '-');
        if (ver.length() == 0) ver = "V4.0.2-qq";
        if (ver.startsWith("MelodyMusic")) ver = ver.substring("MelodyMusic".length());
        if (ver.endsWith(".apk")) ver = ver.substring(0, ver.length() - 4);
        String base = ver.endsWith("-qq") ? ("MelodyMusic" + ver) : ("MelodyMusic" + ver + "-qq");
        // sanitize path-unsafe characters
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < base.length(); i++) {
            char c = base.charAt(i);
            if (c == '/' || c == '\\' || c == ':' || c == '*' || c == '?' || c == '"' || c == '<' || c == '>' || c == '|') {
                sb.append('-');
            } else {
                sb.append(c);
            }
        }
        return sb.toString();
    }

    public static String apkBaseName(Context ctx) {
        return normalizeBase(currentVersionName(ctx));
    }

    public static String apkBaseName(Context ctx, String remoteVer) {
        return normalizeBase(remoteVer);
    }

    public static String apkFileName(Context ctx) {
        return apkBaseName(ctx) + ".apk";
    }

    public static String apkFileName(Context ctx, String remoteVer) {
        return apkBaseName(ctx, remoteVer) + ".apk";
    }
}

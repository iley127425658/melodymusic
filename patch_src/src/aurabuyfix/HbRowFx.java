package aurabuyfix;
/* loaded from: D:\melody_final_work\b6_work\hbrfx_w\h.dex */
public final class HbRowFx {
    private static final ThreadLocal<int[]> DEPTH = new ThreadLocal<>();

    private HbRowFx() {
    }

    public static void enter() {
        ThreadLocal<int[]> threadLocal = DEPTH;
        int[] iArr = threadLocal.get();
        if (iArr == null) {
            iArr = new int[1];
            threadLocal.set(iArr);
        }
        iArr[0] = iArr[0] + 1;
    }

    public static void exit() {
        int i;
        int[] iArr = DEPTH.get();
        if (iArr != null && (i = iArr[0]) > 0) {
            iArr[0] = i - 1;
        }
    }

    public static boolean suppressing() {
        int[] iArr = DEPTH.get();
        return iArr != null && iArr[0] > 0;
    }
}

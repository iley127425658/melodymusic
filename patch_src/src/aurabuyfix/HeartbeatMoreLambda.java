package aurabuyfix;
/* loaded from: D:\melody_final_work\b6_work\hb_anim_w\hb.dex */
public final class HeartbeatMoreLambda implements cd2 {
    public im2 j;

    public HeartbeatMoreLambda(im2 im2Var) {
        this.j = im2Var;
    }

    public final Object d(Object obj, Object obj2, Object obj3) {
        yd2 yd2Var = (yd2) obj2;
        int intValue = ((Integer) obj3).intValue();
        if (yd2Var.U(intValue & 1, (intValue & 17) == 16)) {
            HeartbeatMore.onBottom(this.j, yd2Var);
        } else {
            yd2Var.X();
        }
        return tb7.a;
    }
}

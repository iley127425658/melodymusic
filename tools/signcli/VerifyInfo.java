import com.android.apksig.ApkVerifier;
import java.io.File;
import java.util.List;

public class VerifyInfo {
    public static void main(String[] args) throws Exception {
        ApkVerifier.Result r = new ApkVerifier.Builder(new File(args[0])).build().verify();
        System.out.println("isVerified=" + r.isVerified());
        System.out.println("v1=" + r.isVerifiedUsingV1Scheme() + " v2=" + r.isVerifiedUsingV2Scheme() + " v3=" + r.isVerifiedUsingV3Scheme() + " v4=" + r.isVerifiedUsingV4Scheme());
        List<?> v1s = r.getV1SchemeSigners();
        List<?> v2s = r.getV2SchemeSigners();
        List<?> v3s = r.getV3SchemeSigners();
        System.out.println("v1 signers=" + v1s.size() + " v2 signers=" + v2s.size() + " v3 signers=" + v3s.size());
        for (Object o : r.getAllSigners()) {
            System.out.println("signer class=" + o.getClass().getName() + " methods=" + java.util.Arrays.toString(java.util.Arrays.stream(o.getClass().getMethods()).map(java.lang.reflect.Method::getName).distinct().toArray(String[]::new)));
        }
    }
}

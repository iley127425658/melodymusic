import com.android.apksig.ApkVerifier;
import java.io.File;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.security.cert.X509Certificate;
import java.util.List;
import java.util.Locale;

public class CertCheck {
    public static void main(String[] args) throws Exception {
        ApkVerifier.Result r = new ApkVerifier.Builder(new File(args[0])).build().verify();
        System.out.println("isVerified=" + r.isVerified() + " v1=" + r.isVerifiedUsingV1Scheme() + " v2=" + r.isVerifiedUsingV2Scheme() + " v3=" + r.isVerifiedUsingV3Scheme());
        for (Object info : r.getV3SchemeSigners()) {
            Method m = info.getClass().getMethod("getCertificates");
            List<?> certs = (List<?>) m.invoke(info);
            for (Object co : certs) {
                byte[] b = MessageDigest.getInstance("SHA-1").digest(((X509Certificate) co).getEncoded());
                StringBuilder sb = new StringBuilder();
                for (byte x : b) {
                    if (sb.length() > 0) sb.append(':');
                    sb.append(String.format(Locale.US, "%02X", x));
                }
                System.out.println("SHA1=" + sb.toString());
            }
        }
    }
}

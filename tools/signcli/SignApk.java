import com.android.apksig.ApkSigner;
import com.android.apksig.ApkVerifier;
import java.io.File;
import java.io.FileInputStream;
import java.security.KeyStore;
import java.security.PrivateKey;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.List;

public class SignApk {
    public static void main(String[] args) throws Exception {
        if (args.length < 5) {
            System.err.println("Usage: SignApk <keystore> <storepass> <keyalias> <keypass> <in.apk> <out.apk>");
            System.exit(1);
        }
        String ksPath = args[0], ksPass = args[1], alias = args[2], keyPass = args[3];
        File in = new File(args[4]);
        File out = new File(args[5]);
        KeyStore ks = KeyStore.getInstance("PKCS12");
        try (FileInputStream fis = new FileInputStream(ksPath)) { ks.load(fis, ksPass.toCharArray()); }
        PrivateKey pk = (PrivateKey) ks.getKey(alias, keyPass.toCharArray());
        List<X509Certificate> certs = new ArrayList<>();
        for (java.security.cert.Certificate c : ks.getCertificateChain(alias)) certs.add((X509Certificate) c);
        ApkSigner.SignerConfig cfg = new ApkSigner.SignerConfig.Builder("CERT", pk, certs).build();
        List<ApkSigner.SignerConfig> cfgs = new ArrayList<>();
        cfgs.add(cfg);
        if (out.exists()) out.delete();
        new ApkSigner.Builder(cfgs).setInputApk(in).setOutputApk(out)
            .setV1SigningEnabled(true)
            .setV2SigningEnabled(true)
            .setV3SigningEnabled(true)
            .setMinSdkVersion(33)
            .build().sign();
        ApkVerifier.Result res = new ApkVerifier.Builder(out).build().verify();
        System.out.println("VERIFIED=" + res.isVerified() + " v1=" + res.isVerifiedUsingV1Scheme() + " v2=" + res.isVerifiedUsingV2Scheme() + " v3=" + res.isVerifiedUsingV3Scheme());
    }
}

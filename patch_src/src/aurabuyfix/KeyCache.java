package aurabuyfix;

import android.security.keystore.KeyGenParameterSpec;
import java.security.Key;
import java.security.KeyStore;
import java.util.HashMap;
import java.util.Map;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;

/**
 * Process-wide cache for AndroidKeyStore AES SecretKeys to avoid repeated KeyStore.load() IPC
 * on the main thread during app startup and cookie encrypt/decrypt operations.
 */
public final class KeyCache {
    private static final Map<String, SecretKey> CACHE = new HashMap<String, SecretKey>();
    private static final Object LOCK = new Object();

    public static SecretKey get(String alias) {
        if (alias == null) {
            throw new NullPointerException("alias");
        }
        synchronized (LOCK) {
            SecretKey cached = CACHE.get(alias);
            if (cached != null) {
                return cached;
            }
            try {
                KeyStore ks = KeyStore.getInstance("AndroidKeyStore");
                ks.load(null);
                Key key = ks.getKey(alias, null);
                SecretKey sk = key instanceof SecretKey ? (SecretKey) key : null;
                if (sk == null) {
                    KeyGenerator kg = KeyGenerator.getInstance("AES", "AndroidKeyStore");
                    kg.init(new KeyGenParameterSpec.Builder(alias, 3)
                            .setBlockModes(new String[]{"GCM"})
                            .setEncryptionPaddings(new String[]{"NoPadding"})
                            .build());
                    sk = kg.generateKey();
                }
                if (sk != null) {
                    CACHE.put(alias, sk);
                }
                return sk;
            } catch (Throwable t) {
                if (t instanceof RuntimeException) {
                    throw (RuntimeException) t;
                }
                throw new IllegalStateException(t);
            }
        }
    }
}

package aurabuyfix;

import androidx.core.content.FileProvider;

/** Manifest-registered subclass so custom authority & FILE_PROVIDER_PATHS meta-data bind cleanly. */
public class UpdateFileProvider extends FileProvider {
    public UpdateFileProvider() {
        super();
    }
}

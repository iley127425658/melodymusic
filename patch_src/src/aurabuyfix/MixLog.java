package aurabuyfix;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;

/**
 * Persistent buffered writer for AuraMix diagnostic log.
 * Called from the existing single-threaded lu.h executor, flushes each line synchronously
 * (so lu.a's executor barrier sees all prior lines on export) and rotates by rename at 3MB
 * instead of reading the whole 3MB file into memory to truncate it.
 */
public final class MixLog {
    private static final Object LOCK = new Object();
    private static final long MAX_BYTES = 3L * 1024L * 1024L;

    private static BufferedWriter writer;
    private static String activePath;
    private static long writtenBytes;

    public static void append(File dir, String line) {
        if (dir == null || line == null) {
            return;
        }
        synchronized (LOCK) {
            try {
                File f = new File(dir, "auramix_diag.log");
                String path = f.getAbsolutePath();
                if (writer == null || !path.equals(activePath)) {
                    closeQuietly();
                    openWriter(f, path);
                }
                if (writtenBytes > MAX_BYTES) {
                    closeQuietly();
                    File prev = new File(dir, "auramix_diag.prev.log");
                    if (prev.exists()) {
                        prev.delete();
                    }
                    if (!f.renameTo(prev)) {
                        try {
                            new FileOutputStream(f, false).close();
                        } catch (Throwable ignored) {
                        }
                    }
                    openWriter(f, path);
                }
                writer.write(line);
                writer.write('\n');
                writer.flush();
                writtenBytes += line.getBytes(StandardCharsets.UTF_8).length + 1L;
            } catch (Throwable ignored) {
                closeQuietly();
            }
        }
    }

    private static void openWriter(File f, String path) throws Exception {
        File parent = f.getParentFile();
        if (parent != null && !parent.exists()) {
            parent.mkdirs();
        }
        writer = new BufferedWriter(
                new OutputStreamWriter(new FileOutputStream(f, true), StandardCharsets.UTF_8), 8192);
        activePath = path;
        writtenBytes = f.length();
    }

    private static void closeQuietly() {
        if (writer != null) {
            try {
                writer.flush();
            } catch (Throwable ignored) {
            }
            try {
                writer.close();
            } catch (Throwable ignored) {
            }
            writer = null;
        }
        activePath = null;
    }
}

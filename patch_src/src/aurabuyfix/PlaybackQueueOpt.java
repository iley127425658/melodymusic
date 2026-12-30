package aurabuyfix;

import android.content.SharedPreferences;
import android.util.Log;

import org.json.JSONObject;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;

/**
 * Incremental per-slot cache for PlaybackProbe queue JSON parsing.
 * Only parses new JSONObject / fromJson for items whose raw string actually changed.
 */
public final class PlaybackQueueOpt {
    private PlaybackQueueOpt() {}

    private static final int MAX_ITEMS = 500;
    private static final String[] sKeys = new String[MAX_ITEMS];
    private static final String[] sRaw = new String[MAX_ITEMS];
    private static final Object[] sTrack = new Object[MAX_ITEMS];
    private static final Object sLock = new Object();

    private static final Method M_FROM_JSON;
    private static final Field F_CACHED_QUEUE;

    static {
        Method m = null;
        Field f = null;
        try {
            Class<?> cls = Class.forName("aurabuyfix.PlaybackProbe");
            m = cls.getDeclaredMethod("fromJson", JSONObject.class);
            m.setAccessible(true);
            f = cls.getDeclaredField("cachedQueue");
            f.setAccessible(true);
        } catch (Throwable t) {
            Log.w("PlaybackProbe", "queue opt init failed", t);
        }
        M_FROM_JSON = m;
        F_CACHED_QUEUE = f;
    }

    private static String keyAt(int i) {
        String k = sKeys[i];
        if (k == null) {
            k = "item." + i;
            sKeys[i] = k;
        }
        return k;
    }

    public static PlaybackProbe.Track parseQueue(SharedPreferences sp) {
        try {
            if (M_FROM_JSON == null || F_CACHED_QUEUE == null) return null;
            int count = sp.getInt("count", 0);
            int index = sp.getInt("index", 0);
            long position = sp.getLong("position", 0L);
            boolean playing = sp.getBoolean("playing", false);

            ArrayList<PlaybackProbe.Track> list = new ArrayList<PlaybackProbe.Track>(Math.max(16, Math.min(count, MAX_ITEMS)));
            int lim = Math.min(count, MAX_ITEMS);
            for (int i = 0; i < lim; i++) {
                String raw = sp.getString(keyAt(i), null);
                if (raw == null || raw.length() == 0) {
                    sRaw[i] = null;
                    sTrack[i] = null;
                    continue;
                }
                PlaybackProbe.Track t = (PlaybackProbe.Track) sTrack[i];
                if (t != null && raw.equals(sRaw[i])) {
                    // Cache hit: reuse already parsed Track instance.
                } else {
                    try {
                        JSONObject jo = new JSONObject(raw);
                        t = (PlaybackProbe.Track) M_FROM_JSON.invoke(null, jo);
                    } catch (Throwable parseErr) {
                        t = null;
                    }
                    sRaw[i] = raw;
                    sTrack[i] = t;
                }
                if (t != null) {
                    t.index = i;
                    t.count = count;
                    list.add(t);
                }
            }

            Object old = F_CACHED_QUEUE.get(null);
            if (old != null) {
                synchronized (old) {
                    F_CACHED_QUEUE.set(null, list);
                }
            } else {
                synchronized (sLock) {
                    F_CACHED_QUEUE.set(null, list);
                }
            }

            PlaybackProbe.Track found = null;
            if (index >= 0 && index < list.size()) {
                found = list.get(index);
            } else {
                for (int i = 0; i < list.size(); i++) {
                    PlaybackProbe.Track cand = list.get(i);
                    if (cand != null && cand.index == index) {
                        found = cand;
                        break;
                    }
                }
            }
            if (found == null) return null;

            PlaybackProbe.Track out = new PlaybackProbe.Track();
            out.id = found.id;
            out.mid = found.mid;
            out.title = found.title;
            out.artist = found.artist;
            out.album = found.album;
            out.albumMid = found.albumMid;
            out.artwork = found.artwork;
            out.uri = found.uri;
            out.sourceId = found.sourceId;
            out.key = found.key;
            out.durationMs = found.durationMs;
            out.positionMs = position;
            out.playing = playing;
            out.index = index;
            out.count = count;
            return out;
        } catch (Throwable t) {
            return null;
        }
    }
}

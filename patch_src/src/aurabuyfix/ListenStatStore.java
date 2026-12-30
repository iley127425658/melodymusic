package aurabuyfix;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;

import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * 听歌统计 SQLite 事件存储：files/aura_listen_stat.db，表 play_event。
 * 日界为本地时间 4 点界（凌晨 0:00-4:00 归前一天）。
 */
public final class ListenStatStore {
    private static final String DB_NAME = "aura_listen_stat.db";

    public static final class Ev {
        public long id;
        public long ts;
        public String dateKey = "";
        public String songKey = "";
        public String title = "";
        public String artist = "";       // 展示用歌手（多歌手以 " / " 连接）
        public String artistsJson = "";  // 拆分后单个歌手 JSON 数组（用于 first_ts 与精确聚合）
        public String album = "";
        public String source = "";
        public String mid = "";
        public String artwork = "";
        public long durMs;
        public long listenedMs;
    }

    private ListenStatStore() {
    }

    public static String dateKeyOf(long tsMs) {
        return new SimpleDateFormat("yyyy-MM-dd", Locale.US).format(new Date(tsMs - 4L * 3600L * 1000L));
    }

    private static SQLiteDatabase openDb(Context ctx) {
        File f = new File(ctx.getFilesDir(), DB_NAME);
        SQLiteDatabase db = SQLiteDatabase.openOrCreateDatabase(f, null);
        db.execSQL("CREATE TABLE IF NOT EXISTS play_event ("
                + "id INTEGER PRIMARY KEY AUTOINCREMENT, "
                + "ts INTEGER NOT NULL, "
                + "date_key TEXT NOT NULL, "
                + "song_key TEXT NOT NULL, "
                + "title TEXT, "
                + "artists_json TEXT, "
                + "album TEXT, "
                + "source TEXT, "
                + "mid TEXT, "
                + "duration_ms INTEGER NOT NULL, "
                + "listened_ms INTEGER NOT NULL)");
        ensureColumn(db, "artist_text", "TEXT");
        ensureColumn(db, "artwork", "TEXT");
        db.execSQL("CREATE INDEX IF NOT EXISTS idx_play_event_date_key ON play_event(date_key)");
        db.execSQL("CREATE INDEX IF NOT EXISTS idx_play_event_song_key ON play_event(song_key)");
        db.execSQL("CREATE INDEX IF NOT EXISTS idx_play_event_ts ON play_event(ts)");
        return db;
    }

    private static void ensureColumn(SQLiteDatabase db, String name, String type) {
        try {
            db.execSQL("ALTER TABLE play_event ADD COLUMN " + name + " " + type);
        } catch (Throwable ignored) {
            // 列已存在
        }
    }

    public static synchronized boolean insertEvent(Context ctx, long ts, String songKey, String title,
                                                   String artistText, String artistsJson, String album,
                                                   String source, String mid, String artwork,
                                                   long durMs, long listenedMs) {
        SQLiteDatabase db = null;
        try {
            db = openDb(ctx.getApplicationContext());
            ContentValues cv = new ContentValues();
            cv.put("ts", Long.valueOf(ts));
            cv.put("date_key", dateKeyOf(ts));
            cv.put("song_key", songKey);
            cv.put("title", title);
            cv.put("artists_json", artistsJson);
            cv.put("album", album);
            cv.put("source", source);
            cv.put("mid", mid);
            cv.put("duration_ms", Long.valueOf(durMs));
            cv.put("listened_ms", Long.valueOf(listenedMs));
            cv.put("artist_text", artistText);
            cv.put("artwork", artwork);
            long row = db.insert("play_event", null, cv);
            return row > 0L;
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
            return false;
        } finally {
            if (db != null) try { db.close(); } catch (Throwable ignored) {}
        }
    }

    public static List<Ev> queryRange(Context ctx, long startMs, long endMs) {
        return queryWhere(ctx, startMs, endMs, true);
    }

    public static List<Ev> queryAll(Context ctx) {
        return queryWhere(ctx, 0L, Long.MAX_VALUE, false);
    }

    private static List<Ev> queryWhere(Context ctx, long startMs, long endMs, boolean bounded) {
        List<Ev> out = new ArrayList<Ev>();
        SQLiteDatabase db = null;
        Cursor c = null;
        try {
            db = openDb(ctx.getApplicationContext());
            String sel = bounded ? "ts >= ? AND ts < ?" : null;
            String[] args = bounded ? new String[]{String.valueOf(startMs), String.valueOf(endMs)} : null;
            c = db.query("play_event", new String[]{
                    "id", "ts", "date_key", "song_key", "title", "artists_json", "album",
                    "source", "mid", "duration_ms", "listened_ms", "artist_text", "artwork"
            }, sel, args, null, null, "ts ASC");
            while (c.moveToNext()) {
                Ev e = new Ev();
                e.id = c.getLong(0);
                e.ts = c.getLong(1);
                e.dateKey = str(c, 2);
                e.songKey = str(c, 3);
                e.title = str(c, 4);
                e.artistsJson = str(c, 5);
                e.album = str(c, 6);
                e.source = str(c, 7);
                e.mid = str(c, 8);
                e.durMs = c.getLong(9);
                e.listenedMs = c.getLong(10);
                e.artist = str(c, 11);
                e.artwork = str(c, 12);
                if (e.dateKey.length() == 0) e.dateKey = dateKeyOf(e.ts);
                out.add(e);
            }
        } catch (Throwable t) {
            try { StartupGuard.logHookError(t); } catch (Throwable ignored) {}
        } finally {
            if (c != null) try { c.close(); } catch (Throwable ignored) {}
            if (db != null) try { db.close(); } catch (Throwable ignored) {}
        }
        return out;
    }

    private static String str(Cursor c, int idx) {
        String s = c.getString(idx);
        return s == null ? "" : s;
    }
}

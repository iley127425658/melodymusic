package aurabuyfix;

import java.util.HashMap;

/**
 * Muted 4-hue palette for Settings icons and switches.
 * Icons: each icon gets ONE main color; n74.X already derives a same-hue light layer
 * from the main color for the icon background. Memoized by original packed color J so
 * recompositions never reshuffle icon colors.
 * Switches: ON track uses muted green #598660 (no theme color on UI surfaces).
 */
public final class SettingsPalette {
    private static final int[] MAIN = new int[] {
            0xFF9B7EE0, // 浅紫
            0xFF3B85F5, // 相近蓝
            0xFFB16433, // 棕橙
            0xFFB55B57, // 砖红
            0xFFFFCC00, // 亮黄（原浅紫槽位的一半）
            0xFF3B85F5, // 相近蓝
            0xFFB16433, // 棕橙
            0xFFB55B57  // 砖红
    };

    private static final HashMap<Long, Integer> sIconSlots = new HashMap<Long, Integer>();
    private static int sNext = 0;

    public static synchronized long iconColorJ(long origColorJ) {
        Long key = Long.valueOf(origColorJ);
        Integer slot = sIconSlots.get(key);
        if (slot == null) {
            slot = Integer.valueOf(sNext % MAIN.length);
            sNext++;
            sIconSlots.put(key, slot);
        }
        int argb = MAIN[slot.intValue()];
        long colorSpace = origColorJ & 0xFFFFFFFFL;
        return (((long) argb) << 32) | colorSpace;
    }

    public static long checkedTrackJ() {
        return ((long) 0xFF3B85F5L) << 32;
    }

    public static int checkedArgb() {
        return 0xFF3B85F5;
    }
}

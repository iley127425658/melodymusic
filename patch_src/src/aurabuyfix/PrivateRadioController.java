package aurabuyfix;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;

/** Bridges all live card View instances to PrivateRadio singleton without driving Compose recomposition. */
public final class PrivateRadioController {
    private static final ArrayList<WeakReference<PrivateRadioCardView>> CARDS = new ArrayList<WeakReference<PrivateRadioCardView>>();
    private static boolean hasLast = false;
    private static boolean sActive = false, sPlaying = false, sBusy = false;
    private static String sLine = "";
    private static Integer sColor = null;

    private static final PrivateRadioCardView.Listener LISTENER = new PrivateRadioCardView.Listener() {
        @Override public void onStartOrToggle() { PrivateRadio.startOrToggle(); }
        @Override public void onEndRadio() { PrivateRadio.endRadioByUser(); }
        @Override public void onSwipeTrack(int dir) { PrivateRadio.swipeTrack(dir); }
    };

    private PrivateRadioController() {}

    public static synchronized void attach(PrivateRadioCardView v) {
        if (v == null) return;
        v.setListener(LISTENER);
        Iterator<WeakReference<PrivateRadioCardView>> it = CARDS.iterator();
        boolean found = false;
        while (it.hasNext()) {
            PrivateRadioCardView cur = it.next().get();
            if (cur == null) { it.remove(); continue; }
            if (cur == v) found = true;
        }
        if (!found) CARDS.add(new WeakReference<PrivateRadioCardView>(v));
        if (hasLast) {
            v.setState(sActive, sPlaying, sBusy, sLine, sColor);
        }
        PrivateRadio.onCardAttached();
    }

    public static synchronized void apply(boolean active, boolean playing, boolean busy, String seedLine, Integer seedColor) {
        hasLast = true;
        sActive = active;
        sPlaying = playing;
        sBusy = busy;
        sLine = seedLine != null ? seedLine : "";
        sColor = seedColor;
        Iterator<WeakReference<PrivateRadioCardView>> it = CARDS.iterator();
        while (it.hasNext()) {
            PrivateRadioCardView v = it.next().get();
            if (v == null) { it.remove(); continue; }
            v.setState(active, playing, busy, sLine, seedColor);
        }
    }

    public static synchronized boolean hasCard() { return !CARDS.isEmpty(); }
}

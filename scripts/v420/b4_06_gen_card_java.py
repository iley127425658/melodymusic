# -*- coding: utf-8 -*-
import os, shutil

SRC5 = r"D:\melody_final_work\b4_work\b4r5_src\aurabuyfix\PrivateRadioCardView.java"
OUT_DIR = r"D:\melody_final_work\b4_work\b4r6_src\aurabuyfix"
os.makedirs(OUT_DIR, exist_ok=True)

t = open(SRC5, encoding="utf-8").read()

helper = r'''
    private void disallowParentIntercept(boolean z) {
        try {
            android.view.ViewParent viewParent = getParent();
            while (viewParent != null) {
                viewParent.requestDisallowInterceptTouchEvent(z);
                viewParent = viewParent.getParent();
            }
        } catch (Throwable ignored) {
        }
    }

'''

touch_new = r'''    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        float f = x - this.rCard.left;
        float max = Math.max(1.0f, this.rCard.width());
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            cancelSwipeAnim();
            this.downX = x;
            this.downY = y;
            this.downAt = SystemClock.uptimeMillis();
            this.swipeReady = false;
            this.pendingDir = 0;
            this.downMode = 0;
            if (this.radioActive && this.rEnd.contains(x, y)) {
                this.downMode = 2;
                return true;
            } else if (this.radioActive) {
                if (f >= max * 0.44f) {
                    this.downMode = 3;
                    return true;
                }
                this.downMode = 1;
                return true;
            } else if (f < max * 0.6f) {
                this.downMode = 1;
                return true;
            } else {
                return false;
            }
        } else if (actionMasked == 2) {
            float dx = x - this.downX;
            float dy = y - this.downY;
            float adx = Math.abs(dx);
            float ady = Math.abs(dy);
            if (this.downMode == 3) {
                if (adx < this.dp * 14.0f && ady > this.dp * 12.0f && ady > adx * 1.1f) {
                    this.downMode = 0;
                    this.swipeReady = false;
                    disallowParentIntercept(false);
                    animateSwipeRelease(false, 0, this.discOffsetX, this.swipeExtraDeg);
                    return false;
                }
                if (adx > this.dp * 6.0f) {
                    disallowParentIntercept(true);
                }
                updateDragVisual(dx);
                this.swipeReady = adx > this.dp * 24.0f;
                if (adx > this.dp * 4.0f) {
                    this.pendingDir = dx < 0.0f ? -1 : 1;
                }
                return true;
            }
            if (this.downMode == 1) {
                if (this.radioActive && adx > this.dp * 10.0f && adx > ady * 1.15f) {
                    this.downMode = 3;
                    disallowParentIntercept(true);
                    updateDragVisual(dx);
                    this.swipeReady = adx > this.dp * 24.0f;
                    this.pendingDir = dx < 0.0f ? -1 : 1;
                    return true;
                }
                if (Math.hypot(dx, dy) > this.dp * 6.0f) {
                    this.downMode = 0;
                    disallowParentIntercept(false);
                }
                return this.downMode != 0;
            }
            return this.downMode == 2;
        } else if (actionMasked == 1) {
            int i = this.downMode;
            this.downMode = 0;
            disallowParentIntercept(false);
            boolean z = SystemClock.uptimeMillis() - this.downAt > 1200;
            if (i == 2) {
                if (this.rEnd.contains(x, y) && this.listener != null) {
                    performClick();
                    this.listener.onEndRadio();
                }
                return true;
            } else if (i == 1) {
                if (Math.hypot(x - this.downX, y - this.downY) < this.dp * 6.0f && !z && this.listener != null) {
                    performClick();
                    this.listener.onStartOrToggle();
                }
                return true;
            } else if (i == 3) {
                float curOff = this.discOffsetX;
                float curEx = this.swipeExtraDeg;
                int dir = this.pendingDir != 0 ? this.pendingDir : (x < this.downX ? -1 : 1);
                boolean okSwipe = this.swipeReady && Math.abs(x - this.downX) > this.dp * 20.0f && Math.abs(y - this.downY) < this.dp * 60.0f && this.listener != null;
                this.swipeReady = false;
                if (okSwipe) {
                    performClick();
                    animateSwipeRelease(true, dir, curOff, curEx);
                    this.listener.onSwipeTrack(dir);
                } else {
                    animateSwipeRelease(false, 0, curOff, curEx);
                }
                return true;
            } else {
                return false;
            }
        } else if (actionMasked == 3) {
            this.downMode = 0;
            this.swipeReady = false;
            disallowParentIntercept(false);
            animateSwipeRelease(false, 0, this.discOffsetX, this.swipeExtraDeg);
            return false;
        } else {
            return super.onTouchEvent(motionEvent);
        }
    }
}'''

# Replace onTouchEvent to end of class
i = t.find("    @Override // android.view.View\n    public boolean onTouchEvent(MotionEvent motionEvent) {")
assert i >= 0
t = t[:i] + helper + touch_new + "\n"
open(os.path.join(OUT_DIR, "PrivateRadioCardView.java"), "w", encoding="utf-8", newline="\n").write(t)
print("[OK] PrivateRadioCardView.java b4r6 written, len=", len(t))
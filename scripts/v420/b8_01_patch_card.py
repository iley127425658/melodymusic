# -*- coding: utf-8 -*-
"""b8: remove opaque-black shadow border (setAlpha after setColor bug) + enlarge radio card.
Applies to b8 src (from b6r2 src) and syncs the same edits into b7_src copy."""
import io, sys
from pathlib import Path

SRC = Path(r"D:\melody_final_work\b6_work\b6r2_src\aurabuyfix\PrivateRadioCardView.java")
DST = Path(r"D:\melody_final_work\b8_work\src\aurabuyfix\PrivateRadioCardView.java")
B7 = Path(r"D:\melody_final_work\b7_work\b7_src\aurabuyfix\PrivateRadioCardView.java")


def patch(s):
    def rep(old, new, tag):
        if old not in s:
            raise SystemExit("anchor missing: " + tag)
        return s.replace(old, new, 1)

    # 1. shadow loop: setColor(0x06000000) then setAlpha(255) made shadow pure opaque black
    s = rep(
        """            this.p.setColorFilter(null);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setColor(100663296);
            this.p.setAlpha(255);
            float f3 = i;""",
        """            this.p.setColorFilter(null);
            this.p.setStyle(Paint.Style.FILL);
            this.p.setAlpha(255);
            this.p.setColor(100663296);
            float f3 = i;""",
        "shadow alpha")

    # 2. taller slot
    s = rep("setMeasuredDimension(size, Math.round(this.dp * 132.0f));",
            "setMeasuredDimension(size, Math.round(this.dp * 168.0f));", "measure h")

    # 3. card rect: tighter side inset, bigger corner radius
    s = rep("this.rCard.set(this.dp * 16.0f, this.dp * 5.0f, width - (this.dp * 16.0f), height - (this.dp * 5.0f));",
            "this.rCard.set(this.dp * 8.0f, this.dp * 4.0f, width - (this.dp * 8.0f), height - (this.dp * 4.0f));", "rcard")
    s = rep("float f = this.dp * 26.0f;", "float f = this.dp * 30.0f;", "radius")

    # 4. left padding / top padding
    s = rep("""        float f8 = (this.dp * 18.0f) + f2;
        float f9 = this.rCard.top + (this.dp * 14.0f);""",
            """        float f8 = (this.dp * 20.0f) + f2;
        float f9 = this.rCard.top + (this.dp * 16.0f);""", "f8f9")

    # 5. status label row
    s = rep("""        this.textPaint.setTextSize(this.sp * 12.0f);
        this.textPaint.setColor(this.labelColor);
        if (this.radioActive) {""",
            """        this.textPaint.setTextSize(this.sp * 13.0f);
        this.textPaint.setColor(this.labelColor);
        if (this.radioActive) {""", "label size")
    s = rep("canvas.drawCircle((this.dp * 3.5f) + f8, (this.dp * 8.0f) + f9, this.dp * 3.2f, this.p);",
            "canvas.drawCircle((this.dp * 3.8f) + f8, (this.dp * 8.6f) + f9, this.dp * 3.5f, this.p);", "dot")
    s = rep("(this.dp * 11.0f) + f8, (this.dp * 12.0f) + f9, this.textPaint);",
            "(this.dp * 12.2f) + f8, (this.dp * 13.0f) + f9, this.textPaint);", "label baseline")
    s = rep("RectF rectF2 = new RectF(f8, (this.dp * 0.5f) + f9, (this.dp * 15.5f) + f8, (this.dp * 16.0f) + f9);",
            "RectF rectF2 = new RectF(f8, (this.dp * 0.5f) + f9, (this.dp * 17.0f) + f8, (this.dp * 17.5f) + f9);", "ic rect")
    s = rep("""            canvas.drawText("私人电台", (this.dp * 20.5f) + f8, (this.dp * 12.0f) + f9, this.textPaint);""",
            """            canvas.drawText("私人电台", (this.dp * 22.0f) + f8, (this.dp * 13.0f) + f9, this.textPaint);""", "idle label")

    # 6. end-radio pill
    s = rep("""            float f10 = this.dp * 28.0f;
            float f11 = this.rCard.right - (this.dp * 14.0f);
            this.rEnd.set(f11 - (this.dp * 66.0f), f9 - (this.dp * 5.0f), f11, (f9 - (this.dp * 5.0f)) + f10);""",
            """            float f10 = this.dp * 30.0f;
            float f11 = this.rCard.right - (this.dp * 16.0f);
            this.rEnd.set(f11 - (this.dp * 74.0f), f9 - (this.dp * 5.0f), f11, (f9 - (this.dp * 5.0f)) + f10);""", "pill rect")
    s = rep("""            this.textPaint.setTextSize(this.sp * 13.0f);
            this.textPaint.setColor(-12961216);
            canvas.drawText("结束电台", this.rEnd.centerX() - (this.textPaint.measureText("结束电台") / 2.0f), this.rEnd.centerY() + (this.dp * 4.5f), this.textPaint);""",
            """            this.textPaint.setTextSize(this.sp * 13.5f);
            this.textPaint.setColor(-12961216);
            canvas.drawText("结束电台", this.rEnd.centerX() - (this.textPaint.measureText("结束电台") / 2.0f), this.rEnd.centerY() + (this.dp * 4.7f), this.textPaint);""", "pill text")

    # 7. title & subtitle
    s = rep("""        this.textPaint.setTextSize(this.sp * 22.0f);
        this.textPaint.setColor(this.titleColor);
        canvas.drawText("私人电台", f8, (this.dp * 41.0f) + f9, this.textPaint);
        this.textPaint.setFakeBoldText(false);
        this.textPaint.setTextSize(this.sp * 12.5f);""",
            """        this.textPaint.setTextSize(this.sp * 26.0f);
        this.textPaint.setColor(this.titleColor);
        canvas.drawText("私人电台", f8, (this.dp * 47.0f) + f9, this.textPaint);
        this.textPaint.setFakeBoldText(false);
        this.textPaint.setTextSize(this.sp * 13.5f);""", "title")
    s = rep("f8, f9 + (this.dp * 61.0f), this.textPaint);",
            "f8, f9 + (this.dp * 72.0f), this.textPaint);", "sub baseline")

    # 8. play button position & size
    s = rep("""        float f14 = this.rCard.top + (this.dp * 102.0f);
        this.rPlay.set(f13 - (this.dp * 15.0f), f14 - (this.dp * 15.0f), f13 + (this.dp * 15.0f), f14 + (this.dp * 15.0f));""",
            """        float f14 = this.rCard.top + (this.dp * 126.0f);
        this.rPlay.set(f13 - (this.dp * 17.0f), f14 - (this.dp * 17.0f), f13 + (this.dp * 17.0f), f14 + (this.dp * 17.0f));""", "play pos")
    s = rep("""            this.p.setStrokeWidth(this.dp * 2.4f);
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setColor(0xFF111113);
            float startA = (float) ((SystemClock.uptimeMillis() % 900L) * 360.0 / 900.0);
            float rr = this.dp * 9.0f;""",
            """            this.p.setStrokeWidth(this.dp * 2.7f);
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setColor(0xFF111113);
            float startA = (float) ((SystemClock.uptimeMillis() % 900L) * 360.0 / 900.0);
            float rr = this.dp * 10.2f;""", "spinner")

    # 9. morph button: scale with 17dp button + fix pause geometry (right bar left edge -> b2L)
    s = rep("""        // Exact endpoints measured from radio_play.webp / radio_pause.webp drawn in 30dp rect (48px -> 0.625dp/px)
        float L = cx - 4.7f * this.dp, R = cx + 7.8f * this.dp;
        float T = cy - 8.4f * this.dp, B = cy + 8.4f * this.dp, CY = cy - 0.3f * this.dp;
        float frac = 0.45f;
        float spX = L + (R - L) * frac;
        float spT = T + (CY - T) * frac;
        float spB = B + (CY - B) * frac;
        float b1L = cx - 5.95f * this.dp, b1R = cx - 2.8f * this.dp;
        float b2L = cx + 2.2f * this.dp, b2R = cx + 5.95f * this.dp;

        float q1x0 = lerp1(L, b1L, e), q1y0 = T;
        float q1x1 = lerp1(spX, b1R, e), q1y1 = lerp1(spT, T, e);
        float q1x2 = q1x1, q1y2 = lerp1(spB, B, e);
        float q1x3 = q1x0, q1y3 = B;

        float q2x0 = q1x1, q2y0 = q1y1;
        float q2x1 = lerp1(R, b2R, e), q2y1 = lerp1(CY, T, e);
        float q2x2 = q2x1, q2y2 = lerp1(CY, B, e);
        float q2x3 = q1x2, q2y3 = q1y2;""",
            """        // Exact endpoints measured from radio_play.webp / radio_pause.webp; 30dp -> 34dp button scale (u)
        float u = this.dp * (17.0f / 15.0f);
        float L = cx - 4.7f * u, R = cx + 7.8f * u;
        float T = cy - 8.4f * u, B = cy + 8.4f * u, CY = cy - 0.3f * u;
        float frac = 0.45f;
        float spX = L + (R - L) * frac;
        float spT = T + (CY - T) * frac;
        float spB = B + (CY - B) * frac;
        float b1L = cx - 5.95f * u, b1R = cx - 2.8f * u;
        float b2L = cx + 2.2f * u, b2R = cx + 5.95f * u;

        float q1x0 = lerp1(L, b1L, e), q1y0 = T;
        float q1x1 = lerp1(spX, b1R, e), q1y1 = lerp1(spT, T, e);
        float q1x2 = q1x1, q1y2 = lerp1(spB, B, e);
        float q1x3 = q1x0, q1y3 = B;

        float q2x0 = lerp1(spX, b2L, e), q2y0 = q1y1;
        float q2x1 = lerp1(R, b2R, e), q2y1 = lerp1(CY, T, e);
        float q2x2 = q2x1, q2y2 = lerp1(CY, B, e);
        float q2x3 = q2x0, q2y3 = q1y2;""", "morph")
    return s


raw = SRC.read_text(encoding="utf-8")
out = patch(raw)
DST.write_text(out, encoding="utf-8", newline="\n")
print("b8 src written:", DST, len(out))

if B7.exists():
    b7raw = B7.read_text(encoding="utf-8")
    b7out = patch(b7raw)
    B7.write_text(b7out, encoding="utf-8", newline="\n")
    print("b7 copy synced:", B7, len(b7out))
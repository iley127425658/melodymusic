# -*- coding: utf-8 -*-
import os, re

SRC = r"D:\melody_final_work\v402_work\gh_main\melodymusic-main\patch_src\src\aurabuyfix\AuraViz.java"
DST = r"D:\melody_final_work\b4_work\b4r6_src\aurabuyfix\AuraViz.java"
t = open(SRC, encoding="utf-8").read()

def rep_once(old, new):
    global t
    cnt = t.count(old)
    assert cnt == 1, "expected 1 occurrence, got %d for: %s" % (cnt, old[:90])
    t = t.replace(old, new, 1)

def find_method_end(s, start):
    i = s.find("{", start)
    depth = 0
    in_str = in_chr = line_c = False
    while i < len(s):
        ch = s[i]
        nx = s[i+1] if i+1 < len(s) else ""
        if line_c:
            if ch == "\n": line_c = False
        elif in_str:
            if ch == "\\": i += 2; continue
            if ch == "\"": in_str = False
        elif in_chr:
            if ch == "\\": i += 2; continue
            if ch == "'": in_chr = False
        else:
            if ch == "/" and nx == "/": line_c = True; i += 2; continue
            if ch == "\"": in_str = True
            elif ch == "'": in_chr = True
            elif ch == "{": depth += 1
            elif ch == "}":
                depth -= 1
                if depth == 0: return i + 1
        i += 1
    raise RuntimeError("no matching brace")

def replace_method(sig, new_code):
    global t
    i = t.find(sig)
    assert i >= 0, "method sig not found: " + sig
    ls = t.rfind("\n", 0, i) + 1
    end = find_method_end(t, i)
    t = t[:ls] + new_code.rstrip() + "\n" + t[end:]

# 1. STYLE_NAMES & defaults
rep_once('private static final String[] STYLE_NAMES = {"圆角柱律动", "丝绸流光带", "跳跃光点阵", "LED方格频谱"};',
         'private static final String[] STYLE_NAMES = {"圆角柱律动", "LED方格频谱", "环形律动", "唱片式", "粒子流体", "曲线波形"};')
rep_once('private static volatile int sStyleMode = 0;', 'private static volatile int sStyleMode = 5;')
rep_once('    private static volatile int sTargetColB = DEFAULT_COL_B;',
         '    private static volatile int sTargetColB = DEFAULT_COL_B;\n'
         '    private static volatile int sTargetBase = 0xFF3B82F6;\n'
         '    private static volatile int sTargetMid = 0xFF62B6F6;\n'
         '    private static volatile int sTargetTip = 0xFF9CE0FF;\n'
         '    private static final String KEY_STYLE_V2 = "style_v2";')

# ensureInit pos & style migration
m = re.search(r'sPosMode\s*=\s*[^;]*getInt\(KEY_POS[^;]*;', t)
if m:
    rep_once(m.group(0), 'sPosMode = 0;')
t2 = re.sub(r'sStyleMode\s*=\s*clamp\(sp\.getInt\(KEY_STYLE,\s*0\),\s*0,\s*3\);',
         '''if (!sp.getBoolean(KEY_STYLE_V2, false)) {
                        int oldSt = sp.getInt(KEY_STYLE, 0);
                        int nvSt;
                        if (!sp.contains(KEY_STYLE)) nvSt = 5;
                        else if (oldSt == 0) nvSt = 0;
                        else if (oldSt == 3) nvSt = 1;
                        else nvSt = 5;
                        sp.edit().putInt(KEY_STYLE, nvSt).putBoolean(KEY_STYLE_V2, true).apply();
                        sStyleMode = nvSt;
                    } else {
                        sStyleMode = clamp(sp.getInt(KEY_STYLE, 5), 0, STYLE_NAMES.length - 1);
                    }''', t, count=1)
assert t2 != t, "ensureInit style line not replaced"
t = t2

# HSL helpers
rep_once(r'''    private static int withAlpha(int color, int alpha) {
        return Color.argb(clamp(alpha, 0, 255), Color.red(color), Color.green(color), Color.blue(color));
    }''', r'''    private static int withAlpha(int color, int alpha) {
        return Color.argb(clamp(alpha, 0, 255), Color.red(color), Color.green(color), Color.blue(color));
    }

    private static float lerpF(float a, float b, float t) {
        return a + (b - a) * t;
    }

    private static float[] rgbToHsl(int color) {
        float r = ((color >> 16) & 255) / 255f;
        float g = ((color >> 8) & 255) / 255f;
        float b = (color & 255) / 255f;
        float max = Math.max(r, Math.max(g, b));
        float min = Math.min(r, Math.min(g, b));
        float h = 0f, s = 0f, l = (max + min) / 2f;
        if (max != min) {
            float d = max - min;
            s = l > 0.5f ? d / (2f - max - min) : d / (max + min);
            if (max == r) h = (g - b) / d + (g < b ? 6f : 0f);
            else if (max == g) h = (b - r) / d + 2f;
            else h = (r - g) / d + 4f;
            h *= 60f;
        }
        return new float[]{h, s, l};
    }

    private static float hue2rgb(float p, float q, float t) {
        if (t < 0f) t += 1f;
        if (t > 1f) t -= 1f;
        if (t < 1f / 6f) return p + (q - p) * 6f * t;
        if (t < 0.5f) return q;
        if (t < 2f / 3f) return p + (q - p) * (2f / 3f - t) * 6f;
        return p;
    }

    private static int hslToRgb(float hDeg, float s, float l) {
        float h = (hDeg % 360f) / 360f;
        if (h < 0f) h += 1f;
        s = clampF(s, 0f, 1f);
        l = clampF(l, 0f, 1f);
        if (s < 0.0001f) {
            int v = Math.round(l * 255f);
            return Color.rgb(v, v, v);
        }
        float q = l < 0.5f ? l * (1f + s) : (l + s - l * s);
        float p = 2f * l - q;
        int r = Math.round(hue2rgb(p, q, h + 1f / 3f) * 255f);
        int g = Math.round(hue2rgb(p, q, h) * 255f);
        int b = Math.round(hue2rgb(p, q, h - 1f / 3f) * 255f);
        return Color.rgb(clamp(r, 0, 255), clamp(g, 0, 255), clamp(b, 0, 255));
    }

    private static int lerpHsl(int c1, int c2, float t) {
        if (t <= 0f) return c1 | 0xFF000000;
        if (t >= 1f) return c2 | 0xFF000000;
        float[] a = rgbToHsl(c1);
        float[] b = rgbToHsl(c2);
        float dh = b[0] - a[0];
        if (dh > 180f) dh -= 360f;
        if (dh < -180f) dh += 360f;
        return hslToRgb(a[0] + dh * t, lerpF(a[1], b[1], t), lerpF(a[2], b[2], t));
    }

    private static float lumOf(int c) {
        return (0.299f * ((c >> 16) & 255) + 0.587f * ((c >> 8) & 255) + 0.114f * (c & 255)) / 255f;
    }

    private static int[] makeCoverTrio(int primary, int accent) {
        float[] ph = rgbToHsl(primary);
        float[] ah = rgbToHsl(accent);
        float dh = Math.abs(ph[0] - ah[0]);
        dh = Math.min(dh, 360f - dh);
        if (dh < 35f || ah[1] < 0.12f) {
            ah[0] = (ph[0] + 150f) % 360f;
            ah[1] = Math.max(ah[1], 0.55f);
        }
        int base = hslToRgb(ph[0], clampF(ph[1], 0.55f, 0.95f), clampF(ph[2] * 0.78f, 0.26f, 0.52f));
        int mid = hslToRgb(ph[0], clampF(ph[1], 0.55f, 0.95f), clampF(ph[2], 0.46f, 0.64f));
        int tip = hslToRgb(ah[0], clampF(ah[1], 0.60f, 0.95f), clampF(ah[2] * 1.08f + 0.08f, 0.62f, 0.82f));
        return new int[]{base, mid, tip};
    }''')

# VizView fields + Band fields + constructor tables
rep_once(r'''        private final float[] ptsX = new float[80];
        private final float[] ptsU = new float[80];
        private final float[] ptsU2 = new float[80];''', r'''        private final float[] ptsX = new float[80];
        private final float[] ptsU = new float[80];
        private final float[] ptsU2 = new float[80];
        private final float[] auxX = new float[40];
        private final float[] auxYA = new float[40];
        private final float[] auxYB = new float[40];''')

rep_once(r'''        private int colA = DEFAULT_COL_A;
        private int colB = DEFAULT_COL_B;
        private int c0 = DEFAULT_COL_A;
        private int c1 = DEFAULT_COL_B;''', r'''        private int colA = DEFAULT_COL_A;
        private int colB = DEFAULT_COL_B;
        private int c0 = DEFAULT_COL_A;
        private int c1 = DEFAULT_COL_B;
        private int colB0 = 0xFF3B82F6, colBM = 0xFF62B6F6, colBT = 0xFF9CE0FF;
        private boolean sTrioInit;
        private float coverLum = 0.45f, glowBoost, darken, targetGlow, targetDark;
        private float lastDt = 0.016f, nowSec, spinDeg;
        private final Matrix shaderMat = new Matrix();
        private final java.util.Random pRnd = new java.util.Random();
        private final float[] vinSin = new float[32], vinCos = new float[32];
        private Shader ringSw; private int rswB, rswM, rswT; private float rswX, rswY, rswRot;
        private Shader vinDiscG; private int vdgA, vdgB; private float vdgX, vdgY, vdgR;
        private Shader vinSheen; private float vshX, vshY;
        private Shader ribG1, ribG2; private int ribB, ribM, ribT; private float ribY0, ribY1;
        private Shader ribLineG; private int ribLB, ribLM, ribLT; private float ribLX0, ribLX1;
        private Shader waveLineG; private int wlgB, wlgT, wlgA; private float wlgX0, wlgX1;
        private Shader waveFillG; private int wfgC; private float wfgY0, wfgY1;''')

rep_once(r'''        private static final class Band {
            float left, right, baseY, maxH, dir;
            LinearGradient grad;
            float gL = -1f, gR = -1f, gT = -1f, gB = -1f;
            int gC0, gC1;
        }''', r'''        private static final class Band {
            float left, right, baseY, maxH, dir;
            LinearGradient grad;
            float gL = -1f, gR = -1f, gT = -1f, gB = -1f;
            int gC0, gC1, gCM;
            final float[] peak = new float[32];
            final float[] hold = new float[48];
            final float[] px = new float[64];
            final float[] py = new float[64];
            final float[] pvx = new float[64];
            final float[] pvy = new float[64];
            final float[] plife = new float[64];
            final float[] pmax = new float[64];
            final float[] pseed = new float[64];
            boolean pinited;
        }''')

rep_once('''            setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        }''', r'''            setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            for (int i = 0; i < 32; i++) {
                double a = -Math.PI / 2.0 + 2.0 * Math.PI * i / 32.0;
                this.vinCos[i] = (float) Math.cos(a);
                this.vinSin[i] = (float) Math.sin(a);
            }
        }''')

replace_method("private void tickColors(float dt)", r'''        private void tickColors(float dt) {
            try {
                AuraViz.ensureAudioRefl();
                if (mAudioTickCover != null) mAudioTickCover.invoke(null, new Object[0]);
                if (fAudioColA != null) sTargetColA = fAudioColA.getInt(null);
                if (fAudioColB != null) sTargetColB = fAudioColB.getInt(null);
            } catch (Throwable ignored) {
            }
            boolean coverOk = !(sTargetColA == DEFAULT_COL_A || sTargetColB == DEFAULT_COL_B);
            if (coverOk) {
                int[] trio = AuraViz.makeCoverTrio(sTargetColA, sTargetColB);
                sTargetBase = trio[0];
                sTargetMid = trio[1];
                sTargetTip = trio[2];
                coverLum = lumOf(sTargetColA);
            }
            int tgB = sTargetBase, tgM = sTargetMid, tgT = sTargetTip;
            if (sRenderMode == 1) {
                tgB = 0xFF0E8F5B; tgM = 0xFF31C27C; tgT = 0xFF7CF7D0;
            } else if (sRenderMode == 2) {
                tgB = 0xFFDCEBFF; tgM = 0xFFF4F9FF; tgT = 0xFFFFFFFF;
            }
            float k = 1f - (float) Math.exp(-dt / 0.18f);
            if (!sTrioInit) {
                colB0 = tgB; colBM = tgM; colBT = tgT;
                sTrioInit = true;
            } else {
                colB0 = lerpHsl(colB0, tgB, k);
                colBM = lerpHsl(colBM, tgM, k);
                colBT = lerpHsl(colBT, tgT, k);
            }
            if (coverLum < 0.42f) {
                targetGlow = clampF((0.42f - coverLum) / 0.24f, 0f, 1f);
                targetDark = 0f;
            } else if (coverLum > 0.72f) {
                targetDark = clampF((coverLum - 0.72f) / 0.23f, 0f, 1f);
                targetGlow = 0f;
            } else {
                targetGlow = 0f;
                targetDark = 0f;
            }
            float ka = Math.min(1f, dt * 4f);
            glowBoost += (targetGlow - glowBoost) * ka;
            darken += (targetDark - darken) * ka;
            colA = colB0;
            colB = colBT;
            c0 = withAlpha(colMid(), 140);
            c1 = withAlpha(colTip(), 150);
        }

        private int colBase() { return adaptC(colB0, 0); }
        private int colMid() { return adaptC(colBM, 1); }
        private int colTip() { return adaptC(colBT, 2); }

        private int adaptC(int c, int role) {
            if (glowBoost < 0.01f && darken < 0.01f) return c | 0xFF000000;
            float[] hsl = rgbToHsl(c);
            float l = hsl[2];
            if (glowBoost > 0f) {
                if (role == 0) l = lerpF(l, 0.52f, glowBoost * 0.55f);
                else if (role == 1) l = lerpF(l, 0.66f, glowBoost * 0.40f);
                else l = lerpF(l, 0.86f, glowBoost);
            }
            if (darken > 0f) {
                if (role == 2) l = lerpF(l, 0.72f, darken * 0.5f);
                else l = l * (1f - 0.22f * darken);
            }
            hsl[2] = clampF(l, 0.10f, 0.94f);
            return hslToRgb(hsl[0], hsl[1], hsl[2]);
        }

        private int alphaSolid() {
            return clamp(Math.round(225f + glowBoost * 22f - darken * 38f), 170, 250);
        }

        private int alphaBar() {
            int a = sRenderMode == 2 ? 120 : 152;
            a += Math.round(glowBoost * 46f - darken * 28f);
            return clamp(a, 110, 205);
        }''')

rep_once('''                tickColors(dt);
                stepAudio(dt, now / 1000.0f);''', r'''                tickColors(dt);
                this.lastDt = Math.min(dt, 0.05f);
                this.nowSec = now / 1000.0f;
                if (isAudioFresh()) this.spinDeg = (this.spinDeg + this.lastDt * 80.0f) % 360.0f;
                stepAudio(dt, this.nowSec);''')

# drawBand switch
rep_once(r'''            switch (style) {
                case 1:
                    drawFlowCurve(c, b, rMode, amp);
                    break;
                case 2:
                    drawBouncingDots(c, b, rMode, amp);
                    break;
                case 3:
                    drawLedMatrix(c, b, rMode, amp);
                    break;
                default:
                    drawClassicQQ(c, b, rMode, amp);
                    break;
            }''', r'''            switch (style) {
                case 1:
                    drawLedMatrix(c, b, rMode, amp);
                    break;
                case 2:
                    drawRingArc(c, b, rMode, amp);
                    break;
                case 3:
                    drawVinylBar(c, b, rMode, amp);
                    break;
                case 4:
                    drawParticlesFluid(c, b, rMode, amp);
                    break;
                case 5:
                    drawCurveWave(c, b, rMode, amp);
                    break;
                default:
                    drawClassicQQ(c, b, rMode, amp);
                    break;
            }''')

replace_method("private void ensureBandGrad(Band b, float y0, float y1, int topC, int botC)", r'''        private void ensureBarGrad(Band b, float y0, float y1, int topC, int midC, int botC) {
            float gy0 = Math.min(y0, y1), gy1 = Math.max(y0, y1);
            if (gy1 - gy0 < 1f) gy1 = gy0 + 1f;
            if (b.grad != null && b.gL == b.left && b.gR == b.right
                    && Math.abs(b.gT - y0) < 0.5f && Math.abs(b.gB - y1) < 0.5f
                    && b.gC0 == topC && b.gCM == midC && b.gC1 == botC) return;
            b.grad = new LinearGradient(0f, gy0, 0f, gy1, new int[]{topC, midC, botC},
                    new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP);
            b.gL = b.left; b.gR = b.right; b.gT = y0; b.gB = y1;
            b.gC0 = topC; b.gCM = midC; b.gC1 = botC;
        }''')

replace_method("private void drawClassicQQ(Canvas c, Band b, int rMode, float amp)", r'''        private void drawClassicQQ(Canvas c, Band b, int rMode, float amp) {
            final int count = 28;
            float innerW = b.right - b.left;
            float pitch = innerW / count;
            float bw = clampF(pitch * 0.56f, dp(3.0f), dp(6.5f));
            float radius = Math.min(bw * 0.5f, dp(3.5f));
            float maxH = b.maxH;
            float minH = Math.min(dp(2f), maxH * 0.06f);
            int aSol = alphaSolid();
            int cb = colBase(), cm = colMid(), ct = colTip();
            int baseSoft = withAlpha(cb, Math.round(aSol * 0.52f));
            int topC = b.dir < 0 ? withAlpha(ct, aSol) : baseSoft;
            int midC = withAlpha(cm, aSol);
            int botC = b.dir < 0 ? baseSoft : withAlpha(ct, aSol);
            float gy0 = b.dir < 0 ? b.baseY - maxH : b.baseY;
            float gy1 = b.dir < 0 ? b.baseY : b.baseY + maxH;
            ensureBarGrad(b, gy0, gy1, topC, midC, botC);
            pBar.setStyle(Paint.Style.FILL);
            pBar.setShader(b.grad);

            for (int i = 0; i < count; i++) {
                float t = i / (float) (count - 1);
                float v = sample(dispBands, t * (NB - 1.001f)) * (1.12f - 0.20f * t) * amp * 0.78f;
                v = clampF(v, 0f, 1f);
                hsBuf[i] = minH + v * (maxH - minH);
            }
            for (int i = 0; i < count; i++) {
                hsBuf[i] = hsBuf[Math.max(0, i - 1)] * 0.1f + hsBuf[i] * 0.8f + hsBuf[Math.min(count - 1, i + 1)] * 0.1f;
            }

            float span = innerW - bw;
            pGlow.setStyle(Paint.Style.FILL);
            pGlow.setShader(null);
            float decay = this.lastDt * maxH * 0.9f;
            for (int i = 0; i < count; i++) {
                float cx = b.left + bw * 0.5f + span * i / (float) (count - 1);
                float h = Math.min(hsBuf[i], maxH);
                float top = b.dir < 0 ? b.baseY - h : b.baseY;
                float bot = b.dir < 0 ? b.baseY : b.baseY + h;
                c.drawRoundRect(cx - bw * 0.5f, top, cx + bw * 0.5f, bot, radius, radius, pBar);
            }
            pBar.setShader(null);

            // Top highlight strip + slow-falling peak glow dot (alpha 35%)
            for (int i = 0; i < count; i++) {
                float cx = b.left + bw * 0.5f + span * i / (float) (count - 1);
                float h = Math.min(hsBuf[i], maxH);
                if (h > dp(5f)) {
                    float hl0 = b.dir < 0 ? b.baseY - h + dp(0.8f) : b.baseY + h - dp(2.2f);
                    float hl1 = b.dir < 0 ? b.baseY - h + dp(2.2f) : b.baseY + h - dp(0.8f);
                    float hl = cx - bw * 0.5f + dp(1f), hr = cx + bw * 0.5f - dp(1f);
                    if (hr > hl + 1f) {
                        pGlow.setColor(0x2EFFFFFF);
                        c.drawRoundRect(hl, hl0, hr, hl1, dp(0.7f), dp(0.7f), pGlow);
                    }
                }
                float pk = Math.max(h, b.peak[i] - decay);
                if (pk > maxH) pk = maxH;
                b.peak[i] = pk;
                float py = b.baseY + b.dir * Math.min(Math.max(0f, maxH - dp(1.2f)), pk);
                pGlow.setColor(withAlpha(ct, 89));
                c.drawCircle(cx, py, dp(1f), pGlow);
            }
            if (glowBoost > 0.08f) {
                pGlow.setColor(withAlpha(ct, Math.round(glowBoost * 32f)));
                for (int i = 0; i < count; i += 2) {
                    float cx = b.left + bw * 0.5f + span * i / (float) (count - 1);
                    float py = b.baseY + b.dir * Math.max(0f, hsBuf[i] - dp(2f));
                    c.drawCircle(cx, py, bw * 0.9f, pGlow);
                }
            }
        }''')

replace_method("private void drawFlowCurve(Canvas c, Band b, int rMode, float amp)", r'''        /** 粒子流体底层丝带：三层三色渐变 + 边缘柔光 + 扫动高光盘（复用缓存 Shader，不逐帧 new）。 */
        private void drawFluidRibbon(Canvas c, Band b, int rMode, float amp) {
            final int n = 33;
            float maxH = b.maxH;
            float span = b.right - b.left;
            float ampGain = clampF(amp, 0.5f, 2.5f);
            for (int i = 0; i < n; i++) {
                float t = i / (float) (n - 1);
                float taper = smooth01(t / 0.12f) * smooth01((1f - t) / 0.12f);
                float env = sample(smoothB, t * (NB - 1.001f)) * 0.65f + sample(envA, t * (NB - 1.001f)) * 0.35f;
                float w1 = (float) Math.sin(t * 4.4 - phase * 1.5);
                float w2 = (float) Math.sin(t * 8.6 + phase * 2.2);
                float h1 = maxH * clampF(0.20f + env * 0.52f * ampGain + (0.30f * w1 + 0.10f * w2), 0.06f, 0.92f) * taper;
                float wb1 = (float) Math.sin(t * 4.0 - phase * 1.5f + 1.1f);
                float wb2 = (float) Math.sin(t * 7.4 - phase * 1.9f - 0.6f);
                float h2 = maxH * clampF(0.26f + env * 0.42f * ampGain + (0.24f * wb1 + 0.08f * wb2), 0.08f, 0.90f) * 0.88f * taper;
                ptsX[i] = b.left + t * span;
                ptsU[i] = b.baseY + b.dir * h1;
                ptsU2[i] = b.baseY + b.dir * h2;
            }
            float y0 = b.dir < 0 ? b.baseY - maxH : b.baseY;
            float y1 = b.dir < 0 ? b.baseY : b.baseY + maxH;
            float gyCrest = b.dir < 0 ? y0 : y1;
            float gyBase = b.baseY;
            int cb = colBase(), cm = colMid(), ct = colTip();
            if (ribG1 == null || ribB != cb || ribM != cm || ribT != ct || ribY0 != gyCrest || ribY1 != gyBase) {
                ribG1 = new LinearGradient(0f, gyCrest, 0f, gyBase,
                        new int[]{withAlpha(cm, 95), withAlpha(cm, 40), withAlpha(cb, 6)},
                        new float[]{0f, 0.45f, 1f}, Shader.TileMode.CLAMP);
                ribG2 = new LinearGradient(0f, gyCrest, 0f, gyBase,
                        new int[]{withAlpha(ct, rMode == 2 ? 215 : Math.round(185f + glowBoost * 18f)),
                                withAlpha(cm, 110), withAlpha(cb, 16)},
                        new float[]{0f, 0.48f, 1f}, Shader.TileMode.CLAMP);
                ribB = cb; ribM = cm; ribT = ct; ribY0 = gyCrest; ribY1 = gyBase;
            }
            buildOpenCurve(pathEcho, ptsX, ptsU2, n);
            pathFill.reset();
            pathFill.set(pathEcho);
            pathFill.lineTo(ptsX[n - 1], b.baseY);
            pathFill.lineTo(ptsX[0], b.baseY);
            pathFill.close();
            pFill.setStyle(Paint.Style.FILL);
            pFill.setShader(ribG1);
            c.drawPath(pathFill, pFill);

            buildOpenCurve(pathMain, ptsX, ptsU, n);
            pathFill.reset();
            pathFill.set(pathMain);
            pathFill.lineTo(ptsX[n - 1], b.baseY);
            pathFill.lineTo(ptsX[0], b.baseY);
            pathFill.close();
            pFill.setShader(ribG2);
            c.drawPath(pathFill, pFill);
            pFill.setShader(null);

            pGlow.setStyle(Paint.Style.STROKE);
            pGlow.setShader(null);
            pGlow.setStrokeWidth(dp(4.5f));
            pGlow.setStrokeCap(Paint.Cap.ROUND);
            pGlow.setColor(withAlpha(ct, rMode == 2 ? 45 : 52));
            c.drawPath(pathMain, pGlow);
            pGlow.setStyle(Paint.Style.FILL);

            if (ribLineG == null || ribLB != cm || ribLM != ct || ribLX0 != b.left || ribLX1 != b.right) {
                ribLineG = new LinearGradient(b.left, 0f, b.right, 0f,
                        new int[]{withAlpha(cm, 160), withAlpha(ct, 245), withAlpha(cm, 160)},
                        new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP);
                ribLB = cm; ribLM = ct; ribLX0 = b.left; ribLX1 = b.right;
            }
            pLine.setShader(ribLineG);
            pLine.setStyle(Paint.Style.STROKE);
            pLine.setStrokeWidth(dp(1.6f));
            c.drawPath(pathMain, pLine);
            pLine.setShader(null);

            float sweep = (float) ((phase * 0.22) % 1.0);
            int bi = Math.min(n - 1, Math.max(0, Math.round(sweep * (n - 1))));
            pGlow.setColor(0x46FFFFFF);
            c.drawCircle(ptsX[bi], ptsU[bi], dp(2.6f), pGlow);
            pGlow.setColor(0xB4FFFFFF);
            c.drawCircle(ptsX[bi], ptsU[bi], dp(1.2f), pGlow);
        }

        private void drawParticlesFluid(Canvas c, Band b, int rMode, float amp) {
            drawFluidRibbon(c, b, rMode, amp * 0.82f);
            float innerW = b.right - b.left;
            if (innerW <= 4f) return;
            float dt = this.lastDt;
            int cm = colMid(), ct = colTip();
            pGlow.setStyle(Paint.Style.FILL);
            pGlow.setShader(null);
            if (!b.pinited) {
                for (int i = 0; i < 64; i++) {
                    float u = this.pRnd.nextFloat();
                    b.pseed[i] = this.pRnd.nextFloat();
                    b.px[i] = b.left + dp(3f) + this.pRnd.nextFloat() * Math.max(dp(2f), innerW - dp(6f));
                    b.py[i] = b.baseY + b.dir * (dp(2f) + u * Math.max(dp(4f), b.maxH - dp(8f)));
                    b.pvx[i] = (this.pRnd.nextFloat() - 0.5f) * dp(16f);
                    b.pvy[i] = b.dir * (dp(12f) + this.pRnd.nextFloat() * dp(24f));
                    b.pmax[i] = 1.2f + this.pRnd.nextFloat() * 1.4f;
                    b.plife[i] = u * b.pmax[i];
                }
                b.pinited = true;
            }
            for (int i = 0; i < 64; i++) {
                b.plife[i] += dt * (0.4f + 0.6f * activity);
                float u = b.plife[i] / b.pmax[i];
                float distBase = (b.py[i] - b.baseY) * b.dir;
                if (u >= 1f || distBase > b.maxH || distBase < -dp(2f)) {
                    b.pseed[i] = this.pRnd.nextFloat();
                    b.px[i] = b.left + dp(3f) + this.pRnd.nextFloat() * Math.max(dp(2f), innerW - dp(6f));
                    b.py[i] = b.baseY + b.dir * dp(2f);
                    b.pvx[i] = (this.pRnd.nextFloat() - 0.5f) * dp(16f);
                    b.pvy[i] = b.dir * (dp(12f) + this.pRnd.nextFloat() * dp(24f));
                    b.pmax[i] = 1.2f + this.pRnd.nextFloat() * 1.4f;
                    b.plife[i] = 0f;
                    u = 0f;
                    distBase = dp(2f);
                }
                float tPos = clampF((b.px[i] - b.left) / innerW, 0f, 1f);
                float localLevel = sample(dispBands, tPos * (NB - 1.001f));
                float speedMul = activity > 0.05f ? (0.45f + 0.55f * localLevel * (1f + 2f * activity)) : 0.45f;
                b.py[i] += b.pvy[i] * dt * speedMul;
                b.px[i] += b.pvx[i] * dt + (float) Math.sin(this.nowSec * 1.4f + b.pseed[i] * 6.28f) * dp(3f) * dt;
                if (b.px[i] < b.left + dp(2f)) b.px[i] = b.right - dp(2f);
                if (b.px[i] > b.right - dp(2f)) b.px[i] = b.left + dp(2f);
                float edgeF = clampF(Math.min(distBase / dp(5f), (b.maxH - distBase) / dp(8f)), 0f, 1f);
                float a = (float) Math.sin(Math.PI * clampF(u, 0f, 1f)) * (110f + glowBoost * 55f)
                        * (0.25f + 0.75f * activity) * edgeF;
                int al = clamp((int) a, 0, 190);
                if (al <= 2) continue;
                float r = dp(1.2f + 1.4f * b.pseed[i]);
                int col = lerpColor(cm, ct, b.pseed[i]);
                pGlow.setColor(withAlpha(col, al / 4));
                c.drawCircle(b.px[i], b.py[i], r * 2.0f, pGlow);
                pGlow.setColor(withAlpha(col, al));
                c.drawCircle(b.px[i], b.py[i], r, pGlow);
                if (i % 5 == 0) {
                    pGlow.setColor(withAlpha(0xFFFFFFFF, al * 2 / 3));
                    c.drawCircle(b.px[i], b.py[i], dp(1.2f), pGlow);
                }
            }
        }''')

replace_method("private void drawBouncingDots(Canvas c, Band b, int rMode, float amp)", r'''        private Shader getRingSweep(float cx, float cy, float startA) {
            int cb = colBase(), cm = colMid(), ct = colTip();
            if (ringSw == null || rswB != cb || rswM != cm || rswT != ct || rswX != cx || rswY != cy || rswRot != startA) {
                ringSw = new SweepGradient(cx, cy, new int[]{cb, cm, ct, cm, cb},
                        new float[]{0f, 0.125f, 0.25f, 0.375f, 0.5f});
                rswB = cb; rswM = cm; rswT = ct; rswX = cx; rswY = cy; rswRot = startA;
            }
            shaderMat.reset();
            shaderMat.setRotate(startA, cx, cy);
            ringSw.setLocalMatrix(shaderMat);
            return ringSw;
        }

        private void drawRingArc(Canvas c, Band b, int rMode, float amp) {
            float cx = (b.left + b.right) * 0.5f;
            float baseY = b.baseY;
            float R = b.maxH * 0.92f;
            float Rin = R * 0.58f;
            float startA = b.dir < 0 ? 180f : 0f;
            float segSpan = 180f / 26f;
            float breath = (float) Math.sin(this.nowSec * 1.8f) * 0.5f;
            pLine.setStyle(Paint.Style.STROKE);
            pLine.setStrokeCap(Paint.Cap.ROUND);
            pLine.setShader(getRingSweep(cx, baseY, startA));
            pLine.setAlpha(alphaBar());
            for (int i = 0; i < 26; i++) {
                float t = i / 25f;
                float v = clampF(sample(dispBands, t * (NB - 1.001f)) * amp * 0.82f, 0.04f, 1f);
                float len = v * R * 0.42f;
                float rArc = Rin + len * 0.5f;
                float arcLen = (float) (Math.PI / 26.0) * rArc * 0.66f;
                float sw = Math.min(arcLen, Math.max(dp(2.4f), len + dp(1.5f)));
                if (rArc + sw * 0.5f > R * 0.98f) rArc = R * 0.98f - sw * 0.5f;
                float a0 = startA + i * segSpan + 1.0f + breath;
                float a1 = a0 + segSpan - 2.2f;
                if (a1 > a0) c.drawArc(cx - rArc, baseY - rArc, cx + rArc, baseY + rArc, a0, a1 - a0, false, pLine);
            }
            pLine.setShader(null);
            pLine.setAlpha(255);
            float lvl = sample(envA, 24f);
            if (b.maxH >= dp(30f)) {
                float rr = R * 0.46f + lvl * dp(2f);
                pLine.setStyle(Paint.Style.STROKE);
                pLine.setStrokeWidth(dp(1.2f));
                pLine.setColor(withAlpha(colMid(), 128));
                float innerStart = b.dir < 0 ? 172f : -8f;
                c.drawArc(cx - rr, baseY - rr, cx + rr, baseY + rr, innerStart + breath, 196f, false, pLine);
            }
            if (lvl > 0.45f) {
                pGlow.setStyle(Paint.Style.FILL);
                pGlow.setShader(null);
                pGlow.setColor(withAlpha(colTip(), 102));
                c.drawCircle(cx, baseY + b.dir * dp(2f), dp(1.6f), pGlow);
            }
        }

        private void drawVinylBar(Canvas c, Band b, int rMode, float amp) {
            float cx = (b.left + b.right) * 0.5f;
            float D = Math.min(b.maxH * 0.92f, dp(46f));
            float rad = D * 0.5f;
            float cy = b.baseY + b.dir * rad;
            int cb = colBase(), cm = colMid(), ct = colTip();

            if (vinDiscG == null || vdgA != cm || vdgB != cb || vdgX != cx || vdgY != cy || vdgR != rad) {
                vinDiscG = new RadialGradient(cx, cy, rad, new int[]{cm, cb}, new float[]{0f, 1f}, Shader.TileMode.CLAMP);
                vdgA = cm; vdgB = cb; vdgX = cx; vdgY = cy; vdgR = rad;
            }
            pBar.setStyle(Paint.Style.FILL);
            pBar.setShader(vinDiscG);
            c.drawCircle(cx, cy, rad, pBar);
            pBar.setShader(null);

            pLine.setStyle(Paint.Style.STROKE);
            pLine.setShader(null);
            pLine.setStrokeWidth(dp(1f));
            pLine.setStrokeCap(Paint.Cap.BUTT);
            pLine.setAlpha(255);
            pLine.setColor(withAlpha(cm, 76));
            for (int k = 0; k < 3; k++) {
                c.drawCircle(cx, cy, rad * (0.34f + k * 0.06f), pLine);
            }

            if (vinSheen == null || vshX != cx || vshY != cy) {
                vinSheen = new SweepGradient(cx, cy,
                        new int[]{0x00000000, 0x38FFFFFF, 0x00000000, 0x38FFFFFF, 0x00000000},
                        new float[]{0f, 0.12f, 0.25f, 0.62f, 1f});
                vshX = cx; vshY = cy;
            }
            shaderMat.reset();
            shaderMat.setRotate(this.spinDeg, cx, cy);
            vinSheen.setLocalMatrix(shaderMat);
            pGlow.setStyle(Paint.Style.FILL);
            pGlow.setShader(vinSheen);
            c.drawCircle(cx, cy, rad * 0.98f, pGlow);
            pGlow.setShader(null);

            pBar.setColor(ct);
            c.drawCircle(cx, cy, D * 0.16f, pBar);
            pBar.setColor(cb);
            c.drawCircle(cx, cy, Math.max(dp(1.2f), D * 0.035f), pBar);

            if (glowBoost > 0.06f) {
                int ga = Math.round(glowBoost * 42f);
                pGlow.setShader(null);
                pGlow.setColor(withAlpha(ct, ga / 3));
                c.drawCircle(cx, cy, rad + dp(5.5f), pGlow);
                pGlow.setColor(withAlpha(ct, (int) (ga * 0.65f)));
                c.drawCircle(cx, cy, rad + dp(3f), pGlow);
            }

            float r0 = rad + dp(2f);
            float maxLen = Math.max(dp(3f), Math.min(b.maxH * 0.38f, b.maxH - rad - dp(4f)));
            pLine.setStrokeCap(Paint.Cap.ROUND);
            pLine.setStrokeWidth(dp(1.8f));
            pLine.setAlpha(Math.round(alphaSolid() * 0.9f));
            for (int i = 0; i < 32; i++) {
                float v = clampF(sample(dispBands, (i / 31f) * (NB - 1.001f)) * amp * 0.72f, 0f, 1f);
                float len = dp(1.5f) + v * maxLen;
                float sx = cx + vinCos[i] * r0;
                float sy = cy + vinSin[i] * r0;
                float ex = cx + vinCos[i] * (r0 + len);
                float ey = cy + vinSin[i] * (r0 + len);
                pLine.setColor(withAlpha(i < 11 ? cb : (i < 22 ? cm : ct), 235));
                c.drawLine(sx, sy, ex, ey, pLine);
            }
            pLine.setAlpha(255);

            float innerW = b.right - b.left;
            if (innerW >= D + dp(120f)) {
                float ampWave = Math.min(D * 0.35f, b.maxH * 0.18f);
                pLine.setStrokeWidth(dp(1.2f));
                pLine.setColor(withAlpha(cm, 130));
                for (int side = 0; side < 2; side++) {
                    pathEcho.reset();
                    float xStart = side == 0 ? b.left + dp(4f) : cx + rad + dp(8f);
                    float xEnd = side == 0 ? cx - rad - dp(8f) : b.right - dp(4f);
                    for (int i = 0; i <= 20; i++) {
                        float t = i / 20f;
                        float x = xStart + (xEnd - xStart) * t;
                        float bt = side == 0 ? (1f - t) * 0.5f : t * 0.5f;
                        float sv = sample(dispBands, bt * (NB - 1.001f)) * amp * 0.3f;
                        float y = cy + b.dir * (float) Math.sin(t * Math.PI * 5.0 + this.nowSec * 5.0f) * sv * ampWave * (0.4f + 0.6f * activity);
                        if (i == 0) pathEcho.moveTo(x, y); else pathEcho.lineTo(x, y);
                    }
                    c.drawPath(pathEcho, pLine);
                }
            }
        }

        private void drawCurveWave(Canvas c, Band b, int rMode, float amp) {
            final int n = 33;
            float innerW = b.right - b.left;
            if (innerW <= 4f) return;
            int cb = colBase(), cm = colMid(), ct = colTip();
            float baseY = b.baseY, dir = b.dir, maxH = b.maxH;
            for (int i = 0; i < n; i++) {
                float t = i / (float) (n - 1);
                float taper = smooth01(t / 0.06f) * smooth01((1f - t) / 0.06f);
                float v = clampF(sample(dispBands, t * (NB - 1.001f)) * amp * 0.72f, 0f, 1f);
                float vA = clampF(sample(dispBands, t * (NB - 1.001f) + 1.5f) * amp * 0.72f * 0.62f, 0f, 1f);
                float vB = clampF((1f - sample(dispBands, (1f - t) * (NB - 1.001f))) * 0.38f, 0f, 1f);
                ptsX[i] = b.left + t * innerW;
                ptsU[i] = baseY + dir * (v * maxH * 0.86f * taper);
                auxX[i] = ptsX[i] + (float) Math.sin(this.nowSec * 1.6f) * dp(4f) * (float) Math.sin(Math.PI * t);
                auxYA[i] = baseY + dir * (vA * maxH * 0.86f * taper);
                auxYB[i] = baseY + dir * (vB * maxH * 0.86f * taper);
            }
            buildOpenCurve(pathMain, ptsX, ptsU, n);
            pathFill.reset();
            pathFill.set(pathMain);
            pathFill.lineTo(ptsX[n - 1], baseY);
            pathFill.lineTo(ptsX[0], baseY);
            pathFill.close();

            float gy0 = baseY - dir * maxH;
            if (waveFillG == null || wfgC != cm || wfgY0 != gy0 || wfgY1 != baseY) {
                waveFillG = new LinearGradient(0f, gy0, 0f, baseY,
                        new int[]{withAlpha(cm, 0x32), withAlpha(cm, 0x1E)},
                        new float[]{0f, 1f}, Shader.TileMode.CLAMP);
                wfgC = cm; wfgY0 = gy0; wfgY1 = baseY;
            }
            pFill.setStyle(Paint.Style.FILL);
            pFill.setShader(waveFillG);
            c.drawPath(pathFill, pFill);
            pFill.setShader(null);

            pLine.setStyle(Paint.Style.STROKE);
            pLine.setStrokeCap(Paint.Cap.ROUND);
            pLine.setStrokeJoin(Paint.Join.ROUND);
            pLine.setShader(null);
            pLine.setAlpha(255);

            buildOpenCurve(pathEcho, auxX, auxYB, n);
            pLine.setStrokeWidth(dp(1f));
            pLine.setColor(withAlpha(cb, 97));
            c.drawPath(pathEcho, pLine);

            buildOpenCurve(pathEcho, auxX, auxYA, n);
            pLine.setStrokeWidth(dp(1.4f));
            pLine.setColor(withAlpha(cm, 153));
            c.drawPath(pathEcho, pLine);

            if (glowBoost > 0.05f) {
                pGlow.setStyle(Paint.Style.STROKE);
                pGlow.setStrokeCap(Paint.Cap.ROUND);
                pGlow.setStrokeJoin(Paint.Join.ROUND);
                pGlow.setShader(null);
                pGlow.setStrokeWidth(dp(6.5f));
                pGlow.setColor(withAlpha(ct, Math.round(glowBoost * 44f)));
                c.drawPath(pathMain, pGlow);
            }

            if (waveLineG == null || wlgB != cb || wlgT != ct || wlgX0 != b.left || wlgX1 != b.right) {
                waveLineG = new LinearGradient(b.left, 0f, b.right, 0f,
                        new int[]{cb, ct, cb}, new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP);
                wlgB = cb; wlgT = ct; wlgX0 = b.left; wlgX1 = b.right;
            }
            pLine.setStrokeWidth(dp(2.4f));
            pLine.setShader(waveLineG);
            pLine.setAlpha(alphaSolid());
            c.drawPath(pathMain, pLine);
            pLine.setShader(null);
            pLine.setAlpha(255);
        }''')

replace_method("private void drawLedMatrix(Canvas c, Band b, int rMode, float amp)", r'''        /** LED方格频谱：20~44 列 x 14 格，亮暗底格 + 慢衰减峰值拖尾，逐行三色取色。 */
        private void drawLedMatrix(Canvas c, Band b, int rMode, float amp) {
            float innerW = b.right - b.left;
            int count = clamp(Math.round(innerW / dp(12f)), 20, 44);
            final int segs = 14;
            float segH = dp(4f), gap = dp(1.5f);
            float totH = segs * segH + (segs - 1) * gap;
            if (totH > b.maxH) {
                float sc = (b.maxH - dp(0.5f)) / totH;
                if (sc < 0.25f) sc = 0.25f;
                segH *= sc; gap *= sc;
            }
            float step = innerW / count;
            float bw = Math.min(step * 0.70f, segH * 1.15f);
            if (bw < dp(1.8f)) bw = dp(1.8f);
            float r = Math.min(dp(1f), bw * 0.3f);
            int litA = clamp(Math.round(212 + glowBoost * 23 - darken * 22), 180, 238);
            int cB = colBase(), cM = colMid(), cT = colTip();
            int bgA = sRenderMode == 2 ? 30 : 28;
            pBar.setStyle(Paint.Style.FILL);
            pBar.setShader(null);
            pBar.setAlpha(255);

            for (int i = 0; i < count; i++) {
                float t = i / (float) Math.max(1, count - 1);
                float v = clampF(sample(dispBands, t * (NB - 1.001f)) * amp * 0.82f, 0f, 1f);
                float litF = v * segs;
                int lit = (int) litF;
                float rem = litF - lit;
                float hold = Math.max(litF, b.hold[i] - lastDt * 15f);
                if (hold > segs) hold = segs;
                b.hold[i] = hold;

                float left = b.left + i * step + (step - bw) * 0.5f;
                for (int s = 0; s < segs; s++) {
                    float dist = s * (segH + gap);
                    float top = b.dir < 0 ? (b.baseY - dist - segH) : (b.baseY + dist);
                    float bot = top + segH;
                    float rt = left + bw;
                    if (s < lit || (s == lit && rem > 0.2f)) {
                        float strength = s < lit ? (1f - 0.15f * (s / (float) segs)) : (rem - 0.2f) / 0.8f;
                        int col = s < segs / 2 ? lerpColor(cB, cM, s / (float) (segs / 2 - 1))
                                : lerpColor(cM, cT, (s - segs / 2) / (float) (segs - segs / 2 - 1));
                        if (s == lit - 1) col = lerpColor(col, 0xFFFFFFFF, 0.22f);
                        pBar.setColor(withAlpha(col, Math.round(litA * strength)));
                        c.drawRoundRect(left, top, rt, bot, r, r, pBar);
                    } else if (s < hold) {
                        int col = s < segs / 2 ? lerpColor(cB, cM, s / (float) (segs / 2 - 1))
                                : lerpColor(cM, cT, (s - segs / 2) / (float) (segs - segs / 2 - 1));
                        float hf = (hold - s) / Math.max(1f, hold - litF + 0.001f);
                        pBar.setColor(withAlpha(col, Math.round(litA * 0.55f * clampF(hf, 0.25f, 1f))));
                        c.drawRoundRect(left, top, rt, bot, r, r, pBar);
                    } else {
                        pBar.setColor(withAlpha(cM, bgA));
                        c.drawRoundRect(left, top, rt, bot, r, r, pBar);
                    }
                }
            }
        }''')

open(DST, "w", encoding="utf-8", newline="\n").write(t)
print("[OK] AuraViz.java written, lines=", t.count("\n") + 1)
for bad in ["drawBouncingDots", "drawFlowCurve(", "ensureBandGrad("]:
    assert bad not in t, "stale ref: " + bad
print("[OK] no stale method refs")
# -*- coding: utf-8 -*-
import os, re, shutil, subprocess
from pathlib import Path

SRC_OLD = Path(r"D:\melody_final_work\b4_work\b4r6_src\aurabuyfix\AuraViz.java")
OUT_DIR = Path(r"D:\melody_final_work\b6_work\b6_src\aurabuyfix")
OUT_DIR.mkdir(parents=True, exist_ok=True)
SRC_NEW = OUT_DIR / "AuraViz.java"
BUILD = Path(r"D:\melody_final_work\b6_work\b6_viz_build")
BACKUP = Path(r"D:\melody_final_work\b6_work\b6_viz_backup")
DEC = Path(r"D:\melody_final_work\singfix_v3\dec_clean")

if BUILD.exists():
    shutil.rmtree(str(BUILD))
for sub in ["stub_src/aurabuyfix", "stub_out", "out_classes", "dex", "gen_smali"]:
    (BUILD / sub).mkdir(parents=True)
BACKUP.mkdir(parents=True, exist_ok=True)

j = SRC_OLD.read_text(encoding="utf-8")

def remove_or_replace_method(txt, name, new_src):
    # find method signature containing name(
    m = re.search(r'(?:private|public|protected)\s+[^\n;{}]*\b' + re.escape(name) + r'\s*\([^;]*\)\s*\{', txt)
    assert m, "method not found: " + name
    start = m.start()
    # also strip doc comment immediately above if replacing whole block? Keep comment minimal; strip /** ... */ directly preceding
    b = txt.find("{", start)
    depth = 0
    end = -1
    for i in range(b, len(txt)):
        if txt[i] == "{": depth += 1
        elif txt[i] == "}":
            depth -= 1
            if depth == 0:
                end = i + 1
                break
    assert end > start
    return txt[:start] + new_src + txt[end:]

# 1. STYLE_NAMES & default sStyleMode & keys
j = j.replace(
    'private static final String[] STYLE_NAMES = {"圆角柱律动", "LED方格频谱", "环形律动", "唱片式", "粒子流体", "曲线波形"};',
    'private static final String[] STYLE_NAMES = {"圆角柱律动", "LED方格频谱", "环形律动", "粒子流体", "曲线波形"};',
    1
)
j = j.replace('private static volatile int sStyleMode = 5;', 'private static volatile int sStyleMode = 4;', 1)
j = j.replace('private static final String KEY_STYLE_V2 = "style_v2";',
              'private static final String KEY_STYLE_V2 = "style_v2";\n    private static final String KEY_STYLE_V3 = "style_v3";', 1)

# 2. ensureInit migration
old_mig = '''                    if (!sp.getBoolean(KEY_STYLE_V2, false)) {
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
                    }'''
assert old_mig in j
new_mig = '''                    if (!sp.getBoolean(KEY_STYLE_V3, false)) {
                        boolean hadV2 = sp.getBoolean(KEY_STYLE_V2, false);
                        int oldSt = sp.getInt(KEY_STYLE, 4);
                        int nvSt;
                        if (!sp.contains(KEY_STYLE)) {
                            nvSt = 4;
                        } else if (hadV2) {
                            // b5 6-style indices: 0柱 1LED 2环形 3唱片 4粒子流体 5曲线波形
                            if (oldSt == 0) nvSt = 0;
                            else if (oldSt == 1) nvSt = 1;
                            else if (oldSt == 2) nvSt = 2;
                            else if (oldSt == 4) nvSt = 3;
                            else nvSt = 4; // 唱片式(3)或旧5 -> 曲线波形(4)
                        } else {
                            // 更早 4-style indices: 0柱 1丝绸 2光点 3LED
                            if (oldSt == 0) nvSt = 0;
                            else if (oldSt == 3) nvSt = 1;
                            else nvSt = 4;
                        }
                        sp.edit().putInt(KEY_STYLE, nvSt).putBoolean(KEY_STYLE_V2, true).putBoolean(KEY_STYLE_V3, true).apply();
                        sStyleMode = nvSt;
                    } else {
                        sStyleMode = clamp(sp.getInt(KEY_STYLE, 4), 0, STYLE_NAMES.length - 1);
                    }'''
j = j.replace(old_mig, new_mig, 1)

# 3. Extra preallocated fields in VizView & Band arrays 80
old_band_fields = '''            final float[] px = new float[64];
            final float[] py = new float[64];
            final float[] pvx = new float[64];
            final float[] pvy = new float[64];
            final float[] plife = new float[64];
            final float[] pmax = new float[64];
            final float[] pseed = new float[64];'''
assert old_band_fields in j
new_band_fields = old_band_fields.replace("64]", "80]")
j = j.replace(old_band_fields, new_band_fields, 1)

anchor_vv = "        private float phase = 0f;"
assert anchor_vv in j
extra_vv = anchor_vv + "\n" + "\n".join([
    "        private float chainSpin = 0f;",
    "        private float aurPh1 = 0f, aurPh2 = 0f, aurPh3 = 0f;",
    "        private final float[] aurX = new float[33];",
    "        private final float[] aurY1 = new float[33];",
    "        private final float[] aurY2 = new float[33];",
    "        private final float[] aurY3 = new float[33];",
    "        private final Path aurP1 = new Path(), aurP2 = new Path(), aurP3 = new Path();",
    "        private final Path aurF1 = new Path(), aurF2 = new Path(), aurF3 = new Path();",
    "        private LinearGradient aurG1, aurG2, aurG3;",
    "        private int aurG1C = -1, aurG2C = -1, aurG3C = -1;",
    "        private float aurG1Y0 = -999f, aurG1Y1 = -999f, aurG2Y0 = -999f, aurG2Y1 = -999f, aurG3Y0 = -999f, aurG3Y1 = -999f;",
])
j = j.replace(anchor_vv, extra_vv, 1)

# Advance chainSpin in onDraw when audio fresh (alongside spinDeg)
old_spin = "if (isAudioFresh()) this.spinDeg = (this.spinDeg + this.lastDt * 80.0f) % 360.0f;"
assert old_spin in j
j = j.replace(old_spin, old_spin + "\n                if (isAudioFresh()) this.chainSpin = (this.chainSpin + this.lastDt * 38.0f) % 360.0f;", 1)

# 4. drawBand switch
old_sw = '''            switch (style) {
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
            }'''
assert old_sw in j
new_sw = '''            switch (style) {
                case 1:
                    drawLedMatrix(c, b, rMode, amp);
                    break;
                case 2:
                    drawRingChain(c, b, rMode, amp);
                    break;
                case 3:
                    drawAuroraDust(c, b, rMode, amp);
                    break;
                case 4:
                    drawCurveWave(c, b, rMode, amp);
                    break;
                default:
                    drawClassicQQ(c, b, rMode, amp);
                    break;
            }'''
j = j.replace(old_sw, new_sw, 1)

# 5. LED lit alpha 190..235
j = j.replace('int litA = clamp(Math.round(212 + glowBoost * 23 - darken * 22), 180, 238);',
              'int litA = clamp(Math.round(212 + glowBoost * 23 - darken * 22), 190, 235);', 1)
# Curve fill alpha 12%~22%
j = j.replace('new int[]{withAlpha(cm, 0x32), withAlpha(cm, 0x1E)}',
              'new int[]{withAlpha(cm, 0x38), withAlpha(cm, 0x1F)}', 1)

# Remove old methods
j = remove_or_replace_method(j, "drawFluidRibbon", "")
j = remove_or_replace_method(j, "getRingSweep", "")
j = remove_or_replace_method(j, "drawVinylBar", "")

RING_JAVA = r'''private void drawRingChain(Canvas c, Band b, int rMode, float amp) {
            float innerW = b.right - b.left;
            if (innerW <= 4f || b.maxH <= 2f) return;
            float maxH = b.maxH, baseY = b.baseY, dir = b.dir;
            int N = clamp((int) Math.floor(innerW / (maxH * 0.52f)), 5, 12);
            float rBase = maxH * 0.30f;
            float yMid = baseY + dir * maxH * 0.50f;
            float maxR = maxH * 0.32f;
            int colB = colBase(), colM = colMid(), colT = colTip();
            boolean fresh = isAudioFresh();
            float spinBase = fresh ? this.chainSpin : (this.chainSpin);

            pLine.setShader(null);
            pLine.setStyle(Paint.Style.STROKE);
            pLine.setStrokeCap(Paint.Cap.ROUND);
            pGlow.setShader(null);
            pGlow.setStyle(Paint.Style.FILL);

            for (int i = 0; i < N; i++) {
                float t = i / (float) Math.max(1, N - 1);
                float xi = b.left + innerW * (i + 0.5f) / N;
                float yi = yMid + (i % 2 == 0 ? 1f : -1f) * dir * maxH * 0.14f;
                float vi = clampF(sample(dispBands, t * (NB - 1.001f)) * amp * 0.85f, 0f, 1f);
                float ri = rBase * (0.55f + 0.55f * vi);
                if (ri > maxR) ri = maxR;
                float wave = 0.72f + 0.28f * (float) Math.sin(t * 6.2831855f * 1.5f - nowSec * 2.4f);
                int ringCol = trioLerp(colB, colM, colT, t);
                int brightCol = lerpColor(colT, 0xFFFFFFFF, 0.20f);

                // 1. interlock dark backing stroke (cuts into previous ring at overlap)
                pLine.setStrokeWidth(dp(5f));
                pLine.setColor(0x6B0B0B0D);
                c.drawCircle(xi, yi, ri, pLine);

                // 2. main ring (alpha ~85% * brightness wave)
                int ma = clamp(Math.round(217f * wave), 70, 235);
                pLine.setStrokeWidth(dp(2.4f));
                pLine.setColor(withAlpha(ringCol, ma));
                c.drawCircle(xi, yi, ri, pLine);

                // 3. self-rotating bright arc (120 deg sweep, staggered per ring)
                pLine.setStrokeWidth(dp(2.4f));
                pLine.setColor(withAlpha(brightCol, Math.min(255, Math.round(ma * 1.1f))));
                float spin = (spinBase + i * 53f) % 360f;
                c.drawArc(xi - ri, yi - ri, xi + ri, yi + ri, spin, 120f, false, pLine);

                // 4. inner echo ring r*0.72, 1dp, alpha 22%
                pLine.setStrokeWidth(dp(1f));
                pLine.setColor(withAlpha(ringCol, Math.round(ma * 0.26f)));
                c.drawCircle(xi, yi, ri * 0.72f, pLine);

                // 5. center dot + glow halo
                float dotR = dp(1.4f + 1.6f * vi);
                pGlow.setColor(withAlpha(colT, Math.round(ma * 0.30f)));
                c.drawCircle(xi, yi, dotR + dp(3f), pGlow);
                pGlow.setColor(withAlpha(colT, Math.min(255, Math.round(ma * 1.15f))));
                c.drawCircle(xi, yi, dotR, pGlow);
            }

            if (glowBoost > 0.08f) {
                pGlow.setColor(withAlpha(colT, Math.round(glowBoost * 22f)));
                for (int i = 0; i < N; i++) {
                    float xi = b.left + innerW * (i + 0.5f) / N;
                    float yi = yMid + (i % 2 == 0 ? 1f : -1f) * dir * maxH * 0.14f;
                    c.drawCircle(xi, yi, maxR + dp(4f), pGlow);
                }
            }
        }

        private static int trioLerp(int cb, int cm, int ct, float t) {
            if (t <= 0f) return cb;
            if (t >= 1f) return ct;
            return t < 0.5f ? lerpColor(cb, cm, t * 2f) : lerpColor(cm, ct, (t - 0.5f) * 2f);
        }'''

AURORA_JAVA = r'''private void drawAuroraDust(Canvas c, Band b, int rMode, float amp) {
            float innerW = b.right - b.left;
            if (innerW <= 4f || b.maxH <= 2f) return;
            float maxH = b.maxH, baseY = b.baseY, dir = b.dir, span = innerW;
            float dt = this.lastDt;
            boolean fresh = activity > 0.05f && isAudioFresh();

            // Advance three curtain phases (left/right alternating flow)
            aurPh1 += dt * 0.30f * 6.2831855f;
            aurPh2 -= dt * 0.22f * 6.2831855f;
            aurPh3 += dt * 0.15f * 6.2831855f;

            int cb = colBase(), cm = colMid(), ct = colTip();
            float sum1 = 0f, sum2 = 0f, sum3 = 0f;
            for (int i = 0; i < 33; i++) {
                float t = i / 32f;
                float taper = smooth01(t / 0.10f) * smooth01((1f - t) / 0.10f);
                float v1 = sample(dispBands, t * 0.55f * (NB - 1.001f));
                float v2 = sample(dispBands, (0.15f + 0.70f * t) * (NB - 1.001f));
                float v3 = sample(dispBands, (0.45f + 0.55f * t) * (NB - 1.001f));
                sum1 += v1; sum2 += v2; sum3 += v3;
                float w1 = (float) Math.sin(t * 5.2f - aurPh1) * 0.06f + (float) Math.sin(t * 11f - aurPh1 * 1.3f) * 0.025f;
                float w2 = (float) Math.sin(t * 6.4f - aurPh2 + 1.3f) * 0.05f;
                float w3 = (float) Math.sin(t * 8.2f - aurPh3 + 2.5f) * 0.04f;
                float h1 = maxH * clampF(0.16f + v1 * 0.74f * amp * 0.85f + w1, 0.04f, 0.88f) * taper;
                float h2 = maxH * clampF(0.13f + v2 * 0.56f * amp * 0.85f + w2, 0.03f, 0.72f) * taper;
                float h3 = maxH * clampF(0.10f + v3 * 0.44f * amp * 0.85f + w3, 0.02f, 0.56f) * taper;
                aurX[i] = b.left + t * span;
                aurY1[i] = baseY + dir * h1;
                aurY2[i] = baseY + dir * h2;
                aurY3[i] = baseY + dir * h3;
            }
            float lv1 = sum1 / 33f, lv2 = sum2 / 33f, lv3 = sum3 / 33f;
            float yOut = baseY + dir * maxH * 0.95f;

            // Curtain fill gradients (rebuilt only on color/geometry change)
            int ca1 = Math.round(115f * (0.55f + 0.45f * lv1)) + (rMode == 2 ? 20 : 0);
            int ca2 = Math.round(148f * (0.55f + 0.45f * lv2)) + (rMode == 2 ? 20 : 0);
            int ca3 = Math.round(184f * (0.55f + 0.45f * lv3)) + (rMode == 2 ? 15 : 0);
            ca1 = clamp(ca1, 30, 190); ca2 = clamp(ca2, 40, 220); ca3 = clamp(ca3, 50, 240);
            int pack1 = withAlpha(cb, ca1), pack2 = withAlpha(cm, ca2), pack3 = withAlpha(ct, ca3);
            if (aurG1 == null || aurG1C != pack1 || aurG1Y0 != yOut || aurG1Y1 != baseY) {
                aurG1 = new LinearGradient(0f, yOut, 0f, baseY,
                        new int[]{pack1, withAlpha(cb, ca1 / 3), withAlpha(cb, 0)},
                        new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP);
                aurG1C = pack1; aurG1Y0 = yOut; aurG1Y1 = baseY;
            }
            if (aurG2 == null || aurG2C != pack2 || aurG2Y0 != yOut || aurG2Y1 != baseY) {
                aurG2 = new LinearGradient(0f, yOut, 0f, baseY,
                        new int[]{pack2, withAlpha(cm, ca2 / 3), withAlpha(cm, 0)},
                        new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP);
                aurG2C = pack2; aurG2Y0 = yOut; aurG2Y1 = baseY;
            }
            if (aurG3 == null || aurG3C != pack3 || aurG3Y0 != yOut || aurG3Y1 != baseY) {
                aurG3 = new LinearGradient(0f, yOut, 0f, baseY,
                        new int[]{pack3, withAlpha(ct, ca3 / 3), withAlpha(ct, 0)},
                        new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP);
                aurG3C = pack3; aurG3Y0 = yOut; aurG3Y1 = baseY;
            }

            buildOpenCurve(aurP1, aurX, aurY1, 33);
            buildOpenCurve(aurP2, aurX, aurY2, 33);
            buildOpenCurve(aurP3, aurX, aurY3, 33);

            pFill.setStyle(Paint.Style.FILL);
            pFill.setShader(aurG1);
            fillDownToBase(aurF1, aurP1);
            c.drawPath(aurF1, pFill);

            pFill.setShader(aurG2);
            fillDownToBase(aurF2, aurP2);
            c.drawPath(aurF2, pFill);

            pFill.setShader(aurG3);
            fillDownToBase(aurF3, aurP3);
            c.drawPath(aurF3, pFill);
            pFill.setShader(null);

            // L3 glow underlay when dark cover
            pLine.setShader(null);
            pLine.setStyle(Paint.Style.STROKE);
            pLine.setStrokeCap(Paint.Cap.ROUND);
            if (glowBoost > 0.02f) {
                pLine.setStrokeWidth(dp(6f));
                pLine.setColor(withAlpha(ct, Math.round(glowBoost * 46f)));
                c.drawPath(aurP3, pLine);
            }

            // Crest silk edge strokes 1.2dp, alpha ~25%
            pLine.setStrokeWidth(dp(1.2f));
            pLine.setColor(withAlpha(cb, Math.round(64f * (0.6f + 0.4f * lv1))));
            c.drawPath(aurP1, pLine);
            pLine.setColor(withAlpha(cm, Math.round(72f * (0.6f + 0.4f * lv2))));
            c.drawPath(aurP2, pLine);
            pLine.setColor(withAlpha(ct, Math.round(84f * (0.6f + 0.4f * lv3))));
            c.drawPath(aurP3, pLine);

            // Star dust particles (80 preallocated slots, ~56 live on screen)
            if (!b.pinited) {
                for (int i = 0; i < 80; i++) {
                    b.pseed[i] = pRnd.nextFloat();
                    b.pmax[i] = 1.4f + pRnd.nextFloat() * 1.4f;
                    float u = pRnd.nextFloat();
                    b.px[i] = b.left + u * span;
                    b.py[i] = interp33(aurY2, u);
                    b.plife[i] = i < 56 ? (pRnd.nextFloat() * b.pmax[i] * 0.9f) : (b.pmax[i] + 1f);
                }
                b.pinited = true;
            }

            pGlow.setStyle(Paint.Style.FILL);
            pGlow.setShader(null);
            float speedMul = fresh ? 1f : 0.15f;
            float edgeTop = dir < 0 ? (baseY - maxH) : baseY;
            float edgeBot = dir < 0 ? baseY : (baseY + maxH);

            for (int i = 0; i < 80; i++) {
                b.plife[i] += dt;
                float uLife = b.plife[i] / b.pmax[i];
                float tPos = clampF((b.px[i] - b.left) / span, 0.01f, 0.99f);
                float yL = interp33(aurY2, Math.max(0f, tPos - 0.04f));
                float yR = interp33(aurY2, Math.min(1f, tPos + 0.04f));
                float slope = (yR - yL) / Math.max(1f, 0.08f * span);
                float len = (float) Math.sqrt(1f + slope * slope);
                float localLevel = sample(smoothB, tPos * (NB - 1.001f));
                float spd = dp(14f + 26f * localLevel) * speedMul;
                float vx = (1f / len) * spd + (pRnd.nextFloat() - 0.5f) * dp(8f);
                float vy = (slope / len) * spd + (pRnd.nextFloat() - 0.5f) * dp(8f);
                b.px[i] += vx * dt;
                b.py[i] += vy * dt;

                boolean dead = (uLife >= 1f) || (b.px[i] < b.left - dp(2f)) || (b.px[i] > b.right + dp(2f));
                if (dead) {
                    if (fresh && i < 56) {
                        b.pseed[i] = pRnd.nextFloat();
                        b.pmax[i] = 1.4f + pRnd.nextFloat() * 1.4f;
                        b.plife[i] = 0f;
                        uLife = 0f;
                        float ux = pRnd.nextFloat();
                        b.px[i] = b.left + ux * span;
                        b.py[i] = interp33(aurY2, ux) - dir * pRnd.nextFloat() * dp(4f);
                    } else {
                        b.plife[i] = b.pmax[i];
                        continue;
                    }
                }
                uLife = clampF(uLife, 0f, 1f);
                float seed = b.pseed[i];
                float twinkle = 0.62f + 0.38f * (float) Math.sin(nowSec * (2f + 3f * seed) + seed * 20f);
                float baseA = 115f + 100f * seed + (glowBoost > 0.02f ? 25f : 0f);
                float aF = baseA * (float) Math.sin(Math.PI * uLife) * twinkle;
                // edge fade near clip bounds
                float d1 = Math.abs(b.py[i] - edgeTop), d2 = Math.abs(b.py[i] - edgeBot);
                float minEdge = Math.min(d1, d2);
                if (minEdge < dp(5f)) aF *= (0.6f + 0.4f * (minEdge / Math.max(1f, dp(5f))));
                int al = clamp((int) aF, 0, 235);
                if (al <= 3) continue;

                int pcol = lerpColor(cm, ct, seed);
                float pr = dp(0.9f + 1.1f * seed);

                // trailing dot (behind flow direction, ~1.5dp offset, radius 1.2dp, alpha*0.35)
                float tx = b.px[i] - vx * 0.045f, ty = b.py[i] - vy * 0.045f;
                pGlow.setColor(withAlpha(pcol, Math.round(al * 0.35f)));
                c.drawCircle(tx, ty, dp(1.2f), pGlow);

                if (i % 8 == 0) {
                    // starburst particle: 2.2dp dot + 5dp cross rays (0.9dp line width)
                    pGlow.setColor(withAlpha(pcol, al));
                    c.drawCircle(b.px[i], b.py[i], dp(2.2f), pGlow);
                    pLine.setStyle(Paint.Style.STROKE);
                    pLine.setStrokeWidth(dp(0.9f));
                    pLine.setColor(withAlpha(pcol, al));
                    float ray = dp(2.5f);
                    c.drawLine(b.px[i] - ray, b.py[i], b.px[i] + ray, b.py[i], pLine);
                    c.drawLine(b.px[i], b.py[i] - ray, b.px[i], b.py[i] + ray, pLine);
                    pGlow.setStyle(Paint.Style.FILL);
                } else {
                    pGlow.setColor(withAlpha(pcol, al));
                    c.drawCircle(b.px[i], b.py[i], pr, pGlow);
                }
            }
        }

        private void fillDownToBase(Path dst, Path crestPath) {
            dst.reset();
            dst.set(crestPath);
        }

        private static float interp33(float[] arr, float t) {
            if (t <= 0f) return arr[0];
            if (t >= 1f) return arr[32];
            float f = t * 32f;
            int i = (int) f;
            float r = f - i;
            return arr[i] + (arr[i + 1] - arr[i]) * r;
        }'''

# Use fillDownToBase properly with y arrays: simpler to build closed path inline instead of broken dst.set(crest)
AURORA_JAVA = AURORA_JAVA.replace(
'''            pFill.setStyle(Paint.Style.FILL);
            pFill.setShader(aurG1);
            fillDownToBase(aurF1, aurP1);
            c.drawPath(aurF1, pFill);

            pFill.setShader(aurG2);
            fillDownToBase(aurF2, aurP2);
            c.drawPath(aurF2, pFill);

            pFill.setShader(aurG3);
            fillDownToBase(aurF3, aurP3);
            c.drawPath(aurF3, pFill);
            pFill.setShader(null);''',
'''            buildCurtainFill(aurF1, aurY1, b);
            buildCurtainFill(aurF2, aurY2, b);
            buildCurtainFill(aurF3, aurY3, b);
            pFill.setStyle(Paint.Style.FILL);
            pFill.setShader(aurG1);
            c.drawPath(aurF1, pFill);
            pFill.setShader(aurG2);
            c.drawPath(aurF2, pFill);
            pFill.setShader(aurG3);
            c.drawPath(aurF3, pFill);
            pFill.setShader(null);''')
AURORA_JAVA = AURORA_JAVA.replace(
'''        private void fillDownToBase(Path dst, Path crestPath) {
            dst.reset();
            dst.set(crestPath);
        }''',
'''        private void buildCurtainFill(Path dst, float[] ys, Band b) {
            dst.reset();
            dst.moveTo(aurX[0], ys[0]);
            for (int i = 1; i < 33; i++) dst.lineTo(aurX[i], ys[i]);
            dst.lineTo(aurX[32], b.baseY);
            dst.lineTo(aurX[0], b.baseY);
            dst.close();
        }''')

j = remove_or_replace_method(j, "drawRingArc", RING_JAVA)
j = remove_or_replace_method(j, "drawParticlesFluid", AURORA_JAVA)

SRC_NEW.write_text(j, encoding="utf-8")
print("AuraViz.java written, lines:", len(j.splitlines()))

# Compile
cref = r'''package aurabuyfix;
public class CRef {
    public interface Body { void run() throws Throwable; }
    public interface Cb0 { Object run() throws Throwable; }
    public interface Cb1 { Object run(Object o) throws Throwable; }
    public interface Cb2 { Object run(Object a, Object b) throws Throwable; }
    public static Object unit() { return null; }
    public static void group(Object c, int k, Body b) {}
    public static Object f0(Cb0 cb) { return null; }
    public static Object f1(Cb1 cb) { return null; }
    public static Object f2(Cb2 cb) { return null; }
    public static void androidView(Object a, Object b, Object c, Object d, int e) {}
    public static Object fillMaxW(float f) { return null; }
    public static Object fillMaxS(float f) { return null; }
    public static Object hf4() { return null; }
    public static Object mutableState(Object o) { return null; }
    public static Object stGet(Object s) { return null; }
    public static void stSet(Object s, Object v) {}
    public static Class<?> cls(String name) throws ClassNotFoundException { return Class.forName(name); }
}
'''
(BUILD / "stub_src/aurabuyfix/CRef.java").write_text(cref, encoding="utf-8")

JDK_BIN = Path(r"D:\melody_final_work\tools\jdk17_extract\jdk-17.0.21.1+2\bin")
JAVA = str(JDK_BIN / "java.exe")
JAVAC = str(JDK_BIN / "javac.exe")
ANDROID_JAR = r"D:\melody_final_work\tools\plat\android-35-ext15\android.jar"
D8_JAR = r"D:\melody_final_work\tools\bt_extract\android-15\lib\d8.jar"
BAKSMALI_CP = r"D:\iyaee\Documents\WorkBuddy\2026-12-27-15-24-41\tools\jadx\lib\*"

env = os.environ.copy()
env["JAVA_HOME"] = str(JDK_BIN.parent)
env["PATH"] = str(JDK_BIN) + os.pathsep + env.get("PATH", "")

def run(args):
    r = subprocess.run([str(a) for a in args], env=env, capture_output=True)
    out = r.stdout.decode("utf-8", "replace")
    err = r.stderr.decode("utf-8", "replace")
    if r.returncode != 0:
        print("FAILED:\n", out, "\n", err)
        raise SystemExit(r.returncode)
    if err.strip(): print("javac note:", err[:600])

run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-nowarn", "-proc:none",
     "-bootclasspath", ANDROID_JAR, "-d", str(BUILD / "stub_out"), str(BUILD / "stub_src/aurabuyfix/CRef.java")])
run([JAVAC, "-encoding", "UTF-8", "-source", "8", "-target", "8", "-XDstringConcat=inline", "-nowarn", "-proc:none",
     "-implicit:none", "-bootclasspath", ANDROID_JAR, "-cp", str(BUILD / "stub_out"), "-d", str(BUILD / "out_classes"),
     str(SRC_NEW)])

cls_files = sorted(str(p) for p in (BUILD / "out_classes").rglob("*.class"))
print("class files:", [Path(p).name for p in cls_files])
run([JAVA, "-cp", D8_JAR, "com.android.tools.r8.D8", "--release", "--min-api", "26",
     "--lib", ANDROID_JAR, "--output", str(BUILD / "dex")] + cls_files)
run([JAVA, "-cp", BAKSMALI_CP, "org.jf.baksmali.Main", "disassemble", str(BUILD / "dex/classes.dex"),
     "-o", str(BUILD / "gen_smali"), "-a", "21"])

gen_ab = BUILD / "gen_smali/aurabuyfix"
new_sm = sorted(gen_ab.glob("AuraViz*.smali"))
new_names = set(p.stem for p in new_sm)
print("generated AuraViz family:", sorted(new_names))
for p in new_sm:
    t = p.read_text(encoding="utf-8")
    assert "StringConcatFactory" not in t and "make-string" not in t

# Verify external refs to AuraViz (all members) exist in generated smali
all_methods = {}
for p in new_sm:
    t = p.read_text(encoding="utf-8")
    all_methods[p.stem] = set(re.findall(r"^\.method .*? (\S+\([^\n]*$)", t, re.M))
missing_ext = set()
for sd in sorted(DEC.glob("smali*")):
    if not sd.is_dir(): continue
    files = list(sd.glob("*.smali")) + (list((sd/"aurabuyfix").glob("*.smali")) if (sd/"aurabuyfix").is_dir() else [])
    for p in files:
        if p.name.startswith("AuraViz"): continue
        t = p.read_text(encoding="utf-8", errors="ignore")
        for m in re.finditer(r"Laurabuyfix/AuraViz(?:\$([\w$]+))?;->(\S+\([^\s\n]*)", t):
            owner = "AuraViz" + (("$" + m.group(1)) if m.group(1) else "")
            sig = m.group(2)
            if owner not in all_methods or sig not in all_methods[owner]:
                missing_ext.add((p.name, owner, sig))
print("missing external refs:", missing_ext)
assert not missing_ext, str(missing_ext)

# Replace family in smali_classes3/aurabuyfix
ab3 = DEC / "smali_classes3/aurabuyfix"
bkp = BACKUP / "smali_classes3_aurabuyfix"
bkp.mkdir(exist_ok=True)
for old in ab3.glob("AuraViz*.smali"):
    if not (bkp / old.name).exists():
        shutil.copy2(str(old), str(bkp / old.name))
    old.unlink()
for nf in new_sm:
    shutil.copy2(str(nf), str(ab3 / nf.name))
print(f"Installed {len(new_sm)} AuraViz smali files into {ab3}")
print("B6_VIZ_INSTALL_OK")

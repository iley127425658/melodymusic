# -*- coding: utf-8 -*-
import io, os

p = r"D:\melody_final_work\b4_work\src\aurabuyfix\AuraPoster.java"
t = io.open(p, encoding="utf-8").read()
if not os.path.exists(p + ".pre_b4"):
    io.open(p + ".pre_b4", "w", encoding="utf-8", newline="\n").write(t)

modular_code = r'''    /** 模板 3「浅色极简」、模板 4「深色玻璃」以及勾选非全默认时的模块化自动顺排绘制 */
    private static Bitmap buildModularPoster(Context ctx, Object ctrl, PosterData d, int tplMode, boolean[] mods) {
        Bitmap b = Bitmap.createBitmap(PW, PH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(b);
        Paint p = newPaint();
        final boolean lightMin = tplMode == 3;
        if (lightMin) {
            c.drawColor(0xFFF7F5F0);
        } else if (tplMode == 1) {
            String[] pTheme = posterThemeColors(d.rangeMode, d.pillText);
            LinearGradient lg = new LinearGradient(0, 0, R(90), PH,
                    hexColor(pTheme[0]), hexColor(pTheme[1]), Shader.TileMode.CLAMP);
            p.setShader(lg); c.drawRect(0, 0, PW, PH, p); p.setShader(null);
            p.setShader(new RadialGradient(R(480), R(60), R(520), (0x4A << 24) | (hexColor(pTheme[3]) & 0xFFFFFF), 0x00000000, Shader.TileMode.CLAMP));
            c.drawCircle(R(480), R(60), R(520), p); p.setShader(null);
            p.setShader(new RadialGradient(R(80), R(460), R(380), (0x30 << 24) | (hexColor(pTheme[4]) & 0xFFFFFF), 0x00000000, Shader.TileMode.CLAMP));
            c.drawCircle(R(80), R(460), R(380), p); p.setShader(null);
        } else if (tplMode == 2) {
            LinearGradient lg = new LinearGradient(0, 0, 0, PH, 0xFF0B1020, 0xFF120B24, Shader.TileMode.CLAMP);
            p.setShader(lg); c.drawRect(0, 0, PW, PH, p); p.setShader(null);
            p.setShader(new RadialGradient(R(150), R(260), R(540), 0x4058E1FF, 0x0058E1FF, Shader.TileMode.CLAMP));
            c.drawCircle(R(150), R(260), R(540), p); p.setShader(null);
            p.setShader(new RadialGradient(R(470), R(430), R(560), 0x40B36BFF, 0x00B36BFF, Shader.TileMode.CLAMP));
            c.drawCircle(R(470), R(430), R(560), p); p.setShader(null);
        } else {
            LinearGradient lg = new LinearGradient(0, 0, R(140), PH, 0xFF1B2B45, 0xFF0B1324, Shader.TileMode.CLAMP);
            p.setShader(lg); c.drawRect(0, 0, PW, PH, p); p.setShader(null);
            p.setShader(new RadialGradient(R(500), R(40), R(460), 0x664FA8FF, 0x00000000, Shader.TileMode.CLAMP));
            c.drawCircle(R(500), R(40), R(460), p); p.setShader(null);
        }

        final int ink = lightMin ? 0xFF171717 : Color.WHITE;
        final int subInk = lightMin ? 0xFF66645F : 0xBFFFFFFF;
        final int lineCol = lightMin ? 0xFFDCD8CF : 0x24FFFFFF;
        final int accentCol = lightMin ? 0xFF171717 : (tplMode == 2 ? 0xFF7FE7FF : 0xFF9CC2FF);

        ListenStatEngine.StatExtra ex = ListenStatEngine.extraOf(ctrl);
        long dailySec = ex != null ? ex.dailyAvg : (d.totalSeconds > 0 ? d.totalSeconds / 30L : 0L);
        int artistCount = ex != null ? ex.artistCount : d.top3.size();
        int albumCount = ex != null ? ex.albumCount : 0;
        int newSongs = ex != null ? ex.newSongs : 0;
        int newArtists = ex != null ? ex.newArtists : 0;

        String[] prof = loadUserProfile(ctx);
        Bitmap avBmp = prof[1] != null && prof[1].length() > 0 ? loadBitmap(prof[1]) : null;
        drawCircleBitmap(c, p, avBmp, 50, 34, 18, prof[0]);
        setText(p, 15, ink, TF_BOLD, Paint.Align.LEFT);
        drawFitText(c, p, prof[0], 76, 31, 280);
        setText(p, 10, subInk, TF_REG, Paint.Align.LEFT);
        drawFitText(c, p, "MelodyMusic · 听歌报告", 76, 49, 280);

        String lbl = d.pillText != null && d.pillText.length() > 0 ? d.pillText : d.rangeLabel;
        setText(p, 11, ink, TF_BOLD, Paint.Align.CENTER);
        float pwRef = Math.min(110f, p.measureText(lbl) / S + 22f);
        float pillL = 576f - pwRef, pillT = 20f, pillB = 44f;
        if (lightMin) {
            p.reset(); p.setAntiAlias(true);
            p.setColor(Color.WHITE); p.setStyle(Paint.Style.FILL);
            c.drawRoundRect(new RectF(R(pillL), R(pillT), R(pillL + pwRef), R(pillB)), R(12), R(12), p);
            p.setStyle(Paint.Style.STROKE); p.setStrokeWidth(R(0.8f)); p.setColor(lineCol);
            c.drawRoundRect(new RectF(R(pillL), R(pillT), R(pillL + pwRef), R(pillB)), R(12), R(12), p);
        } else {
            drawGlassCard(c, p, pillL, pillT, pillL + pwRef, pillB, 12);
        }
        setText(p, 11, lightMin ? ink : Color.WHITE, TF_BOLD, Paint.Align.CENTER);
        drawFitText(c, p, lbl, (pillL + pillL + pwRef) / 2f, centerBaseline(p, (pillT + pillB) / 2f) / S, pwRef - 14f);
        // centerBaseline returns scaled Y; above passed centerYRef so compute directly:
        setText(p, 11, lightMin ? ink : Color.WHITE, TF_BOLD, Paint.Align.CENTER);
        p.setTextAlign(Paint.Align.CENTER);
        c.drawText(lbl, R((pillL + pillL + pwRef) / 2f), R((pillT + pillB) / 2f) - (p.getFontMetrics().ascent + p.getFontMetrics().descent) / 2f, p);

        setText(p, 11, subInk, TF_REG, Paint.Align.LEFT);
        p.setLetterSpacing(0.14f);
        drawFitText(c, p, d.eyebrow, 32, 76, 540);
        p.setLetterSpacing(0f);

        float bigSz = d.bigText.length() >= 6 ? 54f : 72f;
        setText(p, bigSz, lightMin ? ink : accentCol, TF_BLACK, Paint.Align.LEFT);
        drawFitText(c, p, d.bigText, 28, 150, 552);

        setText(p, 11, subInk, TF_REG, Paint.Align.LEFT);
        drawFitText(c, p, d.subTitle, 32, 174, 380);
        setText(p, 11, subInk, TF_REG, Paint.Align.RIGHT);
        drawFitRightText(c, p, d.dateRight, 588, 174, 180);

        final float[] natH = {116f, 108f, 68f, 68f, 138f, 64f, 62f, 64f};
        final float gap = 8f, bottomLimit = 1024f, startY = 192f;
        int enabledCount = 0;
        float natSum = 0f;
        for (int i = 0; i < 8; i++) {
            if (mods[i]) { enabledCount++; natSum += natH[i]; }
        }
        float avail = bottomLimit - startY - Math.max(0, enabledCount - 1) * gap;
        float k = natSum > 0 ? Math.min(1f, avail / natSum) : 1f;
        float[] cy = {startY};
        String topLabel = d.topListTag != null && d.topListTag.length() > 0 ? d.topListTag : "最常听";

        for (int m = 0; m < 8; m++) {
            if (!mods[m]) continue;
            float h = natH[m] * k;
            float fs = Math.max(0.80f, Math.min(1f, k));
            float top = cy[0];

            if (lightMin) {
                p.reset(); p.setAntiAlias(true);
                p.setColor(lineCol); p.setStyle(Paint.Style.FILL);
                c.drawRect(R(32), R(top), R(588), R(top) + Math.max(1f, R(0.7f)), p);
            } else {
                drawGlassCard(c, p, 32, top, 588, top + h, 16);
            }

            if (m == 0) {
                setText(p, 10f * fs, lightMin ? subInk : accentCol, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, d.personaCode, 48, top + h * 0.22f, 520);
                setText(p, 15.5f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, d.personaTitle, 48, top + h * 0.49f, 520);
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, d.personaDesc != null ? d.personaDesc : "", 48, top + h * 0.70f, 520);
                String[] tags = d.tags;
                float tx = 48f;
                for (int i = 0; i < 3 && tags != null && tags[i] != null && tags[i].length() > 0; i++) {
                    String tg = tags[i];
                    setText(p, 8.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    float tw = Math.min(150f, p.measureText(tg) / S + 18f);
                    p.setStyle(Paint.Style.FILL); p.setColor(lineCol);
                    c.drawRoundRect(new RectF(R(tx), R(top + h * 0.77f), R(tx + tw), R(top + h * 0.95f)), R(9), R(9), p);
                    setText(p, 8.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, tg, tx + 9f, top + h * 0.895f, tw - 14f);
                    tx += tw + 8f;
                }
            } else if (m == 1) {
                String[] labels = {"听歌时长", "播放次数", "歌曲数量", topLabel};
                String[] vals = {compactDur((int) d.totalSeconds), String.valueOf(d.totalPlays), String.valueOf(d.uniqueSongs),
                        (d.topGenre != null && d.topGenre.length() > 0 ? d.topGenre : "—")};
                for (int i = 0; i < 4; i++) {
                    float colX = (i % 2 == 0) ? 48f : 326f;
                    float rowY = top + (i < 2 ? h * 0.22f : h * 0.64f);
                    setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, labels[i], colX, rowY, 230);
                    setText(p, 13.5f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                    drawFitText(c, p, vals[i], colX, rowY + h * 0.21f, 230);
                }
            } else if (m == 2) {
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, "最常听歌曲", 48, top + h * 0.28f, 500);
                if (d.topSong != null) {
                    setText(p, 13f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                    drawFitText(c, p, d.topSong.title != null ? d.topSong.title : "—", 48, top + h * 0.63f, 500);
                    setText(p, 10f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, d.topSong.artist != null ? d.topSong.artist : "", 48, top + h * 0.88f, 500);
                } else {
                    setText(p, 11f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, "暂无歌曲记录", 48, top + h * 0.68f, 500);
                }
            } else if (m == 3) {
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, "最爱歌手", 48, top + h * 0.28f, 500);
                if (d.topArtist != null) {
                    setText(p, 13f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                    drawFitText(c, p, d.topArtist.name, 48, top + h * 0.68f, 330);
                    setText(p, 10.5f * fs, subInk, TF_REG, Paint.Align.RIGHT);
                    drawFitRightText(c, p, d.topArtist.plays + " 次 · " + durationZh(d.topArtist.seconds), 572, top + h * 0.68f, 210);
                } else {
                    setText(p, 11f * fs, subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, "暂无歌手记录", 48, top + h * 0.68f, 500);
                }
            } else if (m == 4) {
                setText(p, 10f * fs, subInk, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, "TOP3 歌手榜", 48, top + h * 0.21f, 500);
                for (int i = 0; i < 3; i++) {
                    float ry = top + h * (0.42f + i * 0.20f);
                    TopArtist ta = i < d.top3.size() ? d.top3.get(i) : null;
                    setText(p, 11f * fs, accentCol, TF_BOLD, Paint.Align.LEFT);
                    drawFitText(c, p, String.valueOf(i + 1), 50, ry, 20);
                    setText(p, 11.5f * fs, ta != null ? ink : subInk, TF_REG, Paint.Align.LEFT);
                    drawFitText(c, p, ta != null ? ta.name : "—", 74, ry, 390);
                    if (ta != null) {
                        setText(p, 10f * fs, subInk, TF_REG, Paint.Align.RIGHT);
                        drawFitRightText(c, p, ta.plays + " 次", 572, ry, 90);
                    }
                }
            } else if (m == 5) {
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, "本期新发现", 48, top + h * 0.32f, 500);
                setText(p, 13.5f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, newSongs + " 首新歌  ·  " + newArtists + " 位新歌手", 48, top + h * 0.76f, 500);
            } else if (m == 6) {
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, "累计歌手", 48, top + h * 0.32f, 220);
                drawFitText(c, p, "累计专辑", 326, top + h * 0.32f, 220);
                setText(p, 14.5f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, artistCount + " 位", 48, top + h * 0.80f, 220);
                drawFitText(c, p, albumCount + " 张", 326, top + h * 0.80f, 220);
            } else if (m == 7) {
                setText(p, 9.5f * fs, subInk, TF_REG, Paint.Align.LEFT);
                drawFitText(c, p, "日均听歌时长", 48, top + h * 0.32f, 500);
                setText(p, 14f * fs, ink, TF_BOLD, Paint.Align.LEFT);
                drawFitText(c, p, durationZh(dailySec), 48, top + h * 0.78f, 500);
            }
            cy[0] = top + h + gap;
        }

        setText(p, 9.5f, subInk, TF_REG, Paint.Align.LEFT);
        drawFitText(c, p, "MelodyMusic · 本机听歌记录", 32, 1048, 380);
        setText(p, 9.5f, subInk, TF_REG, Paint.Align.RIGHT);
        drawFitRightText(c, p, TPL_NAMES[tplMode], 588, 1048, 180);
        return b;
    }

    private static Bitmap buildPoster(Context ctx, Object ctrl) {'''

pairs = []

pairs.append((
'''    private static int posterTemplateMode() {
        try { return HubEnv.prefs().getInt("poster_template_mode", 1); } catch (Throwable t) { return 1; }
    }''',
'''    private static final String[] TPL_NAMES = {"经典海湾蓝", "上游周期配色", "暗夜极光玻璃", "浅色极简", "深色玻璃"};
    private static final String[] MOD_NAMES = {"人设卡", "四格数据", "最常听歌曲", "最爱歌手", "TOP3歌手榜", "新发现", "歌手与专辑数", "日均时长"};
    private static final String MOD_KEY_PREFIX = "poster_mod_";

    private static int posterTemplateMode() {
        try {
            int m = HubEnv.prefs().getInt("poster_template_mode", 1);
            return (m >= 0 && m < 5) ? m : 1;
        } catch (Throwable t) { return 1; }
    }

    private static boolean[] readModules() {
        boolean[] arr = new boolean[8];
        try {
            android.content.SharedPreferences sp = HubEnv.prefs();
            for (int i = 0; i < 8; i++) arr[i] = sp.getBoolean(MOD_KEY_PREFIX + i, true);
        } catch (Throwable t) {
            for (int i = 0; i < 8; i++) arr[i] = true;
        }
        return arr;
    }

    private static boolean allModulesDefault(boolean[] m) {
        for (int i = 0; i < 8; i++) if (!m[i]) return false;
        return true;
    }'''
))

pairs.append((
'''    private static void cycleTemplateAndRegenerate(final Activity act) {
        int next = (posterTemplateMode() + 1) % 3;
        try { HubEnv.prefs().edit().putInt("poster_template_mode", next).apply(); } catch (Throwable ignored) {}
        String[] names = {"经典海湾蓝", "上游周期配色", "暗夜极光玻璃"};
        toast(act, "已切换为「" + names[next] + "」，重新生成海报…");
        if (sDialog != null) { try { sDialog.dismiss(); } catch (Throwable ignored) {} }
        export(sLastCtrl, null);
    }''',
'''    private static void cycleTemplateAndRegenerate(final Activity act) {
        int next = (posterTemplateMode() + 1) % 5;
        try { HubEnv.prefs().edit().putInt("poster_template_mode", next).apply(); } catch (Throwable ignored) {}
        toast(act, "已切换为「" + TPL_NAMES[next] + "」，重新生成海报…");
        if (sDialog != null) { try { sDialog.dismiss(); } catch (Throwable ignored) {} }
        export(sLastCtrl, null);
    }

    private static void styleModChip(TextView chip, boolean on) {
        if (chip == null) return;
        float d = chip.getResources().getDisplayMetrics().density;
        android.graphics.drawable.GradientDrawable gd = new android.graphics.drawable.GradientDrawable();
        gd.setCornerRadius(18f * d);
        gd.setColor(on ? 0xFF2D6FF2 : 0x26FFFFFF);
        gd.setStroke(Math.max(1, (int) d), on ? 0xFF2D6FF2 : 0x33FFFFFF);
        chip.setBackground(gd);
        chip.setTextColor(on ? Color.WHITE : 0xE6FFFFFF);
    }

    private static void regeneratePosterWithModules(final Activity act, int modIdx, TextView chip) {
        boolean[] m = readModules();
        m[modIdx] = !m[modIdx];
        try { HubEnv.prefs().edit().putBoolean(MOD_KEY_PREFIX + modIdx, m[modIdx]).apply(); } catch (Throwable ignored) {}
        styleModChip(chip, m[modIdx]);
        if (sDialog != null) { try { sDialog.dismiss(); } catch (Throwable ignored) {} }
        toast(act, "模块已更新，正在重排海报…");
        export(sLastCtrl, null);
    }

    private static void shareToPkg(Activity act, Uri uri, String pkg) {
        try {
            Intent it = new Intent(Intent.ACTION_SEND);
            it.setType("image/png");
            it.putExtra(Intent.EXTRA_STREAM, uri);
            it.setPackage(pkg);
            it.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            act.startActivity(it);
        } catch (Throwable t) {
            Intent it = new Intent(Intent.ACTION_SEND);
            it.setType("image/png");
            it.putExtra(Intent.EXTRA_STREAM, uri);
            it.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            try {
                act.startActivity(Intent.createChooser(it, "分享海报"));
            } catch (Throwable ignored) {
                toast(act, "未找到可用的分享应用，请前往相册分享");
            }
        }
    }'''
))

pairs.append((
'''    private static Bitmap buildPoster(Context ctx, Object ctrl) {
        PosterData d = collectData(ctx, ctrl);''',
modular_code + '''
        PosterData d = collectData(ctx, ctrl);
        int curTpl = posterTemplateMode();
        boolean[] curMods = readModules();
        if (curTpl == 3 || curTpl == 4 || !allModulesDefault(curMods)) {
            return buildModularPoster(ctx, ctrl, d, curTpl, curMods);
        }'''
))

pairs.append((
'''            int imgH = (int) Math.min((long) imgW * PH / PW, (long) (screenH * 0.64f));''',
'''            int imgH = (int) Math.min((long) imgW * PH / PW, (long) (screenH * 0.36f));'''
))

pairs.append((
'''            View bTpl = makeDialogBtn(act, "切换模板（当前：" + (posterTemplateMode() == 0 ? "经典海湾蓝" : posterTemplateMode() == 1 ? "上游周期配色" : "暗夜极光玻璃") + "）", false);''',
'''            View bTpl = makeDialogBtn(act, "切换模板（当前：" + TPL_NAMES[posterTemplateMode()] + "）", false);'''
))

pairs.append((
'''            dlg.setContentView(root);''',
'''            TextView modTitle = new TextView(act);
            modTitle.setText("海报模块（勾选自动顺排，不勾不占版面）");
            modTitle.setTextSize(12f);
            modTitle.setTextColor(0xB8FFFFFF);
            LinearLayout.LayoutParams mtLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            mtLp.setMargins(0, 10 * density, 0, 4 * density);
            root.addView(modTitle, mtLp);

            boolean[] modStates = readModules();
            for (int rowIdx = 0; rowIdx < 2; rowIdx++) {
                LinearLayout chipRow = new LinearLayout(act);
                chipRow.setOrientation(LinearLayout.HORIZONTAL);
                for (int col = 0; col < 4; col++) {
                    final int modIdx = rowIdx * 4 + col;
                    TextView chip = new TextView(act);
                    chip.setText(MOD_NAMES[modIdx]);
                    chip.setTextSize(11f);
                    chip.setGravity(Gravity.CENTER);
                    styleModChip(chip, modStates[modIdx]);
                    chip.setOnClickListener(new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            if (v instanceof TextView) regeneratePosterWithModules(act, modIdx, (TextView) v);
                        }
                    });
                    LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(0, (int) (32 * density), 1f);
                    cLp.setMargins((int) (3 * density), (int) (2.5f * density), (int) (3 * density), (int) (2.5f * density));
                    chipRow.addView(chip, cLp);
                }
                root.addView(chipRow, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }

            LinearLayout chRow = new LinearLayout(act);
            chRow.setOrientation(LinearLayout.HORIZONTAL);
            String[] chNames = {"QQ好友", "QQ空间", "微信好友", "朋友圈"};
            for (int ci = 0; ci < chNames.length; ci++) {
                final int kind = ci;
                View bCh = makeDialogBtn(act, chNames[ci], false);
                bCh.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        try {
                            if (kind == 0 && sLastSavedUri != null) {
                                shareToPkg(act, sLastSavedUri, "com.tencent.mobileqq");
                            } else {
                                sharePoster(act, sLastSavedUri, bmp);
                            }
                        } catch (Throwable t) {
                            try { sharePoster(act, sLastSavedUri, bmp); } catch (Throwable ignored) {}
                        }
                    }
                });
                LinearLayout.LayoutParams chLp = new LinearLayout.LayoutParams(0, (int) (38 * density), 1f);
                chLp.setMargins((int) (3 * density), (int) (8 * density), (int) (3 * density), 0);
                chRow.addView(bCh, chLp);
            }
            root.addView(chRow, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            android.widget.ScrollView sv = new android.widget.ScrollView(act);
            sv.setVerticalScrollBarEnabled(false);
            sv.addView(root);
            dlg.setContentView(sv);'''
))

for idx, (old, new) in enumerate(pairs):
    cnt = t.count(old)
    if cnt != 1:
        raise RuntimeError(f"AuraPoster pair #{idx}: expected 1, got {cnt} for:\n{old[:200]}")
    t = t.replace(old, new, 1)

# Fix centerBaseline misuse: drawFitText already takes ref baseline; replace temporary centerBaseline line cleanly
bad = '''        drawFitText(c, p, lbl, (pillL + pillL + pwRef) / 2f, centerBaseline(p, (pillT + pillB) / 2f) / S, pwRef - 14f);
        // centerBaseline returns scaled Y; above passed centerYRef so compute directly:
'''
assert t.count(bad) == 1
t = t.replace(bad, "", 1)
# For centered text use c.drawText with Align.CENTER directly (drawFitText draws left-aligned at x). Fix below:
old_center = '''        setText(p, 11, lightMin ? ink : Color.WHITE, TF_BOLD, Paint.Align.CENTER);
        p.setTextAlign(Paint.Align.CENTER);
        c.drawText(lbl, R((pillL + pillL + pwRef) / 2f), R((pillT + pillB) / 2f) - (p.getFontMetrics().ascent + p.getFontMetrics().descent) / 2f, p);'''
assert t.count(old_center) == 1
io.open(p, "w", encoding="utf-8", newline="\n").write(t)
print("[OK] AuraPoster.java all pairs applied")

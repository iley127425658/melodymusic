.class public final Laurabuyfix/LyricCacheRow;
.super Ljava/lang/Object;
.source "LyricCacheRow.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .line 14
    invoke-static {}, Laurabuyfix/LyricCacheRow;->confirmClear()V

    return-void
.end method

.method private static confirmClear()V
    .registers 9

    .line 34
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_94

    .line 35
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_94

    :cond_e
    const/4 v1, 0x1

    .line 37
    new-array v2, v1, [Landroid/app/Dialog;

    .line 38
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 39
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 40
    invoke-static {v0, v4}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    .line 41
    invoke-static {v0, v6}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v0, v7}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v3, v5, v6, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 43
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 44
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u5f53\u524d\u5360\u7528 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Laurabuyfix/LyricCacheRow;->summary()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n\u5c06\u540c\u65f6\u6e05\u7a7a\u78c1\u76d8\u7f13\u5b58\u4e0e\u5185\u5b58\u6b4c\u8bcd\u7f13\u5b58\uff0c\u4e0d\u5f71\u54cd\u6b4c\u66f2\u4e0e\u4e0b\u8f7d\u6587\u4ef6\u3002"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    invoke-static {v0}, Laurabuyfix/UiScale;->isDark(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_57

    const v6, -0x676763

    goto :goto_5a

    :cond_57
    const v6, -0x91918d

    :goto_5a
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41600000    # 14.0f

    .line 46
    invoke-static {v5, v6}, Laurabuyfix/UiScale;->setText(Landroid/widget/TextView;F)V

    .line 47
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 49
    const-string v5, "\u6e05\u9664\u6b4c\u8bcd\u7f13\u5b58"

    invoke-static {v0, v5}, Laurabuyfix/NativeUi;->pillBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v5

    .line 50
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 51
    invoke-static {v0, v4}, Laurabuyfix/UiScale;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 52
    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    new-instance v4, Laurabuyfix/LyricCacheRow$2;

    invoke-direct {v4, v0, v2}, Laurabuyfix/LyricCacheRow$2;-><init>(Landroid/content/Context;[Landroid/app/Dialog;)V

    invoke-virtual {v5, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    const-string v4, "\u6b4c\u8bcd\u7f13\u5b58"

    const/4 v5, 0x0

    invoke-static {v0, v4, v3, v1, v5}, Laurabuyfix/NativeUi;->showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;ZLjava/lang/Runnable;)Landroid/app/Dialog;

    move-result-object v0

    .line 69
    instance-of v1, v0, Landroid/app/Dialog;

    if-eqz v1, :cond_94

    move-object v1, v0

    check-cast v1, Landroid/app/Dialog;

    const/4 v1, 0x0

    aput-object v0, v2, v1

    :cond_94
    :goto_94
    return-void
.end method

.method public static render(Ljava/lang/Object;)V
    .registers 5

    if-nez p0, :cond_3

    return-void

    .line 28
    :cond_3
    invoke-static {}, Laurabuyfix/LyricCacheRow;->summary()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Laurabuyfix/LyricCacheRow$1;

    invoke-direct {v1}, Laurabuyfix/LyricCacheRow$1;-><init>()V

    const v2, 0x5b7d2001

    const-string v3, "\u6b4c\u8bcd\u7f13\u5b58"

    invoke-static {p0, v2, v3, v0, v1}, Laurabuyfix/NativeRow;->row(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static summary()Ljava/lang/String;
    .registers 5

    .line 19
    :try_start_0
    invoke-static {}, Laurabuyfix/MotionFx;->appContext()Landroid/content/Context;

    move-result-object v0

    .line 20
    invoke-static {}, Laurabuyfix/LyricDiskCache;->sizeBytes()J

    move-result-wide v1

    if-eqz v0, :cond_20

    .line 21
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1, v2}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u70b9\u51fb\u5355\u72ec\u6e05\u9664"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 22
    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v3, 0x400

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " KB"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_34
    .catchall {:try_start_0 .. :try_end_34} :catchall_35

    return-object v0

    .line 23
    :catchall_35
    const-string v0, "0 KB"

    return-object v0
.end method

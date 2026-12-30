.class public final Laurabuyfix/LoginGuard;
.super Ljava/lang/Object;
.source "LoginGuard.java"


# static fields
.field private static final C_BG:I = -0xc1721

.field private static final C_CARD:I = -0x17212b

.field private static final C_DIV:I = -0x1b252f

.field private static final C_SUB:I = -0x858e95

.field private static final C_TEXT:I = -0xdbe0e2

.field private static final C_WARN:I = -0x65a5d4


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/Runnable;
    .locals 1

    .line 27
    invoke-static {}, Laurabuyfix/LoginGuard;->onKugouSavedRefresh()Ljava/lang/Runnable;

    move-result-object v0

    return-object v0
.end method

.method private static addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 3

    .line 218
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, -0x1b252f

    .line 219
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 220
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v2, -0x1

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static addPlatRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/app/Dialog;Z)V
    .locals 7

    .line 225
    new-instance p5, Landroid/widget/LinearLayout;

    invoke-direct {p5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 226
    invoke-virtual {p5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 227
    invoke-virtual {p5, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x42780000    # 62.0f

    .line 228
    invoke-static {p0, v1}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p5, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 229
    invoke-static {p0, v1}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p5, v0, v2, v0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 231
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 232
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41780000    # 15.5f

    const v4, -0xdbe0e2

    .line 233
    invoke-static {p0, p3, v3, v4, v0}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p3

    const v3, -0x858e95

    .line 234
    const-string v5, ""

    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {p0, v5, v6, v3, v0}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v5, 0x40400000    # 3.0f

    .line 235
    invoke-static {p0, v5}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v0, v5, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 236
    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 237
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 238
    invoke-static {p0, v3, p2}, Laurabuyfix/LoginGuard;->fillStatus(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 240
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p3, v0, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p5, v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    invoke-static {p2}, Laurabuyfix/LoginGuard;->isLoggedIn(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    const-string p3, "\u91cd\u767b"

    goto :goto_0

    :cond_0
    const-string p3, "\u767b\u5f55"

    :goto_0
    invoke-static {p0, p3, v6, v4, v2}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p3

    const/16 v0, 0x11

    .line 243
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setGravity(I)V

    const v0, -0x17212b

    const/high16 v1, 0x41900000    # 18.0f

    .line 244
    invoke-static {v0, v1, p0}, Laurabuyfix/LoginGuard;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 245
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42800000    # 64.0f

    invoke-static {p0, v1}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x42100000    # 36.0f

    invoke-static {p0, v2}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 246
    invoke-virtual {p5, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    invoke-virtual {p1, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 249
    new-instance p1, Laurabuyfix/LoginGuard$5;

    invoke-direct {p1, p2, p0, p4}, Laurabuyfix/LoginGuard$5;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/app/Dialog;)V

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 120
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 121
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 122
    invoke-static {p2, p1}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 107
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static fillStatus(Landroid/content/Context;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 8

    const-string v0, " \u00b7 UIN "

    const-string v1, " \u00b7 "

    .line 281
    :try_start_0
    invoke-static {p2}, Laurabuyfix/LoginGuard;->isLoggedIn(Ljava/lang/String;)Z

    move-result v2

    .line 282
    const-string v3, "kugou"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x0

    const-string v5, "aura.cloud"

    const-string v6, ""

    const-string v7, "\u5df2\u767b\u5f55"

    if-eqz v3, :cond_2

    .line 283
    :try_start_1
    invoke-virtual {p0, v5, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 284
    const-string p2, "kugouNickname"

    invoke-interface {p0, p2, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz v2, :cond_1

    .line 285
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_0
    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 286
    :cond_1
    const-string p0, "\u672a\u767b\u5f55 \u00b7 \u51ed\u636e\u7f3a\u5931\u6216\u5df2\u9000\u51fa"

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 287
    :cond_2
    const-string v1, "qq"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v1, "\u672a\u767b\u5f55 \u00b7 \u70b9\u51fb\u53f3\u4fa7\u6309\u94ae\u91cd\u65b0\u767b\u5f55"

    if-eqz p2, :cond_5

    .line 288
    :try_start_2
    invoke-virtual {p0, v5, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 289
    const-string p2, "qqUin"

    invoke-interface {p0, p2, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz v2, :cond_4

    .line 290
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_3
    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 291
    :cond_4
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_5
    if-eqz v2, :cond_6

    .line 293
    const-string v1, "\u5df2\u767b\u5f55 \u00b7 \u672c\u5730\u51ed\u636e\u6b63\u5e38"

    :cond_6
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 296
    :catchall_0
    const-string p0, "\u72b6\u6001\u8bfb\u53d6\u5f02\u5e38"

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private static hasRealCookie(Ljava/lang/String;)Z
    .locals 7

    .line 74
    const-string v0, ""

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 75
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 76
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x8

    if-ge v2, v3, :cond_1

    return v1

    .line 77
    :cond_1
    const-string v2, "{"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_5

    .line 79
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 80
    const-string p0, "legacyCookie"

    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 81
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lt p0, v3, :cond_2

    return v4

    .line 82
    :cond_2
    const-string p0, "accounts"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_4

    move v2, v1

    .line 84
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_4

    .line 85
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 87
    const-string v6, "cookie"

    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 88
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lt v5, v3, :cond_3

    return v4

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return v1

    :catchall_0
    return v4

    .line 97
    :cond_5
    const-string v0, "null"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "{}"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    move v1, v4

    :cond_6
    return v1
.end method

.method public static isLoggedIn(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    .line 39
    :try_start_0
    invoke-static {}, Laurabuyfix/HubEnv;->appContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    .line 41
    :cond_0
    const-string v2, "aura.login_vault"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 42
    const-string v3, "qq"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 43
    const-string p0, "ex_qq"

    invoke-interface {v2, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    .line 44
    :cond_1
    const-string p0, "qqCookie"

    invoke-static {v1, p0}, Laurabuyfix/LoginGuard;->readPo3String(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 45
    invoke-static {p0}, Laurabuyfix/LoginGuard;->hasRealCookie(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 46
    :cond_2
    const-string v3, "netease"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 47
    const-string p0, "ex_ne"

    invoke-interface {v2, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_3

    return v0

    .line 48
    :cond_3
    const-string p0, "cookie"

    invoke-static {v1, p0}, Laurabuyfix/LoginGuard;->readPo3String(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 49
    invoke-static {p0}, Laurabuyfix/LoginGuard;->hasRealCookie(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 50
    :cond_4
    const-string v3, "kugou"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 51
    const-string p0, "ex_kg"

    invoke-interface {v2, p0, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_5

    return v0

    .line 52
    :cond_5
    const-string p0, "aura.cloud"

    invoke-virtual {v1, p0, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 53
    const-string v1, "kugouCookie"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 54
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x8

    if-lt p0, v1, :cond_6

    const/4 v0, 0x1

    :catchall_0
    :cond_6
    return v0
.end method

.method private static onKugouSavedRefresh()Ljava/lang/Runnable;
    .locals 1

    .line 270
    new-instance v0, Laurabuyfix/LoginGuard$6;

    invoke-direct {v0}, Laurabuyfix/LoginGuard$6;-><init>()V

    return-object v0
.end method

.method private static readPo3String(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    .line 62
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "w"

    invoke-virtual {v1, v2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 63
    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    .line 65
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "d"

    const-class v3, Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 66
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 67
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-object v0
.end method

.method public static showKugouDialog(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 16

    move-object/from16 v0, p0

    .line 302
    :try_start_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 303
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, -0x80f17

    const/high16 v4, 0x41d00000    # 26.0f

    .line 304
    invoke-static {v3, v4, v0}, Laurabuyfix/LoginGuard;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41b00000    # 22.0f

    .line 305
    invoke-static {v0, v3}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-static {v0, v5}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v3}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {v0, v7}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v1, v4, v6, v3, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 307
    new-instance v3, Landroid/app/Dialog;

    const v4, 0x103000b

    invoke-direct {v3, v0, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 308
    invoke-virtual {v3, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 310
    const-string v4, "\u9177\u72d7\u6982\u5ff5\u7248\u767b\u5f55"

    const v6, -0xdbe0e2

    invoke-static {v0, v4, v7, v6, v2}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 311
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 313
    const-string v4, "\u7c98\u8d34\u9177\u72d7 Cookie\uff08\u542b token\uff09\u5373\u53ef\u7acb\u5373\u751f\u6548\uff1b\u53ef\u5728\u6d4f\u89c8\u5668\u767b\u5f55\u9177\u72d7\u7f51\u9875\u7248\u540e\u590d\u5236\u8bf7\u6c42\u4e2d\u7684 Cookie\u3002"

    const/high16 v7, 0x41480000    # 12.5f

    const v8, -0x858e95

    const/4 v9, 0x0

    invoke-static {v0, v4, v7, v8, v9}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v7, 0x41000000    # 8.0f

    .line 314
    invoke-static {v0, v7}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v0, v8}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v4, v9, v7, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v7, 0x40400000    # 3.0f

    .line 315
    invoke-static {v0, v7}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v4, v7, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 316
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 318
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x41500000    # 13.0f

    .line 319
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setTextSize(F)V

    .line 320
    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setTextColor(I)V

    const v7, -0x57616a

    .line 321
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 322
    const-string v7, "\u7c98\u8d34 Cookie"

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v7, 0x4

    .line 323
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setMinLines(I)V

    const/16 v7, 0x8

    .line 324
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setMaxLines(I)V

    const/16 v7, 0x30

    .line 325
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setGravity(I)V

    const/4 v7, -0x1

    .line 326
    invoke-static {v7, v8, v0}, Laurabuyfix/LoginGuard;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v4, v11}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 327
    invoke-static {v0, v8}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {v0, v12}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v8}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v0, v12}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v4, v11, v13, v8, v14}, Landroid/widget/EditText;->setPadding(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 329
    :try_start_1
    const-string v8, "aura.cloud"

    invoke-virtual {v0, v8, v9}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 330
    const-string v11, "kugouCookie"

    const-string v13, ""

    invoke-interface {v8, v11, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_0

    .line 331
    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 333
    :catchall_0
    :cond_0
    :try_start_2
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 335
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 336
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 337
    const-string v11, "\u53d6\u6d88"

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v0, v11, v13, v6, v2}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    const/16 v14, 0x11

    .line 338
    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setGravity(I)V

    const v15, -0x17212b

    .line 339
    invoke-static {v15, v5, v0}, Laurabuyfix/LoginGuard;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 340
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42200000    # 40.0f

    invoke-static {v0, v12}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v7, v9, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v11, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 341
    const-string v5, "\u4fdd\u5b58"

    invoke-static {v0, v5, v13, v6, v2}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 342
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v5, 0x41a00000    # 20.0f

    .line 343
    invoke-static {v15, v5, v0}, Laurabuyfix/LoginGuard;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 344
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v12}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v5, v9, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x41200000    # 10.0f

    .line 345
    invoke-static {v0, v6}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v5, v6, v9, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 346
    invoke-virtual {v8, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x1

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 348
    invoke-static {v0, v13}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v5, v9, v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 349
    invoke-virtual {v1, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 351
    new-instance v5, Laurabuyfix/LoginGuard$7;

    invoke-direct {v5, v3}, Laurabuyfix/LoginGuard$7;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 352
    new-instance v5, Laurabuyfix/LoginGuard$8;

    move-object/from16 v7, p1

    invoke-direct {v5, v4, v3, v7, v0}, Laurabuyfix/LoginGuard$8;-><init>(Landroid/widget/EditText;Landroid/app/Dialog;Ljava/lang/Runnable;Landroid/content/Context;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 387
    invoke-static {v1}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {v3, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 388
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 390
    :try_start_3
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 392
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 393
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    const/high16 v3, 0x43b20000    # 356.0f

    .line 394
    invoke-static {v0, v3}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v3

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v4, 0x42100000    # 36.0f

    invoke-static {v0, v4}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v2, v0

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 395
    invoke-virtual {v1, v0, v6}, Landroid/view/Window;->setLayout(II)V

    const/16 v0, 0x10

    .line 396
    invoke-virtual {v1, v0}, Landroid/view/Window;->setSoftInputMode(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_0

    .line 399
    :catchall_1
    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u9177\u72d7\u767b\u5f55\u7a97\u53e3"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    :catchall_2
    :cond_1
    :goto_0
    return-void
.end method

.method public static showPanel(Ljava/lang/Runnable;)V
    .locals 16

    move-object/from16 v0, p0

    .line 128
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_0

    .line 129
    new-instance v1, Laurabuyfix/LoginGuard$1;

    invoke-direct {v1, v0}, Laurabuyfix/LoginGuard$1;-><init>(Ljava/lang/Runnable;)V

    invoke-static {v1}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V

    return-void

    .line 132
    :cond_0
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    .line 135
    :cond_1
    new-instance v8, Landroid/app/Dialog;

    const v2, 0x103000b

    invoke-direct {v8, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v9, 0x1

    .line 136
    invoke-virtual {v8, v9}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 137
    invoke-virtual {v8, v9}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 138
    invoke-virtual {v8, v9}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 140
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 141
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 142
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0xc1721

    .line 143
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41e00000    # 28.0f

    .line 144
    invoke-static {v1, v3}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/16 v4, 0x8

    .line 145
    new-array v4, v4, [F

    const/4 v11, 0x0

    aput v3, v4, v11

    aput v3, v4, v9

    const/4 v12, 0x2

    aput v3, v4, v12

    const/4 v5, 0x3

    aput v3, v4, v5

    const/4 v3, 0x4

    const/4 v5, 0x0

    aput v5, v4, v3

    const/4 v3, 0x5

    aput v5, v4, v3

    const/4 v3, 0x6

    aput v5, v4, v3

    const/4 v3, 0x7

    aput v5, v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 146
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41c00000    # 24.0f

    .line 147
    invoke-static {v1, v2}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v1, v4}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v1, v2}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-static {v1, v5}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v10, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 149
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 151
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, -0x2d3842

    const/high16 v5, 0x40000000    # 2.0f

    .line 152
    invoke-static {v4, v5, v1}, Laurabuyfix/LoginGuard;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 153
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v1, v6}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {v1, v7}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-direct {v4, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/4 v14, -0x1

    invoke-direct {v3, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 155
    invoke-static {v1, v5}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v1, v5}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v11, v4, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 156
    invoke-virtual {v10, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 159
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 160
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 161
    const-string v3, "\u4e09\u5e73\u53f0\u767b\u5f55\u72b6\u6001"

    const v15, -0xdbe0e2

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v1, v3, v6, v15, v9}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 162
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v11, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    const-string v3, "\u2715"

    const/high16 v4, 0x41980000    # 19.0f

    const v5, -0x858e95

    invoke-static {v1, v3, v4, v5, v11}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x11

    .line 164
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 165
    new-instance v4, Laurabuyfix/LoginGuard$2;

    invoke-direct {v4, v8}, Laurabuyfix/LoginGuard$2;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42080000    # 34.0f

    invoke-static {v1, v6}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v1, v6}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v4, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    const-string v2, "\u81ea\u52a8\u4fdd\u6301\u767b\u5f55\u5df2\u5f00\u542f\uff1b\u51fa\u73b0\u51ed\u636e\u5931\u6548\u65f6\u53ef\u76f4\u63a5\u5728\u6b64\u91cd\u767b"

    const/high16 v3, 0x41500000    # 13.0f

    invoke-static {v1, v2, v3, v5, v11}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 170
    invoke-static {v1, v7}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v1, v4}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v11, v3, v11, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 171
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 174
    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 175
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    const-string v4, "qq"

    const-string v5, "QQ \u97f3\u4e50"

    const/4 v7, 0x0

    move-object v2, v1

    move-object v3, v13

    const/16 v6, 0x11

    move v12, v6

    const/high16 v11, 0x41a00000    # 20.0f

    move-object v6, v8

    invoke-static/range {v2 .. v7}, Laurabuyfix/LoginGuard;->addPlatRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/app/Dialog;Z)V

    .line 178
    invoke-static {v1, v13}, Laurabuyfix/LoginGuard;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    .line 179
    const-string v4, "kugou"

    const-string v5, "\u9177\u72d7\u6982\u5ff5\u7248"

    const/4 v7, 0x0

    move-object v2, v1

    move-object v3, v13

    move-object v6, v8

    invoke-static/range {v2 .. v7}, Laurabuyfix/LoginGuard;->addPlatRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/app/Dialog;Z)V

    .line 180
    invoke-static {v1, v13}, Laurabuyfix/LoginGuard;->addDivider(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    .line 181
    const-string v4, "netease"

    const-string v5, "\u7f51\u6613\u4e91\u97f3\u4e50"

    const/4 v7, 0x0

    move-object v2, v1

    move-object v3, v13

    move-object v6, v8

    invoke-static/range {v2 .. v7}, Laurabuyfix/LoginGuard;->addPlatRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/app/Dialog;Z)V

    .line 183
    const-string v2, "\u5b8c\u6210"

    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {v1, v2, v3, v15, v9}, Laurabuyfix/LoginGuard;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 184
    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setGravity(I)V

    const v3, -0x17212b

    const/high16 v4, 0x41b80000    # 23.0f

    .line 185
    invoke-static {v3, v4, v1}, Laurabuyfix/LoginGuard;->bg(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 186
    new-instance v3, Laurabuyfix/LoginGuard$3;

    invoke-direct {v3, v8}, Laurabuyfix/LoginGuard$3;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 187
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42380000    # 46.0f

    invoke-static {v1, v4}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 188
    invoke-static {v1, v11}, Laurabuyfix/LoginGuard;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 189
    invoke-virtual {v10, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 191
    invoke-static {v10}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V
    invoke-virtual {v8, v10}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 192
    new-instance v1, Laurabuyfix/LoginGuard$4;

    invoke-direct {v1, v0}, Laurabuyfix/LoginGuard$4;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v8, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 197
    invoke-virtual {v8}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 199
    :try_start_1
    invoke-virtual {v8}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 201
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x2

    .line 202
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 203
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x50

    .line 204
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 205
    iput v14, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v2, -0x2

    .line 206
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    const v3, 0x3ec28f5c    # 0.38f

    .line 207
    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 208
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 209
    invoke-virtual {v0, v14, v2}, Landroid/view/Window;->setLayout(II)V

    goto :goto_0

    .line 213
    :catchall_0
    const-string v0, "\u65e0\u6cd5\u6253\u5f00\u767b\u5f55\u72b6\u6001\u9762\u677f"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_2
    :goto_0
    return-void
.end method

.method public static summaryLine()Ljava/lang/String;
    .locals 4

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "QQ "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "qq"

    invoke-static {v1}, Laurabuyfix/LoginGuard;->isLoggedIn(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "\u5df2\u767b\u5f55"

    const-string v3, "\u672a\u767b\u5f55"

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u9177\u72d7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    const-string v1, "kugou"

    invoke-static {v1}, Laurabuyfix/LoginGuard;->isLoggedIn(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v1, v2

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u7f51\u6613\u4e91 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    const-string v1, "netease"

    invoke-static {v1}, Laurabuyfix/LoginGuard;->isLoggedIn(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    move-object v2, v3

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 111
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 112
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 114
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 115
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

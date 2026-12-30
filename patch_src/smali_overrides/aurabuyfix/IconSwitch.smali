.class public final Laurabuyfix/IconSwitch;
.super Ljava/lang/Object;
.source "IconSwitch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/IconSwitch$OptionClick;,
        Laurabuyfix/IconSwitch$RowClick;
    }
.end annotation


# static fields
.field private static final COMP_DARK:Ljava/lang/String; = "btm.m.auraplayer.LauncherDark"

.field private static final COMP_DEFAULT:Ljava/lang/String; = "btm.m.auraplayer.LauncherDefault"

.field private static final C_BORDER:J = 0xffe6e2f0L

.field private static final C_BTN_BG:J = 0xfff0eef6L

.field private static final C_CARD:J = 0xffffffffL

.field private static final C_HINT:J = 0xffa49eb8L

.field private static final C_STATUS:J = 0xff4b465eL

.field private static final C_SUB:J = 0xff7d7892L

.field private static final C_TEXT:J = 0xff262238L

.field private static final KEY_STYLE:Ljava/lang/String; = "style"

.field private static final MAIN:Landroid/os/Handler;

.field private static final PREFS:Ljava/lang/String; = "aurabuyfix_icon"

.field private static final STYLE_AUTO:Ljava/lang/String; = "auto"

.field private static final STYLE_DARK:Ljava/lang/String; = "dark"

.field private static final STYLE_DEFAULT:Ljava/lang/String; = "default"

.field private static volatile sApp:Landroid/content/Context; = null

.field private static volatile sChooserDialog:Landroid/app/Dialog; = null

.field private static volatile sConfirmDialog:Landroid/app/Dialog; = null

.field private static volatile sInForeground:Z = true

.field private static volatile sInited:Z = false

.field private static volatile sStartedActivities:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 45
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/IconSwitch;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 25
    invoke-static {}, Laurabuyfix/IconSwitch;->evaluate()V

    return-void
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .locals 1

    .line 25
    sget-object v0, Laurabuyfix/IconSwitch;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1000(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-static {p0, p1}, Laurabuyfix/IconSwitch;->showConfirm(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-static {p0}, Laurabuyfix/IconSwitch;->apply(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200()Landroid/app/Dialog;
    .locals 1

    .line 25
    sget-object v0, Laurabuyfix/IconSwitch;->sConfirmDialog:Landroid/app/Dialog;

    return-object v0
.end method

.method static synthetic access$200()Z
    .locals 1

    .line 25
    sget-boolean v0, Laurabuyfix/IconSwitch;->sInForeground:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 25
    sput-boolean p0, Laurabuyfix/IconSwitch;->sInForeground:Z

    return p0
.end method

.method static synthetic access$300()I
    .locals 1

    .line 25
    sget v0, Laurabuyfix/IconSwitch;->sStartedActivities:I

    return v0
.end method

.method static synthetic access$302(I)I
    .locals 0

    .line 25
    sput p0, Laurabuyfix/IconSwitch;->sStartedActivities:I

    return p0
.end method

.method static synthetic access$308()I
    .locals 2

    .line 25
    sget v0, Laurabuyfix/IconSwitch;->sStartedActivities:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Laurabuyfix/IconSwitch;->sStartedActivities:I

    return v0
.end method

.method static synthetic access$310()I
    .locals 2

    .line 25
    sget v0, Laurabuyfix/IconSwitch;->sStartedActivities:I

    add-int/lit8 v1, v0, -0x1

    sput v1, Laurabuyfix/IconSwitch;->sStartedActivities:I

    return v0
.end method

.method static synthetic access$400()V
    .locals 0

    .line 25
    invoke-static {}, Laurabuyfix/IconSwitch;->showChooser()V

    return-void
.end method

.method static synthetic access$500()Landroid/content/Context;
    .locals 1

    .line 25
    invoke-static {}, Laurabuyfix/IconSwitch;->dialogCtx()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$600()Landroid/app/Dialog;
    .locals 1

    .line 25
    sget-object v0, Laurabuyfix/IconSwitch;->sChooserDialog:Landroid/app/Dialog;

    return-object v0
.end method

.method static synthetic access$700()Landroid/content/SharedPreferences;
    .locals 1

    .line 25
    invoke-static {}, Laurabuyfix/IconSwitch;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$800(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 25
    invoke-static {p0}, Laurabuyfix/IconSwitch;->desiredStyleFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Ljava/lang/String;)Z
    .locals 0

    .line 25
    invoke-static {p0}, Laurabuyfix/IconSwitch;->appliedMatches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static appliedMatches(Ljava/lang/String;)Z
    .locals 3

    .line 137
    sget-object v0, Laurabuyfix/IconSwitch;->sApp:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 138
    const-string v1, "dark"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 139
    invoke-static {p0}, Laurabuyfix/IconSwitch;->comp(Z)Landroid/content/ComponentName;

    move-result-object v1

    xor-int/lit8 v2, p0, 0x1

    invoke-static {v0, v1, v2}, Laurabuyfix/IconSwitch;->isEnabled(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    xor-int/lit8 v1, p0, 0x1

    invoke-static {v1}, Laurabuyfix/IconSwitch;->comp(Z)Landroid/content/ComponentName;

    move-result-object v1

    invoke-static {v0, v1, p0}, Laurabuyfix/IconSwitch;->isEnabled(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;Z)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static apply(Ljava/lang/String;)V
    .locals 5

    .line 162
    sget-object v0, Laurabuyfix/IconSwitch;->sApp:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 165
    const-string v1, "dark"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_0

    .line 166
    invoke-static {v4}, Laurabuyfix/IconSwitch;->comp(Z)Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1, v4, v4}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    .line 167
    invoke-static {v3}, Laurabuyfix/IconSwitch;->comp(Z)Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    goto :goto_0

    .line 169
    :cond_0
    invoke-static {v3}, Laurabuyfix/IconSwitch;->comp(Z)Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1, v4, v4}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    .line 170
    invoke-static {v4}, Laurabuyfix/IconSwitch;->comp(Z)Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    .line 173
    :goto_0
    :try_start_0
    invoke-static {}, Laurabuyfix/IconSwitch;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "applied"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static buildConfirmBody(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 10

    .line 277
    invoke-static {p0}, Laurabuyfix/IconSwitch;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41680000    # 14.5f

    const v2, -0xd9ddc8

    .line 278
    const-string v3, "\u5207\u6362\u540e\u5e94\u7528\u4f1a\u88ab\u91cd\u65b0\u52a0\u8f7d\uff0c\u6b63\u5728\u64ad\u653e\u7684\u97f3\u4e50\u4f1a\u4e2d\u65ad\u3002\u786e\u8ba4\u5207\u6362\uff1f"

    invoke-static {p0, v3, v1, v2}, Laurabuyfix/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x40800000    # 4.0f

    .line 279
    invoke-static {p0, v2}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f8ccccd    # 1.1f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 280
    invoke-static {p0, v2}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v8

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v3 .. v8}, Laurabuyfix/IconSwitch;->lpMatch(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 283
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, 0x800015

    .line 284
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 285
    const-string v2, "\u53d6\u6d88"

    invoke-static {p0, v2}, Laurabuyfix/NativeUi;->pillBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 286
    new-instance v3, Laurabuyfix/IconSwitch$3;

    invoke-direct {v3}, Laurabuyfix/IconSwitch$3;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 291
    const-string v3, "\u786e\u8ba4\u5207\u6362"

    invoke-static {p0, v3}, Laurabuyfix/NativeUi;->pillBtn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 292
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 293
    new-instance v4, Laurabuyfix/IconSwitch$4;

    invoke-direct {v4, p1}, Laurabuyfix/IconSwitch$4;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 p1, 0x41200000    # 10.0f

    .line 305
    invoke-static {p0, p1}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, 0x0

    const/4 v4, -0x2

    const/4 v5, -0x2

    invoke-static/range {v4 .. v9}, Laurabuyfix/IconSwitch;->lpMatch(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v8, 0x0

    .line 306
    invoke-static/range {v4 .. v9}, Laurabuyfix/IconSwitch;->lpMatch(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v1, v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, -0x1

    .line 307
    invoke-static/range {v4 .. v9}, Laurabuyfix/IconSwitch;->lpMatch(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static comp(Z)Landroid/content/ComponentName;
    .locals 2

    .line 124
    new-instance v0, Landroid/content/ComponentName;

    sget-object v1, Laurabuyfix/IconSwitch;->sApp:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    if-eqz p0, :cond_0

    const-string p0, "btm.m.auraplayer.LauncherDark"

    goto :goto_0

    :cond_0
    const-string p0, "btm.m.auraplayer.LauncherDefault"

    :goto_0
    invoke-direct {v0, v1, p0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static desiredStyleFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 118
    const-string v0, "default"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 119
    :cond_0
    const-string v1, "dark"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-object v1

    .line 120
    :cond_1
    invoke-static {}, Laurabuyfix/IconSwitch;->nightNow()Z

    move-result p0

    if-eqz p0, :cond_2

    move-object v0, v1

    :cond_2
    return-object v0
.end method

.method private static dialogCtx()Landroid/content/Context;
    .locals 2

    .line 191
    invoke-static {}, Laurabuyfix/HubEnv;->dialogContext()Landroid/content/Context;

    move-result-object v0

    .line 192
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    return-object v0

    .line 193
    :cond_0
    invoke-static {}, Laurabuyfix/HubEnv;->topActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static evaluate()V
    .locals 2

    .line 153
    :try_start_0
    invoke-static {}, Laurabuyfix/IconSwitch;->stylePref()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/IconSwitch;->desiredStyleFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-static {v0}, Laurabuyfix/IconSwitch;->appliedMatches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 156
    :cond_0
    sget-boolean v1, Laurabuyfix/IconSwitch;->sInForeground:Z

    if-nez v1, :cond_2

    sget v1, Laurabuyfix/IconSwitch;->sStartedActivities:I

    if-gtz v1, :cond_2

    invoke-static {}, Laurabuyfix/IconSwitch;->isMusicPlaying()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 157
    :cond_1
    invoke-static {v0}, Laurabuyfix/IconSwitch;->apply(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static isEnabled(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;Z)Z
    .locals 0

    .line 128
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    return p1

    :cond_0
    const/4 p1, 0x2

    if-eq p0, p1, :cond_2

    const/4 p1, 0x3

    if-eq p0, p1, :cond_2

    const/4 p1, 0x4

    if-ne p0, p1, :cond_1

    goto :goto_0

    :cond_1
    return p2

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isMusicPlaying()Z
    .locals 3

    const/4 v0, 0x0

    .line 144
    :try_start_0
    sget-object v1, Laurabuyfix/IconSwitch;->sApp:Landroid/content/Context;

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    if-eqz v1, :cond_0

    .line 145
    invoke-virtual {v1}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method private static lpMatch(IIIIII)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 205
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 206
    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method private static nightNow()Z
    .locals 3

    const/4 v0, 0x0

    .line 110
    :try_start_0
    sget-object v1, Laurabuyfix/IconSwitch;->sApp:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    .line 111
    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method public static declared-synchronized onAppCreate(Landroid/app/Application;)V
    .locals 2

    const-class v0, Laurabuyfix/IconSwitch;

    monitor-enter v0

    .line 51
    :try_start_0
    sget-boolean v1, Laurabuyfix/IconSwitch;->sInited:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 52
    :try_start_1
    sput-boolean v1, Laurabuyfix/IconSwitch;->sInited:Z

    .line 53
    invoke-virtual {p0}, Landroid/app/Application;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Laurabuyfix/IconSwitch;->sApp:Landroid/content/Context;

    const/4 v1, 0x0

    .line 55
    sput-boolean v1, Laurabuyfix/IconSwitch;->sInForeground:Z

    .line 56
    new-instance v1, Laurabuyfix/IconSwitch$1;

    invoke-direct {v1}, Laurabuyfix/IconSwitch$1;-><init>()V

    invoke-virtual {p0, v1}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 70
    new-instance v1, Laurabuyfix/IconSwitch$2;

    invoke-direct {v1}, Laurabuyfix/IconSwitch$2;-><init>()V

    invoke-virtual {p0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 94
    :catchall_0
    monitor-exit v0

    return-void
.end method

.method private static optionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 15

    move-object v0, p0

    .line 230
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 231
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 232
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 233
    invoke-static {p0, v3}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    .line 234
    invoke-static {p0, v5}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v5}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v4, v6, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz p3, :cond_0

    const v4, -0xf110a

    goto :goto_0

    :cond_0
    const/4 v4, -0x1

    .line 236
    :goto_0
    invoke-static {p0, v3}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {p0, v5}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    const v7, -0x191d10

    .line 235
    invoke-static {v4, v3, v6, v7}, Laurabuyfix/NativeUi;->boxBg(IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 238
    invoke-static {p0}, Laurabuyfix/IconSwitch;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    const v4, -0xd9ddc8

    const/high16 v6, 0x41700000    # 15.0f

    move-object/from16 v7, p1

    .line 239
    invoke-static {p0, v7, v6, v4}, Laurabuyfix/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 240
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v7, 0x41480000    # 12.5f

    const v8, -0x82876e

    move-object/from16 v9, p2

    .line 241
    invoke-static {p0, v9, v7, v8}, Laurabuyfix/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    const/high16 v8, 0x40400000    # 3.0f

    .line 242
    invoke-static {p0, v8}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v14

    const/4 v9, -0x1

    const/4 v10, -0x2

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v9 .. v14}, Laurabuyfix/IconSwitch;->lpMatch(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    .line 243
    invoke-virtual {v3, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 245
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v4, v2, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 246
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_1

    .line 248
    const-string v2, "\u25cf"

    goto :goto_1

    :cond_1
    const-string v2, "\u25cb"

    :goto_1
    if-eqz p3, :cond_2

    const-wide v3, 0xff4b465eL

    goto :goto_2

    :cond_2
    const-wide v3, 0xffa49eb8L

    :goto_2
    long-to-int v3, v3

    invoke-static {p0, v2, v6, v3}, Laurabuyfix/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 249
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v2, p4

    .line 250
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 251
    invoke-static {p0, v2}, Laurabuyfix/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v8

    const/4 v3, -0x1

    const/4 v4, -0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v3 .. v8}, Laurabuyfix/IconSwitch;->lpMatch(IIIIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 97
    sget-object v0, Laurabuyfix/IconSwitch;->sApp:Landroid/content/Context;

    const-string v1, "aurabuyfix_icon"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static showChooser()V
    .locals 7

    .line 211
    invoke-static {}, Laurabuyfix/IconSwitch;->dialogCtx()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    .line 212
    const-string v0, "\u8bf7\u56de\u5230\u5e94\u7528\u754c\u9762\u540e\u518d\u5207\u6362\u684c\u9762\u56fe\u6807"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    return-void

    .line 213
    :cond_0
    invoke-static {v0}, Laurabuyfix/IconSwitch;->vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 214
    invoke-static {}, Laurabuyfix/IconSwitch;->stylePref()Ljava/lang/String;

    move-result-object v2

    .line 217
    const-string v3, "auto"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    new-instance v5, Laurabuyfix/IconSwitch$OptionClick;

    invoke-direct {v5, v3}, Laurabuyfix/IconSwitch$OptionClick;-><init>(Ljava/lang/String;)V

    .line 216
    const-string v3, "\u81ea\u52a8\u8ddf\u968f\u7cfb\u7edf"

    const-string v6, "\u6309\u7cfb\u7edf\u6df1\u8272\u6a21\u5f0f\u5207\u6362\uff0c\u540e\u53f0\u4e14\u65e0\u64ad\u653e\u65f6\u751f\u6548"

    invoke-static {v0, v3, v6, v4, v5}, Laurabuyfix/IconSwitch;->optionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    const-string v3, "default"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    new-instance v5, Laurabuyfix/IconSwitch$OptionClick;

    invoke-direct {v5, v3}, Laurabuyfix/IconSwitch$OptionClick;-><init>(Ljava/lang/String;)V

    .line 218
    const-string v3, "\u9ed8\u8ba4\uff08\u6d45\u8272\u5e95\uff09"

    const-string v6, "\u767d\u5e95\u6d45\u84dd\u6e10\u53d8\u97f3\u7b26\uff0c\u63a8\u8350\u4fdd\u6301\u684c\u9762\u4e00\u81f4\u6027"

    invoke-static {v0, v3, v6, v4, v5}, Laurabuyfix/IconSwitch;->optionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 221
    const-string v3, "dark"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    new-instance v4, Laurabuyfix/IconSwitch$OptionClick;

    invoke-direct {v4, v3}, Laurabuyfix/IconSwitch$OptionClick;-><init>(Ljava/lang/String;)V

    .line 220
    const-string v3, "\u6df1\u8272\uff08\u6df1\u7070\u5e95\uff09"

    const-string v5, "\u6df1\u7070\u9ed1\u5e95\u540c\u6b3e\u97f3\u7b26\uff0c\u9002\u914d\u6df1\u8272\u684c\u9762\u58c1\u7eb8"

    invoke-static {v0, v3, v5, v2, v4}, Laurabuyfix/IconSwitch;->optionRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    const-string v2, "\u684c\u9762\u56fe\u6807"

    const/4 v3, 0x1

    invoke-static {v0, v2, v1, v3}, Laurabuyfix/NativeUi;->showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object v0

    sput-object v0, Laurabuyfix/IconSwitch;->sChooserDialog:Landroid/app/Dialog;

    return-void
.end method

.method private static showConfirm(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 273
    invoke-static {p0, p1}, Laurabuyfix/IconSwitch;->buildConfirmBody(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "\u5207\u6362\u684c\u9762\u56fe\u6807"

    invoke-static {p0, v1, p1, v0}, Laurabuyfix/NativeUi;->showLightDialog(Landroid/content/Context;Ljava/lang/String;Landroid/widget/LinearLayout;Z)Landroid/app/Dialog;

    move-result-object p0

    sput-object p0, Laurabuyfix/IconSwitch;->sConfirmDialog:Landroid/app/Dialog;

    return-void
.end method

.method private static stylePref()Ljava/lang/String;
    .locals 3

    .line 102
    const-string v0, "auto"

    :try_start_0
    invoke-static {}, Laurabuyfix/IconSwitch;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "style"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 103
    const-string v2, "default"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "dark"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    :cond_0
    return-object v1

    :catchall_0
    :cond_1
    return-object v0
.end method

.method public static summary()Ljava/lang/String;
    .locals 2

    .line 178
    invoke-static {}, Laurabuyfix/IconSwitch;->stylePref()Ljava/lang/String;

    move-result-object v0

    .line 179
    const-string v1, "default"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "\u9ed8\u8ba4"

    return-object v0

    .line 180
    :cond_0
    const-string v1, "dark"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "\u6df1\u8272"

    return-object v0

    .line 181
    :cond_1
    const-string v0, "\u81ea\u52a8\u8ddf\u968f\u7cfb\u7edf"

    return-object v0
.end method

.method private static vertical(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 199
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 200
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

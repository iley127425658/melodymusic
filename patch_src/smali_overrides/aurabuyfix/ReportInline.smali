.class public final Laurabuyfix/ReportInline;
.super Ljava/lang/Object;
.source "ReportInline.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/ReportInline$HostFrame;,
        Laurabuyfix/ReportInline$CardTapTouchListener;,
        Laurabuyfix/ReportInline$CardInlineBox;,
        Laurabuyfix/ReportInline$ChevronView;
    }
.end annotation


# static fields
.field private static final DURATION:J = 0x168L

.field private static final EASE:Landroid/view/animation/Interpolator;

.field private static final GROUP_KEY:I = 0x51a10003

.field private static final MAIN:Landroid/os/Handler;

.field private static final TAG:Ljava/lang/String; = "AuraReportInline"

.field private static sBoxRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Laurabuyfix/ReportInline$CardInlineBox;",
            ">;"
        }
    .end annotation
.end field

.field private static sHostRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Laurabuyfix/ReportInline$HostFrame;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 50
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Laurabuyfix/ReportInline;->MAIN:Landroid/os/Handler;

    .line 53
    sget-object v0, Laurabuyfix/ReportUi;->APPLE_EASE:Landroid/view/animation/PathInterpolator;

    sput-object v0, Laurabuyfix/ReportInline;->EASE:Landroid/view/animation/Interpolator;

    .line 55
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/ReportInline;->sBoxRef:Ljava/lang/ref/WeakReference;

    .line 56
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Laurabuyfix/ReportInline;->sHostRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 48
    sget-object v0, Laurabuyfix/ReportInline;->sBoxRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 48
    sput-object p0, Laurabuyfix/ReportInline;->sBoxRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/Context;F)I
    .locals 0

    .line 48
    invoke-static {p0, p1}, Laurabuyfix/ReportInline;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static synthetic access$200(Landroid/content/Context;)Landroid/app/Activity;
    .locals 0

    .line 48
    invoke-static {p0}, Laurabuyfix/ReportInline;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$302(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 48
    sput-object p0, Laurabuyfix/ReportInline;->sHostRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$600()V
    .locals 0

    .line 48
    invoke-static {}, Laurabuyfix/ReportInline;->openLegacyActivity()V

    return-void
.end method

.method static synthetic access$800()Landroid/view/animation/Interpolator;
    .locals 1

    .line 48
    sget-object v0, Laurabuyfix/ReportInline;->EASE:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public static cardMod(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    return-object p0
.end method

.method private static colorsOf(Landroid/content/Context;)[I
    .locals 6

    .line 126
    invoke-static {p0}, Laurabuyfix/ReportUi;->darkOf(Landroid/content/Context;)Z

    move-result p0

    .line 127
    invoke-static {p0}, Laurabuyfix/AuraUiKit;->textPrimary(Z)I

    move-result v0

    .line 128
    invoke-static {p0}, Laurabuyfix/AuraUiKit;->textSecondary(Z)I

    move-result v1

    .line 129
    invoke-static {p0}, Laurabuyfix/AuraUiKit;->accent(Z)I

    move-result v2

    .line 130
    invoke-static {p0}, Laurabuyfix/AuraUiKit;->divider(Z)I

    move-result v3

    const/4 v4, 0x5

    new-array v4, v4, [I

    const/4 v5, 0x0

    aput v0, v4, v5

    const/4 v0, 0x1

    aput v1, v4, v0

    const/4 v0, 0x2

    aput v2, v4, v0

    const/4 v0, 0x3

    aput v3, v4, v0

    const/4 v0, 0x4

    aput p0, v4, v0

    return-object v4
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 122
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

.method private static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0x10

    if-ge v0, v2, :cond_1

    .line 102
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 103
    :cond_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static openLegacyActivity()V
    .locals 3

    .line 111
    :try_start_0
    invoke-static {}, Laurabuyfix/Bridge;->getAppContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    .line 112
    sget-object v0, Laurabuyfix/ReportInline;->sHostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v0, Laurabuyfix/ReportInline;->sHostRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {v0}, Laurabuyfix/ReportInline$HostFrame;->getContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    if-nez v0, :cond_2

    return-void

    .line 114
    :cond_2
    invoke-static {}, Laurabuyfix/ReportData;->refreshRecords()V

    .line 115
    new-instance v1, Landroid/content/Intent;

    const-string v2, "btm.m.auraplayer.qqbuy.ReportActivity"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x10000000

    .line 116
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 117
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static render(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 95
    invoke-static {p1}, Laurabuyfix/ReportInline;->renderInCard(Ljava/lang/Object;)V

    return-void
.end method

.method public static renderInCard(Ljava/lang/Object;)V
    .locals 2

    .line 63
    :try_start_0
    new-instance v0, Laurabuyfix/ReportInline$1;

    invoke-direct {v0, p0}, Laurabuyfix/ReportInline$1;-><init>(Ljava/lang/Object;)V

    const v1, 0x51a10003

    invoke-static {p0, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "AuraReportInline"

    const-string v1, "renderInCard err"

    .line 83
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static textView(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 135
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 136
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 138
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x1

    .line 139
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 140
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    if-eqz p4, :cond_0

    .line 141
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

.method public static toggle()V
    .locals 0

    .line 88
    invoke-static {}, Laurabuyfix/ReportNav;->open()V

    return-void
.end method

.class public final Laurabuyfix/LikePlRoutePage;
.super Ljava/lang/Object;
.source "LikePlRoutePage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Laurabuyfix/LikePlRoutePage$LikeBox;
    }
.end annotation


# static fields
.field private static final GROUP_KEY:I = 0x46b70029

.field private static final TAG:Ljava/lang/String; = "AuraLikePlRoute"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 11
    invoke-static {p0, p1}, Laurabuyfix/LikePlRoutePage;->renderInner(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;)Landroid/app/Activity;
    .locals 0

    .line 11
    invoke-static {p0}, Laurabuyfix/LikePlRoutePage;->findActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method private static findActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 3

    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    add-int/lit8 v1, v0, 0x1

    const/16 v2, 0x10

    if-ge v0, v2, :cond_1

    .line 49
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 50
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

.method public static render(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    const/4 p0, 0x1

    .line 18
    invoke-static {p0}, Laurabuyfix/Bridge;->setLikePlPageActive(Z)V

    .line 20
    :try_start_0
    new-instance p0, Laurabuyfix/LikePlRoutePage$1;

    invoke-direct {p0, p2, p3}, Laurabuyfix/LikePlRoutePage$1;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const p1, 0x46b70029

    invoke-static {p3, p1, p0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "AuraLikePlRoute"

    const-string p2, "render err"

    .line 26
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private static renderInner(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 31
    new-instance v0, Laurabuyfix/LikePlRoutePage$2;

    invoke-direct {v0, p0}, Laurabuyfix/LikePlRoutePage$2;-><init>(Ljava/lang/Object;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object p0

    .line 39
    new-instance v0, Laurabuyfix/LikePlRoutePage$3;

    invoke-direct {v0}, Laurabuyfix/LikePlRoutePage$3;-><init>()V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 42
    invoke-static {v1}, Laurabuyfix/CRef;->fillMaxS(F)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p0, v1, v0, p1, v2}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void
.end method

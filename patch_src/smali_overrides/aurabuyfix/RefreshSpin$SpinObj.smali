.class final Laurabuyfix/RefreshSpin$SpinObj;
.super Ljava/lang/Object;
.source "RefreshSpin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/RefreshSpin;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SpinObj"
.end annotation


# instance fields
.field anim:Landroid/animation/ValueAnimator;

.field deg:F

.field lastOrigMod:Ljava/lang/Object;

.field volatile origOnClick:Ljava/lang/Object;

.field final rotBlock:Ljava/lang/Object;

.field final state:Ljava/lang/Object;

.field final wrappedClick:Ljava/lang/Object;

.field wrappedMod:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 36
    iput-object p1, p0, Laurabuyfix/RefreshSpin$SpinObj;->lastOrigMod:Ljava/lang/Object;

    .line 37
    iput-object p1, p0, Laurabuyfix/RefreshSpin$SpinObj;->wrappedMod:Ljava/lang/Object;

    .line 39
    iput-object p1, p0, Laurabuyfix/RefreshSpin$SpinObj;->anim:Landroid/animation/ValueAnimator;

    const/4 p1, 0x0

    .line 40
    iput p1, p0, Laurabuyfix/RefreshSpin$SpinObj;->deg:F

    .line 43
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/CRef;->mutableState(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Laurabuyfix/RefreshSpin$SpinObj;->state:Ljava/lang/Object;

    const-string p1, "ck2"

    .line 44
    invoke-static {p1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "D"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/RefreshSpin;->access$002(Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;

    const-string p1, "t97"

    .line 45
    invoke-static {p1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v0, "kf4"

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "nc2"

    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "z"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/RefreshSpin;->access$102(Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;

    const-string p1, "lc2"

    .line 46
    invoke-static {p1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-string v1, "a"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/RefreshSpin;->access$202(Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;

    .line 48
    new-instance p1, Laurabuyfix/RefreshSpin$SpinObj$1;

    invoke-direct {p1, p0}, Laurabuyfix/RefreshSpin$SpinObj$1;-><init>(Laurabuyfix/RefreshSpin$SpinObj;)V

    invoke-static {p1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Laurabuyfix/RefreshSpin$SpinObj;->rotBlock:Ljava/lang/Object;

    .line 56
    new-instance p1, Laurabuyfix/RefreshSpin$SpinObj$2;

    invoke-direct {p1, p0}, Laurabuyfix/RefreshSpin$SpinObj$2;-><init>(Laurabuyfix/RefreshSpin$SpinObj;)V

    invoke-static {p1}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Laurabuyfix/RefreshSpin$SpinObj;->wrappedClick:Ljava/lang/Object;

    return-void
.end method

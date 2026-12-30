.class Laurabuyfix/RefreshSpin$SpinObj$1;
.super Ljava/lang/Object;
.source "RefreshSpin.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/RefreshSpin$SpinObj;-><init>(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/RefreshSpin$SpinObj;


# direct methods
.method constructor <init>(Laurabuyfix/RefreshSpin$SpinObj;)V
    .locals 0

    .line 48
    iput-object p1, p0, Laurabuyfix/RefreshSpin$SpinObj$1;->this$0:Laurabuyfix/RefreshSpin$SpinObj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 50
    iget-object p0, p0, Laurabuyfix/RefreshSpin$SpinObj$1;->this$0:Laurabuyfix/RefreshSpin$SpinObj;

    iget-object p0, p0, Laurabuyfix/RefreshSpin$SpinObj;->state:Ljava/lang/Object;

    invoke-static {p0}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 51
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 52
    invoke-static {}, Laurabuyfix/RefreshSpin;->access$000()Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    :cond_1
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.class Laurabuyfix/RefreshSpin$SpinObj$2;
.super Ljava/lang/Object;
.source "RefreshSpin.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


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

    .line 56
    iput-object p1, p0, Laurabuyfix/RefreshSpin$SpinObj$2;->this$0:Laurabuyfix/RefreshSpin$SpinObj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 58
    iget-object v0, p0, Laurabuyfix/RefreshSpin$SpinObj$2;->this$0:Laurabuyfix/RefreshSpin$SpinObj;

    iget-object v0, v0, Laurabuyfix/RefreshSpin$SpinObj;->origOnClick:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 60
    :try_start_0
    invoke-static {}, Laurabuyfix/RefreshSpin;->access$200()Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    :catchall_0
    :cond_0
    iget-object p0, p0, Laurabuyfix/RefreshSpin$SpinObj$2;->this$0:Laurabuyfix/RefreshSpin$SpinObj;

    invoke-static {p0}, Laurabuyfix/RefreshSpin;->access$300(Laurabuyfix/RefreshSpin$SpinObj;)V

    .line 63
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

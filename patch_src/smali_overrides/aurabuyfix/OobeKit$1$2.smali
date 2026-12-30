.class Laurabuyfix/OobeKit$1$2;
.super Ljava/lang/Object;
.source "OobeKit.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeKit$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeKit$1;


# direct methods
.method constructor <init>(Laurabuyfix/OobeKit$1;)V
    .registers 2

    .line 73
    iput-object p1, p0, Laurabuyfix/OobeKit$1$2;->this$0:Laurabuyfix/OobeKit$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 76
    :try_start_0
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_d

    .line 77
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    # invokes: Laurabuyfix/OobeKit;->mountOverlay(Landroid/content/Context;)V
    invoke-static {p1}, Laurabuyfix/OobeKit;->access$100(Landroid/content/Context;)V

    .line 79
    :cond_d
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    return-object p1

    .line 80
    :catchall_12
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

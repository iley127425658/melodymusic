.class Laurabuyfix/OobeKit$1$1;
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

    .line 52
    iput-object p1, p0, Laurabuyfix/OobeKit$1$1;->this$0:Laurabuyfix/OobeKit$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 54
    instance-of v0, p1, Landroid/content/Context;

    if-eqz v0, :cond_7

    check-cast p1, Landroid/content/Context;

    goto :goto_b

    :cond_7
    invoke-static {}, Laurabuyfix/MotionFx;->topActivity()Landroid/app/Activity;

    move-result-object p1

    :goto_b
    if-nez p1, :cond_15

    .line 55
    iget-object p1, p0, Laurabuyfix/OobeKit$1$1;->this$0:Laurabuyfix/OobeKit$1;

    iget-object p1, p1, Laurabuyfix/OobeKit$1;->val$model:Ljava/lang/Object;

    # invokes: Laurabuyfix/OobeKit;->modelContext(Ljava/lang/Object;)Landroid/content/Context;
    invoke-static {p1}, Laurabuyfix/OobeKit;->access$000(Ljava/lang/Object;)Landroid/content/Context;

    move-result-object p1

    .line 56
    :cond_15
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 57
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 58
    const-string v1, "slot anchor created"

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 59
    new-instance v1, Laurabuyfix/OobeKit$1$1$1;

    invoke-direct {v1, p0}, Laurabuyfix/OobeKit$1$1$1;-><init>(Laurabuyfix/OobeKit$1$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 69
    # invokes: Laurabuyfix/OobeKit;->mountOverlay(Landroid/content/Context;)V
    invoke-static {p1}, Laurabuyfix/OobeKit;->access$100(Landroid/content/Context;)V

    return-object v0
.end method

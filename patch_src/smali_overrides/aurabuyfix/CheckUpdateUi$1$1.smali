.class Laurabuyfix/CheckUpdateUi$1$1;
.super Ljava/lang/Object;
.source "CheckUpdateUi.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CheckUpdateUi$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/CheckUpdateUi$1;


# direct methods
.method constructor <init>(Laurabuyfix/CheckUpdateUi$1;)V
    .locals 0

    .line 67
    iput-object p1, p0, Laurabuyfix/CheckUpdateUi$1$1;->this$0:Laurabuyfix/CheckUpdateUi$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 70
    instance-of v0, p1, Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Landroid/content/Context;

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    if-nez p1, :cond_1

    .line 71
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object p1

    .line 72
    :cond_1
    invoke-static {p1}, Laurabuyfix/CheckUpdateUi;->access$000(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

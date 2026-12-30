.class Laurabuyfix/PrivateRadioEntry$1$1;
.super Ljava/lang/Object;
.source "PrivateRadioEntry.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadioEntry$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadioEntry$1;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadioEntry$1;)V
    .locals 0

    .line 20
    iput-object p1, p0, Laurabuyfix/PrivateRadioEntry$1$1;->this$0:Laurabuyfix/PrivateRadioEntry$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 23
    instance-of v0, p1, Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p1, Landroid/content/Context;

    goto :goto_0

    :cond_0
    move-object p1, v1

    .line 24
    :goto_0
    if-nez p1, :cond_1

    new-instance p1, Landroid/view/View;

    invoke-direct {p1, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object p1

    .line 25
    :cond_1
    new-instance v0, Laurabuyfix/PrivateRadioCardView;

    iget-object v1, p0, Laurabuyfix/PrivateRadioEntry$1$1;->this$0:Laurabuyfix/PrivateRadioEntry$1;

    iget-boolean v1, v1, Laurabuyfix/PrivateRadioEntry$1;->val$dark:Z

    invoke-direct {v0, p1, v1}, Laurabuyfix/PrivateRadioCardView;-><init>(Landroid/content/Context;Z)V

    .line 26
    invoke-static {v0}, Laurabuyfix/PrivateRadioController;->attach(Laurabuyfix/PrivateRadioCardView;)V

    .line 27
    return-object v0
.end method

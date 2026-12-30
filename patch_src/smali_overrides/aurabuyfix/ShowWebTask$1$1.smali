.class Laurabuyfix/ShowWebTask$1$1;
.super Ljava/lang/Object;
.source "ShowWebTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ShowWebTask$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ShowWebTask$1;


# direct methods
.method constructor <init>(Laurabuyfix/ShowWebTask$1;)V
    .locals 0

    .line 20
    iput-object p1, p0, Laurabuyfix/ShowWebTask$1$1;->this$0:Laurabuyfix/ShowWebTask$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 23
    iget-object p0, p0, Laurabuyfix/ShowWebTask$1$1;->this$0:Laurabuyfix/ShowWebTask$1;

    iget-object p0, p0, Laurabuyfix/ShowWebTask$1;->val$parent:Landroid/view/ViewGroup;

    invoke-static {p0}, Laurabuyfix/BuySnapshot;->capture(Landroid/view/ViewGroup;)V

    return-void
.end method

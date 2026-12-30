.class Laurabuyfix/BuyAnim$BackCb$1;
.super Ljava/lang/Object;
.source "BuyAnim.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyAnim$BackCb;->onBackCancelled()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/BuyAnim$BackCb;

.field final synthetic val$r:Landroid/view/View;


# direct methods
.method constructor <init>(Laurabuyfix/BuyAnim$BackCb;Landroid/view/View;)V
    .locals 0

    .line 639
    iput-object p1, p0, Laurabuyfix/BuyAnim$BackCb$1;->this$0:Laurabuyfix/BuyAnim$BackCb;

    iput-object p2, p0, Laurabuyfix/BuyAnim$BackCb$1;->val$r:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 640
    iget-object p0, p0, Laurabuyfix/BuyAnim$BackCb$1;->val$r:Landroid/view/View;

    invoke-static {p0}, Laurabuyfix/BuyAnim;->access$300(Landroid/view/View;)V

    return-void
.end method

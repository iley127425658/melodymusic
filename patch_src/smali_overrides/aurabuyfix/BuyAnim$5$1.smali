.class Laurabuyfix/BuyAnim$5$1;
.super Ljava/lang/Object;
.source "BuyAnim.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyAnim$5;->onReceiveValue(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/BuyAnim$5;


# direct methods
.method constructor <init>(Laurabuyfix/BuyAnim$5;)V
    .locals 0

    .line 432
    iput-object p1, p0, Laurabuyfix/BuyAnim$5$1;->this$0:Laurabuyfix/BuyAnim$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 434
    iget-object v0, p0, Laurabuyfix/BuyAnim$5$1;->this$0:Laurabuyfix/BuyAnim$5;

    iget v1, v0, Laurabuyfix/BuyAnim$5;->val$token:I

    iget-object v0, p0, Laurabuyfix/BuyAnim$5$1;->this$0:Laurabuyfix/BuyAnim$5;

    iget-object v2, v0, Laurabuyfix/BuyAnim$5;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Laurabuyfix/BuyAnim$5$1;->this$0:Laurabuyfix/BuyAnim$5;

    iget-object v3, v0, Laurabuyfix/BuyAnim$5;->val$root:Landroid/view/View;

    iget-object v0, p0, Laurabuyfix/BuyAnim$5$1;->this$0:Laurabuyfix/BuyAnim$5;

    iget-object v4, v0, Laurabuyfix/BuyAnim$5;->val$wv:Landroid/webkit/WebView;

    iget-object p0, p0, Laurabuyfix/BuyAnim$5$1;->this$0:Laurabuyfix/BuyAnim$5;

    iget-wide v5, p0, Laurabuyfix/BuyAnim$5;->val$startAt:J

    invoke-static/range {v1 .. v6}, Laurabuyfix/BuyAnim;->access$900(ILandroid/app/Activity;Landroid/view/View;Landroid/webkit/WebView;J)V

    return-void
.end method

.class final Laurabuyfix/BuyAnim$9;
.super Ljava/lang/Object;
.source "BuyAnim.java"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyAnim;->installBackHandler(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 710
    iput-object p1, p0, Laurabuyfix/BuyAnim$9;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackInvoked()V
    .locals 1

    .line 712
    :try_start_0
    iget-object v0, p0, Laurabuyfix/BuyAnim$9;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    iget-object p0, p0, Laurabuyfix/BuyAnim$9;->val$act:Landroid/app/Activity;

    invoke-static {p0}, Laurabuyfix/BuyAnim;->access$1700(Landroid/app/Activity;)V

    :goto_0
    return-void
.end method

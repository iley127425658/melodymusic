.class final Laurabuyfix/BuyAnim$8;
.super Ljava/lang/Object;
.source "BuyAnim.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyAnim;->makeCompleteAnim(Landroid/app/Activity;Landroid/view/View;FJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 573
    iput-object p1, p0, Laurabuyfix/BuyAnim$8;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 573
    iget-object p0, p0, Laurabuyfix/BuyAnim$8;->val$a:Landroid/app/Activity;

    invoke-static {p0}, Laurabuyfix/BuyAnim;->access$1700(Landroid/app/Activity;)V

    return-void
.end method

.class final Laurabuyfix/BuyAnim$4;
.super Ljava/lang/Object;
.source "BuyAnim.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyAnim;->startEnterAnim(ILandroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 396
    iput-object p1, p0, Laurabuyfix/BuyAnim$4;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 397
    iget-object p0, p0, Laurabuyfix/BuyAnim$4;->val$root:Landroid/view/View;

    invoke-static {p0}, Laurabuyfix/BuyAnim;->access$300(Landroid/view/View;)V

    return-void
.end method

.class Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$2;
.super Ljava/lang/Object;
.source "BuyGlassNativeHeader.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;-><init>(Landroid/app/Activity;Landroid/view/View;ZLjava/lang/Runnable;Ljava/lang/Runnable;Laurabuyfix/BuyGlassNativeHeader$TabCb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;Ljava/lang/Runnable;)V
    .locals 0

    .line 106
    iput-object p1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$2;->this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    iput-object p2, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$2;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 108
    iget-object p0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$2;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

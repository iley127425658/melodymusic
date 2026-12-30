.class Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$3;
.super Ljava/lang/Object;
.source "BuyGlassNativeHeader.java"

# interfaces
.implements Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;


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

.field final synthetic val$tabCb:Laurabuyfix/BuyGlassNativeHeader$TabCb;


# direct methods
.method constructor <init>(Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;Laurabuyfix/BuyGlassNativeHeader$TabCb;)V
    .locals 0

    .line 117
    iput-object p1, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$3;->this$0:Laurabuyfix/BuyGlassNativeHeader$HeaderCtl;

    iput-object p2, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$3;->val$tabCb:Laurabuyfix/BuyGlassNativeHeader$TabCb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabSelected(I)V
    .locals 0

    .line 119
    iget-object p0, p0, Laurabuyfix/BuyGlassNativeHeader$HeaderCtl$3;->val$tabCb:Laurabuyfix/BuyGlassNativeHeader$TabCb;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Laurabuyfix/BuyGlassNativeHeader$TabCb;->onTab(I)V

    :cond_0
    return-void
.end method

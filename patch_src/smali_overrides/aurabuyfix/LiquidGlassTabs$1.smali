.class Laurabuyfix/LiquidGlassTabs$1;
.super Ljava/lang/Object;
.source "LiquidGlassTabs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LiquidGlassTabs;-><init>(Landroid/content/Context;ZLandroid/view/View;[Ljava/lang/String;Laurabuyfix/LiquidGlassTabs$OnTabChangeListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/LiquidGlassTabs;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(Laurabuyfix/LiquidGlassTabs;I)V
    .locals 0

    .line 76
    iput-object p1, p0, Laurabuyfix/LiquidGlassTabs$1;->this$0:Laurabuyfix/LiquidGlassTabs;

    iput p2, p0, Laurabuyfix/LiquidGlassTabs$1;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 78
    iget-object p1, p0, Laurabuyfix/LiquidGlassTabs$1;->this$0:Laurabuyfix/LiquidGlassTabs;

    iget p0, p0, Laurabuyfix/LiquidGlassTabs$1;->val$idx:I

    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0, v0}, Laurabuyfix/LiquidGlassTabs;->selectTab(IZZ)V

    return-void
.end method

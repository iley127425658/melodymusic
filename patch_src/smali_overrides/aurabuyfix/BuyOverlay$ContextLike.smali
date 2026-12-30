.class final Laurabuyfix/BuyOverlay$ContextLike;
.super Ljava/lang/Object;
.source "BuyOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/BuyOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ContextLike"
.end annotation


# instance fields
.field final raw:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/BuyOverlay$ContextLike;->raw:Landroid/content/Context;

    return-void
.end method

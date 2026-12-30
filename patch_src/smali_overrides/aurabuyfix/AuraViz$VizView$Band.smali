.class final Laurabuyfix/AuraViz$VizView$Band;
.super Ljava/lang/Object;
.source "AuraViz.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AuraViz$VizView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Band"
.end annotation


# instance fields
.field baseY:F

.field dir:F

.field gB:F

.field gC0:I

.field gC1:I

.field gCM:I

.field gL:F

.field gR:F

.field gT:F

.field grad:Landroid/graphics/LinearGradient;

.field final hold:[F

.field left:F

.field maxH:F

.field final peak:[F

.field pinited:Z

.field final plife:[F

.field final pmax:[F

.field final pseed:[F

.field final pvx:[F

.field final pvy:[F

.field final px:[F

.field final py:[F

.field right:F


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 1016
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 1019
    iput v0, p0, Laurabuyfix/AuraViz$VizView$Band;->gL:F

    iput v0, p0, Laurabuyfix/AuraViz$VizView$Band;->gR:F

    iput v0, p0, Laurabuyfix/AuraViz$VizView$Band;->gT:F

    iput v0, p0, Laurabuyfix/AuraViz$VizView$Band;->gB:F

    const/16 v0, 0x20

    .line 1021
    new-array v0, v0, [F

    iput-object v0, p0, Laurabuyfix/AuraViz$VizView$Band;->peak:[F

    const/16 v0, 0x30

    .line 1022
    new-array v0, v0, [F

    iput-object v0, p0, Laurabuyfix/AuraViz$VizView$Band;->hold:[F

    const/16 v0, 0x50

    .line 1023
    new-array v1, v0, [F

    iput-object v1, p0, Laurabuyfix/AuraViz$VizView$Band;->px:[F

    .line 1024
    new-array v1, v0, [F

    iput-object v1, p0, Laurabuyfix/AuraViz$VizView$Band;->py:[F

    .line 1025
    new-array v1, v0, [F

    iput-object v1, p0, Laurabuyfix/AuraViz$VizView$Band;->pvx:[F

    .line 1026
    new-array v1, v0, [F

    iput-object v1, p0, Laurabuyfix/AuraViz$VizView$Band;->pvy:[F

    .line 1027
    new-array v1, v0, [F

    iput-object v1, p0, Laurabuyfix/AuraViz$VizView$Band;->plife:[F

    .line 1028
    new-array v1, v0, [F

    iput-object v1, p0, Laurabuyfix/AuraViz$VizView$Band;->pmax:[F

    .line 1029
    new-array v0, v0, [F

    iput-object v0, p0, Laurabuyfix/AuraViz$VizView$Band;->pseed:[F

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/AuraViz$1;)V
    .registers 2

    .line 1016
    invoke-direct {p0}, Laurabuyfix/AuraViz$VizView$Band;-><init>()V

    return-void
.end method

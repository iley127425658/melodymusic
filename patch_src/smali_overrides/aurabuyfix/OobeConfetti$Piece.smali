.class Laurabuyfix/OobeConfetti$Piece;
.super Ljava/lang/Object;
.source "OobeConfetti.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/OobeConfetti;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Piece"
.end annotation


# instance fields
.field amp:F

.field color:I

.field freq:F

.field g:F

.field phase:F

.field rot0:F

.field vrot:F

.field vx:F

.field vy:F

.field x0:F

.field y0:F


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/OobeConfetti$1;)V
    .registers 2

    .line 18
    invoke-direct {p0}, Laurabuyfix/OobeConfetti$Piece;-><init>()V

    return-void
.end method

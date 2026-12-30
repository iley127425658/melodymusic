.class public final Laurabuyfix/ArtFx$FadeEnt;
.super Ljava/lang/Object;
.source "ArtFx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ArtFx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FadeEnt"
.end annotation


# instance fields
.field anim:Landroid/animation/ValueAnimator;

.field volatile done:Z

.field scheduled:Z

.field st:Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/ArtFx$1;)V
    .registers 2

    .line 82
    invoke-direct {p0}, Laurabuyfix/ArtFx$FadeEnt;-><init>()V

    return-void
.end method

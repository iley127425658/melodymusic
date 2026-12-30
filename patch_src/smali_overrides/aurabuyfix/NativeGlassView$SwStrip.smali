.class final Laurabuyfix/NativeGlassView$SwStrip;
.super Ljava/lang/Object;
.source "NativeGlassView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/NativeGlassView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SwStrip"
.end annotation


# instance fields
.field bmp:Landroid/graphics/Bitmap;

.field canvas:Landroid/graphics/Canvas;

.field lastMs:J

.field srcH:I

.field srcW:I


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 235
    iput-wide v0, p0, Laurabuyfix/NativeGlassView$SwStrip;->lastMs:J

    const/4 v0, 0x0

    .line 236
    iput v0, p0, Laurabuyfix/NativeGlassView$SwStrip;->srcW:I

    iput v0, p0, Laurabuyfix/NativeGlassView$SwStrip;->srcH:I

    return-void
.end method

.method synthetic constructor <init>(Laurabuyfix/NativeGlassView$1;)V
    .locals 0

    .line 232
    invoke-direct {p0}, Laurabuyfix/NativeGlassView$SwStrip;-><init>()V

    return-void
.end method

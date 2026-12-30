.class Laurabuyfix/TopBlur$BarState;
.super Ljava/lang/Object;
.source "TopBlur.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/TopBlur;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BarState"
.end annotation


# instance fields
.field bmp:Landroid/graphics/Bitmap;

.field bmpCanvas:Landroid/graphics/Canvas;

.field bmpH:I

.field final bmpPaint:Landroid/graphics/Paint;

.field bmpW:I

.field final fallbackPaint:Landroid/graphics/Paint;

.field h:I

.field lastCaptureMs:J

.field lastDark:Z

.field lastRadius:F

.field final maskPaint:Landroid/graphics/Paint;

.field outNode:Landroid/graphics/RenderNode;

.field outReady:Z

.field sx:F

.field sy:F

.field final tintPaint:Landroid/graphics/Paint;

.field w:I


# direct methods
.method constructor <init>()V
    .locals 3

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Laurabuyfix/TopBlur$BarState;->outReady:Z

    const/4 v1, -0x1

    .line 122
    iput v1, p0, Laurabuyfix/TopBlur$BarState;->w:I

    iput v1, p0, Laurabuyfix/TopBlur$BarState;->h:I

    .line 123
    iput v1, p0, Laurabuyfix/TopBlur$BarState;->bmpW:I

    iput v1, p0, Laurabuyfix/TopBlur$BarState;->bmpH:I

    const/4 v1, 0x0

    .line 124
    iput v1, p0, Laurabuyfix/TopBlur$BarState;->sx:F

    iput v1, p0, Laurabuyfix/TopBlur$BarState;->sy:F

    const-wide/16 v1, 0x0

    .line 125
    iput-wide v1, p0, Laurabuyfix/TopBlur$BarState;->lastCaptureMs:J

    .line 126
    iput-boolean v0, p0, Laurabuyfix/TopBlur$BarState;->lastDark:Z

    const/high16 v0, -0x40800000    # -1.0f

    .line 127
    iput v0, p0, Laurabuyfix/TopBlur$BarState;->lastRadius:F

    .line 128
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/TopBlur$BarState;->bmpPaint:Landroid/graphics/Paint;

    .line 129
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Laurabuyfix/TopBlur$BarState;->maskPaint:Landroid/graphics/Paint;

    .line 130
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/TopBlur$BarState;->tintPaint:Landroid/graphics/Paint;

    .line 131
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Laurabuyfix/TopBlur$BarState;->fallbackPaint:Landroid/graphics/Paint;

    .line 133
    new-instance p0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    return-void
.end method

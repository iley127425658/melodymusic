.class Laurabuyfix/ReportInline$HostFrame$1;
.super Landroid/view/View;
.source "ReportInline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportInline$HostFrame;-><init>(Landroid/content/Context;Laurabuyfix/ReportInline$CardInlineBox;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private bg:Landroid/graphics/drawable/GradientDrawable;

.field private lastDark:Z

.field final synthetic this$0:Laurabuyfix/ReportInline$HostFrame;


# direct methods
.method constructor <init>(Laurabuyfix/ReportInline$HostFrame;Landroid/content/Context;)V
    .locals 0

    .line 381
    iput-object p1, p0, Laurabuyfix/ReportInline$HostFrame$1;->this$0:Laurabuyfix/ReportInline$HostFrame;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 382
    iput-object p1, p0, Laurabuyfix/ReportInline$HostFrame$1;->bg:Landroid/graphics/drawable/GradientDrawable;

    const/4 p1, 0x0

    .line 383
    iput-boolean p1, p0, Laurabuyfix/ReportInline$HostFrame$1;->lastDark:Z

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 386
    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame$1;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/ReportUi;->darkOf(Landroid/content/Context;)Z

    move-result v0

    .line 387
    iget-object v1, p0, Laurabuyfix/ReportInline$HostFrame$1;->bg:Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Laurabuyfix/ReportInline$HostFrame$1;->lastDark:Z

    if-eq v0, v1, :cond_2

    .line 388
    :cond_0
    iput-boolean v0, p0, Laurabuyfix/ReportInline$HostFrame$1;->lastDark:Z

    .line 389
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    if-eqz v0, :cond_1

    const v0, -0xe3dace

    const v3, -0xdfd5c8

    const v4, -0xdacfc1

    goto :goto_0

    :cond_1
    const v0, -0x170e01

    const v3, -0x100a01

    const v4, -0xc0701

    :goto_0
    filled-new-array {v4, v0, v3}, [I

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    iput-object v1, p0, Laurabuyfix/ReportInline$HostFrame$1;->bg:Landroid/graphics/drawable/GradientDrawable;

    .line 392
    :cond_2
    iget-object v0, p0, Laurabuyfix/ReportInline$HostFrame$1;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame$1;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Laurabuyfix/ReportInline$HostFrame$1;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setBounds(IIII)V

    .line 393
    iget-object p0, p0, Laurabuyfix/ReportInline$HostFrame$1;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

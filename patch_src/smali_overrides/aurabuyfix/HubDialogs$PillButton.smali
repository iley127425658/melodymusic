.class final Laurabuyfix/HubDialogs$PillButton;
.super Landroid/widget/Button;
.source "HubDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/HubDialogs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PillButton"
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 439
    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const p1, -0xd9ddc8

    .line 440
    invoke-virtual {p0, p1}, Laurabuyfix/HubDialogs$PillButton;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 441
    invoke-virtual {p0, p1}, Laurabuyfix/HubDialogs$PillButton;->setTextSize(F)V

    const/4 p1, 0x0

    .line 442
    invoke-virtual {p0, p1}, Laurabuyfix/HubDialogs$PillButton;->setAllCaps(Z)V

    const/16 v0, 0x11

    .line 443
    invoke-virtual {p0, v0}, Laurabuyfix/HubDialogs$PillButton;->setGravity(I)V

    const/high16 v0, 0x42200000    # 40.0f

    .line 444
    invoke-static {v0}, Laurabuyfix/HubDialogs;->access$000(F)I

    move-result v1

    invoke-virtual {p0, v1}, Laurabuyfix/HubDialogs$PillButton;->setMinHeight(I)V

    .line 445
    invoke-static {v0}, Laurabuyfix/HubDialogs;->access$000(F)I

    move-result v0

    invoke-virtual {p0, v0}, Laurabuyfix/HubDialogs$PillButton;->setMinimumHeight(I)V

    .line 446
    invoke-virtual {p0, p1}, Laurabuyfix/HubDialogs$PillButton;->setMinWidth(I)V

    .line 447
    invoke-virtual {p0, p1}, Laurabuyfix/HubDialogs$PillButton;->setMinimumWidth(I)V

    const/high16 v0, 0x40c00000    # 6.0f

    .line 448
    invoke-static {v0}, Laurabuyfix/HubDialogs;->access$000(F)I

    move-result v1

    invoke-static {v0}, Laurabuyfix/HubDialogs;->access$000(F)I

    move-result v0

    invoke-virtual {p0, v1, p1, v0, p1}, Laurabuyfix/HubDialogs$PillButton;->setPadding(IIII)V

    const/4 p1, 0x0

    .line 449
    invoke-virtual {p0, p1}, Laurabuyfix/HubDialogs$PillButton;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 450
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, p1}, Laurabuyfix/HubDialogs$PillButton;->setTypeface(Landroid/graphics/Typeface;)V

    .line 451
    invoke-direct {p0}, Laurabuyfix/HubDialogs$PillButton;->pillBg()Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Laurabuyfix/HubDialogs$PillButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private pillBg()Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    const v0, -0xf110a

    const/high16 v1, 0x41a00000    # 20.0f

    .line 454
    invoke-static {v0, v1}, Laurabuyfix/HubDialogs;->access$100(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public setEnabled(Z)V
    .locals 0

    .line 458
    invoke-super {p0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const p1, 0x3ed70a3d    # 0.42f

    .line 459
    :goto_0
    invoke-virtual {p0, p1}, Laurabuyfix/HubDialogs$PillButton;->setAlpha(F)V

    return-void
.end method

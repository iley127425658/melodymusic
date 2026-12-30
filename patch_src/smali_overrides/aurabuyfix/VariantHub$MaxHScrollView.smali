.class final Laurabuyfix/VariantHub$MaxHScrollView;
.super Landroid/widget/ScrollView;
.source "VariantHub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/VariantHub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MaxHScrollView"
.end annotation


# instance fields
.field private final maxH:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 3

    .line 924
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 925
    iput p2, p0, Laurabuyfix/VariantHub$MaxHScrollView;->maxH:I

    const/4 p1, 0x0

    .line 926
    invoke-virtual {p0, p1}, Laurabuyfix/VariantHub$MaxHScrollView;->setVerticalScrollBarEnabled(Z)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .registers 4

    .line 929
    iget p2, p0, Laurabuyfix/VariantHub$MaxHScrollView;->maxH:I

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    return-void
.end method

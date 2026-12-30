.class final Laurabuyfix/AmbientSheet$MaxHScrollView;
.super Landroid/widget/ScrollView;
.source "AmbientSheet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AmbientSheet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MaxHScrollView"
.end annotation


# instance fields
.field private final maxH:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 161
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    .line 162
    iput p2, p0, Laurabuyfix/AmbientSheet$MaxHScrollView;->maxH:I

    const/4 p1, 0x0

    .line 163
    invoke-virtual {p0, p1}, Laurabuyfix/AmbientSheet$MaxHScrollView;->setVerticalScrollBarEnabled(Z)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 166
    iget p2, p0, Laurabuyfix/AmbientSheet$MaxHScrollView;->maxH:I

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    return-void
.end method

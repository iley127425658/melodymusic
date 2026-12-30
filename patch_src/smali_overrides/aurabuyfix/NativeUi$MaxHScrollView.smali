.class final Laurabuyfix/NativeUi$MaxHScrollView;
.super Landroid/widget/ScrollView;
.source "NativeUi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/NativeUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MaxHScrollView"
.end annotation


# instance fields
.field private final mMaxH:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 165
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    iput p2, p0, Laurabuyfix/NativeUi$MaxHScrollView;->mMaxH:I

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 167
    iget p2, p0, Laurabuyfix/NativeUi$MaxHScrollView;->mMaxH:I

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    return-void
.end method

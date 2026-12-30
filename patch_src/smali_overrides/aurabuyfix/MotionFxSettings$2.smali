.class Laurabuyfix/MotionFxSettings$2;
.super Ljava/lang/Object;
.source "MotionFxSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/MotionFxSettings;->showOptions()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$checks:Ljava/util/List;

.field final synthetic val$idx:I


# direct methods
.method constructor <init>(ILjava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 114
    iput p1, p0, Laurabuyfix/MotionFxSettings$2;->val$idx:I

    iput-object p2, p0, Laurabuyfix/MotionFxSettings$2;->val$checks:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    const/4 v0, 0x1

    .line 117
    :try_start_1
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 118
    # getter for: Laurabuyfix/MotionFxSettings;->LABELS:[I
    invoke-static {}, Laurabuyfix/MotionFxSettings;->access$100()[I

    move-result-object v0

    iget v1, p0, Laurabuyfix/MotionFxSettings$2;->val$idx:I

    aget v0, v0, v1

    invoke-static {v0}, Laurabuyfix/MotionFx;->setLevel(I)V

    const/4 v0, 0x0

    move v1, v0

    .line 119
    :goto_11
    iget-object v2, p0, Laurabuyfix/MotionFxSettings$2;->val$checks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2e

    .line 120
    iget-object v2, p0, Laurabuyfix/MotionFxSettings$2;->val$checks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget v3, p0, Laurabuyfix/MotionFxSettings$2;->val$idx:I

    if-ne v1, v3, :cond_27

    move v3, v0

    goto :goto_28

    :cond_27
    const/4 v3, 0x4

    :goto_28
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 122
    :cond_2e
    # invokes: Laurabuyfix/MotionFxSettings;->dismissDialogLater(Landroid/view/View;)V
    invoke-static {p1}, Laurabuyfix/MotionFxSettings;->access$200(Landroid/view/View;)V
    :try_end_31
    .catchall {:try_start_1 .. :try_end_31} :catchall_31

    :catchall_31
    return-void
.end method

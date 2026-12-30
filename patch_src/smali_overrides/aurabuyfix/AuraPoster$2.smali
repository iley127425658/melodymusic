.class Laurabuyfix/AuraPoster$2;
.super Ljava/lang/Object;
.source "AuraPoster.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPoster;->setBtnState(Landroid/view/View;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$btn:Landroid/view/View;

.field final synthetic val$enabled:Z

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/view/View;ZLjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 254
    iput-object p1, p0, Laurabuyfix/AuraPoster$2;->val$btn:Landroid/view/View;

    iput-boolean p2, p0, Laurabuyfix/AuraPoster$2;->val$enabled:Z

    iput-object p3, p0, Laurabuyfix/AuraPoster$2;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 257
    :try_start_0
    iget-object v0, p0, Laurabuyfix/AuraPoster$2;->val$btn:Landroid/view/View;

    iget-boolean v1, p0, Laurabuyfix/AuraPoster$2;->val$enabled:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 258
    iget-object v0, p0, Laurabuyfix/AuraPoster$2;->val$btn:Landroid/view/View;

    iget-boolean v1, p0, Laurabuyfix/AuraPoster$2;->val$enabled:Z

    if-eqz v1, :cond_10

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_13

    :cond_10
    const v1, 0x3f0ccccd    # 0.55f

    :goto_13
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 259
    iget-object v0, p0, Laurabuyfix/AuraPoster$2;->val$btn:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_23

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Laurabuyfix/AuraPoster$2;->val$text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_23

    :catchall_23
    :cond_23
    return-void
.end method

.class Laurabuyfix/ReportPatch$5;
.super Ljava/lang/Object;
.source "ReportPatch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportPatch;->playStagger(Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/view/View;Laurabuyfix/ReportPatch$SkinState;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cv:Ljava/util/ArrayList;

.field final synthetic val$gen:I

.field final synthetic val$nv:Ljava/util/ArrayList;

.field final synthetic val$ss:Laurabuyfix/ReportPatch$SkinState;


# direct methods
.method constructor <init>(Laurabuyfix/ReportPatch$SkinState;ILjava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 404
    iput-object p1, p0, Laurabuyfix/ReportPatch$5;->val$ss:Laurabuyfix/ReportPatch$SkinState;

    iput p2, p0, Laurabuyfix/ReportPatch$5;->val$gen:I

    iput-object p3, p0, Laurabuyfix/ReportPatch$5;->val$nv:Ljava/util/ArrayList;

    iput-object p4, p0, Laurabuyfix/ReportPatch$5;->val$cv:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 407
    :try_start_0
    # getter for: Laurabuyfix/ReportPatch;->sSkinStates:Ljava/util/WeakHashMap;
    invoke-static {}, Laurabuyfix/ReportPatch;->access$200()Ljava/util/WeakHashMap;

    move-result-object v0

    monitor-enter v0
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_5a

    .line 408
    :try_start_5
    iget-object v1, p0, Laurabuyfix/ReportPatch$5;->val$ss:Laurabuyfix/ReportPatch$SkinState;

    iget v1, v1, Laurabuyfix/ReportPatch$SkinState;->gen:I

    iget v2, p0, Laurabuyfix/ReportPatch$5;->val$gen:I

    if-eq v1, v2, :cond_f

    monitor-exit v0

    return-void

    .line 409
    :cond_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_57

    .line 410
    :try_start_10
    iget-object v0, p0, Laurabuyfix/ReportPatch$5;->val$nv:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 411
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-eqz v4, :cond_16

    .line 412
    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    .line 413
    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_16

    .line 416
    :cond_32
    iget-object v0, p0, Laurabuyfix/ReportPatch$5;->val$cv:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_38
    :goto_38
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 417
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-eqz v4, :cond_38

    # invokes: Laurabuyfix/ReportPatch;->isOverlayManagedChart(Landroid/view/View;)Z
    invoke-static {v1}, Laurabuyfix/ReportPatch;->access$300(Landroid/view/View;)Z

    move-result v4

    if-nez v4, :cond_38

    .line 418
    invoke-virtual {v1, v3}, Landroid/view/View;->setAlpha(F)V

    .line 419
    invoke-virtual {v1, v2}, Landroid/view/View;->setTranslationY(F)V
    :try_end_56
    .catchall {:try_start_10 .. :try_end_56} :catchall_5a

    goto :goto_38

    :catchall_57
    move-exception v1

    .line 409
    :try_start_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_57

    :try_start_59
    throw v1
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_5a

    :catchall_5a
    :cond_5a
    return-void
.end method

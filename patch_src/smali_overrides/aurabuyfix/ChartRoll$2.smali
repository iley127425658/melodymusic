.class Laurabuyfix/ChartRoll$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ChartRoll.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ChartRoll;->animateView(Landroid/view/View;JJLandroid/view/animation/Interpolator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ref:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Ljava/lang/ref/WeakReference;)V
    .registers 2

    .line 128
    iput-object p1, p0, Laurabuyfix/ChartRoll$2;->val$ref:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    .line 130
    iget-object p1, p0, Laurabuyfix/ChartRoll$2;->val$ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-eqz p1, :cond_20

    const/high16 v0, 0x3f800000    # 1.0f

    .line 132
    # invokes: Laurabuyfix/ChartRoll;->setProgress(Landroid/view/View;F)V
    invoke-static {p1, v0}, Laurabuyfix/ChartRoll;->access$000(Landroid/view/View;F)V

    .line 133
    # getter for: Laurabuyfix/ChartRoll;->sViewAnims:Ljava/util/WeakHashMap;
    invoke-static {}, Laurabuyfix/ChartRoll;->access$100()Ljava/util/WeakHashMap;

    move-result-object v0

    monitor-enter v0

    :try_start_14
    # getter for: Laurabuyfix/ChartRoll;->sViewAnims:Ljava/util/WeakHashMap;
    invoke-static {}, Laurabuyfix/ChartRoll;->access$100()Ljava/util/WeakHashMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    goto :goto_20

    :catchall_1d
    move-exception p1

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_14 .. :try_end_1f} :catchall_1d

    throw p1

    :cond_20
    :goto_20
    return-void
.end method

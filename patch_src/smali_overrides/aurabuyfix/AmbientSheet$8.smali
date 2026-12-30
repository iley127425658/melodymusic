.class Laurabuyfix/AmbientSheet$8;
.super Ljava/lang/Object;
.source "AmbientSheet.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSheet;->buildAndShow(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$refreshFn:[Ljava/lang/Runnable;

.field final synthetic val$refreshGuard:[Z


# direct methods
.method constructor <init>([Z[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 534
    iput-object p1, p0, Laurabuyfix/AmbientSheet$8;->val$refreshGuard:[Z

    iput-object p2, p0, Laurabuyfix/AmbientSheet$8;->val$refreshFn:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 536
    iget-object p1, p0, Laurabuyfix/AmbientSheet$8;->val$refreshGuard:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-eqz p1, :cond_0

    return-void

    .line 537
    :cond_0
    :try_start_0
    invoke-static {p2}, Laurabuyfix/AmbientSynth;->setFollowPlayback(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 538
    :catchall_0
    iget-object p1, p0, Laurabuyfix/AmbientSheet$8;->val$refreshFn:[Ljava/lang/Runnable;

    aget-object p1, p1, v0

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method

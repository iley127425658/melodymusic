.class Laurabuyfix/AmbientSheet$6;
.super Ljava/lang/Object;
.source "AmbientSheet.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSheet;->buildAndShow(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$idx:I

.field final synthetic val$pMap:[I

.field final synthetic val$refreshFn:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>([II[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 515
    iput-object p1, p0, Laurabuyfix/AmbientSheet$6;->val$pMap:[I

    iput p2, p0, Laurabuyfix/AmbientSheet$6;->val$idx:I

    iput-object p3, p0, Laurabuyfix/AmbientSheet$6;->val$refreshFn:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 518
    :try_start_0
    iget-object p1, p0, Laurabuyfix/AmbientSheet$6;->val$pMap:[I

    iget v0, p0, Laurabuyfix/AmbientSheet$6;->val$idx:I

    aget p1, p1, v0

    invoke-static {p1}, Laurabuyfix/AmbientSynth;->applyPreset(I)V

    const/4 p1, 0x1

    .line 519
    invoke-static {p1}, Laurabuyfix/AmbientSynth;->setEnabled(Z)V

    .line 520
    iget-object p1, p0, Laurabuyfix/AmbientSheet$6;->val$refreshFn:[Ljava/lang/Runnable;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

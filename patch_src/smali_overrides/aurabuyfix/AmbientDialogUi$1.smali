.class Laurabuyfix/AmbientDialogUi$1;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientDialogUi;->show(Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$afterChange:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$1;->val$afterChange:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 46
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$1;->val$afterChange:Ljava/lang/Runnable;

    # invokes: Laurabuyfix/AmbientDialogUi;->showInternal(Ljava/lang/Runnable;)V
    invoke-static {v0}, Laurabuyfix/AmbientDialogUi;->access$000(Ljava/lang/Runnable;)V

    return-void
.end method

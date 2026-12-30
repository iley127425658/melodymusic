.class Laurabuyfix/VariantHub$7;
.super Ljava/lang/Object;
.source "VariantHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VariantHub;->playCandidate(Laurabuyfix/VariantHub$VerCand;Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Laurabuyfix/VariantHub$VerCand;

.field final synthetic val$dlg:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Laurabuyfix/VariantHub$VerCand;Landroid/app/Dialog;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 501
    iput-object p1, p0, Laurabuyfix/VariantHub$7;->val$c:Laurabuyfix/VariantHub$VerCand;

    iput-object p2, p0, Laurabuyfix/VariantHub$7;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "\u6b63\u5728\u64ad\u653e "

    .line 503
    iget-object v1, p0, Laurabuyfix/VariantHub$7;->val$c:Laurabuyfix/VariantHub$VerCand;

    # invokes: Laurabuyfix/VariantHub;->doPlay(Laurabuyfix/VariantHub$VerCand;)Z
    invoke-static {v1}, Laurabuyfix/VariantHub;->access$600(Laurabuyfix/VariantHub$VerCand;)Z

    move-result v1

    .line 504
    :try_start_8
    iget-object v2, p0, Laurabuyfix/VariantHub$7;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_d

    :catchall_d
    if-nez v1, :cond_15

    .line 506
    :try_start_f
    const-string v0, "\u8be5\u7248\u672c\u64ad\u653e\u5931\u8d25\uff0c\u53ef\u8bd5\u8bd5\u5176\u4ed6\u7248\u672c"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    goto :goto_3e

    .line 507
    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # getter for: Laurabuyfix/VariantHub;->KIND_NAMES:[Ljava/lang/String;
    invoke-static {}, Laurabuyfix/VariantHub;->access$700()[Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Laurabuyfix/VariantHub$7;->val$c:Laurabuyfix/VariantHub$VerCand;

    iget v2, v2, Laurabuyfix/VariantHub$VerCand;->kind:I

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff1a"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Laurabuyfix/VariantHub$7;->val$c:Laurabuyfix/VariantHub$VerCand;

    iget-object v0, v0, Laurabuyfix/VariantHub$VerCand;->title:Ljava/lang/String;

    # invokes: Laurabuyfix/VariantHub;->cleanDisplayTitle(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0}, Laurabuyfix/VariantHub;->access$800(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V
    :try_end_3e
    .catchall {:try_start_f .. :try_end_3e} :catchall_3e

    :catchall_3e
    :goto_3e
    return-void
.end method

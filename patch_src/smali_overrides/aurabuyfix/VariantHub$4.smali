.class Laurabuyfix/VariantHub$4;
.super Ljava/lang/Object;
.source "VariantHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VariantHub;->showDialogInner()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$curArtist:Ljava/lang/String;

.field final synthetic val$curDur:J

.field final synthetic val$curTitle:Ljava/lang/String;

.field final synthetic val$fBox:Landroid/widget/LinearLayout;

.field final synthetic val$fCtx:Landroid/content/Context;

.field final synthetic val$fDlg:Landroid/app/Dialog;

.field final synthetic val$fStatus:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;JLandroid/app/Dialog;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/content/Context;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Laurabuyfix/VariantHub$4;->val$curTitle:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/VariantHub$4;->val$curArtist:Ljava/lang/String;

    iput-wide p3, p0, Laurabuyfix/VariantHub$4;->val$curDur:J

    iput-object p5, p0, Laurabuyfix/VariantHub$4;->val$fDlg:Landroid/app/Dialog;

    iput-object p6, p0, Laurabuyfix/VariantHub$4;->val$fBox:Landroid/widget/LinearLayout;

    iput-object p7, p0, Laurabuyfix/VariantHub$4;->val$fStatus:Landroid/widget/TextView;

    iput-object p8, p0, Laurabuyfix/VariantHub$4;->val$fCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 271
    iget-object v0, p0, Laurabuyfix/VariantHub$4;->val$curTitle:Ljava/lang/String;

    iget-object v1, p0, Laurabuyfix/VariantHub$4;->val$curArtist:Ljava/lang/String;

    iget-wide v2, p0, Laurabuyfix/VariantHub$4;->val$curDur:J

    # invokes: Laurabuyfix/VariantHub;->searchAll(Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;
    invoke-static {v0, v1, v2, v3}, Laurabuyfix/VariantHub;->access$200(Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;

    move-result-object v0

    .line 272
    iget-object v1, p0, Laurabuyfix/VariantHub$4;->val$curTitle:Ljava/lang/String;

    iget-object v2, p0, Laurabuyfix/VariantHub$4;->val$curArtist:Ljava/lang/String;

    iget-wide v3, p0, Laurabuyfix/VariantHub$4;->val$curDur:J

    # invokes: Laurabuyfix/VariantHub;->rankAndFilter(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;
    invoke-static {v0, v1, v2, v3, v4}, Laurabuyfix/VariantHub;->access$300(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/List;

    move-result-object v0

    .line 273
    new-instance v1, Laurabuyfix/VariantHub$4$1;

    invoke-direct {v1, p0, v0}, Laurabuyfix/VariantHub$4$1;-><init>(Laurabuyfix/VariantHub$4;Ljava/util/List;)V

    .line 289
    :try_start_19
    invoke-static {v1}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_1d

    goto :goto_29

    .line 291
    :catchall_1d
    :try_start_1d
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_29
    .catchall {:try_start_1d .. :try_end_29} :catchall_29

    :catchall_29
    :goto_29
    return-void
.end method

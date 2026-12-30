.class Laurabuyfix/NativeBackFx$1;
.super Ljava/lang/Object;
.source "NativeBackFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NativeBackFx;->attachDialogBack(Landroid/app/Dialog;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$closed:[Z

.field final synthetic val$dispFinal:Ljava/lang/Object;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$localProxyRef:[Ljava/lang/Object;

.field final synthetic val$panel:Landroid/view/View;


# direct methods
.method constructor <init>([ZLjava/lang/Object;[Ljava/lang/Object;Landroid/app/Dialog;Landroid/view/View;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 60
    iput-object p1, p0, Laurabuyfix/NativeBackFx$1;->val$closed:[Z

    iput-object p2, p0, Laurabuyfix/NativeBackFx$1;->val$dispFinal:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/NativeBackFx$1;->val$localProxyRef:[Ljava/lang/Object;

    iput-object p4, p0, Laurabuyfix/NativeBackFx$1;->val$dlg:Landroid/app/Dialog;

    iput-object p5, p0, Laurabuyfix/NativeBackFx$1;->val$panel:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 62
    iget-object v0, p0, Laurabuyfix/NativeBackFx$1;->val$closed:[Z

    const/4 v1, 0x0

    aget-boolean v2, v0, v1

    if-eqz v2, :cond_8

    return-void

    :cond_8
    const/4 v2, 0x1

    .line 63
    aput-boolean v2, v0, v1

    .line 64
    iget-object v0, p0, Laurabuyfix/NativeBackFx$1;->val$dispFinal:Ljava/lang/Object;

    iget-object v2, p0, Laurabuyfix/NativeBackFx$1;->val$localProxyRef:[Ljava/lang/Object;

    aget-object v1, v2, v1

    # invokes: Laurabuyfix/NativeBackFx;->unregister(Ljava/lang/Object;Ljava/lang/Object;)V
    invoke-static {v0, v1}, Laurabuyfix/NativeBackFx;->access$000(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 65
    iget-object v0, p0, Laurabuyfix/NativeBackFx$1;->val$dlg:Landroid/app/Dialog;

    iget-object v1, p0, Laurabuyfix/NativeBackFx$1;->val$panel:Landroid/view/View;

    invoke-static {v0, v1}, Laurabuyfix/MotionDialogShell;->closeDialogAnimated(Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method

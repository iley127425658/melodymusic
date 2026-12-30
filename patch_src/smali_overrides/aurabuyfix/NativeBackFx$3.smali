.class Laurabuyfix/NativeBackFx$3;
.super Ljava/lang/Object;
.source "NativeBackFx.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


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

.field final synthetic val$localProxyRef:[Ljava/lang/Object;


# direct methods
.method constructor <init>([ZLjava/lang/Object;[Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 114
    iput-object p1, p0, Laurabuyfix/NativeBackFx$3;->val$closed:[Z

    iput-object p2, p0, Laurabuyfix/NativeBackFx$3;->val$dispFinal:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/NativeBackFx$3;->val$localProxyRef:[Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 4

    .line 117
    iget-object p1, p0, Laurabuyfix/NativeBackFx$3;->val$closed:[Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    aput-boolean v0, p1, v1

    .line 118
    iget-object p1, p0, Laurabuyfix/NativeBackFx$3;->val$dispFinal:Ljava/lang/Object;

    iget-object v0, p0, Laurabuyfix/NativeBackFx$3;->val$localProxyRef:[Ljava/lang/Object;

    aget-object v0, v0, v1

    # invokes: Laurabuyfix/NativeBackFx;->unregister(Ljava/lang/Object;Ljava/lang/Object;)V
    invoke-static {p1, v0}, Laurabuyfix/NativeBackFx;->access$000(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

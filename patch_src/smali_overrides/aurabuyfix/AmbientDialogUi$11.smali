.class Laurabuyfix/AmbientDialogUi$11;
.super Ljava/lang/Object;
.source "AmbientDialogUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientDialogUi;->showInternal(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dRef:[Landroid/app/Dialog;

.field final synthetic val$root:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>([Landroid/app/Dialog;Landroid/widget/LinearLayout;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 261
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$11;->val$dRef:[Landroid/app/Dialog;

    iput-object p2, p0, Laurabuyfix/AmbientDialogUi$11;->val$root:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 263
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$11;->val$dRef:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_c

    .line 264
    iget-object v0, p0, Laurabuyfix/AmbientDialogUi$11;->val$root:Landroid/widget/LinearLayout;

    invoke-static {p1, v0}, Laurabuyfix/MotionDialogShell;->closeDialogAnimated(Landroid/app/Dialog;Landroid/view/View;)V

    :cond_c
    return-void
.end method

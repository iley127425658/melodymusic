.class Laurabuyfix/AmbientDialogUi$6;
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
.field final synthetic val$followSw:[Laurabuyfix/AmbientDialogUi$BlueSwitch;


# direct methods
.method constructor <init>([Laurabuyfix/AmbientDialogUi$BlueSwitch;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 151
    iput-object p1, p0, Laurabuyfix/AmbientDialogUi$6;->val$followSw:[Laurabuyfix/AmbientDialogUi$BlueSwitch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 152
    iget-object p1, p0, Laurabuyfix/AmbientDialogUi$6;->val$followSw:[Laurabuyfix/AmbientDialogUi$BlueSwitch;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-virtual {p1}, Laurabuyfix/AmbientDialogUi$BlueSwitch;->toggle()V

    return-void
.end method

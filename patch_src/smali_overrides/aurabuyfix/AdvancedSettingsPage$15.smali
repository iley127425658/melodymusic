.class Laurabuyfix/AdvancedSettingsPage$15;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage;->showMixDialog(Ljava/lang/Object;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dlgRef:[Landroid/app/Dialog;


# direct methods
.method constructor <init>([Landroid/app/Dialog;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 714
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$15;->val$dlgRef:[Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 717
    :try_start_0
    iget-object p1, p0, Laurabuyfix/AdvancedSettingsPage$15;->val$dlgRef:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_a

    :catchall_a
    :cond_a
    return-void
.end method

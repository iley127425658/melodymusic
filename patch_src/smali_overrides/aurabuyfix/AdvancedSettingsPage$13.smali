.class Laurabuyfix/AdvancedSettingsPage$13;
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
.field final synthetic val$idx:I

.field final synthetic val$strPills:[Landroid/widget/TextView;

.field final synthetic val$strSel:[I


# direct methods
.method constructor <init>([II[Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 679
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$13;->val$strSel:[I

    iput p2, p0, Laurabuyfix/AdvancedSettingsPage$13;->val$idx:I

    iput-object p3, p0, Laurabuyfix/AdvancedSettingsPage$13;->val$strPills:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 681
    iget-object p1, p0, Laurabuyfix/AdvancedSettingsPage$13;->val$strSel:[I

    iget v0, p0, Laurabuyfix/AdvancedSettingsPage$13;->val$idx:I

    const/4 v1, 0x0

    aput v0, p1, v1

    .line 682
    :try_start_7
    const-string p1, "mix_xfade_strength"

    invoke-static {p1, v0}, Laurabuyfix/SettingsModPatch;->writeIntPref(Ljava/lang/String;I)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_c

    .line 683
    :catchall_c
    iget-object p1, p0, Laurabuyfix/AdvancedSettingsPage$13;->val$strPills:[Landroid/widget/TextView;

    iget-object v0, p0, Laurabuyfix/AdvancedSettingsPage$13;->val$strSel:[I

    aget v0, v0, v1

    # invokes: Laurabuyfix/AdvancedSettingsPage;->stylePills([Landroid/widget/TextView;I)V
    invoke-static {p1, v0}, Laurabuyfix/AdvancedSettingsPage;->access$800([Landroid/widget/TextView;I)V

    return-void
.end method

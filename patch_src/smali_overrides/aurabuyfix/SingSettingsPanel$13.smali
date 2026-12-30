.class Laurabuyfix/SingSettingsPanel$13;
.super Ljava/lang/Object;
.source "SingSettingsPanel.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SingSettingsPanel;->showModePicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SingSettingsPanel;


# direct methods
.method constructor <init>(Laurabuyfix/SingSettingsPanel;)V
    .locals 0

    .line 423
    iput-object p1, p0, Laurabuyfix/SingSettingsPanel$13;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 425
    iget-object v0, p0, Laurabuyfix/SingSettingsPanel$13;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {v0}, Laurabuyfix/SingSettingsPanel;->access$500(Laurabuyfix/SingSettingsPanel;)Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Laurabuyfix/SingSettingsPanel;->access$1400()[F

    move-result-object v1

    aget p2, v1, p2

    invoke-static {v0, p2}, Laurabuyfix/SingFxConfig;->applyMode(Landroid/content/Context;F)V

    .line 426
    iget-object p2, p0, Laurabuyfix/SingSettingsPanel$13;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p2}, Laurabuyfix/SingSettingsPanel;->access$600(Laurabuyfix/SingSettingsPanel;)V

    .line 427
    :try_start_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 428
    :goto_0
    return-void
.end method

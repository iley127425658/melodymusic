.class Laurabuyfix/SingSettingsPanel$3;
.super Ljava/lang/Object;
.source "SingSettingsPanel.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SingSettingsPanel;->showInternal()V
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

    .line 263
    iput-object p1, p0, Laurabuyfix/SingSettingsPanel$3;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 265
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$3;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$400(Laurabuyfix/SingSettingsPanel;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 266
    :cond_0
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$3;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$500(Laurabuyfix/SingSettingsPanel;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Laurabuyfix/SingFxConfig;->setMasterOn(Landroid/content/Context;Z)V

    .line 267
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$3;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$600(Laurabuyfix/SingSettingsPanel;)V

    .line 268
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$3;->this$0:Laurabuyfix/SingSettingsPanel;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Laurabuyfix/SingSettingsPanel;->access$700(Laurabuyfix/SingSettingsPanel;ZZ)V

    .line 269
    return-void
.end method

.class Laurabuyfix/SingSettingsPanel$6;
.super Ljava/lang/Object;
.source "SingSettingsPanel.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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

    .line 331
    iput-object p1, p0, Laurabuyfix/SingSettingsPanel$6;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 333
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$6;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$400(Laurabuyfix/SingSettingsPanel;)Z

    move-result p1

    if-nez p1, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    .line 334
    :cond_0
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$6;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$500(Laurabuyfix/SingSettingsPanel;)Landroid/content/Context;

    move-result-object p1

    int-to-float p2, p2

    const/high16 p3, 0x43480000    # 200.0f

    div-float/2addr p2, p3

    invoke-static {p1, p2}, Laurabuyfix/SingFxConfig;->setLiveStrength(Landroid/content/Context;F)V

    .line 335
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$6;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$1000(Laurabuyfix/SingSettingsPanel;)V

    .line 336
    return-void

    .line 333
    :cond_1
    :goto_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 337
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 338
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$6;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$1000(Laurabuyfix/SingSettingsPanel;)V

    return-void
.end method

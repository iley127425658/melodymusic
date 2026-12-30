.class Laurabuyfix/SingSettingsPanel$10;
.super Ljava/lang/Object;
.source "SingSettingsPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 381
    iput-object p1, p0, Laurabuyfix/SingSettingsPanel$10;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 382
    iget-object p1, p0, Laurabuyfix/SingSettingsPanel$10;->this$0:Laurabuyfix/SingSettingsPanel;

    invoke-static {p1}, Laurabuyfix/SingSettingsPanel;->access$1200(Laurabuyfix/SingSettingsPanel;)Landroid/widget/Switch;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Switch;->toggle()V

    return-void
.end method

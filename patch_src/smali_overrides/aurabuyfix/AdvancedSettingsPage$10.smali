.class Laurabuyfix/AdvancedSettingsPage$10;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage;->addToggleRow(Landroid/widget/LinearLayout;Landroid/content/Context;Laurabuyfix/AdvancedSettingsPage$Palette;Ljava/lang/String;Ljava/lang/String;ZLaurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$sw:Laurabuyfix/AdvancedSettingsPage$NativeSwitch;


# direct methods
.method constructor <init>(Laurabuyfix/AdvancedSettingsPage$NativeSwitch;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 450
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$10;->val$sw:Laurabuyfix/AdvancedSettingsPage$NativeSwitch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 452
    iget-object p1, p0, Laurabuyfix/AdvancedSettingsPage$10;->val$sw:Laurabuyfix/AdvancedSettingsPage$NativeSwitch;

    invoke-virtual {p1}, Laurabuyfix/AdvancedSettingsPage$NativeSwitch;->toggle()V

    return-void
.end method

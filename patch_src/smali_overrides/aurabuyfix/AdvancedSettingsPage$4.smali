.class Laurabuyfix/AdvancedSettingsPage$4;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Laurabuyfix/AdvancedSettingsPage$NativeSwitch$OnChange;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage;->buildPageView(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .registers 3

    .line 206
    const-string v0, "high_refresh_rate_enabled"

    invoke-static {v0, p1}, Laurabuyfix/SettingsModPatch;->writeBoolPref(Ljava/lang/String;Z)V

    .line 207
    # invokes: Laurabuyfix/AdvancedSettingsPage;->applyHighRefresh(Z)V
    invoke-static {p1}, Laurabuyfix/AdvancedSettingsPage;->access$300(Z)V

    return-void
.end method

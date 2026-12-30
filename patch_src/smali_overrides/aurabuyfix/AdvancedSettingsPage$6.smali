.class Laurabuyfix/AdvancedSettingsPage$6;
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

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .registers 3

    .line 227
    const-string v0, "auramix_v3_enabled"

    invoke-static {v0, p1}, Laurabuyfix/SettingsModPatch;->writeBoolPref(Ljava/lang/String;Z)V

    .line 228
    const-string v0, "auramix_v3_gain"

    invoke-static {v0, p1}, Laurabuyfix/SettingsModPatch;->writeBoolPref(Ljava/lang/String;Z)V

    .line 229
    const-string v0, "mix_xfade_enabled"

    invoke-static {v0, p1}, Laurabuyfix/SettingsModPatch;->writeBoolPref(Ljava/lang/String;Z)V

    return-void
.end method

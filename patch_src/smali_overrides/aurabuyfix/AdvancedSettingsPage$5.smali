.class Laurabuyfix/AdvancedSettingsPage$5;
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

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Z)V
    .registers 3

    .line 215
    const-string v0, "bg_power_adapt_enabled"

    invoke-static {v0, p1}, Laurabuyfix/SettingsModPatch;->writeBoolPref(Ljava/lang/String;Z)V

    return-void
.end method

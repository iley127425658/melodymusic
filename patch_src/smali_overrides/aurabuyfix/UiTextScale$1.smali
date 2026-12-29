.class Laurabuyfix/UiTextScale$1;
.super Ljava/lang/Object;
.source "UiTextScale.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UiTextScale;->ensureInit(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 70
    iput-object p1, p0, Laurabuyfix/UiTextScale$1;->val$prefs:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    if-eqz p2, :cond_0

    .line 73
    const-string p1, "uiScalePreset"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "customUiScalePercentHundredths"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 74
    :cond_0
    :try_start_0
    iget-object p1, p0, Laurabuyfix/UiTextScale$1;->val$prefs:Landroid/content/SharedPreferences;

    invoke-static {p1}, Laurabuyfix/UiTextScale;->access$100(Landroid/content/SharedPreferences;)F

    move-result p1

    invoke-static {p1}, Laurabuyfix/UiTextScale;->access$002(F)F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    :catchall_0
    invoke-static {}, Laurabuyfix/UiTextScale;->access$300()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Laurabuyfix/UiTextScale$1$1;

    invoke-direct {p2, p0}, Laurabuyfix/UiTextScale$1$1;-><init>(Laurabuyfix/UiTextScale$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.class final Laurabuyfix/IconSwitch$OptionClick;
.super Ljava/lang/Object;
.source "IconSwitch.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/IconSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OptionClick"
.end annotation


# instance fields
.field private final mode:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 257
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/IconSwitch$OptionClick;->mode:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 259
    invoke-static {}, Laurabuyfix/IconSwitch;->access$500()Landroid/content/Context;

    move-result-object p1

    .line 260
    :try_start_0
    invoke-static {}, Laurabuyfix/IconSwitch;->access$600()Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Laurabuyfix/IconSwitch;->access$600()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 261
    :catchall_0
    :cond_0
    :try_start_1
    invoke-static {}, Laurabuyfix/IconSwitch;->access$700()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "style"

    iget-object v2, p0, Laurabuyfix/IconSwitch$OptionClick;->mode:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 262
    :catchall_1
    iget-object v0, p0, Laurabuyfix/IconSwitch$OptionClick;->mode:Ljava/lang/String;

    invoke-static {v0}, Laurabuyfix/IconSwitch;->access$800(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 263
    invoke-static {v0}, Laurabuyfix/IconSwitch;->access$900(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 264
    const-string p1, "auto"

    iget-object v0, p0, Laurabuyfix/IconSwitch$OptionClick;->mode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "\u81ea\u52a8\u8ddf\u968f\u7cfb\u7edf"

    goto :goto_0

    :cond_1
    const-string p1, "dark"

    iget-object v0, p0, Laurabuyfix/IconSwitch$OptionClick;->mode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "\u6df1\u8272"

    goto :goto_0

    :cond_2
    const-string p1, "\u9ed8\u8ba4"

    :goto_0
    const-string v0, "\u5df2\u8bbe\u4e3a"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    return-void

    :cond_3
    if-eqz p1, :cond_4

    .line 267
    invoke-static {p1, v0}, Laurabuyfix/IconSwitch;->access$1000(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    .line 268
    :cond_4
    invoke-static {v0}, Laurabuyfix/IconSwitch;->access$1100(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.class final Laurabuyfix/SingSettingsPanel$ShowTask;
.super Ljava/lang/Object;
.source "SingSettingsPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/SingSettingsPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ShowTask"
.end annotation


# instance fields
.field private final c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/SingSettingsPanel$ShowTask;->c:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 146
    iget-object v0, p0, Laurabuyfix/SingSettingsPanel$ShowTask;->c:Landroid/content/Context;

    invoke-static {v0}, Laurabuyfix/SingSettingsPanel;->show(Landroid/content/Context;)V

    return-void
.end method

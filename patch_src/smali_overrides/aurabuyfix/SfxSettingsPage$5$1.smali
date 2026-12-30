.class Laurabuyfix/SfxSettingsPage$5$1;
.super Ljava/lang/Object;
.source "SfxSettingsPage.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SfxSettingsPage$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SfxSettingsPage$5;

.field final synthetic val$fTickSt:Ljava/lang/Object;


# direct methods
.method constructor <init>(Laurabuyfix/SfxSettingsPage$5;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 176
    iput-object p1, p0, Laurabuyfix/SfxSettingsPage$5$1;->this$0:Laurabuyfix/SfxSettingsPage$5;

    iput-object p2, p0, Laurabuyfix/SfxSettingsPage$5$1;->val$fTickSt:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 179
    :try_start_0
    new-instance v0, Laurabuyfix/SfxSettingsPage$5$1$1;

    invoke-direct {v0, p0}, Laurabuyfix/SfxSettingsPage$5$1$1;-><init>(Laurabuyfix/SfxSettingsPage$5$1;)V

    const/4 v1, 0x1

    invoke-static {v0, v1}, Laurabuyfix/AmbientSheet;->showDialog(Ljava/lang/Runnable;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 189
    :catchall_0
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

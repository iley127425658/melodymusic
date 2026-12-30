.class Laurabuyfix/SfxSettingsPage$5$1$1;
.super Ljava/lang/Object;
.source "SfxSettingsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SfxSettingsPage$5$1;->run()Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Laurabuyfix/SfxSettingsPage$5$1;


# direct methods
.method constructor <init>(Laurabuyfix/SfxSettingsPage$5$1;)V
    .locals 0

    .line 179
    iput-object p1, p0, Laurabuyfix/SfxSettingsPage$5$1$1;->this$1:Laurabuyfix/SfxSettingsPage$5$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 182
    :try_start_0
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$700()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/SfxSettingsPage$5$1$1;->this$1:Laurabuyfix/SfxSettingsPage$5$1;

    iget-object v1, v1, Laurabuyfix/SfxSettingsPage$5$1;->val$fTickSt:Ljava/lang/Object;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 183
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 184
    :goto_0
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$800()Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v3, p0, Laurabuyfix/SfxSettingsPage$5$1$1;->this$1:Laurabuyfix/SfxSettingsPage$5$1;

    iget-object v3, v3, Laurabuyfix/SfxSettingsPage$5$1;->val$fTickSt:Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

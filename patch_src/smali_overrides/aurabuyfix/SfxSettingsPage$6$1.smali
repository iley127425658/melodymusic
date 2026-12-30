.class Laurabuyfix/SfxSettingsPage$6$1;
.super Ljava/lang/Object;
.source "SfxSettingsPage.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SfxSettingsPage$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SfxSettingsPage$6;


# direct methods
.method constructor <init>(Laurabuyfix/SfxSettingsPage$6;)V
    .locals 0

    .line 221
    iput-object p1, p0, Laurabuyfix/SfxSettingsPage$6$1;->this$0:Laurabuyfix/SfxSettingsPage$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 223
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 224
    :goto_0
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$800()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/SfxSettingsPage$6$1;->this$0:Laurabuyfix/SfxSettingsPage$6;

    iget-object v1, v1, Laurabuyfix/SfxSettingsPage$6;->val$fState:Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$1000()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/SfxSettingsPage$6$1;->this$0:Laurabuyfix/SfxSettingsPage$6;

    iget-object v1, v1, Laurabuyfix/SfxSettingsPage$6;->val$rowId:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    :try_start_0
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$1100()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/SfxSettingsPage$6$1;->this$0:Laurabuyfix/SfxSettingsPage$6;

    iget v1, v1, Laurabuyfix/SfxSettingsPage$6;->val$leoTag:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 228
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$1200()Ljava/lang/reflect/Field;

    move-result-object v1

    iget-object v3, p0, Laurabuyfix/SfxSettingsPage$6$1;->this$0:Laurabuyfix/SfxSettingsPage$6;

    iget-object v3, v3, Laurabuyfix/SfxSettingsPage$6;->val$dx1Obj:Ljava/lang/Object;

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 229
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$1300()Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 231
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$800()Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v3, p0, Laurabuyfix/SfxSettingsPage$6$1;->this$0:Laurabuyfix/SfxSettingsPage$6;

    iget-object v3, v3, Laurabuyfix/SfxSettingsPage$6;->val$fState:Ljava/lang/Object;

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {v3, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "leo_"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Laurabuyfix/SfxSettingsPage$6$1;->this$0:Laurabuyfix/SfxSettingsPage$6;

    iget-object v1, v1, Laurabuyfix/SfxSettingsPage$6;->val$rowId:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Laurabuyfix/SfxSettingsPage;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 234
    :goto_1
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

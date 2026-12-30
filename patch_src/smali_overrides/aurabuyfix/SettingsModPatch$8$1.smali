.class Laurabuyfix/SettingsModPatch$8$1;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Laurabuyfix/SettingsModPatch$Nc2Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SettingsModPatch$8;


# direct methods
.method constructor <init>(Laurabuyfix/SettingsModPatch$8;)V
    .registers 2

    .line 547
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$8$1;->this$0:Laurabuyfix/SettingsModPatch$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 549
    iget-object v0, p0, Laurabuyfix/SettingsModPatch$8$1;->this$0:Laurabuyfix/SettingsModPatch$8;

    iget-object v0, v0, Laurabuyfix/SettingsModPatch$8;->val$cb:Laurabuyfix/CRef$Cb1;

    invoke-interface {v0, p1}, Laurabuyfix/CRef$Cb1;->run(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.class Laurabuyfix/SettingsModPatch$3$1;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch$3;->run(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SettingsModPatch$3;


# direct methods
.method constructor <init>(Laurabuyfix/SettingsModPatch$3;)V
    .registers 2

    .line 356
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$3$1;->this$0:Laurabuyfix/SettingsModPatch$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .registers 3

    .line 358
    invoke-static {}, Laurabuyfix/SettingsModPatch;->getSavedNav()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "advanced_settings"

    invoke-static {v0, v1}, Laurabuyfix/SettingsModPatch;->navigate(Ljava/lang/Object;Ljava/lang/String;)V

    .line 359
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.class Laurabuyfix/SettingsModPatch$3;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Laurabuyfix/SettingsModPatch$ItemBody;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch;->addHomeAdvancedItem(Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 355
    :cond_3
    # invokes: Laurabuyfix/SettingsModPatch;->buildHomeIcon()Ljava/lang/Object;
    invoke-static {}, Laurabuyfix/SettingsModPatch;->access$300()Ljava/lang/Object;

    move-result-object v0

    .line 356
    new-instance v1, Laurabuyfix/SettingsModPatch$3$1;

    invoke-direct {v1, p0}, Laurabuyfix/SettingsModPatch$3$1;-><init>(Laurabuyfix/SettingsModPatch$3;)V

    invoke-static {v1}, Laurabuyfix/SettingsModPatch;->makeSafeLc2(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v1

    .line 362
    new-instance v2, Laurabuyfix/SettingsModPatch$3$2;

    invoke-direct {v2, p0, v0, v1, p1}, Laurabuyfix/SettingsModPatch$3$2;-><init>(Laurabuyfix/SettingsModPatch$3;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const v0, 0x6b511022

    invoke-static {p1, v0, v2}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    return-void
.end method

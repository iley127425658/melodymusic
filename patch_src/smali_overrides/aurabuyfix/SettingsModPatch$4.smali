.class Laurabuyfix/SettingsModPatch$4;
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


# instance fields
.field final synthetic val$rowJ21:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 378
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$4;->val$rowJ21:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 382
    :cond_3
    new-instance v0, Laurabuyfix/SettingsModPatch$4$1;

    invoke-direct {v0, p0, p1}, Laurabuyfix/SettingsModPatch$4$1;-><init>(Laurabuyfix/SettingsModPatch$4;Ljava/lang/Object;)V

    const v1, 0x6b511023

    invoke-static {p1, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V

    return-void
.end method

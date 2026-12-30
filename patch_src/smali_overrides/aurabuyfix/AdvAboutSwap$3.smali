.class Laurabuyfix/AdvAboutSwap$3;
.super Ljava/lang/Object;
.source "AdvAboutSwap.java"

# interfaces
.implements Laurabuyfix/SettingsModPatch$ItemBody;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvAboutSwap;->addAboutHomeItem(Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$clickLc2:Ljava/lang/Object;

.field final synthetic val$iconObj:Ljava/lang/Object;

.field final synthetic val$mH21D:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 58
    iput-object p1, p0, Laurabuyfix/AdvAboutSwap$3;->val$mH21D:Ljava/lang/reflect/Method;

    iput-object p2, p0, Laurabuyfix/AdvAboutSwap$3;->val$iconObj:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/AdvAboutSwap$3;->val$clickLc2:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)V
    .registers 4

    .line 61
    :try_start_0
    new-instance v0, Laurabuyfix/AdvAboutSwap$3$1;

    invoke-direct {v0, p0, p1}, Laurabuyfix/AdvAboutSwap$3$1;-><init>(Laurabuyfix/AdvAboutSwap$3;Ljava/lang/Object;)V

    const v1, 0x6b612022

    invoke-static {p1, v1, v0}, Laurabuyfix/CRef;->group(Ljava/lang/Object;ILaurabuyfix/CRef$Body;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    goto :goto_20

    :catchall_c
    move-exception p1

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "render about row err: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AdvAboutSwap"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_20
    return-void
.end method

.class Laurabuyfix/OobeKit$1;
.super Ljava/lang/Object;
.source "OobeKit.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeKit;->render(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$model:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Laurabuyfix/OobeKit$1;->val$model:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/OobeKit$1;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const/4 v0, 0x0

    .line 49
    :try_start_1
    invoke-static {v0}, Laurabuyfix/OobeCrashShield;->onEnter(Landroid/content/Context;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_4

    .line 52
    :catchall_4
    :try_start_4
    new-instance v1, Laurabuyfix/OobeKit$1$1;

    invoke-direct {v1, p0}, Laurabuyfix/OobeKit$1$1;-><init>(Laurabuyfix/OobeKit$1;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    .line 73
    new-instance v2, Laurabuyfix/OobeKit$1$2;

    invoke-direct {v2, p0}, Laurabuyfix/OobeKit$1$2;-><init>(Laurabuyfix/OobeKit$1;)V

    invoke-static {v2}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    .line 83
    invoke-static {v3}, Laurabuyfix/CRef;->fillMaxS(F)Ljava/lang/Object;

    move-result-object v3

    .line 84
    iget-object v4, p0, Laurabuyfix/OobeKit$1;->val$composer:Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v1, v3, v2, v4, v5}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :try_end_22
    .catchall {:try_start_4 .. :try_end_22} :catchall_23

    goto :goto_36

    :catchall_23
    move-exception v1

    .line 86
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "render slot err "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Laurabuyfix/OobeCrashShield;->trace(Landroid/content/Context;Ljava/lang/String;Z)V

    :goto_36
    return-void
.end method

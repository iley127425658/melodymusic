.class final Laurabuyfix/BuyLocalData$3;
.super Ljava/lang/Object;
.source "BuyLocalData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BuyLocalData;->postDone(Laurabuyfix/BuyLocalData$Callback;ZLjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/BuyLocalData$Callback;

.field final synthetic val$err:Ljava/lang/String;

.field final synthetic val$json:Ljava/lang/String;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Laurabuyfix/BuyLocalData$Callback;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 347
    iput-object p1, p0, Laurabuyfix/BuyLocalData$3;->val$cb:Laurabuyfix/BuyLocalData$Callback;

    iput-boolean p2, p0, Laurabuyfix/BuyLocalData$3;->val$ok:Z

    iput-object p3, p0, Laurabuyfix/BuyLocalData$3;->val$json:Ljava/lang/String;

    iput-object p4, p0, Laurabuyfix/BuyLocalData$3;->val$err:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 349
    :try_start_0
    iget-object v0, p0, Laurabuyfix/BuyLocalData$3;->val$cb:Laurabuyfix/BuyLocalData$Callback;

    iget-boolean v1, p0, Laurabuyfix/BuyLocalData$3;->val$ok:Z

    iget-object v2, p0, Laurabuyfix/BuyLocalData$3;->val$json:Ljava/lang/String;

    iget-object p0, p0, Laurabuyfix/BuyLocalData$3;->val$err:Ljava/lang/String;

    invoke-interface {v0, v1, v2, p0}, Laurabuyfix/BuyLocalData$Callback;->onDone(ZLjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

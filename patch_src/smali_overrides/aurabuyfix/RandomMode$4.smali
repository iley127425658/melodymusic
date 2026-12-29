.class final Laurabuyfix/RandomMode$4;
.super Ljava/lang/Object;
.source "RandomMode.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/RandomMode;->onNext(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$v50:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 260
    iput-object p1, p0, Laurabuyfix/RandomMode$4;->val$v50:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 261
    iget-object v0, p0, Laurabuyfix/RandomMode$4;->val$v50:Ljava/lang/Object;

    invoke-static {v0}, Laurabuyfix/RandomMode;->isShuffle(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Laurabuyfix/RandomMode$4;->val$v50:Ljava/lang/Object;

    invoke-static {p0}, Laurabuyfix/RandomMode;->access$200(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

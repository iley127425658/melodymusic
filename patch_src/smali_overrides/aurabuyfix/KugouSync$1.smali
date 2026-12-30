.class final Laurabuyfix/KugouSync$1;
.super Ljava/lang/Object;
.source "KugouSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/KugouSync;->onHomeCompose(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    const/4 p0, 0x0

    .line 56
    invoke-static {p0}, Laurabuyfix/KugouSync;->pullCloud(Z)V

    return-void
.end method

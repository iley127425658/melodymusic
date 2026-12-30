.class final Laurabuyfix/KugouSync$2;
.super Ljava/lang/Object;
.source "KugouSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/KugouSync;->scheduleReconcile(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 139
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Laurabuyfix/KugouSync;->access$002(J)J

    const/4 p0, 0x1

    .line 140
    invoke-static {p0}, Laurabuyfix/KugouSync;->pullCloud(Z)V

    return-void
.end method

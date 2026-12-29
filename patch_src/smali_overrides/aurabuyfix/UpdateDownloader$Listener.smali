.class public interface abstract Laurabuyfix/UpdateDownloader$Listener;
.super Ljava/lang/Object;
.source "UpdateDownloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/UpdateDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onDone(Ljava/io/File;)V
.end method

.method public abstract onFailed(Ljava/lang/String;)V
.end method

.method public abstract onProgress(JJIJLjava/lang/String;)V
.end method

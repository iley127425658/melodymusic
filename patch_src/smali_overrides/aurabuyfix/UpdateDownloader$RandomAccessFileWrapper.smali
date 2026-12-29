.class final Laurabuyfix/UpdateDownloader$RandomAccessFileWrapper;
.super Ljava/lang/Object;
.source "UpdateDownloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/UpdateDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RandomAccessFileWrapper"
.end annotation


# instance fields
.field final raf:Ljava/io/RandomAccessFile;


# direct methods
.method constructor <init>(Ljava/io/RandomAccessFile;)V
    .locals 0

    .line 813
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/UpdateDownloader$RandomAccessFileWrapper;->raf:Ljava/io/RandomAccessFile;

    return-void
.end method

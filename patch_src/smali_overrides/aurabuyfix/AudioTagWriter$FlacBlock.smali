.class final Laurabuyfix/AudioTagWriter$FlacBlock;
.super Ljava/lang/Object;
.source "AudioTagWriter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AudioTagWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FlacBlock"
.end annotation


# instance fields
.field body:[B

.field type:I


# direct methods
.method constructor <init>(I[B)V
    .locals 0

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Laurabuyfix/AudioTagWriter$FlacBlock;->type:I

    iput-object p2, p0, Laurabuyfix/AudioTagWriter$FlacBlock;->body:[B

    return-void
.end method

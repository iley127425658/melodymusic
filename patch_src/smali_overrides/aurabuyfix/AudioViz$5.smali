.class final Laurabuyfix/AudioViz$5;
.super Ljava/lang/Object;
.source "AudioViz.java"

# interfaces
.implements Laurabuyfix/CoverOverlay$BitmapCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AudioViz;->tickCoverColor()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 403
    iput-object p1, p0, Laurabuyfix/AudioViz$5;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBitmap(Landroid/graphics/Bitmap;)V
    .locals 3

    const/4 v0, 0x0

    .line 406
    :try_start_0
    iget-object v1, p0, Laurabuyfix/AudioViz$5;->val$url:Ljava/lang/String;

    invoke-static {}, Laurabuyfix/AudioViz;->access$200()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 407
    invoke-static {p1}, Laurabuyfix/AudioViz;->access$300(Landroid/graphics/Bitmap;)[I

    move-result-object p1

    if-eqz p1, :cond_0

    .line 408
    iget-object v1, p0, Laurabuyfix/AudioViz$5;->val$url:Ljava/lang/String;

    invoke-static {v1, p1}, Laurabuyfix/AudioViz;->access$400(Ljava/lang/String;[I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 412
    :cond_0
    iget-object p0, p0, Laurabuyfix/AudioViz$5;->val$url:Ljava/lang/String;

    invoke-static {}, Laurabuyfix/AudioViz;->access$500()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :catchall_0
    iget-object p0, p0, Laurabuyfix/AudioViz$5;->val$url:Ljava/lang/String;

    invoke-static {}, Laurabuyfix/AudioViz;->access$500()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    :goto_0
    invoke-static {v0}, Laurabuyfix/AudioViz;->access$502(Ljava/lang/String;)Ljava/lang/String;

    :cond_1
    return-void
.end method

.class Laurabuyfix/CoverOverlay$2;
.super Ljava/lang/Object;
.source "CoverOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CoverOverlay;->fetchBitmapAsync(Ljava/lang/String;ILaurabuyfix/CoverOverlay$BitmapCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/CoverOverlay$BitmapCallback;


# direct methods
.method constructor <init>(Laurabuyfix/CoverOverlay$BitmapCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 66
    iput-object p1, p0, Laurabuyfix/CoverOverlay$2;->val$cb:Laurabuyfix/CoverOverlay$BitmapCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 67
    iget-object v0, p0, Laurabuyfix/CoverOverlay$2;->val$cb:Laurabuyfix/CoverOverlay$BitmapCallback;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Laurabuyfix/CoverOverlay$BitmapCallback;->onBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

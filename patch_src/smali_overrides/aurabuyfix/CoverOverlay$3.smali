.class Laurabuyfix/CoverOverlay$3;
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

.field final synthetic val$hit:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Laurabuyfix/CoverOverlay$BitmapCallback;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Laurabuyfix/CoverOverlay$3;->val$cb:Laurabuyfix/CoverOverlay$BitmapCallback;

    iput-object p2, p0, Laurabuyfix/CoverOverlay$3;->val$hit:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 75
    iget-object v0, p0, Laurabuyfix/CoverOverlay$3;->val$cb:Laurabuyfix/CoverOverlay$BitmapCallback;

    iget-object v1, p0, Laurabuyfix/CoverOverlay$3;->val$hit:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1}, Laurabuyfix/CoverOverlay$BitmapCallback;->onBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

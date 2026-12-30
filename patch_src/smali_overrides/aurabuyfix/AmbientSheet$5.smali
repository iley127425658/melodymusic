.class Laurabuyfix/AmbientSheet$5;
.super Ljava/lang/Object;
.source "AmbientSheet.java"

# interfaces
.implements Laurabuyfix/AmbientSheet$OnVal;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSheet;->buildAndShow(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$li:I


# direct methods
.method constructor <init>(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 453
    iput p1, p0, Laurabuyfix/AmbientSheet$5;->val$li:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVal(F)V
    .locals 1

    .line 454
    iget v0, p0, Laurabuyfix/AmbientSheet$5;->val$li:I

    invoke-static {v0, p1}, Laurabuyfix/AmbientSynth;->setLayer(IF)V

    return-void
.end method

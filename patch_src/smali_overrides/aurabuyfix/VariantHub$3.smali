.class Laurabuyfix/VariantHub$3;
.super Ljava/lang/Object;
.source "VariantHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VariantHub;->showDialogInner()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 179
    # invokes: Laurabuyfix/VariantHub;->showDialogInner()V
    invoke-static {}, Laurabuyfix/VariantHub;->access$100()V

    return-void
.end method

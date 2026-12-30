.class Laurabuyfix/BootMask$MaskView$3;
.super Ljava/lang/Object;
.source "BootMask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/BootMask$MaskView;->start(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/BootMask$MaskView;


# direct methods
.method constructor <init>(Laurabuyfix/BootMask$MaskView;)V
    .registers 2

    .line 115
    iput-object p1, p0, Laurabuyfix/BootMask$MaskView$3;->this$0:Laurabuyfix/BootMask$MaskView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 116
    iget-object v0, p0, Laurabuyfix/BootMask$MaskView$3;->this$0:Laurabuyfix/BootMask$MaskView;

    # invokes: Laurabuyfix/BootMask$MaskView;->beginExit()V
    invoke-static {v0}, Laurabuyfix/BootMask$MaskView;->access$000(Laurabuyfix/BootMask$MaskView;)V

    return-void
.end method

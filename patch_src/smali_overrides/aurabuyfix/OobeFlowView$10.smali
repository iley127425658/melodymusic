.class Laurabuyfix/OobeFlowView$10;
.super Ljava/lang/Object;
.source "OobeFlowView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFlowView;->onAttachedToWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeFlowView;


# direct methods
.method constructor <init>(Laurabuyfix/OobeFlowView;)V
    .registers 2

    .line 616
    iput-object p1, p0, Laurabuyfix/OobeFlowView$10;->this$0:Laurabuyfix/OobeFlowView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 616
    iget-object v0, p0, Laurabuyfix/OobeFlowView$10;->this$0:Laurabuyfix/OobeFlowView;

    invoke-virtual {v0}, Laurabuyfix/OobeFlowView;->applySystemBars()V

    return-void
.end method

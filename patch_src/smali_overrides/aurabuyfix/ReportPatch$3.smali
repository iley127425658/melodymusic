.class Laurabuyfix/ReportPatch$3;
.super Ljava/lang/Object;
.source "ReportPatch.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportPatch;->registerController(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctrl:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Laurabuyfix/ReportPatch$3;->val$ctrl:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 87
    iget-object v0, p0, Laurabuyfix/ReportPatch$3;->val$ctrl:Ljava/lang/Object;

    # invokes: Laurabuyfix/ReportPatch;->applyForControllerSafe(Ljava/lang/Object;)V
    invoke-static {v0}, Laurabuyfix/ReportPatch;->access$100(Ljava/lang/Object;)V

    return-void
.end method

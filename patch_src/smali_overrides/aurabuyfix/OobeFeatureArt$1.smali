.class Laurabuyfix/OobeFeatureArt$1;
.super Ljava/lang/Object;
.source "OobeFeatureArt.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/OobeFeatureArt;->setActive(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/OobeFeatureArt;


# direct methods
.method constructor <init>(Laurabuyfix/OobeFeatureArt;)V
    .registers 2

    .line 46
    iput-object p1, p0, Laurabuyfix/OobeFeatureArt$1;->this$0:Laurabuyfix/OobeFeatureArt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 47
    iget-object v0, p0, Laurabuyfix/OobeFeatureArt$1;->this$0:Laurabuyfix/OobeFeatureArt;

    # invokes: Laurabuyfix/OobeFeatureArt;->syncAnim()V
    invoke-static {v0}, Laurabuyfix/OobeFeatureArt;->access$000(Laurabuyfix/OobeFeatureArt;)V

    return-void
.end method

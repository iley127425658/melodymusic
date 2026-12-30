.class Laurabuyfix/AuraUiKit$3$1;
.super Ljava/lang/Object;
.source "AuraUiKit.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraUiKit$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AuraUiKit$3;


# direct methods
.method constructor <init>(Laurabuyfix/AuraUiKit$3;)V
    .locals 0

    .line 223
    iput-object p1, p0, Laurabuyfix/AuraUiKit$3$1;->this$0:Laurabuyfix/AuraUiKit$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 224
    invoke-static {}, Laurabuyfix/AuraUiKit;->dismissHomeLoading()V

    return-void
.end method

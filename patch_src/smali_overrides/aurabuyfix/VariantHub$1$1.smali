.class Laurabuyfix/VariantHub$1$1;
.super Ljava/lang/Object;
.source "VariantHub.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VariantHub$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/VariantHub$1;


# direct methods
.method constructor <init>(Laurabuyfix/VariantHub$1;)V
    .registers 2

    .line 119
    iput-object p1, p0, Laurabuyfix/VariantHub$1$1;->this$0:Laurabuyfix/VariantHub$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 121
    :try_start_0
    invoke-static {}, Laurabuyfix/VariantHub;->showDialog()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    .line 122
    :catchall_3
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

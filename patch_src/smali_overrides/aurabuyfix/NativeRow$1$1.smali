.class Laurabuyfix/NativeRow$1$1;
.super Ljava/lang/Object;
.source "NativeRow.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NativeRow$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/NativeRow$1;


# direct methods
.method constructor <init>(Laurabuyfix/NativeRow$1;)V
    .registers 2

    .line 55
    iput-object p1, p0, Laurabuyfix/NativeRow$1$1;->this$0:Laurabuyfix/NativeRow$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .registers 2

    .line 57
    :try_start_0
    iget-object v0, p0, Laurabuyfix/NativeRow$1$1;->this$0:Laurabuyfix/NativeRow$1;

    iget-object v0, v0, Laurabuyfix/NativeRow$1;->val$onClick:Ljava/lang/Runnable;

    if-eqz v0, :cond_d

    iget-object v0, p0, Laurabuyfix/NativeRow$1$1;->this$0:Laurabuyfix/NativeRow$1;

    iget-object v0, v0, Laurabuyfix/NativeRow$1;->val$onClick:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_d

    .line 58
    :catchall_d
    :cond_d
    :try_start_d
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_12

    return-object v0

    :catchall_12
    const/4 v0, 0x0

    return-object v0
.end method

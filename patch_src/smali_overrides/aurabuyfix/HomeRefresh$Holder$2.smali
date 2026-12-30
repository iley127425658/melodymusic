.class Laurabuyfix/HomeRefresh$Holder$2;
.super Ljava/lang/Object;
.source "HomeRefresh.java"

# interfaces
.implements Laurabuyfix/CRef$Cb2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HomeRefresh$Holder;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/HomeRefresh$Holder;


# direct methods
.method constructor <init>(Laurabuyfix/HomeRefresh$Holder;)V
    .locals 0

    .line 81
    iput-object p1, p0, Laurabuyfix/HomeRefresh$Holder$2;->this$0:Laurabuyfix/HomeRefresh$Holder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-eqz p1, :cond_0

    goto :goto_0

    .line 83
    :cond_0
    iget-object p1, p0, Laurabuyfix/HomeRefresh$Holder$2;->this$0:Laurabuyfix/HomeRefresh$Holder;

    iget-object p1, p1, Laurabuyfix/HomeRefresh$Holder;->lastComposer:Ljava/lang/Object;

    .line 84
    :goto_0
    iget-object p2, p0, Laurabuyfix/HomeRefresh$Holder$2;->this$0:Laurabuyfix/HomeRefresh$Holder;

    iget-object p2, p2, Laurabuyfix/HomeRefresh$Holder;->app:Ljava/lang/Object;

    if-eqz p2, :cond_1

    iget-object p2, p0, Laurabuyfix/HomeRefresh$Holder$2;->this$0:Laurabuyfix/HomeRefresh$Holder;

    iget-object p2, p2, Laurabuyfix/HomeRefresh$Holder;->pad:Ljava/lang/Object;

    if-eqz p2, :cond_1

    if-eqz p1, :cond_1

    .line 86
    :try_start_0
    invoke-static {}, Laurabuyfix/HomeRefresh;->access$100()Ljava/lang/reflect/Method;

    move-result-object p2

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/HomeRefresh$Holder$2;->this$0:Laurabuyfix/HomeRefresh$Holder;

    iget-object v1, v1, Laurabuyfix/HomeRefresh$Holder;->app:Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Laurabuyfix/HomeRefresh$Holder$2;->this$0:Laurabuyfix/HomeRefresh$Holder;

    iget-object v1, v1, Laurabuyfix/HomeRefresh$Holder;->pad:Ljava/lang/Object;

    const/4 v3, 0x1

    aput-object v1, v0, v3

    iget-object v1, p0, Laurabuyfix/HomeRefresh$Holder$2;->this$0:Laurabuyfix/HomeRefresh$Holder;

    iget-object v1, v1, Laurabuyfix/HomeRefresh$Holder;->lc2a:Ljava/lang/Object;

    const/4 v3, 0x2

    aput-object v1, v0, v3

    iget-object v1, p0, Laurabuyfix/HomeRefresh$Holder$2;->this$0:Laurabuyfix/HomeRefresh$Holder;

    iget v1, v1, Laurabuyfix/HomeRefresh$Holder;->f:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v3, 0x3

    aput-object v1, v0, v3

    iget-object p0, p0, Laurabuyfix/HomeRefresh$Holder$2;->this$0:Laurabuyfix/HomeRefresh$Holder;

    iget-object p0, p0, Laurabuyfix/HomeRefresh$Holder;->lc2b:Ljava/lang/Object;

    const/4 v1, 0x4

    aput-object p0, v0, v1

    const/4 p0, 0x5

    aput-object p1, v0, p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 p1, 0x6

    aput-object p0, v0, p1

    const/4 p0, 0x0

    invoke-virtual {p2, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    const-string p1, "AuraHomeRefresh"

    const-string p2, "content i70.D err"

    .line 88
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 91
    :cond_1
    :goto_1
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

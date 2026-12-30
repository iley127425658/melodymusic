.class Laurabuyfix/NativeRow$1;
.super Ljava/lang/Object;
.source "NativeRow.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/NativeRow;->row(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$onClick:Ljava/lang/Runnable;

.field final synthetic val$summary:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Laurabuyfix/NativeRow$1;->val$onClick:Ljava/lang/Runnable;

    iput-object p2, p0, Laurabuyfix/NativeRow$1;->val$title:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/NativeRow$1;->val$summary:Ljava/lang/String;

    iput-object p4, p0, Laurabuyfix/NativeRow$1;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 55
    :try_start_0
    # getter for: Laurabuyfix/NativeRow;->mCF0:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/NativeRow;->access$000()Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    # getter for: Laurabuyfix/NativeRow;->mCF0:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/NativeRow;->access$000()Ljava/lang/reflect/Method;

    move-result-object v0

    new-instance v2, Laurabuyfix/NativeRow$1$1;

    invoke-direct {v2, p0}, Laurabuyfix/NativeRow$1$1;-><init>(Laurabuyfix/NativeRow$1;)V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    goto :goto_1b

    :cond_1a
    move-object v6, v1

    .line 61
    :goto_1b
    # getter for: Laurabuyfix/NativeRow;->mH21D:Ljava/lang/reflect/Method;
    invoke-static {}, Laurabuyfix/NativeRow;->access$100()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Laurabuyfix/NativeRow$1;->val$title:Ljava/lang/String;

    iget-object v3, p0, Laurabuyfix/NativeRow$1;->val$summary:Ljava/lang/String;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v7, p0, Laurabuyfix/NativeRow$1;->val$composer:Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v5, 0xc

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v5, 0x0

    filled-new-array/range {v2 .. v9}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3a
    .catchall {:try_start_0 .. :try_end_3a} :catchall_3a

    :catchall_3a
    return-void
.end method

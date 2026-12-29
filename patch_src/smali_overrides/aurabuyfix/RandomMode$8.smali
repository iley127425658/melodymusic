.class final Laurabuyfix/RandomMode$8;
.super Ljava/lang/Object;
.source "RandomMode.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/RandomMode;->playListNative(Ljava/util/List;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$shuffle:Z

.field final synthetic val$songs:Ljava/util/List;

.field final synthetic val$startIdx:I


# direct methods
.method constructor <init>(Ljava/util/List;ZI)V
    .locals 0

    .line 716
    iput-object p1, p0, Laurabuyfix/RandomMode$8;->val$songs:Ljava/util/List;

    iput-boolean p2, p0, Laurabuyfix/RandomMode$8;->val$shuffle:Z

    iput p3, p0, Laurabuyfix/RandomMode$8;->val$startIdx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v0, p0

    const-string v1, "AuraRandomMode"

    const-string v2, "x3 fallback: "

    .line 719
    :try_start_0
    invoke-static {}, Laurabuyfix/RandomMode;->getV50()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_a

    .line 720
    iget-object v4, v0, Laurabuyfix/RandomMode$8;->val$songs:Ljava/util/List;

    if-eqz v4, :cond_a

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_2

    .line 724
    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, v0, Laurabuyfix/RandomMode$8;->val$songs:Ljava/util/List;

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 725
    iget-boolean v5, v0, Laurabuyfix/RandomMode$8;->val$shuffle:Z

    if-eqz v5, :cond_1

    .line 726
    invoke-static {v4}, Ljava/util/Collections;->shuffle(Ljava/util/List;)V

    .line 728
    :cond_1
    iget v5, v0, Laurabuyfix/RandomMode$8;->val$startIdx:I

    const/4 v6, 0x0

    if-ltz v5, :cond_2

    .line 729
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-lt v5, v7, :cond_3

    :cond_2
    move v5, v6

    :cond_3
    const/4 v7, 0x1

    .line 732
    :try_start_1
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "m5"

    new-array v10, v7, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v6

    invoke-static {v8, v9, v10}, Laurabuyfix/RandomMode;->access$600(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    if-eqz v8, :cond_5

    new-array v9, v7, [Ljava/lang/Object;

    .line 733
    iget-boolean v0, v0, Laurabuyfix/RandomMode$8;->val$shuffle:Z

    if-eqz v0, :cond_4

    move v0, v7

    goto :goto_0

    :cond_4
    move v0, v6

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v9, v6

    invoke-virtual {v8, v3, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_5
    const-wide/16 v8, 0x0

    const/4 v10, 0x4

    const/4 v11, 0x3

    const/4 v12, 0x2

    .line 737
    :try_start_2
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v13, "x3"

    new-array v14, v10, [Ljava/lang/Class;

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v15, v14, v6

    sget-object v15, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v15, v14, v7

    const-class v15, Ljava/util/List;

    aput-object v15, v14, v12

    sget-object v15, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v15, v14, v11

    invoke-static {v0, v13, v14}, Laurabuyfix/RandomMode;->access$600(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_6

    new-array v13, v10, [Ljava/lang/Object;

    .line 739
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    aput-object v14, v13, v6

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    aput-object v14, v13, v7

    aput-object v4, v13, v12

    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v14, v13, v11

    invoke-virtual {v0, v3, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    .line 743
    :try_start_3
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 746
    :cond_6
    invoke-static {v3}, Laurabuyfix/RandomMode;->access$700(Ljava/lang/Object;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v2, "v4"

    .line 747
    invoke-static {v3, v2}, Laurabuyfix/RandomMode;->access$800(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v0, :cond_b

    if-eqz v2, :cond_b

    .line 749
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move v14, v6

    move v15, v14

    .line 751
    :goto_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v14, v11, :cond_9

    new-array v11, v10, [Ljava/lang/Object;

    .line 752
    invoke-virtual {v4, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    aput-object v16, v11, v6

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    aput-object v16, v11, v7

    sget-object v16, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v16, v11, v12

    const/16 v16, 0x0

    const/16 v17, 0x3

    aput-object v16, v11, v17

    invoke-virtual {v0, v3, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-eqz v11, :cond_8

    if-ne v14, v5, :cond_7

    .line 754
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v15

    .line 755
    :cond_7
    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 758
    :cond_9
    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    .line 759
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "E0"

    const/4 v4, 0x3

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v5, v6

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v4, v5, v7

    const-class v4, Ljava/util/List;

    aput-object v4, v5, v12

    invoke-static {v0, v3, v5}, Laurabuyfix/RandomMode;->access$600(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_b

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    .line 761
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v3, v7

    aput-object v13, v3, v12

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 762
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "j"

    new-array v4, v6, [Ljava/lang/Class;

    invoke-static {v0, v3, v4}, Laurabuyfix/RandomMode;->access$600(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_b

    new-array v3, v6, [Ljava/lang/Object;

    .line 763
    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_a
    :goto_2
    const-string v0, "\u64ad\u653e\u5668\u672a\u5c31\u7eea\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    .line 721
    invoke-static {v0}, Laurabuyfix/RandomMode;->access$500(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return-void

    :catchall_2
    move-exception v0

    const-string v2, "playListNative err"

    .line 768
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_b
    :goto_3
    return-void
.end method

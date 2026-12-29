.class public final LSearchLock$Chain;
.super Llu6;
.source "SearchLock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LSearchLock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Chain"
.end annotation


# static fields
.field static final START:Ljava/lang/Object;


# instance fields
.field private awaitingResume:Z

.field private final bucket:[Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation
.end field

.field private finished:Z

.field private final model:Ljava/lang/Object;

.field private final mores:[Z

.field private nextIdx:I

.field private final page:I

.field private final query:Ljava/lang/String;

.field private final scope:Ljava/lang/Object;

.field private final totals:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 75
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LSearchLock$Chain;->START:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;ILm81;)V
    .locals 1

    const/4 v0, 0x1

    .line 88
    invoke-direct {p0, v0, p5}, Llu6;-><init>(ILm81;)V

    const/4 p5, 0x3

    .line 80
    new-array v0, p5, [Ljava/util/List;

    iput-object v0, p0, LSearchLock$Chain;->bucket:[Ljava/util/List;

    .line 81
    new-array v0, p5, [I

    iput-object v0, p0, LSearchLock$Chain;->totals:[I

    .line 82
    new-array p5, p5, [Z

    iput-object p5, p0, LSearchLock$Chain;->mores:[Z

    const/4 p5, 0x0

    .line 83
    iput p5, p0, LSearchLock$Chain;->nextIdx:I

    .line 84
    iput-boolean p5, p0, LSearchLock$Chain;->awaitingResume:Z

    .line 85
    iput-boolean p5, p0, LSearchLock$Chain;->finished:Z

    .line 89
    iput-object p1, p0, LSearchLock$Chain;->model:Ljava/lang/Object;

    .line 90
    iput-object p2, p0, LSearchLock$Chain;->query:Ljava/lang/String;

    .line 91
    iput-object p3, p0, LSearchLock$Chain;->scope:Ljava/lang/Object;

    .line 92
    iput p4, p0, LSearchLock$Chain;->page:I

    return-void
.end method

.method private buildMerged()Ljava/lang/Object;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 144
    const-string v1, "bj4"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "a"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 145
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 146
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    const-wide/16 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_0
    const/4 v12, 0x3

    if-ge v8, v12, :cond_4

    .line 153
    iget-object v12, v0, LSearchLock$Chain;->bucket:[Ljava/util/List;

    aget-object v12, v12, v8

    if-eqz v12, :cond_3

    .line 156
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v10

    if-le v10, v9, :cond_0

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v9

    .line 157
    :cond_0
    iget-object v10, v0, LSearchLock$Chain;->totals:[I

    aget v10, v10, v8

    if-lez v10, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v10

    :goto_1
    int-to-long v12, v10

    add-long/2addr v5, v12

    .line 158
    iget-object v10, v0, LSearchLock$Chain;->mores:[Z

    aget-boolean v10, v10, v8

    const/4 v12, 0x1

    if-eqz v10, :cond_2

    move v10, v12

    move v11, v10

    goto :goto_2

    :cond_2
    move v10, v12

    :cond_3
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_4
    const/4 v8, 0x0

    :goto_3
    if-ge v8, v9, :cond_a

    const/4 v13, 0x0

    :goto_4
    if-ge v13, v12, :cond_9

    .line 164
    iget-object v14, v0, LSearchLock$Chain;->bucket:[Ljava/util/List;

    aget-object v14, v14, v13

    if-eqz v14, :cond_8

    .line 165
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v15

    if-lt v8, v15, :cond_5

    goto :goto_7

    .line 166
    :cond_5
    invoke-interface {v14, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    if-nez v14, :cond_6

    goto :goto_7

    .line 169
    :cond_6
    :try_start_0
    invoke-virtual {v1, v14, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-object v15, v3

    :goto_5
    if-eqz v15, :cond_7

    goto :goto_6

    .line 170
    :cond_7
    new-instance v15, Ljava/lang/StringBuilder;

    const-string v7, "id:"

    invoke-direct {v15, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v14}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 171
    :goto_6
    invoke-interface {v4, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    :goto_7
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    :cond_9
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_a
    if-eqz v10, :cond_d

    const-wide/32 v7, 0x7fffffff

    cmp-long v1, v5, v7

    if-lez v1, :cond_b

    move-wide v5, v7

    .line 176
    :cond_b
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    int-to-long v7, v1

    cmp-long v1, v5, v7

    if-gez v1, :cond_c

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    int-to-long v5, v1

    .line 177
    :cond_c
    invoke-static {}, LSearchLock;->access$800()Ljava/lang/reflect/Constructor;

    move-result-object v1

    long-to-int v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v2, v4, v5, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 174
    :cond_d
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "all cloud sources failed"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private buildMergedQuietly()Ljava/lang/Object;
    .locals 5

    .line 181
    :try_start_0
    invoke-direct {p0}, LSearchLock$Chain;->buildMerged()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 182
    :catchall_0
    :try_start_1
    invoke-static {}, LSearchLock;->access$800()Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v4, 0x0

    filled-new-array {v1, v3, v2, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v0

    .line 183
    :catchall_1
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0
.end method

.method private recordResult(ILjava/lang/Object;)V
    .locals 3

    if-ltz p1, :cond_3

    const/4 v0, 0x3

    if-lt p1, v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 129
    :try_start_0
    invoke-static {}, LSearchLock;->access$300()Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_2

    .line 130
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {}, LSearchLock;->access$400()Ljava/lang/Class;

    move-result-object v2

    if-ne v1, v2, :cond_2

    .line 131
    invoke-static {}, LSearchLock;->access$500()Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 132
    iget-object v2, p0, LSearchLock$Chain;->bucket:[Ljava/util/List;

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    aput-object v1, v2, p1

    .line 133
    iget-object v1, p0, LSearchLock$Chain;->totals:[I

    invoke-static {}, LSearchLock;->access$600()Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    aput v2, v1, p1

    .line 134
    iget-object v1, p0, LSearchLock$Chain;->mores:[Z

    invoke-static {}, LSearchLock;->access$700()Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p2

    aput-boolean p2, v1, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 138
    :catchall_0
    :cond_2
    iget-object p2, p0, LSearchLock$Chain;->bucket:[Ljava/util/List;

    aput-object v0, p2, p1

    .line 139
    iget-object p2, p0, LSearchLock$Chain;->totals:[I

    const/4 v0, 0x0

    aput v0, p2, p1

    .line 140
    iget-object p2, p0, LSearchLock$Chain;->mores:[Z

    aput-boolean v0, p2, p1

    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method public o(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 97
    iget-boolean v0, p0, LSearchLock$Chain;->finished:Z

    if-eqz v0, :cond_0

    return-object p1

    .line 98
    :cond_0
    iget-boolean v0, p0, LSearchLock$Chain;->awaitingResume:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 99
    iput-boolean v0, p0, LSearchLock$Chain;->awaitingResume:Z

    .line 100
    iget v0, p0, LSearchLock$Chain;->nextIdx:I

    sub-int/2addr v0, v1

    invoke-direct {p0, v0, p1}, LSearchLock$Chain;->recordResult(ILjava/lang/Object;)V

    .line 103
    :cond_1
    :goto_0
    :try_start_0
    iget p1, p0, LSearchLock$Chain;->nextIdx:I

    invoke-static {}, LSearchLock;->access$000()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-ge p1, v0, :cond_3

    .line 104
    iget p1, p0, LSearchLock$Chain;->nextIdx:I

    add-int/lit8 v0, p1, 0x1

    iput v0, p0, LSearchLock$Chain;->nextIdx:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 107
    :try_start_1
    invoke-static {}, LSearchLock;->access$100()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, LSearchLock$Chain;->model:Ljava/lang/Object;

    iget-object v3, p0, LSearchLock$Chain;->query:Ljava/lang/String;

    iget-object v4, p0, LSearchLock$Chain;->scope:Ljava/lang/Object;

    iget v5, p0, LSearchLock$Chain;->page:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {}, LSearchLock;->access$000()[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, p1

    move-object v7, p0

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 112
    :try_start_2
    invoke-static {}, LSearchLock;->access$200()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_2

    .line 113
    iput-boolean v1, p0, LSearchLock$Chain;->awaitingResume:Z

    .line 114
    invoke-static {}, LSearchLock;->access$200()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 116
    :cond_2
    invoke-direct {p0, p1, v0}, LSearchLock$Chain;->recordResult(ILjava/lang/Object;)V

    goto :goto_0

    .line 109
    :catchall_0
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p1, v0}, LSearchLock$Chain;->recordResult(ILjava/lang/Object;)V

    goto :goto_0

    .line 118
    :cond_3
    iput-boolean v1, p0, LSearchLock$Chain;->finished:Z

    .line 119
    invoke-direct {p0}, LSearchLock$Chain;->buildMerged()Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p1

    .line 121
    :catchall_1
    iput-boolean v1, p0, LSearchLock$Chain;->finished:Z

    .line 122
    invoke-direct {p0}, LSearchLock$Chain;->buildMergedQuietly()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

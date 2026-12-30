.class final Laurabuyfix/AuraPanelUi$5;
.super Ljava/lang/Object;
.source "AuraPanelUi.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPanelUi;->addChoice(Ljava/lang/Object;ILjava/lang/String;[Ljava/lang/String;ILaurabuyfix/AuraPanelUi$ChoiceCb;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/AuraPanelUi$ChoiceCb;

.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$initialIndex:I

.field final synthetic val$options:[Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>([Ljava/lang/String;ILjava/lang/Object;Laurabuyfix/AuraPanelUi$ChoiceCb;Ljava/lang/String;)V
    .locals 0

    .line 234
    iput-object p1, p0, Laurabuyfix/AuraPanelUi$5;->val$options:[Ljava/lang/String;

    iput p2, p0, Laurabuyfix/AuraPanelUi$5;->val$initialIndex:I

    iput-object p3, p0, Laurabuyfix/AuraPanelUi$5;->val$composer:Ljava/lang/Object;

    iput-object p4, p0, Laurabuyfix/AuraPanelUi$5;->val$cb:Laurabuyfix/AuraPanelUi$ChoiceCb;

    iput-object p5, p0, Laurabuyfix/AuraPanelUi$5;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 238
    :try_start_0
    iget-object v0, p0, Laurabuyfix/AuraPanelUi$5;->val$options:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iget v2, p0, Laurabuyfix/AuraPanelUi$5;->val$initialIndex:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 239
    iget-object v3, p0, Laurabuyfix/AuraPanelUi$5;->val$composer:Ljava/lang/Object;

    new-instance v4, Laurabuyfix/AuraPanelUi$5$1;

    invoke-direct {v4, p0, v0}, Laurabuyfix/AuraPanelUi$5$1;-><init>(Laurabuyfix/AuraPanelUi$5;I)V

    invoke-static {v3, v4}, Laurabuyfix/CRef;->remember(Ljava/lang/Object;Laurabuyfix/CRef$Factory;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 245
    nop

    .line 247
    :try_start_1
    invoke-static {v3}, Laurabuyfix/CRef;->stGet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 248
    instance-of v5, v4, Ljava/lang/Number;

    if-eqz v5, :cond_0

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 250
    :cond_0
    goto :goto_0

    .line 249
    :catchall_0
    move-exception v4

    .line 251
    :goto_0
    :try_start_2
    iget-object v4, p0, Laurabuyfix/AuraPanelUi$5;->val$options:[Ljava/lang/String;

    array-length v4, v4

    sub-int/2addr v4, v1

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 252
    iget-object v4, p0, Laurabuyfix/AuraPanelUi$5;->val$options:[Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 254
    new-instance v5, Laurabuyfix/AuraPanelUi$5$2;

    invoke-direct {v5, p0, v3}, Laurabuyfix/AuraPanelUi$5$2;-><init>(Laurabuyfix/AuraPanelUi$5;Ljava/lang/Object;)V

    invoke-static {v5}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 272
    nop

    .line 274
    const/4 v5, 0x0

    :try_start_3
    invoke-static {}, Laurabuyfix/AuraPanelUi;->access$400()Ljava/lang/reflect/Method;

    move-result-object v6

    if-eqz v6, :cond_1

    invoke-static {}, Laurabuyfix/AuraPanelUi;->access$500()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 275
    invoke-static {}, Laurabuyfix/AuraPanelUi;->access$400()Ljava/lang/reflect/Method;

    move-result-object v6

    iget-object v7, p0, Laurabuyfix/AuraPanelUi$5;->val$composer:Ljava/lang/Object;

    new-array v8, v1, [Ljava/lang/Object;

    invoke-static {}, Laurabuyfix/AuraPanelUi;->access$500()Ljava/lang/Object;

    move-result-object v9

    aput-object v9, v8, v2

    invoke-virtual {v6, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    .line 278
    :cond_1
    move-object v6, v5

    :goto_1
    goto :goto_2

    .line 277
    :catchall_1
    move-exception v6

    move-object v6, v5

    .line 280
    :goto_2
    :try_start_4
    invoke-static {}, Laurabuyfix/AuraPanelUi;->access$600()Ljava/lang/reflect/Method;

    move-result-object v7

    const/16 v8, 0xc

    new-array v8, v8, [Ljava/lang/Object;

    iget-object v9, p0, Laurabuyfix/AuraPanelUi$5;->val$title:Ljava/lang/String;

    aput-object v9, v8, v2

    aput-object v4, v8, v1

    const/4 v1, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v8, v1

    const/4 v0, 0x3

    aput-object v5, v8, v0

    const/4 v0, 0x4

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v1, v8, v0

    const/4 v0, 0x5

    aput-object v6, v8, v0

    const/4 v0, 0x6

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v1, v8, v0

    const/4 v0, 0x7

    aput-object v5, v8, v0

    const/16 v0, 0x8

    aput-object v3, v8, v0

    const/16 v0, 0x9

    iget-object v1, p0, Laurabuyfix/AuraPanelUi$5;->val$composer:Ljava/lang/Object;

    aput-object v1, v8, v0

    const/16 v0, 0xa

    .line 282
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v0

    const/16 v0, 0xb

    const/16 v1, 0xd8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v8, v0

    .line 280
    invoke-virtual {v7, v5, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 285
    goto :goto_3

    .line 283
    :catchall_2
    move-exception v0

    .line 284
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 286
    :goto_3
    return-void
.end method

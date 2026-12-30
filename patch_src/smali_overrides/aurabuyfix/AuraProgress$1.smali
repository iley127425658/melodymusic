.class Laurabuyfix/AuraProgress$1;
.super Ljava/lang/Object;
.source "AuraProgress.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraProgress;->onSelect(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 228
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_b

    .line 229
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    goto :goto_27

    .line 230
    :cond_b
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_26

    .line 231
    check-cast p1, Ljava/lang/String;

    .line 232
    # getter for: Laurabuyfix/AuraProgress;->OPTIONS:Ljava/util/List;
    invoke-static {}, Laurabuyfix/AuraProgress;->access$000()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_24

    .line 235
    :try_start_1b
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_23
    .catchall {:try_start_1b .. :try_end_23} :catchall_24

    goto :goto_27

    :catchall_24
    :cond_24
    move p1, v0

    goto :goto_27

    :cond_26
    const/4 p1, -0x1

    :goto_27
    if-ltz p1, :cond_2c

    .line 241
    invoke-static {p1}, Laurabuyfix/AuraProgress;->setStyle(I)V

    .line 243
    :cond_2c
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

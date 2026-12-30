.class final Laurabuyfix/AuraPanelUi$3;
.super Ljava/lang/Object;
.source "AuraPanelUi.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPanelUi;->makeSectionItem(ILjava/lang/String;Laurabuyfix/AuraPanelUi$RowContent;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$innerJ21Holder:[Ljava/lang/Object;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 140
    iput-object p1, p0, Laurabuyfix/AuraPanelUi$3;->val$title:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/AuraPanelUi$3;->val$innerJ21Holder:[Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 144
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    .line 145
    const-string v1, "equals"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    array-length v1, v1

    if-ne v1, v3, :cond_3

    .line 146
    if-eqz p3, :cond_1

    array-length p2, p3

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    aget-object v2, p3, v4

    :cond_1
    :goto_0
    if-ne p1, v2, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 148
    :cond_3
    const-string v1, "hashCode"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    array-length v1, v1

    if-nez v1, :cond_4

    .line 149
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 151
    :cond_4
    const-string p1, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p1

    array-length p1, p1

    if-nez p1, :cond_5

    .line 152
    const-string p1, "AuraPanelOuterItem"

    return-object p1

    .line 154
    :cond_5
    const-string p1, "d"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    if-eqz p3, :cond_6

    array-length p1, p3

    const/4 p2, 0x3

    if-ne p1, p2, :cond_6

    aget-object p1, p3, v3

    if-eqz p1, :cond_6

    .line 155
    nop

    .line 156
    invoke-static {}, Laurabuyfix/AuraPanelUi;->access$100()V

    .line 157
    invoke-static {}, Laurabuyfix/AuraPanelUi;->access$200()Ljava/lang/reflect/Method;

    move-result-object p3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/AuraPanelUi$3;->val$title:Ljava/lang/String;

    aput-object v1, v0, v4

    iget-object v1, p0, Laurabuyfix/AuraPanelUi$3;->val$innerJ21Holder:[Ljava/lang/Object;

    aget-object v1, v1, v4

    aput-object v1, v0, v3

    const/4 v1, 0x2

    aput-object p1, v0, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, p2

    invoke-virtual {p3, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    :cond_6
    goto :goto_2

    .line 159
    :catchall_0
    move-exception p1

    .line 160
    invoke-static {p1}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 162
    :goto_2
    invoke-static {}, Laurabuyfix/AuraPanelUi;->access$000()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.class final Laurabuyfix/AuraPanelUi$1;
.super Ljava/lang/Object;
.source "AuraPanelUi.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPanelUi;->cd2Proxy(Laurabuyfix/AuraPanelUi$RowContent;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$content:Laurabuyfix/AuraPanelUi$RowContent;


# direct methods
.method constructor <init>(Laurabuyfix/AuraPanelUi$RowContent;)V
    .locals 0

    .line 89
    iput-object p1, p0, Laurabuyfix/AuraPanelUi$1;->val$content:Laurabuyfix/AuraPanelUi$RowContent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 93
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    .line 94
    const-string v1, "equals"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    array-length v1, v1

    if-ne v1, v2, :cond_3

    .line 95
    const/4 p2, 0x0

    if-eqz p3, :cond_1

    array-length v0, p3

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    aget-object p3, p3, p2

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p3, 0x0

    :goto_1
    if-ne p1, p3, :cond_2

    goto :goto_2

    :cond_2
    move v2, p2

    :goto_2
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 97
    :cond_3
    const-string v1, "hashCode"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    array-length v1, v1

    if-nez v1, :cond_4

    .line 98
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 100
    :cond_4
    const-string p1, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p1

    array-length p1, p1

    if-nez p1, :cond_5

    .line 101
    const-string p1, "AuraPanelSectionContent"

    return-object p1

    .line 103
    :cond_5
    const-string p1, "d"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    if-eqz p3, :cond_6

    array-length p1, p3

    const/4 p2, 0x3

    if-ne p1, p2, :cond_6

    aget-object p1, p3, v2

    if-eqz p1, :cond_6

    .line 104
    iget-object p2, p0, Laurabuyfix/AuraPanelUi$1;->val$content:Laurabuyfix/AuraPanelUi$RowContent;

    invoke-interface {p2, p1}, Laurabuyfix/AuraPanelUi$RowContent;->render(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    :cond_6
    goto :goto_3

    .line 106
    :catchall_0
    move-exception p1

    .line 107
    invoke-static {p1}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 109
    :goto_3
    invoke-static {}, Laurabuyfix/AuraPanelUi;->access$000()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

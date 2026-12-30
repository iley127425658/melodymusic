.class final Laurabuyfix/CRef$2;
.super Ljava/lang/Object;
.source "CRef.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CRef;->f2(Laurabuyfix/CRef$Cb2;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/CRef$Cb2;


# direct methods
.method constructor <init>(Laurabuyfix/CRef$Cb2;)V
    .locals 0

    .line 120
    iput-object p1, p0, Laurabuyfix/CRef$2;->val$cb:Laurabuyfix/CRef$Cb2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    if-eqz p2, :ng_skip_cr2
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "equals"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :ng_not_eq_cr2
    const/4 v1, 0x0
    if-eqz p3, :ng_ea_cr2
    array-length v2, p3
    if-lez v2, :ng_ea_cr2
    aget-object v1, p3, v1
    :ng_ea_cr2
    if-ne p1, v1, :ng_ef_cr2
    const/4 v1, 0x1
    goto :ng_er_cr2
    :ng_ef_cr2
    const/4 v1, 0x0
    :ng_er_cr2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    return-object v0
    :ng_not_eq_cr2
    const-string v1, "hashCode"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :ng_not_hc_cr2
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    return-object v0
    :ng_not_hc_cr2
    const-string v1, "toString"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :ng_skip_cr2
    const-string v0, "AuraProxy"
    return-object v0
    :ng_skip_cr2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 122
    iget-object p0, p0, Laurabuyfix/CRef$2;->val$cb:Laurabuyfix/CRef$Cb2;

    const/4 p1, 0x0

    if-eqz p3, :cond_0

    array-length p2, p3

    if-lez p2, :cond_0

    const/4 p2, 0x0

    aget-object p2, p3, p2

    goto :goto_0

    :cond_0
    move-object p2, p1

    :goto_0
    if-eqz p3, :cond_1

    array-length v0, p3

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    aget-object p1, p3, v1

    :cond_1
    invoke-interface {p0, p2, p1}, Laurabuyfix/CRef$Cb2;->run(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2

    goto :goto_1

    .line 123
    :cond_2
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    :goto_1
    return-object p0
.end method

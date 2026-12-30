.class final Laurabuyfix/CRef$3;
.super Ljava/lang/Object;
.source "CRef.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/CRef$Cb1;


# direct methods
.method constructor <init>(Laurabuyfix/CRef$Cb1;)V
    .locals 0

    .line 129
    iput-object p1, p0, Laurabuyfix/CRef$3;->val$cb:Laurabuyfix/CRef$Cb1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    if-eqz p2, :ng_skip_cr3
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "equals"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :ng_not_eq_cr3
    const/4 v1, 0x0
    if-eqz p3, :ng_ea_cr3
    array-length v2, p3
    if-lez v2, :ng_ea_cr3
    aget-object v1, p3, v1
    :ng_ea_cr3
    if-ne p1, v1, :ng_ef_cr3
    const/4 v1, 0x1
    goto :ng_er_cr3
    :ng_ef_cr3
    const/4 v1, 0x0
    :ng_er_cr3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    return-object v0
    :ng_not_eq_cr3
    const-string v1, "hashCode"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :ng_not_hc_cr3
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    return-object v0
    :ng_not_hc_cr3
    const-string v1, "toString"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :ng_skip_cr3
    const-string v0, "AuraProxy"
    return-object v0
    :ng_skip_cr3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 131
    iget-object p0, p0, Laurabuyfix/CRef$3;->val$cb:Laurabuyfix/CRef$Cb1;

    if-eqz p3, :cond_0

    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget-object p1, p3, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p0, p1}, Laurabuyfix/CRef$Cb1;->run(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1

    goto :goto_1

    .line 132
    :cond_1
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.class Laurabuyfix/SettingsModPatch$6;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch;->makeSafeLc2(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Laurabuyfix/CRef$Cb0;


# direct methods
.method constructor <init>(Laurabuyfix/CRef$Cb0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 488
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$6;->val$cb:Laurabuyfix/CRef$Cb0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 490
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    .line 491
    const-string v0, "hashCode"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    if-eqz p3, :cond_11

    array-length v0, p3

    if-nez v0, :cond_1a

    :cond_11
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 492
    :cond_1a
    const-string v0, "equals"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    if-eqz p3, :cond_34

    array-length v0, p3

    const/4 v1, 0x1

    if-ne v0, v1, :cond_34

    const/4 p2, 0x0

    aget-object p3, p3, p2

    if-ne p1, p3, :cond_2e

    goto :goto_2f

    :cond_2e
    move v1, p2

    :goto_2f
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 493
    :cond_34
    const-string p1, "toString"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    if-eqz p3, :cond_41

    array-length p1, p3

    if-nez p1, :cond_44

    :cond_41
    const-string p1, "AuraSafeLc2"

    return-object p1

    .line 494
    :cond_44
    const-string p1, "a"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6b

    .line 495
    :try_start_4c
    iget-object p1, p0, Laurabuyfix/SettingsModPatch$6;->val$cb:Laurabuyfix/CRef$Cb0;

    invoke-interface {p1}, Laurabuyfix/CRef$Cb0;->run()Ljava/lang/Object;
    :try_end_51
    .catchall {:try_start_4c .. :try_end_51} :catchall_52

    goto :goto_66

    :catchall_52
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "safeLc2 cb err: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SettingsModPatch"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    :goto_66
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 498
    :cond_6b
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

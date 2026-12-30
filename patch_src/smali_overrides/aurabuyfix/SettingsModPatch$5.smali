.class Laurabuyfix/SettingsModPatch$5;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch;->makeSafeNc2(Laurabuyfix/SettingsModPatch$Nc2Body;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$body:Laurabuyfix/SettingsModPatch$Nc2Body;


# direct methods
.method constructor <init>(Laurabuyfix/SettingsModPatch$Nc2Body;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 466
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$5;->val$body:Laurabuyfix/SettingsModPatch$Nc2Body;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 468
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    .line 469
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

    .line 470
    :cond_1a
    const-string v0, "equals"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_33

    if-eqz p3, :cond_33

    array-length v0, p3

    const/4 v2, 0x1

    if-ne v0, v2, :cond_33

    aget-object p2, p3, v1

    if-ne p1, p2, :cond_2e

    move v1, v2

    :cond_2e
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 471
    :cond_33
    const-string p1, "toString"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_43

    if-eqz p3, :cond_40

    array-length p1, p3

    if-nez p1, :cond_43

    :cond_40
    const-string p1, "AuraSafeNc2"

    return-object p1

    .line 472
    :cond_43
    const-string p1, "b"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_73

    .line 474
    :try_start_4b
    iget-object p1, p0, Laurabuyfix/SettingsModPatch$5;->val$body:Laurabuyfix/SettingsModPatch$Nc2Body;

    if-eqz p3, :cond_55

    array-length p2, p3

    if-lez p2, :cond_55

    aget-object p2, p3, v1

    goto :goto_56

    :cond_55
    const/4 p2, 0x0

    :goto_56
    invoke-interface {p1, p2}, Laurabuyfix/SettingsModPatch$Nc2Body;->run(Ljava/lang/Object;)V
    :try_end_59
    .catchall {:try_start_4b .. :try_end_59} :catchall_5a

    goto :goto_6e

    :catchall_5a
    move-exception p1

    .line 476
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "safeNc2 body err: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SettingsModPatch"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    :goto_6e
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 480
    :cond_73
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

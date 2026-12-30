.class Laurabuyfix/SettingsModPatch$7;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch;->makeJ21Obj(ILaurabuyfix/SettingsModPatch$ItemBody;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$body:Laurabuyfix/SettingsModPatch$ItemBody;


# direct methods
.method constructor <init>(Laurabuyfix/SettingsModPatch$ItemBody;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 507
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$7;->val$body:Laurabuyfix/SettingsModPatch$ItemBody;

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

    .line 509
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    .line 510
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

    .line 511
    :cond_1a
    const-string v0, "equals"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_33

    if-eqz p3, :cond_33

    array-length v0, p3

    if-ne v0, v2, :cond_33

    aget-object p2, p3, v1

    if-ne p1, p2, :cond_2e

    move v1, v2

    :cond_2e
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 512
    :cond_33
    const-string p1, "toString"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_43

    if-eqz p3, :cond_40

    array-length p1, p3

    if-nez p1, :cond_43

    :cond_40
    const-string p1, "AuraJ21Lambda"

    return-object p1

    .line 513
    :cond_43
    const-string p1, "d"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_91

    if-eqz p3, :cond_68

    .line 516
    array-length p1, p3

    :goto_4e
    if-ge v1, p1, :cond_68

    aget-object p2, p3, v1

    if-eqz p2, :cond_65

    .line 517
    # getter for: Laurabuyfix/SettingsModPatch;->clsYd2:Ljava/lang/Class;
    invoke-static {}, Laurabuyfix/SettingsModPatch;->access$000()Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_65

    # getter for: Laurabuyfix/SettingsModPatch;->clsYd2:Ljava/lang/Class;
    invoke-static {}, Laurabuyfix/SettingsModPatch;->access$000()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    goto :goto_69

    :cond_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_4e

    :cond_68
    const/4 p2, 0x0

    :goto_69
    if-nez p2, :cond_72

    if-eqz p3, :cond_72

    .line 520
    array-length p1, p3

    if-le p1, v2, :cond_72

    aget-object p2, p3, v2

    .line 521
    :cond_72
    :try_start_72
    iget-object p1, p0, Laurabuyfix/SettingsModPatch$7;->val$body:Laurabuyfix/SettingsModPatch$ItemBody;

    invoke-interface {p1, p2}, Laurabuyfix/SettingsModPatch$ItemBody;->run(Ljava/lang/Object;)V
    :try_end_77
    .catchall {:try_start_72 .. :try_end_77} :catchall_78

    goto :goto_8c

    :catchall_78
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "j21 body err: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SettingsModPatch"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 522
    :goto_8c
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 524
    :cond_91
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

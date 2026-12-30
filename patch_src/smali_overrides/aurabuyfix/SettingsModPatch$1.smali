.class Laurabuyfix/SettingsModPatch$1;
.super Ljava/lang/Object;
.source "SettingsModPatch.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SettingsModPatch;->makeCd2Proxy(Laurabuyfix/SettingsModPatch$Cd2Runner;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$runner:Laurabuyfix/SettingsModPatch$Cd2Runner;


# direct methods
.method constructor <init>(Laurabuyfix/SettingsModPatch$Cd2Runner;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 107
    iput-object p1, p0, Laurabuyfix/SettingsModPatch$1;->val$runner:Laurabuyfix/SettingsModPatch$Cd2Runner;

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

    .line 110
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    .line 111
    const-string v0, "hashCode"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 112
    :cond_15
    const-string v0, "equals"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_2e

    if-eqz p3, :cond_26

    array-length p2, p3

    if-lez p2, :cond_26

    aget-object v1, p3, v2

    :cond_26
    if-ne p1, v1, :cond_29

    const/4 v2, 0x1

    :cond_29
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 113
    :cond_2e
    const-string p1, "toString"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    const-string p1, "AuraCd2Lambda"

    return-object p1

    .line 114
    :cond_39
    const-string p1, "d"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4d

    if-eqz p3, :cond_48

    array-length p1, p3

    const/4 p2, 0x3

    if-ne p1, p2, :cond_48

    goto :goto_4d

    .line 127
    :cond_48
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_4d
    :goto_4d
    if-eqz p3, :cond_6b

    .line 117
    array-length p1, p3

    :goto_50
    if-ge v2, p1, :cond_6b

    aget-object p2, p3, v2

    if-eqz p2, :cond_68

    .line 118
    # getter for: Laurabuyfix/SettingsModPatch;->clsYd2:Ljava/lang/Class;
    invoke-static {}, Laurabuyfix/SettingsModPatch;->access$000()Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cond_68

    # getter for: Laurabuyfix/SettingsModPatch;->clsYd2:Ljava/lang/Class;
    invoke-static {}, Laurabuyfix/SettingsModPatch;->access$000()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    move-object v1, p2

    goto :goto_6b

    :cond_68
    add-int/lit8 v2, v2, 0x1

    goto :goto_50

    .line 124
    :cond_6b
    :goto_6b
    iget-object p1, p0, Laurabuyfix/SettingsModPatch$1;->val$runner:Laurabuyfix/SettingsModPatch$Cd2Runner;

    invoke-interface {p1, v1}, Laurabuyfix/SettingsModPatch$Cd2Runner;->run(Ljava/lang/Object;)V

    .line 125
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

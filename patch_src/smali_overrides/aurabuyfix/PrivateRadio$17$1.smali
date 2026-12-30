.class Laurabuyfix/PrivateRadio$17$1;
.super Ljava/lang/Object;
.source "PrivateRadio.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/PrivateRadio$17;->call()Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/PrivateRadio$17;


# direct methods
.method constructor <init>(Laurabuyfix/PrivateRadio$17;)V
    .registers 2

    .line 948
    iput-object p1, p0, Laurabuyfix/PrivateRadio$17$1;->this$0:Laurabuyfix/PrivateRadio$17;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 950
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    .line 951
    const-string v0, "equals"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1f

    if-eqz p3, :cond_16

    array-length p2, p3

    if-lez p2, :cond_16

    aget-object v1, p3, v3

    :cond_16
    if-ne p1, v1, :cond_19

    goto :goto_1a

    :cond_19
    move v2, v3

    :goto_1a
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 952
    :cond_1f
    const-string p1, "hashCode"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    const/16 p1, 0x11

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 953
    :cond_2e
    const-string p1, "toString"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    const-string p1, "PrivateRadioBlock"

    return-object p1

    .line 954
    :cond_39
    const-string p1, "k"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    if-eqz p3, :cond_7a

    array-length p1, p3

    const/4 p2, 0x2

    if-lt p1, p2, :cond_7a

    .line 955
    iget-object p1, p0, Laurabuyfix/PrivateRadio$17$1;->this$0:Laurabuyfix/PrivateRadio$17;

    iget-object p1, p1, Laurabuyfix/PrivateRadio$17;->val$plainArgs:[Ljava/lang/Object;

    array-length p1, p1

    add-int/2addr p1, v2

    new-array p1, p1, [Ljava/lang/Object;

    .line 956
    iget-object p2, p0, Laurabuyfix/PrivateRadio$17$1;->this$0:Laurabuyfix/PrivateRadio$17;

    iget-object p2, p2, Laurabuyfix/PrivateRadio$17;->val$plainArgs:[Ljava/lang/Object;

    iget-object v0, p0, Laurabuyfix/PrivateRadio$17$1;->this$0:Laurabuyfix/PrivateRadio$17;

    iget-object v0, v0, Laurabuyfix/PrivateRadio$17;->val$plainArgs:[Ljava/lang/Object;

    array-length v0, v0

    invoke-static {p2, v3, p1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 957
    iget-object p2, p0, Laurabuyfix/PrivateRadio$17$1;->this$0:Laurabuyfix/PrivateRadio$17;

    iget-object p2, p2, Laurabuyfix/PrivateRadio$17;->val$plainArgs:[Ljava/lang/Object;

    array-length p2, p2

    aget-object p3, p3, v2

    aput-object p3, p1, p2

    .line 959
    :try_start_64
    iget-object p2, p0, Laurabuyfix/PrivateRadio$17$1;->this$0:Laurabuyfix/PrivateRadio$17;

    iget-object p2, p2, Laurabuyfix/PrivateRadio$17;->val$m:Ljava/lang/reflect/Method;

    iget-object p3, p0, Laurabuyfix/PrivateRadio$17$1;->this$0:Laurabuyfix/PrivateRadio$17;

    iget-object p3, p3, Laurabuyfix/PrivateRadio$17;->val$receiver:Ljava/lang/Object;

    invoke-virtual {p2, p3, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_70
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_64 .. :try_end_70} :catch_71

    return-object p1

    :catch_71
    move-exception p1

    .line 961
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    if-eqz p2, :cond_79

    move-object p1, p2

    .line 962
    :cond_79
    throw p1

    :cond_7a
    return-object v1
.end method

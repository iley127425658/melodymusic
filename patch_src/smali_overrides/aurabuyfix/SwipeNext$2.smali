.class Laurabuyfix/SwipeNext$2;
.super Ljava/lang/Object;
.source "SwipeNext.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SwipeNext;->makeCd2Proxy(Ljava/lang/String;Laurabuyfix/SwipeNext$Holder;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Laurabuyfix/SwipeNext$Holder;

.field final synthetic val$label:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Laurabuyfix/SwipeNext$Holder;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 211
    iput-object p1, p0, Laurabuyfix/SwipeNext$2;->val$label:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/SwipeNext$2;->val$h:Laurabuyfix/SwipeNext$Holder;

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

    .line 214
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    .line 215
    const-string v0, "equals"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_20

    const/4 p2, 0x0

    if-eqz p3, :cond_16

    array-length v0, p3

    if-lez v0, :cond_16

    aget-object p3, p3, p2

    goto :goto_17

    :cond_16
    const/4 p3, 0x0

    :goto_17
    if-ne p1, p3, :cond_1a

    goto :goto_1b

    :cond_1a
    move v1, p2

    :goto_1b
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 216
    :cond_20
    const-string v0, "hashCode"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 217
    :cond_31
    const-string p1, "toString"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3c

    iget-object p1, p0, Laurabuyfix/SwipeNext$2;->val$label:Ljava/lang/String;

    return-object p1

    .line 218
    :cond_3c
    iget-object p1, p0, Laurabuyfix/SwipeNext$2;->val$h:Laurabuyfix/SwipeNext$Holder;

    if-eqz p1, :cond_59

    if-eqz p3, :cond_53

    .line 220
    array-length p1, p3

    const/4 p2, 0x2

    if-lt p1, p2, :cond_53

    aget-object p1, p3, v1

    instance-of p2, p1, Ljava/lang/Number;

    if-eqz p2, :cond_53

    .line 221
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    goto :goto_54

    :cond_53
    const/4 p1, 0x0

    .line 223
    :goto_54
    iget-object p2, p0, Laurabuyfix/SwipeNext$2;->val$h:Laurabuyfix/SwipeNext$Holder;

    # invokes: Laurabuyfix/SwipeNext;->handleDragEnd(Laurabuyfix/SwipeNext$Holder;F)V
    invoke-static {p2, p1}, Laurabuyfix/SwipeNext;->access$000(Laurabuyfix/SwipeNext$Holder;F)V

    .line 225
    :cond_59
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

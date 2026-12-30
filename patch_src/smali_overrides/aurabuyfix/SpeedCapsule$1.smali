.class final Laurabuyfix/SpeedCapsule$1;
.super Ljava/lang/Object;
.source "SpeedCapsule.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SpeedCapsule;->renderMoreItem(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 75
    iput-object p1, p0, Laurabuyfix/SpeedCapsule$1;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 77
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$000()Z

    move-result v1

    const-string v2, "speed_capsule_title"

    const-string v3, "\u500d\u901f/\u5b9a\u65f6\u80f6\u56ca"

    .line 78
    invoke-static {v2, v3}, Laurabuyfix/SpeedCapsule;->access$100(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_0

    const-string v1, "speed_capsule_on"

    const-string v2, "\u5df2\u5f00\u542f\uff1a\u70b9\u51fb\u5207\u500d\u901f\uff0c\u957f\u6309\u5207\u5b9a\u65f6"

    .line 80
    invoke-static {v1, v2}, Laurabuyfix/SpeedCapsule;->access$100(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "speed_capsule_off"

    const-string v2, "\u5f00\u542f\u540e\u5728\u64ad\u653e\u9875\u5e38\u9a7b\u663e\u793a\u500d\u901f\u6216\u5012\u8ba1\u65f6"

    .line 81
    invoke-static {v1, v2}, Laurabuyfix/SpeedCapsule;->access$100(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    move-object v5, v1

    .line 82
    new-instance v1, Laurabuyfix/SpeedCapsule$1$1;

    invoke-direct {v1, v0}, Laurabuyfix/SpeedCapsule$1$1;-><init>(Laurabuyfix/SpeedCapsule$1;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v8

    .line 88
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$300()Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, "h21"

    .line 89
    invoke-static {v1}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v9, Ljava/lang/String;

    const-class v10, Ljava/lang/String;

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v2, "bd2"

    .line 90
    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    const-string v2, "lc2"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    const-string v2, "yd2"

    invoke-static {v2}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v14

    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v16, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v9 .. v16}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "d"

    .line 89
    invoke-virtual {v1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/SpeedCapsule;->access$302(Ljava/lang/reflect/Method;)Ljava/lang/reflect/Method;

    .line 92
    :cond_1
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$300()Ljava/lang/reflect/Method;

    move-result-object v1

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v7, 0x0

    iget-object v9, v0, Laurabuyfix/SpeedCapsule$1;->val$composer:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 93
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array/range {v4 .. v11}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    .line 92
    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

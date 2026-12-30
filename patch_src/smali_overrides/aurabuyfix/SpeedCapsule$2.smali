.class final Laurabuyfix/SpeedCapsule$2;
.super Ljava/lang/Object;
.source "SpeedCapsule.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SpeedCapsule;->renderCapsule(Ljava/lang/Object;FFLjava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$bottomY:F

.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$v50:Ljava/lang/Object;

.field final synthetic val$x:F


# direct methods
.method constructor <init>(FFLjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 127
    iput p1, p0, Laurabuyfix/SpeedCapsule$2;->val$x:F

    iput p2, p0, Laurabuyfix/SpeedCapsule$2;->val$bottomY:F

    iput-object p3, p0, Laurabuyfix/SpeedCapsule$2;->val$v50:Ljava/lang/Object;

    iput-object p4, p0, Laurabuyfix/SpeedCapsule$2;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string v0, "kf4"

    .line 129
    invoke-static {}, Laurabuyfix/SpeedCapsule;->access$000()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 130
    :cond_0
    invoke-static {}, Laurabuyfix/CRef;->hf4()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "v45"

    .line 132
    invoke-static {v3}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "S"

    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/Class;

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    aput-object v7, v6, v2

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v7, v6, v8

    sget-object v7, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x2

    aput-object v7, v6, v9

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const-string v4, "bh6"

    .line 133
    invoke-static {v4}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v6, "p"

    new-array v7, v5, [Ljava/lang/Class;

    invoke-static {v0}, Laurabuyfix/CRef;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    aput-object v0, v7, v2

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v8

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    aput-object v0, v7, v9

    invoke-virtual {v4, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v1, v4, v2

    .line 135
    iget v6, p0, Laurabuyfix/SpeedCapsule$2;->val$x:F

    const/high16 v7, 0x40000000    # 2.0f

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v4, v8

    iget v6, p0, Laurabuyfix/SpeedCapsule$2;->val$bottomY:F

    const/high16 v7, 0x42580000    # 54.0f

    add-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v4, v9

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    new-array v3, v5, [Ljava/lang/Object;

    aput-object v1, v3, v2

    const/high16 v4, 0x42300000    # 44.0f

    .line 136
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v8

    const/high16 v4, 0x42080000    # 34.0f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v9

    invoke-virtual {v0, v6, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 138
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "modifier build err: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "AuraSpeedCapsule"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    .line 140
    :goto_0
    new-instance v1, Laurabuyfix/SpeedCapsule$2$1;

    invoke-direct {v1, p0}, Laurabuyfix/SpeedCapsule$2$1;-><init>(Laurabuyfix/SpeedCapsule$2;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    .line 146
    new-instance v3, Laurabuyfix/SpeedCapsule$2$2;

    invoke-direct {v3, p0}, Laurabuyfix/SpeedCapsule$2$2;-><init>(Laurabuyfix/SpeedCapsule$2;)V

    invoke-static {v3}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v3

    .line 152
    iget-object p0, p0, Laurabuyfix/SpeedCapsule$2;->val$composer:Ljava/lang/Object;

    invoke-static {v1, v0, v3, p0, v2}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void
.end method

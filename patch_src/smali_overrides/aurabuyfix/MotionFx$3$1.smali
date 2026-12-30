.class Laurabuyfix/MotionFx$3$1;
.super Ljava/lang/Object;
.source "MotionFx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/MotionFx$3;->onActivityResumed(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/MotionFx$3;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Laurabuyfix/MotionFx$3;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 83
    iput-object p1, p0, Laurabuyfix/MotionFx$3$1;->this$0:Laurabuyfix/MotionFx$3;

    iput-object p2, p0, Laurabuyfix/MotionFx$3$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 85
    :try_start_0
    iget-object v0, p0, Laurabuyfix/MotionFx$3$1;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Laurabuyfix/ScrollFeel;->attachActivity(Landroid/app/Activity;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_5

    :catchall_5
    return-void
.end method

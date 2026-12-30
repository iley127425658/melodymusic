.class Laurabuyfix/SingCapsuleView$2;
.super Ljava/lang/Object;
.source "SingCapsuleView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/SingCapsuleView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/SingCapsuleView;


# direct methods
.method constructor <init>(Laurabuyfix/SingCapsuleView;)V
    .locals 0

    .line 334
    iput-object p1, p0, Laurabuyfix/SingCapsuleView$2;->this$0:Laurabuyfix/SingCapsuleView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 337
    :try_start_0
    iget-object v0, p0, Laurabuyfix/SingCapsuleView$2;->this$0:Laurabuyfix/SingCapsuleView;

    invoke-static {v0}, Laurabuyfix/SingCapsuleView;->access$100(Laurabuyfix/SingCapsuleView;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Laurabuyfix/SingCapsuleView$2;->this$0:Laurabuyfix/SingCapsuleView;

    invoke-static {v0}, Laurabuyfix/SingCapsuleView;->access$200(Laurabuyfix/SingCapsuleView;)I

    move-result v0

    if-gez v0, :cond_1

    iget-object v0, p0, Laurabuyfix/SingCapsuleView$2;->this$0:Laurabuyfix/SingCapsuleView;

    invoke-static {v0}, Laurabuyfix/SingCapsuleView;->access$300(Laurabuyfix/SingCapsuleView;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 338
    :cond_0
    iget-object v0, p0, Laurabuyfix/SingCapsuleView$2;->this$0:Laurabuyfix/SingCapsuleView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Laurabuyfix/SingCapsuleView;->access$302(Laurabuyfix/SingCapsuleView;Z)Z

    .line 339
    iget-object v0, p0, Laurabuyfix/SingCapsuleView$2;->this$0:Laurabuyfix/SingCapsuleView;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v0, v1}, Laurabuyfix/SingCapsuleView;->access$400(Laurabuyfix/SingCapsuleView;F)F

    move-result v1

    iget-object p0, p0, Laurabuyfix/SingCapsuleView$2;->this$0:Laurabuyfix/SingCapsuleView;

    invoke-static {p0}, Laurabuyfix/SingCapsuleView;->access$500(Laurabuyfix/SingCapsuleView;)F

    move-result p0

    invoke-static {p0}, Laurabuyfix/SingCapsuleView;->access$600(F)F

    move-result p0

    const/16 v2, 0x17c

    const/4 v3, 0x1

    invoke-static {v0, v1, p0, v2, v3}, Laurabuyfix/SingCapsuleView;->access$700(Laurabuyfix/SingCapsuleView;FFIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method

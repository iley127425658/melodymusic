.class Laurabuyfix/UiTextScale$3$1;
.super Ljava/lang/Object;
.source "UiTextScale.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UiTextScale$3;->onChildViewAdded(Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/UiTextScale$3;

.field final synthetic val$child:Landroid/view/View;


# direct methods
.method constructor <init>(Laurabuyfix/UiTextScale$3;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 241
    iput-object p1, p0, Laurabuyfix/UiTextScale$3$1;->this$0:Laurabuyfix/UiTextScale$3;

    iput-object p2, p0, Laurabuyfix/UiTextScale$3$1;->val$child:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 243
    :try_start_0
    iget-object v0, p0, Laurabuyfix/UiTextScale$3$1;->val$child:Landroid/view/View;

    invoke-static {v0}, Laurabuyfix/UiTextScale;->access$400(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

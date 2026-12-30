.class Laurabuyfix/AmbientSheet$1$1;
.super Ljava/lang/Object;
.source "AmbientSheet.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSheet$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AmbientSheet$1;


# direct methods
.method constructor <init>(Laurabuyfix/AmbientSheet$1;)V
    .locals 0

    .line 189
    iput-object p1, p0, Laurabuyfix/AmbientSheet$1$1;->this$0:Laurabuyfix/AmbientSheet$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 190
    invoke-static {v0, v1}, Laurabuyfix/AmbientSheet;->showDialog(Ljava/lang/Runnable;Z)V

    return-void
.end method

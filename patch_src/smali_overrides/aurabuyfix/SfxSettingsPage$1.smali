.class Laurabuyfix/SfxSettingsPage$1;
.super Ljava/lang/Object;
.source "SfxSettingsPage.java"

# interfaces
.implements Laurabuyfix/SfxSettingsPage$ItemBody;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SfxSettingsPage;->appendItems(Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dx1Obj:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Laurabuyfix/SfxSettingsPage$1;->val$dx1Obj:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)V
    .locals 1

    .line 127
    :try_start_0
    iget-object v0, p0, Laurabuyfix/SfxSettingsPage$1;->val$dx1Obj:Ljava/lang/Object;

    invoke-static {p1, v0}, Laurabuyfix/SfxSettingsPage;->access$000(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 129
    const-string v0, "sfx_item"

    invoke-static {v0, p1}, Laurabuyfix/SfxSettingsPage;->access$100(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

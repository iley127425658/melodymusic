.class Laurabuyfix/LyricStyleMenu$1$1;
.super Ljava/lang/Object;
.source "LyricStyleMenu.java"

# interfaces
.implements Laurabuyfix/AuraPanelUi$ChoiceCb;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LyricStyleMenu$1;->render(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/LyricStyleMenu$1;


# direct methods
.method constructor <init>(Laurabuyfix/LyricStyleMenu$1;)V
    .locals 0

    .line 50
    iput-object p1, p0, Laurabuyfix/LyricStyleMenu$1$1;->this$0:Laurabuyfix/LyricStyleMenu$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChoice(I)V
    .locals 2

    .line 54
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Laurabuyfix/LyricStyleMenu;->access$000()[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {p1, v0, v1}, Laurabuyfix/AuraPanelUi;->clamp(III)I

    move-result p1

    invoke-static {p1}, Laurabuyfix/LyricStyleFx;->saveMode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    goto :goto_0

    .line 55
    :catchall_0
    move-exception p1

    .line 56
    invoke-static {p1}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V

    .line 58
    :goto_0
    return-void
.end method

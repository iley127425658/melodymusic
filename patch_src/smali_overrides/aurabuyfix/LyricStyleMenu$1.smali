.class final Laurabuyfix/LyricStyleMenu$1;
.super Ljava/lang/Object;
.source "LyricStyleMenu.java"

# interfaces
.implements Laurabuyfix/AuraPanelUi$RowContent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/LyricStyleMenu;->ensureInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public render(Ljava/lang/Object;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 45
    nop

    .line 47
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Laurabuyfix/LyricStyleFx;->readMode()I

    move-result v1

    invoke-static {}, Laurabuyfix/LyricStyleMenu;->access$000()[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v0, v2}, Laurabuyfix/AuraPanelUi;->clamp(III)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    move v6, v0

    goto :goto_0

    .line 48
    :catchall_0
    move-exception v1

    move v6, v0

    .line 50
    :goto_0
    const v3, 0x4c795201    # 6.5357828E7f

    invoke-static {}, Laurabuyfix/LyricStyleMenu;->access$000()[Ljava/lang/String;

    move-result-object v5

    new-instance v7, Laurabuyfix/LyricStyleMenu$1$1;

    invoke-direct {v7, p0}, Laurabuyfix/LyricStyleMenu$1$1;-><init>(Laurabuyfix/LyricStyleMenu$1;)V

    const-string v4, "\u6837\u5f0f\u6548\u679c"

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Laurabuyfix/AuraPanelUi;->addChoice(Ljava/lang/Object;ILjava/lang/String;[Ljava/lang/String;ILaurabuyfix/AuraPanelUi$ChoiceCb;)V

    .line 60
    return-void
.end method

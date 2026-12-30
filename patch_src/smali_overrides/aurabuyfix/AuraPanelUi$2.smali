.class final Laurabuyfix/AuraPanelUi$2;
.super Ljava/lang/Object;
.source "AuraPanelUi.java"

# interfaces
.implements Laurabuyfix/AuraPanelUi$RowContent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPanelUi;->makeSectionItem(ILjava/lang/String;Laurabuyfix/AuraPanelUi$RowContent;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$content:Laurabuyfix/AuraPanelUi$RowContent;


# direct methods
.method constructor <init>(Laurabuyfix/AuraPanelUi$RowContent;)V
    .locals 0

    .line 130
    iput-object p1, p0, Laurabuyfix/AuraPanelUi$2;->val$content:Laurabuyfix/AuraPanelUi$RowContent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public render(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 133
    iget-object v0, p0, Laurabuyfix/AuraPanelUi$2;->val$content:Laurabuyfix/AuraPanelUi$RowContent;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Laurabuyfix/AuraPanelUi$RowContent;->render(Ljava/lang/Object;)V

    .line 134
    :cond_0
    return-void
.end method

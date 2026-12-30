.class Laurabuyfix/SfxSettingsPage$3;
.super Ljava/lang/Object;
.source "SfxSettingsPage.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SfxSettingsPage;->renderCard(Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cardContent:Ljava/lang/Object;

.field final synthetic val$composer:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 150
    iput-object p1, p0, Laurabuyfix/SfxSettingsPage$3;->val$cardContent:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/SfxSettingsPage$3;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 152
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$300()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/SfxSettingsPage$3;->val$cardContent:Ljava/lang/Object;

    iget-object v2, p0, Laurabuyfix/SfxSettingsPage$3;->val$composer:Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "\u58f0\u97f3\u4e0e\u6c1b\u56f4"

    filled-new-array {v4, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

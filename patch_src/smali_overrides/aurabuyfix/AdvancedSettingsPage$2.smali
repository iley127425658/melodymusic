.class Laurabuyfix/AdvancedSettingsPage$2;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Laurabuyfix/CRef$Cb1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage;->renderNativeView(Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$padObj:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 91
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$2;->val$padObj:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 94
    :try_start_0
    iget-object v0, p0, Laurabuyfix/AdvancedSettingsPage$2;->val$padObj:Ljava/lang/Object;

    # invokes: Laurabuyfix/AdvancedSettingsPage;->buildPageView(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
    invoke-static {p1, v0}, Laurabuyfix/AdvancedSettingsPage;->access$100(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_9

    if-eqz v0, :cond_1d

    return-object v0

    :catchall_9
    move-exception v0

    .line 97
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "buildPageView err: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdvSettings"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    :cond_1d
    :try_start_1d
    instance-of v0, p1, Landroid/content/Context;

    if-eqz v0, :cond_29

    new-instance v0, Landroid/view/View;

    check-cast p1, Landroid/content/Context;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    :try_end_28
    .catchall {:try_start_1d .. :try_end_28} :catchall_29

    return-object v0

    :catchall_29
    :cond_29
    const/4 p1, 0x0

    return-object p1
.end method

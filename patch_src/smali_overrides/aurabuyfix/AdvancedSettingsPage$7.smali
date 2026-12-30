.class Laurabuyfix/AdvancedSettingsPage$7;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage;->buildPageView(Ljava/lang/Object;Ljava/lang/Object;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$mixRowRef:[Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>([Landroid/widget/LinearLayout;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 234
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$7;->val$mixRowRef:[Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 236
    new-instance v0, Laurabuyfix/AdvancedSettingsPage$7$1;

    invoke-direct {v0, p0}, Laurabuyfix/AdvancedSettingsPage$7$1;-><init>(Laurabuyfix/AdvancedSettingsPage$7;)V

    const/4 v1, 0x0

    # invokes: Laurabuyfix/AdvancedSettingsPage;->showMixDialog(Ljava/lang/Object;Ljava/lang/Runnable;)V
    invoke-static {v1, v0}, Laurabuyfix/AdvancedSettingsPage;->access$500(Ljava/lang/Object;Ljava/lang/Runnable;)V

    return-void
.end method

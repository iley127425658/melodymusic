.class Laurabuyfix/AdvancedSettingsPage$7$1;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/AdvancedSettingsPage$7;


# direct methods
.method constructor <init>(Laurabuyfix/AdvancedSettingsPage$7;)V
    .registers 2

    .line 236
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$7$1;->this$0:Laurabuyfix/AdvancedSettingsPage$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 238
    iget-object v0, p0, Laurabuyfix/AdvancedSettingsPage$7$1;->this$0:Laurabuyfix/AdvancedSettingsPage$7;

    iget-object v0, v0, Laurabuyfix/AdvancedSettingsPage$7;->val$mixRowRef:[Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    # invokes: Laurabuyfix/AdvancedSettingsPage;->refreshMixSummary(Landroid/widget/LinearLayout;)V
    invoke-static {v0}, Laurabuyfix/AdvancedSettingsPage;->access$400(Landroid/widget/LinearLayout;)V

    return-void
.end method

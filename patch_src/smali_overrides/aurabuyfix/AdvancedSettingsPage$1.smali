.class Laurabuyfix/AdvancedSettingsPage$1;
.super Ljava/lang/Object;
.source "AdvancedSettingsPage.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AdvancedSettingsPage;->renderMain(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$comp:Ljava/lang/Object;

.field final synthetic val$padObj:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 70
    iput-object p1, p0, Laurabuyfix/AdvancedSettingsPage$1;->val$comp:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/AdvancedSettingsPage$1;->val$padObj:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 72
    iget-object v0, p0, Laurabuyfix/AdvancedSettingsPage$1;->val$comp:Ljava/lang/Object;

    iget-object v1, p0, Laurabuyfix/AdvancedSettingsPage$1;->val$padObj:Ljava/lang/Object;

    # invokes: Laurabuyfix/AdvancedSettingsPage;->renderNativeView(Ljava/lang/Object;Ljava/lang/Object;)V
    invoke-static {v0, v1}, Laurabuyfix/AdvancedSettingsPage;->access$000(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.class Laurabuyfix/SfxSettingsPage$6;
.super Ljava/lang/Object;
.source "SfxSettingsPage.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/SfxSettingsPage;->renderToggle(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$checked:Z

.field final synthetic val$composer:Ljava/lang/Object;

.field final synthetic val$dx1Obj:Ljava/lang/Object;

.field final synthetic val$fState:Ljava/lang/Object;

.field final synthetic val$leoTag:I

.field final synthetic val$rowId:Ljava/lang/String;

.field final synthetic val$summary:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;ILjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 219
    iput-object p1, p0, Laurabuyfix/SfxSettingsPage$6;->val$fState:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/SfxSettingsPage$6;->val$rowId:Ljava/lang/String;

    iput p3, p0, Laurabuyfix/SfxSettingsPage$6;->val$leoTag:I

    iput-object p4, p0, Laurabuyfix/SfxSettingsPage$6;->val$dx1Obj:Ljava/lang/Object;

    iput-object p5, p0, Laurabuyfix/SfxSettingsPage$6;->val$title:Ljava/lang/String;

    iput-object p6, p0, Laurabuyfix/SfxSettingsPage$6;->val$summary:Ljava/lang/String;

    iput-boolean p7, p0, Laurabuyfix/SfxSettingsPage$6;->val$checked:Z

    iput-object p8, p0, Laurabuyfix/SfxSettingsPage$6;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 221
    new-instance v0, Laurabuyfix/SfxSettingsPage$6$1;

    invoke-direct {v0, p0}, Laurabuyfix/SfxSettingsPage$6$1;-><init>(Laurabuyfix/SfxSettingsPage$6;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v5

    .line 237
    invoke-static {}, Laurabuyfix/SfxSettingsPage;->access$1400()Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/SfxSettingsPage$6;->val$title:Ljava/lang/String;

    iget-object v2, p0, Laurabuyfix/SfxSettingsPage$6;->val$summary:Ljava/lang/String;

    iget-boolean v3, p0, Laurabuyfix/SfxSettingsPage$6;->val$checked:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v6, p0, Laurabuyfix/SfxSettingsPage$6;->val$composer:Ljava/lang/Object;

    const/4 v7, 0x0

    .line 238
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object v7, v8

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    .line 237
    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

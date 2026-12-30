.class Laurabuyfix/UpstreamHub$19;
.super Ljava/lang/Object;
.source "UpstreamHub.java"

# interfaces
.implements Laurabuyfix/CRef$Cb0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/UpstreamHub;->addStrStateClick(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$finalSt:Ljava/lang/Object;

.field final synthetic val$vals:[Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;[Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 253
    iput-object p1, p0, Laurabuyfix/UpstreamHub$19;->val$finalSt:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/UpstreamHub$19;->val$vals:[Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/UpstreamHub$19;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Ljava/lang/Object;
    .registers 5

    .line 255
    invoke-static {}, Laurabuyfix/HubEnv;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "poster_template_mode"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x5

    if-ltz v0, :cond_10

    if-lt v0, v3, :cond_11

    :cond_10
    move v0, v2

    :cond_11
    add-int/2addr v0, v2

    .line 257
    rem-int/2addr v0, v3

    .line 258
    invoke-static {}, Laurabuyfix/HubEnv;->prefs()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 259
    :try_start_22
    iget-object v1, p0, Laurabuyfix/UpstreamHub$19;->val$finalSt:Ljava/lang/Object;

    iget-object v2, p0, Laurabuyfix/UpstreamHub$19;->val$vals:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-static {v1, v0}, Laurabuyfix/CRef;->stSet(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2b
    .catchall {:try_start_22 .. :try_end_2b} :catchall_2b

    .line 261
    :catchall_2b
    invoke-static {}, Laurabuyfix/CRef;->unit()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

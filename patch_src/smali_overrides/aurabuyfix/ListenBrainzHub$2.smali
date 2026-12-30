.class Laurabuyfix/ListenBrainzHub$2;
.super Ljava/lang/Object;
.source "ListenBrainzHub.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ListenBrainzHub;->validateTokenAsync(Ljava/lang/String;Ljava/lang/String;Laurabuyfix/ListenBrainzHub$ValidateCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$apiOverride:Ljava/lang/String;

.field final synthetic val$cb:Laurabuyfix/ListenBrainzHub$ValidateCallback;

.field final synthetic val$tokenOverride:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Laurabuyfix/ListenBrainzHub$ValidateCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 135
    iput-object p1, p0, Laurabuyfix/ListenBrainzHub$2;->val$apiOverride:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/ListenBrainzHub$2;->val$tokenOverride:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/ListenBrainzHub$2;->val$cb:Laurabuyfix/ListenBrainzHub$ValidateCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 137
    iget-object v0, p0, Laurabuyfix/ListenBrainzHub$2;->val$apiOverride:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Laurabuyfix/ListenBrainzHub$2;->val$apiOverride:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->apiRoot()Ljava/lang/String;

    move-result-object v0

    .line 138
    :goto_0
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 139
    :cond_1
    iget-object v1, p0, Laurabuyfix/ListenBrainzHub$2;->val$tokenOverride:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    iget-object v1, p0, Laurabuyfix/ListenBrainzHub$2;->val$tokenOverride:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->token()Ljava/lang/String;

    move-result-object v1

    .line 140
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_3

    .line 141
    iget-object v0, p0, Laurabuyfix/ListenBrainzHub$2;->val$cb:Laurabuyfix/ListenBrainzHub$ValidateCallback;

    const-string v1, "\u8bf7\u5148\u586b\u5199 ListenBrainz \u7528\u6237\u4ee4\u724c"

    invoke-interface {v0, v3, v1}, Laurabuyfix/ListenBrainzHub$ValidateCallback;->onResult(ZLjava/lang/String;)V

    return-void

    .line 145
    :cond_3
    :try_start_0
    invoke-static {v0, v1}, Laurabuyfix/ListenBrainzHub;->access$100(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 146
    invoke-static {}, Laurabuyfix/ListenBrainzHub;->access$200()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "user_name"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "api_root"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 147
    iget-object v0, p0, Laurabuyfix/ListenBrainzHub$2;->val$tokenOverride:Ljava/lang/String;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    iget-object v0, p0, Laurabuyfix/ListenBrainzHub$2;->val$tokenOverride:Ljava/lang/String;

    invoke-static {v0}, Laurabuyfix/ListenBrainzHub;->saveToken(Ljava/lang/String;)V

    .line 148
    :cond_4
    iget-object v0, p0, Laurabuyfix/ListenBrainzHub$2;->val$cb:Laurabuyfix/ListenBrainzHub$ValidateCallback;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u9a8c\u8bc1\u6210\u529f"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\uff0c\u7528\u6237\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_5
    const-string v1, ""

    :goto_2
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Laurabuyfix/ListenBrainzHub$ValidateCallback;->onResult(ZLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    .line 150
    iget-object v1, p0, Laurabuyfix/ListenBrainzHub$2;->val$cb:Laurabuyfix/ListenBrainzHub$ValidateCallback;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u9a8c\u8bc1\u5931\u8d25\uff1a"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v3, v0}, Laurabuyfix/ListenBrainzHub$ValidateCallback;->onResult(ZLjava/lang/String;)V

    :goto_3
    return-void
.end method

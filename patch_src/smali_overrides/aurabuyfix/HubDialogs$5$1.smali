.class Laurabuyfix/HubDialogs$5$1;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/HubDialogs$5;

.field final synthetic val$deep:Z

.field final synthetic val$maxSongs:I


# direct methods
.method constructor <init>(Laurabuyfix/HubDialogs$5;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 264
    iput-object p1, p0, Laurabuyfix/HubDialogs$5$1;->this$0:Laurabuyfix/HubDialogs$5;

    iput-boolean p2, p0, Laurabuyfix/HubDialogs$5$1;->val$deep:Z

    iput p3, p0, Laurabuyfix/HubDialogs$5$1;->val$maxSongs:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    .line 266
    iget-boolean v0, p0, Laurabuyfix/HubDialogs$5$1;->val$deep:Z

    iget v1, p0, Laurabuyfix/HubDialogs$5$1;->val$maxSongs:I

    invoke-static {v0, v1}, Laurabuyfix/TagHub;->scanSongs(ZI)Ljava/util/List;

    move-result-object v0

    .line 267
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 268
    new-instance v0, Laurabuyfix/HubDialogs$5$1$1;

    invoke-direct {v0, p0}, Laurabuyfix/HubDialogs$5$1$1;-><init>(Laurabuyfix/HubDialogs$5$1;)V

    invoke-static {v0}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V

    return-void

    .line 276
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 278
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    .line 279
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_7

    .line 280
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Laurabuyfix/TagHub$LocalSong;

    .line 281
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\uff08"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "/"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "\uff09"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v6, Laurabuyfix/TagHub$LocalSong;->title:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_1

    iget-object v9, v6, Laurabuyfix/TagHub$LocalSong;->title:Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object v9, v6, Laurabuyfix/TagHub$LocalSong;->data:Ljava/lang/String;

    :goto_1
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 282
    invoke-static {v6}, Laurabuyfix/TagHub;->searchCandidates(Laurabuyfix/TagHub$LocalSong;)Ljava/util/List;

    move-result-object v9

    .line 283
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v10

    const-string v11, "\u00b7 "

    if-eqz v10, :cond_2

    .line 284
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\uff1a\u672a\u627e\u5230\u53ef\u9760\u5339\u914d\n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3

    .line 286
    :cond_2
    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Laurabuyfix/TagHub$MatchInfo;

    .line 287
    new-instance v10, Laurabuyfix/HubDialogs$MapStringBundle;

    iget-boolean v12, p0, Laurabuyfix/HubDialogs$5$1;->val$deep:Z

    invoke-static {v6, v9, v12}, Laurabuyfix/TagHub;->fillOnlyBlank(Laurabuyfix/TagHub$LocalSong;Laurabuyfix/TagHub$MatchInfo;Z)Ljava/util/Map;

    move-result-object v12

    invoke-direct {v10, v12}, Laurabuyfix/HubDialogs$MapStringBundle;-><init>(Ljava/util/Map;)V

    .line 289
    iget-object v12, v9, Laurabuyfix/TagHub$MatchInfo;->coverUrl:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_3

    iget-boolean v12, p0, Laurabuyfix/HubDialogs$5$1;->val$deep:Z

    if-eqz v12, :cond_3

    iget-object v12, v9, Laurabuyfix/TagHub$MatchInfo;->coverUrl:Ljava/lang/String;

    invoke-static {v12}, Laurabuyfix/TagHub;->downloadCover(Ljava/lang/String;)[B

    move-result-object v12

    goto :goto_2

    :cond_3
    const/4 v12, 0x0

    .line 290
    :goto_2
    iget-object v13, v10, Laurabuyfix/HubDialogs$MapStringBundle;->map:Ljava/util/Map;

    invoke-interface {v13}, Ljava/util/Map;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_4

    if-nez v12, :cond_4

    .line 291
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\uff1a\u6807\u7b7e\u5df2\u5b8c\u6574\uff08\u5339\u914d\u81ea"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v9, Laurabuyfix/TagHub$MatchInfo;->source:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\uff09\n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 293
    :cond_4
    iget-object v10, v10, Laurabuyfix/HubDialogs$MapStringBundle;->map:Ljava/util/Map;

    invoke-static {v6, v10, v12}, Laurabuyfix/TagHub;->applyTags(Laurabuyfix/TagHub$LocalSong;Ljava/util/Map;[B)Ljava/lang/String;

    move-result-object v10

    .line 294
    const-string v12, "\u6587\u4ef6\u5199\u6743\u9650\u53d7\u9650"

    invoke-virtual {v10, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_5

    iget-object v6, v6, Laurabuyfix/TagHub$LocalSong;->uri:Landroid/net/Uri;

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    :cond_5
    const-string v6, "\u5199\u5165\u5931\u8d25"

    invoke-virtual {v10, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_6

    add-int/lit8 v5, v5, 0x1

    .line 296
    :cond_6
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v9, Laurabuyfix/TagHub$MatchInfo;->source:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\uff09\u2192 "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\n"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    :goto_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 302
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v12

    .line 303
    new-instance v6, Laurabuyfix/HubDialogs$5$1$2;

    move-object v9, v6

    move-object v10, p0

    move v11, v4

    move v13, v5

    invoke-direct/range {v9 .. v14}, Laurabuyfix/HubDialogs$5$1$2;-><init>(Laurabuyfix/HubDialogs$5$1;IIILjava/lang/String;)V

    invoke-static {v6}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 313
    :cond_7
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_8

    invoke-static {v2}, Laurabuyfix/TagHub;->requestBatchWritePermission(Ljava/util/List;)Z

    .line 315
    :cond_8
    new-instance v0, Laurabuyfix/HubDialogs$5$1$3;

    invoke-direct {v0, p0, v5, v2}, Laurabuyfix/HubDialogs$5$1$3;-><init>(Laurabuyfix/HubDialogs$5$1;ILjava/util/List;)V

    invoke-static {v0}, Laurabuyfix/HubEnv;->runOnUi(Ljava/lang/Runnable;)V

    return-void
.end method

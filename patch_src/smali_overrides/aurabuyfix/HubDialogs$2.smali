.class Laurabuyfix/HubDialogs$2;
.super Ljava/lang/Object;
.source "HubDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/HubDialogs;->showQqDownloadDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$boxTracks:Ljava/util/List;

.field final synthetic val$boxes:Ljava/util/List;

.field final synthetic val$btnGo:Landroid/widget/Button;

.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$logBuf:Ljava/lang/StringBuilder;

.field final synthetic val$logTv:Landroid/widget/TextView;

.field final synthetic val$qvals:[Ljava/lang/String;

.field final synthetic val$rg:Landroid/widget/RadioGroup;

.field final synthetic val$running:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;[Ljava/lang/String;Landroid/widget/RadioGroup;Ljava/util/List;Ljava/util/List;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/Button;Ljava/lang/StringBuilder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Laurabuyfix/HubDialogs$2;->val$running:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Laurabuyfix/HubDialogs$2;->val$qvals:[Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/HubDialogs$2;->val$rg:Landroid/widget/RadioGroup;

    iput-object p4, p0, Laurabuyfix/HubDialogs$2;->val$boxes:Ljava/util/List;

    iput-object p5, p0, Laurabuyfix/HubDialogs$2;->val$boxTracks:Ljava/util/List;

    iput-object p6, p0, Laurabuyfix/HubDialogs$2;->val$input:Landroid/widget/EditText;

    iput-object p7, p0, Laurabuyfix/HubDialogs$2;->val$logTv:Landroid/widget/TextView;

    iput-object p8, p0, Laurabuyfix/HubDialogs$2;->val$btnGo:Landroid/widget/Button;

    iput-object p9, p0, Laurabuyfix/HubDialogs$2;->val$logBuf:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 18

    move-object/from16 v8, p0

    .line 127
    const-string v0, ""

    iget-object v1, v8, Laurabuyfix/HubDialogs$2;->val$running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v9, 0x0

    const/4 v10, 0x1

    invoke-virtual {v1, v9, v10}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "\u6b63\u5728\u4e0b\u8f7d\u4e2d\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    return-void

    .line 128
    :cond_0
    iget-object v1, v8, Laurabuyfix/HubDialogs$2;->val$qvals:[Ljava/lang/String;

    iget-object v2, v8, Laurabuyfix/HubDialogs$2;->val$rg:Landroid/widget/RadioGroup;

    invoke-virtual {v2}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v2

    add-int/lit8 v2, v2, -0xa

    const/4 v11, 0x2

    invoke-static {v11, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget-object v5, v1, v2

    .line 129
    invoke-static {v5}, Laurabuyfix/QqDownloadHub;->setQualityPref(Ljava/lang/String;)V

    .line 130
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v1, v9

    .line 131
    :goto_0
    iget-object v2, v8, Laurabuyfix/HubDialogs$2;->val$boxes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 132
    iget-object v2, v8, Laurabuyfix/HubDialogs$2;->val$boxes:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 133
    iget-object v2, v8, Laurabuyfix/HubDialogs$2;->val$boxTracks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Laurabuyfix/PlaybackProbe$Track;

    .line 136
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v6, "getArtwork"

    const/4 v7, 0x0

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v17, v3

    goto :goto_1

    :catchall_0
    move-object/from16 v17, v0

    .line 138
    :goto_1
    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v6, 0xe

    if-ne v3, v6, :cond_1

    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->mid:Ljava/lang/String;

    goto :goto_2

    :cond_1
    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    if-eqz v3, :cond_2

    iget-object v3, v2, Laurabuyfix/PlaybackProbe$Track;->uri:Ljava/lang/String;

    :goto_2
    move-object v12, v3

    goto :goto_3

    :cond_2
    move-object v12, v0

    :goto_3
    iget-object v13, v2, Laurabuyfix/PlaybackProbe$Track;->title:Ljava/lang/String;

    iget-object v14, v2, Laurabuyfix/PlaybackProbe$Track;->artist:Ljava/lang/String;

    iget-wide v2, v2, Laurabuyfix/PlaybackProbe$Track;->durationMs:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v16

    const-string v15, ""

    filled-new-array/range {v12 .. v17}, [Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 141
    :cond_4
    iget-object v0, v8, Laurabuyfix/HubDialogs$2;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 142
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6

    .line 143
    const-string v1, "[\\r\\n,\uff0c]+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    move v2, v9

    :goto_4
    if-ge v2, v1, :cond_6

    aget-object v3, v0, v2

    .line 144
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 145
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    const-string v16, "0"

    const-string v17, ""

    const-string v13, ""

    const-string v14, ""

    const-string v15, ""

    filled-new-array/range {v12 .. v17}, [Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 148
    :cond_6
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, v8, Laurabuyfix/HubDialogs$2;->val$running:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, v8, Laurabuyfix/HubDialogs$2;->val$logTv:Landroid/widget/TextView;

    const-string v1, "\u8bf7\u5148\u52fe\u9009\u961f\u5217\u66f2\u76ee\u6216\u5728\u4e0a\u65b9\u7c98\u8d34 songmid/\u94fe\u63a5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 150
    :cond_7
    iget-object v0, v8, Laurabuyfix/HubDialogs$2;->val$btnGo:Landroid/widget/Button;

    invoke-virtual {v0, v9}, Landroid/widget/Button;->setEnabled(Z)V

    .line 151
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v12

    .line 152
    iget-object v0, v8, Laurabuyfix/HubDialogs$2;->val$logBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 153
    iget-object v0, v8, Laurabuyfix/HubDialogs$2;->val$logBuf:Ljava/lang/StringBuilder;

    const-string v1, "\u5f00\u59cb\u4e0b\u8f7d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u9996\u2026\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    iget-object v0, v8, Laurabuyfix/HubDialogs$2;->val$logTv:Landroid/widget/TextView;

    iget-object v1, v8, Laurabuyfix/HubDialogs$2;->val$logBuf:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2, v9}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 158
    new-instance v13, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v13, v9}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 159
    new-instance v14, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v14, v9}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 160
    new-instance v15, Laurabuyfix/HubDialogs$2$1;

    move-object v0, v15

    move-object/from16 v1, p0

    move v3, v12

    move-object v6, v13

    move-object v7, v14

    invoke-direct/range {v0 .. v7}, Laurabuyfix/HubDialogs$2$1;-><init>(Laurabuyfix/HubDialogs$2;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/util/List;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;)V

    :goto_5
    if-ge v9, v11, :cond_8

    .line 183
    invoke-static {}, Laurabuyfix/HubEnv;->io()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-interface {v0, v15}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 184
    :cond_8
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Laurabuyfix/HubDialogs$2$2;

    invoke-direct {v1, v8, v14, v12, v13}, Laurabuyfix/HubDialogs$2$2;-><init>(Laurabuyfix/HubDialogs$2;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/util/concurrent/atomic/AtomicInteger;)V

    const-string v2, "QQDownloadFinisher"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 196
    invoke-virtual {v0, v10}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 197
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.class Laurabuyfix/KugouFix$2;
.super Ljava/lang/Object;
.source "KugouFix.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/KugouFix;->manualCopyAsync(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$sourceGcid:Ljava/lang/String;

.field final synthetic val$targetListId:Ljava/lang/String;

.field final synthetic val$vbRef:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 233
    iput-object p1, p0, Laurabuyfix/KugouFix$2;->val$vbRef:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/KugouFix$2;->val$sourceGcid:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/KugouFix$2;->val$targetListId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 235
    iget-object v0, p0, Laurabuyfix/KugouFix$2;->val$vbRef:Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Laurabuyfix/KugouFix;->access$200(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v0

    .line 236
    iget-object v2, p0, Laurabuyfix/KugouFix$2;->val$vbRef:Ljava/lang/Object;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Laurabuyfix/KugouFix;->access$200(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v2

    .line 237
    iget-object v3, p0, Laurabuyfix/KugouFix$2;->val$sourceGcid:Ljava/lang/String;

    iget-object v4, p0, Laurabuyfix/KugouFix$2;->val$targetListId:Ljava/lang/String;

    invoke-static {v0, v2, v3, v4, v1}, Laurabuyfix/KugouFix;->copyPlaylistTracks(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 238
    const-string v0, "\u9177\u72d7\u6b4c\u5355\u66f2\u76ee\u590d\u5236\u5b8c\u6210"

    goto :goto_0

    :cond_0
    const-string v0, "\u590d\u5236\u672a\u6210\u529f\uff0c\u8bf7\u786e\u8ba4\u672c\u5730\u9177\u72d7\u670d\u52a1\u5df2\u767b\u5f55"

    :goto_0
    invoke-static {v0}, Laurabuyfix/HubEnv;->toast(Ljava/lang/String;)V

    return-void
.end method

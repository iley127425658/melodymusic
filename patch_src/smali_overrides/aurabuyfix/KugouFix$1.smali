.class Laurabuyfix/KugouFix$1;
.super Ljava/lang/Object;
.source "KugouFix.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/KugouFix;->startCopyWorkerAsync(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ref:Ljava/lang/Object;

.field final synthetic val$sourceGcid:Ljava/lang/String;

.field final synthetic val$targetListId:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-object p1, p0, Laurabuyfix/KugouFix$1;->val$ref:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/KugouFix$1;->val$sourceGcid:Ljava/lang/String;

    iput-object p3, p0, Laurabuyfix/KugouFix$1;->val$targetListId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 215
    :try_start_0
    iget-object v0, p0, Laurabuyfix/KugouFix$1;->val$ref:Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Laurabuyfix/KugouFix;->access$000(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v0

    .line 216
    iget-object v2, p0, Laurabuyfix/KugouFix$1;->val$ref:Ljava/lang/Object;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Laurabuyfix/KugouFix;->access$000(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v2

    .line 217
    iget-object v3, p0, Laurabuyfix/KugouFix$1;->val$sourceGcid:Ljava/lang/String;

    iget-object v4, p0, Laurabuyfix/KugouFix$1;->val$targetListId:Ljava/lang/String;

    invoke-static {v0, v2, v3, v4, v1}, Laurabuyfix/KugouFix;->copyPlaylistTracks(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 220
    :catchall_0
    invoke-static {}, Laurabuyfix/KugouFix;->access$100()Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/KugouFix$1;->val$targetListId:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

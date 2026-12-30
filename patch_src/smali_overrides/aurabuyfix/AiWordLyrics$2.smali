.class Laurabuyfix/AiWordLyrics$2;
.super Ljava/lang/Object;
.source "AiWordLyrics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AiWordLyrics;->writeDiskAsync(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$k1:Ljava/lang/String;

.field final synthetic val$k2:Ljava/lang/String;

.field final synthetic val$timed:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 276
    iput-object p1, p0, Laurabuyfix/AiWordLyrics$2;->val$k1:Ljava/lang/String;

    iput-object p2, p0, Laurabuyfix/AiWordLyrics$2;->val$timed:Ljava/util/List;

    iput-object p3, p0, Laurabuyfix/AiWordLyrics$2;->val$k2:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 278
    :try_start_0
    iget-object v0, p0, Laurabuyfix/AiWordLyrics$2;->val$k1:Ljava/lang/String;

    iget-object v1, p0, Laurabuyfix/AiWordLyrics$2;->val$timed:Ljava/util/List;

    invoke-static {v0, v1}, Laurabuyfix/AiWordLyrics;->access$000(Ljava/lang/String;Ljava/util/List;)V

    iget-object v0, p0, Laurabuyfix/AiWordLyrics$2;->val$k2:Ljava/lang/String;

    iget-object v1, p0, Laurabuyfix/AiWordLyrics$2;->val$timed:Ljava/util/List;

    invoke-static {v0, v1}, Laurabuyfix/AiWordLyrics;->access$000(Ljava/lang/String;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

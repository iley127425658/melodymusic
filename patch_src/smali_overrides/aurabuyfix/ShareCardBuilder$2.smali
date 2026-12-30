.class Laurabuyfix/ShareCardBuilder$2;
.super Ljava/lang/Object;
.source "ShareCardBuilder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ShareCardBuilder;->exportCard(Ljava/lang/Object;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$ctrl:Ljava/lang/Object;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$kind:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;Landroid/app/Activity;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 133
    iput-object p1, p0, Laurabuyfix/ShareCardBuilder$2;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/ShareCardBuilder$2;->val$ctrl:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/ShareCardBuilder$2;->val$kind:Ljava/lang/String;

    iput-object p4, p0, Laurabuyfix/ShareCardBuilder$2;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    const/4 v0, 0x2

    .line 136
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 139
    :try_start_4
    iget-object v2, p0, Laurabuyfix/ShareCardBuilder$2;->val$ctx:Landroid/content/Context;

    iget-object v3, p0, Laurabuyfix/ShareCardBuilder$2;->val$ctrl:Ljava/lang/Object;

    iget-object v4, p0, Laurabuyfix/ShareCardBuilder$2;->val$kind:Ljava/lang/String;

    # invokes: Laurabuyfix/ShareCardBuilder;->buildCard(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/Bitmap;
    invoke-static {v2, v3, v4}, Laurabuyfix/ShareCardBuilder;->access$000(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_18

    .line 140
    :try_start_e
    iget-object v3, p0, Laurabuyfix/ShareCardBuilder$2;->val$ctx:Landroid/content/Context;

    # invokes: Laurabuyfix/ShareCardBuilder;->saveToAlbum(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;
    invoke-static {v3, v2}, Laurabuyfix/ShareCardBuilder;->access$100(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;

    move-result-object v0
    :try_end_14
    .catchall {:try_start_e .. :try_end_14} :catchall_16

    move-object v5, v1

    goto :goto_26

    :catchall_16
    move-exception v3

    goto :goto_1a

    :catchall_18
    move-exception v3

    move-object v2, v1

    .line 142
    :goto_1a
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 143
    # invokes: Laurabuyfix/ShareCardBuilder;->logErr(Ljava/lang/Throwable;)V
    invoke-static {v3}, Laurabuyfix/ShareCardBuilder;->access$200(Ljava/lang/Throwable;)V

    move-object v5, v4

    :goto_26
    move-object v4, v2

    const/4 v2, 0x0

    .line 146
    aget-object v2, v0, v2

    instance-of v3, v2, Landroid/net/Uri;

    if-eqz v3, :cond_32

    check-cast v2, Landroid/net/Uri;

    move-object v6, v2

    goto :goto_33

    :cond_32
    move-object v6, v1

    :goto_33
    const/4 v2, 0x1

    .line 147
    aget-object v0, v0, v2

    instance-of v2, v0, Ljava/io/File;

    if-eqz v2, :cond_3d

    move-object v1, v0

    check-cast v1, Ljava/io/File;

    :cond_3d
    move-object v7, v1

    .line 149
    # getter for: Laurabuyfix/ShareCardBuilder;->MAIN:Landroid/os/Handler;
    invoke-static {}, Laurabuyfix/ShareCardBuilder;->access$400()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Laurabuyfix/ShareCardBuilder$2$1;

    move-object v2, v1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Laurabuyfix/ShareCardBuilder$2$1;-><init>(Laurabuyfix/ShareCardBuilder$2;Landroid/graphics/Bitmap;Ljava/lang/String;Landroid/net/Uri;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

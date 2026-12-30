.class Laurabuyfix/AuraPoster$1;
.super Ljava/lang/Object;
.source "AuraPoster.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AuraPoster;->export(Ljava/lang/Object;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$btn:Landroid/view/View;

.field final synthetic val$ctrl:Ljava/lang/Object;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Object;Landroid/view/View;Landroid/app/Activity;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 205
    iput-object p1, p0, Laurabuyfix/AuraPoster$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/AuraPoster$1;->val$ctrl:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/AuraPoster$1;->val$btn:Landroid/view/View;

    iput-object p4, p0, Laurabuyfix/AuraPoster$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    const/4 v0, 0x0

    .line 212
    :try_start_1
    iget-object v1, p0, Laurabuyfix/AuraPoster$1;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Laurabuyfix/AuraPoster$1;->val$ctrl:Ljava/lang/Object;

    # invokes: Laurabuyfix/AuraPoster;->buildPoster(Landroid/content/Context;Ljava/lang/Object;)Landroid/graphics/Bitmap;
    invoke-static {v1, v2}, Laurabuyfix/AuraPoster;->access$000(Landroid/content/Context;Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_30

    .line 213
    :try_start_9
    iget-object v2, p0, Laurabuyfix/AuraPoster$1;->val$ctx:Landroid/content/Context;

    # invokes: Laurabuyfix/AuraPoster;->saveToAlbum(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;
    invoke-static {v2, v1}, Laurabuyfix/AuraPoster;->access$100(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 214
    aget-object v3, v2, v3

    check-cast v3, Landroid/net/Uri;
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_2b

    const/4 v4, 0x1

    .line 215
    :try_start_15
    aget-object v2, v2, v4

    check-cast v2, Ljava/io/File;
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_26

    .line 216
    :try_start_19
    # setter for: Laurabuyfix/AuraPoster;->sLastSavedUri:Landroid/net/Uri;
    invoke-static {v3}, Laurabuyfix/AuraPoster;->access$202(Landroid/net/Uri;)Landroid/net/Uri;

    .line 217
    # setter for: Laurabuyfix/AuraPoster;->sLastSavedFile:Ljava/io/File;
    invoke-static {v2}, Laurabuyfix/AuraPoster;->access$302(Ljava/io/File;)Ljava/io/File;
    :try_end_1f
    .catchall {:try_start_19 .. :try_end_1f} :catchall_24

    move-object v7, v0

    move-object v8, v1

    move-object v10, v2

    move-object v9, v3

    goto :goto_40

    :catchall_24
    move-exception v0

    goto :goto_35

    :catchall_26
    move-exception v2

    move-object v11, v2

    move-object v2, v0

    move-object v0, v11

    goto :goto_35

    :catchall_2b
    move-exception v2

    move-object v3, v0

    move-object v0, v2

    move-object v2, v3

    goto :goto_35

    :catchall_30
    move-exception v1

    move-object v2, v0

    move-object v3, v2

    move-object v0, v1

    move-object v1, v3

    .line 219
    :goto_35
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    .line 220
    :try_start_39
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3c

    :catchall_3c
    move-object v8, v1

    move-object v10, v2

    move-object v9, v3

    move-object v7, v4

    .line 226
    :goto_40
    # getter for: Laurabuyfix/AuraPoster;->MAIN:Landroid/os/Handler;
    invoke-static {}, Laurabuyfix/AuraPoster;->access$900()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Laurabuyfix/AuraPoster$1$1;

    move-object v5, v1

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Laurabuyfix/AuraPoster$1$1;-><init>(Laurabuyfix/AuraPoster$1;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.class final Laurabuyfix/ReportPoster$1;
.super Ljava/lang/Object;
.source "ReportPoster.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportPoster;->export(Ljava/lang/Object;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$btn:Landroid/view/View;

.field final synthetic val$ctrl:Ljava/lang/Object;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Object;Landroid/view/View;Landroid/app/Activity;)V
    .locals 0

    .line 105
    iput-object p1, p0, Laurabuyfix/ReportPoster$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Laurabuyfix/ReportPoster$1;->val$ctrl:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/ReportPoster$1;->val$btn:Landroid/view/View;

    iput-object p4, p0, Laurabuyfix/ReportPoster$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 107
    nop

    .line 108
    nop

    .line 109
    nop

    .line 110
    nop

    .line 112
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Laurabuyfix/ReportPoster$1;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Laurabuyfix/ReportPoster$1;->val$ctrl:Ljava/lang/Object;

    invoke-static {v1, v2}, Laurabuyfix/ReportPoster;->access$000(Landroid/content/Context;Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 113
    :try_start_1
    iget-object v2, p0, Laurabuyfix/ReportPoster$1;->val$ctx:Landroid/content/Context;

    invoke-static {v2, v1}, Laurabuyfix/ReportPoster;->access$100(Landroid/content/Context;Landroid/graphics/Bitmap;)[Ljava/lang/Object;

    move-result-object v2

    .line 114
    const/4 v3, 0x0

    aget-object v3, v2, v3

    check-cast v3, Landroid/net/Uri;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 115
    const/4 v4, 0x1

    :try_start_2
    aget-object v2, v2, v4

    check-cast v2, Ljava/io/File;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 116
    :try_start_3
    invoke-static {v3}, Laurabuyfix/ReportPoster;->access$202(Landroid/net/Uri;)Landroid/net/Uri;

    .line 117
    invoke-static {v2}, Laurabuyfix/ReportPoster;->access$302(Ljava/io/File;)Ljava/io/File;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 121
    move-object v7, v0

    move-object v8, v1

    move-object v10, v2

    move-object v9, v3

    goto :goto_2

    .line 118
    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v2

    move-object v11, v2

    move-object v2, v0

    move-object v0, v11

    goto :goto_0

    :catchall_2
    move-exception v2

    move-object v3, v0

    move-object v0, v2

    move-object v2, v3

    goto :goto_0

    :catchall_3
    move-exception v1

    move-object v2, v0

    move-object v3, v2

    move-object v0, v1

    move-object v1, v3

    .line 119
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    .line 120
    :try_start_4
    invoke-static {v0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_1

    :catchall_4
    move-exception v0

    .line 122
    :goto_1
    move-object v8, v1

    move-object v10, v2

    move-object v9, v3

    move-object v7, v4

    :goto_2
    nop

    .line 123
    nop

    .line 124
    nop

    .line 125
    nop

    .line 126
    invoke-static {}, Laurabuyfix/ReportPoster;->access$800()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Laurabuyfix/ReportPoster$1$1;

    move-object v5, v1

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Laurabuyfix/ReportPoster$1$1;-><init>(Laurabuyfix/ReportPoster$1;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/net/Uri;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 143
    return-void
.end method

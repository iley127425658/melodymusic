.class Laurabuyfix/FavRoutePage$FavBox$1;
.super Ljava/lang/Object;
.source "FavRoutePage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/FavRoutePage$FavBox;-><init>(Landroid/app/Activity;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/FavRoutePage$FavBox;

.field final synthetic val$aFinal:Landroid/app/Activity;

.field final synthetic val$onBackLc2:Ljava/lang/Object;


# direct methods
.method constructor <init>(Laurabuyfix/FavRoutePage$FavBox;Ljava/lang/Object;Landroid/app/Activity;)V
    .locals 0

    .line 62
    iput-object p1, p0, Laurabuyfix/FavRoutePage$FavBox$1;->this$0:Laurabuyfix/FavRoutePage$FavBox;

    iput-object p2, p0, Laurabuyfix/FavRoutePage$FavBox$1;->val$onBackLc2:Ljava/lang/Object;

    iput-object p3, p0, Laurabuyfix/FavRoutePage$FavBox$1;->val$aFinal:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 64
    iget-object v0, p0, Laurabuyfix/FavRoutePage$FavBox$1;->val$onBackLc2:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 65
    :try_start_0
    invoke-static {v0}, Laurabuyfix/CRef;->invokeLc2(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 67
    :catchall_0
    :cond_0
    :try_start_1
    iget-object p0, p0, Laurabuyfix/FavRoutePage$FavBox$1;->val$aFinal:Landroid/app/Activity;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->onBackPressed()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    return-void
.end method

.class Laurabuyfix/ReportPatch$7;
.super Ljava/lang/Object;
.source "ReportPatch.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportPatch;->ensureExportButton(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$btnRef:Landroid/view/View;

.field final synthetic val$ctrl:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 930
    iput-object p1, p0, Laurabuyfix/ReportPatch$7;->val$ctrl:Ljava/lang/Object;

    iput-object p2, p0, Laurabuyfix/ReportPatch$7;->val$btnRef:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 932
    iget-object p1, p0, Laurabuyfix/ReportPatch$7;->val$ctrl:Ljava/lang/Object;

    iget-object v0, p0, Laurabuyfix/ReportPatch$7;->val$btnRef:Landroid/view/View;

    # invokes: Laurabuyfix/ReportPatch;->openFullPoster(Ljava/lang/Object;Landroid/view/View;)V
    invoke-static {p1, v0}, Laurabuyfix/ReportPatch;->access$1400(Ljava/lang/Object;Landroid/view/View;)V

    return-void
.end method

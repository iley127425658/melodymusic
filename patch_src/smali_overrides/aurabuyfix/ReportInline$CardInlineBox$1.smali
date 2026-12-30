.class Laurabuyfix/ReportInline$CardInlineBox$1;
.super Ljava/lang/Object;
.source "ReportInline.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportInline$CardInlineBox;->toggleAndReveal()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportInline$CardInlineBox;


# direct methods
.method constructor <init>(Laurabuyfix/ReportInline$CardInlineBox;)V
    .locals 0

    .line 196
    iput-object p1, p0, Laurabuyfix/ReportInline$CardInlineBox$1;->this$0:Laurabuyfix/ReportInline$CardInlineBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 199
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportInline$CardInlineBox$1;->this$0:Laurabuyfix/ReportInline$CardInlineBox;

    invoke-virtual {v0}, Laurabuyfix/ReportInline$CardInlineBox;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42f00000    # 120.0f

    invoke-static {v0, v1}, Laurabuyfix/ReportInline;->access$100(Landroid/content/Context;F)I

    move-result v0

    iget-object v1, p0, Laurabuyfix/ReportInline$CardInlineBox$1;->this$0:Laurabuyfix/ReportInline$CardInlineBox;

    iget-object v1, v1, Laurabuyfix/ReportInline$CardInlineBox;->host:Laurabuyfix/ReportInline$HostFrame;

    invoke-virtual {v1}, Laurabuyfix/ReportInline$HostFrame;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 200
    iget-object v1, p0, Laurabuyfix/ReportInline$CardInlineBox$1;->this$0:Laurabuyfix/ReportInline$CardInlineBox;

    new-instance v2, Landroid/graphics/Rect;

    iget-object p0, p0, Laurabuyfix/ReportInline$CardInlineBox$1;->this$0:Laurabuyfix/ReportInline$CardInlineBox;

    invoke-virtual {p0}, Laurabuyfix/ReportInline$CardInlineBox;->getWidth()I

    move-result p0

    const/4 v3, 0x1

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, p0, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, v2, v3}, Laurabuyfix/ReportInline$CardInlineBox;->requestRectangleOnScreen(Landroid/graphics/Rect;Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

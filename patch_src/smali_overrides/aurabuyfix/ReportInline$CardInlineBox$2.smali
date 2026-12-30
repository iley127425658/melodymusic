.class Laurabuyfix/ReportInline$CardInlineBox$2;
.super Ljava/lang/Object;
.source "ReportInline.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportInline$CardInlineBox;->attachCardTapLegacy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Laurabuyfix/ReportInline$CardInlineBox;

.field final synthetic val$orig:Landroid/view/Window$Callback;

.field final synthetic val$ref:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Laurabuyfix/ReportInline$CardInlineBox;Ljava/lang/ref/WeakReference;Landroid/view/Window$Callback;)V
    .locals 0

    .line 260
    iput-object p1, p0, Laurabuyfix/ReportInline$CardInlineBox$2;->this$0:Laurabuyfix/ReportInline$CardInlineBox;

    iput-object p2, p0, Laurabuyfix/ReportInline$CardInlineBox$2;->val$ref:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Laurabuyfix/ReportInline$CardInlineBox$2;->val$orig:Landroid/view/Window$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    :try_start_0
    const-string p1, "dispatchTouchEvent"

    .line 263
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz p3, :cond_0

    array-length p1, p3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    aget-object v0, p3, p1

    instance-of v0, v0, Landroid/view/MotionEvent;

    if-eqz v0, :cond_0

    .line 264
    iget-object v0, p0, Laurabuyfix/ReportInline$CardInlineBox$2;->val$ref:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Laurabuyfix/ReportInline$CardInlineBox;

    if-eqz v0, :cond_0

    .line 265
    invoke-virtual {v0}, Laurabuyfix/ReportInline$CardInlineBox;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Laurabuyfix/ReportInline$CardInlineBox;->tapListener:Laurabuyfix/ReportInline$CardTapTouchListener;

    if-eqz v1, :cond_0

    .line 266
    iget-object v0, v0, Laurabuyfix/ReportInline$CardInlineBox;->tapListener:Laurabuyfix/ReportInline$CardTapTouchListener;

    aget-object p1, p3, p1

    check-cast p1, Landroid/view/MotionEvent;

    invoke-virtual {v0, p1}, Laurabuyfix/ReportInline$CardTapTouchListener;->feed(Landroid/view/MotionEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 271
    :catchall_0
    :cond_0
    :try_start_1
    iget-object p0, p0, Laurabuyfix/ReportInline$CardInlineBox$2;->val$orig:Landroid/view/Window$Callback;

    invoke-virtual {p2, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 273
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    :cond_1
    throw p0
.end method

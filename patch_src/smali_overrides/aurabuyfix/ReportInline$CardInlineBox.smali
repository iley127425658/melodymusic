.class final Laurabuyfix/ReportInline$CardInlineBox;
.super Landroid/widget/LinearLayout;
.source "ReportInline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/ReportInline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CardInlineBox"
.end annotation


# instance fields
.field final host:Laurabuyfix/ReportInline$HostFrame;

.field loggedRect:Z

.field tapListener:Laurabuyfix/ReportInline$CardTapTouchListener;

.field tapOrigCb:Landroid/view/Window$Callback;

.field tapProxy:Landroid/view/Window$Callback;

.field tapWindow:Landroid/view/Window;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 185
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    invoke-static/range {p0 .. p0}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 182
    iput-boolean v0, p0, Laurabuyfix/ReportInline$CardInlineBox;->loggedRect:Z

    const/4 v1, 0x1

    .line 186
    invoke-virtual {p0, v1}, Laurabuyfix/ReportInline$CardInlineBox;->setOrientation(I)V

    .line 187
    invoke-virtual {p0, v0}, Laurabuyfix/ReportInline$CardInlineBox;->setBackgroundColor(I)V

    .line 188
    new-instance v1, Laurabuyfix/ReportInline$HostFrame;

    invoke-direct {v1, p1, p0}, Laurabuyfix/ReportInline$HostFrame;-><init>(Landroid/content/Context;Laurabuyfix/ReportInline$CardInlineBox;)V

    iput-object v1, p0, Laurabuyfix/ReportInline$CardInlineBox;->host:Laurabuyfix/ReportInline$HostFrame;

    .line 189
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p1, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-static/range {p1 .. p1}, Laurabuyfix/UiTextScale;->watch(Ljava/lang/Object;)V

    invoke-virtual {p0, v1, p1}, Laurabuyfix/ReportInline$CardInlineBox;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private attachCardTap()V
    .locals 0

    return-void
.end method

.method private attachCardTapLegacy()V
    .locals 8

    const-string v0, "AuraReportInline"

    .line 247
    :try_start_0
    iget-object v1, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapProxy:Landroid/view/Window$Callback;

    if-eqz v1, :cond_0

    return-void

    .line 248
    :cond_0
    invoke-virtual {p0}, Laurabuyfix/ReportInline$CardInlineBox;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Laurabuyfix/ReportInline;->access$200(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    .line 250
    :cond_1
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 251
    invoke-virtual {v1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v2

    if-nez v2, :cond_2

    return-void

    .line 253
    :cond_2
    iput-object v1, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapWindow:Landroid/view/Window;

    .line 254
    iput-object v2, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapOrigCb:Landroid/view/Window$Callback;

    .line 255
    new-instance v3, Laurabuyfix/ReportInline$CardTapTouchListener;

    invoke-direct {v3, p0}, Laurabuyfix/ReportInline$CardTapTouchListener;-><init>(Laurabuyfix/ReportInline$CardInlineBox;)V

    iput-object v3, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapListener:Laurabuyfix/ReportInline$CardTapTouchListener;

    .line 256
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 257
    const-class v4, Landroid/view/Window$Callback;

    .line 258
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Landroid/view/Window$Callback;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    new-instance v6, Laurabuyfix/ReportInline$CardInlineBox$2;

    invoke-direct {v6, p0, v3, v2}, Laurabuyfix/ReportInline$CardInlineBox$2;-><init>(Laurabuyfix/ReportInline$CardInlineBox;Ljava/lang/ref/WeakReference;Landroid/view/Window$Callback;)V

    .line 257
    invoke-static {v4, v5, v6}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/Window$Callback;

    iput-object v2, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapProxy:Landroid/view/Window$Callback;

    .line 277
    invoke-virtual {v1, v2}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    const-string p0, "attachCardTap Window.Callback proxy attached"

    .line 278
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v1, "attachCardTap err"

    .line 280
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method private detachCardTap()V
    .locals 2

    .line 286
    :try_start_0
    iget-object v0, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapWindow:Landroid/view/Window;

    if-eqz v0, :cond_0

    iget-object v1, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapProxy:Landroid/view/Window$Callback;

    if-eqz v1, :cond_0

    iget-object v1, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapOrigCb:Landroid/view/Window$Callback;

    if-eqz v1, :cond_0

    .line 287
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    iget-object v1, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapProxy:Landroid/view/Window$Callback;

    if-ne v0, v1, :cond_0

    .line 288
    iget-object v0, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapWindow:Landroid/view/Window;

    iget-object v1, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapOrigCb:Landroid/view/Window$Callback;

    invoke-virtual {v0, v1}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 v0, 0x0

    .line 292
    iput-object v0, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapWindow:Landroid/view/Window;

    .line 293
    iput-object v0, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapOrigCb:Landroid/view/Window$Callback;

    .line 294
    iput-object v0, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapProxy:Landroid/view/Window$Callback;

    .line 295
    iput-object v0, p0, Laurabuyfix/ReportInline$CardInlineBox;->tapListener:Laurabuyfix/ReportInline$CardTapTouchListener;

    return-void
.end method


# virtual methods
.method cardRect()[I
    .locals 9

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 210
    invoke-virtual {p0, v1}, Laurabuyfix/ReportInline$CardInlineBox;->getLocationOnScreen([I)V

    .line 211
    invoke-virtual {p0}, Laurabuyfix/ReportInline$CardInlineBox;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x40600000    # 3.5f

    div-float/2addr v2, v3

    const/high16 v3, 0x42700000    # 60.0f

    mul-float/2addr v3, v2

    .line 212
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v4, 0x42480000    # 50.0f

    mul-float/2addr v4, v2

    .line 213
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x43df0000    # 446.0f

    mul-float/2addr v5, v2

    .line 214
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 215
    invoke-virtual {p0}, Laurabuyfix/ReportInline$CardInlineBox;->getWidth()I

    move-result v6

    if-gtz v6, :cond_0

    .line 216
    invoke-virtual {p0}, Laurabuyfix/ReportInline$CardInlineBox;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v7, 0x43680000    # 232.0f

    mul-float/2addr v2, v7

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int/2addr v6, v2

    :cond_0
    const/4 v2, 0x0

    aget v7, v1, v2

    sub-int/2addr v7, v3

    add-int v8, v7, v6

    mul-int/2addr v3, v0

    add-int/2addr v8, v3

    const/4 v0, 0x1

    aget v3, v1, v0

    add-int/2addr v3, v4

    sub-int v4, v3, v5

    .line 221
    iget-boolean v5, p0, Laurabuyfix/ReportInline$CardInlineBox;->loggedRect:Z

    if-nez v5, :cond_1

    .line 222
    iput-boolean v0, p0, Laurabuyfix/ReportInline$CardInlineBox;->loggedRect:Z

    .line 223
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v5, "cardRect loc="

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v2, v1, v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v0, v1, v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " w="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " -> ["

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AuraReportInline"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    :cond_1
    filled-new-array {v7, v4, v8, v3}, [I

    move-result-object p0

    return-object p0
.end method

.method inCardTapZone(FF)Z
    .locals 5

    .line 229
    invoke-virtual {p0}, Laurabuyfix/ReportInline$CardInlineBox;->cardRect()[I

    move-result-object v0

    const/4 v1, 0x0

    .line 230
    aget v2, v0, v1

    int-to-float v2, v2

    cmpg-float v2, p1, v2

    if-ltz v2, :cond_2

    const/4 v2, 0x2

    aget v3, v0, v2

    int-to-float v3, v3

    cmpl-float v3, p1, v3

    if-gtz v3, :cond_2

    const/4 v3, 0x1

    aget v4, v0, v3

    int-to-float v4, v4

    cmpg-float v4, p2, v4

    if-ltz v4, :cond_2

    const/4 v4, 0x3

    aget v4, v0, v4

    int-to-float v4, v4

    cmpl-float v4, p2, v4

    if-lez v4, :cond_0

    goto :goto_0

    .line 231
    :cond_0
    invoke-virtual {p0}, Laurabuyfix/ReportInline$CardInlineBox;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 233
    aget v2, v0, v2

    int-to-float v2, v2

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float/2addr v4, p0

    sub-float/2addr v2, v4

    cmpl-float p1, p1, v2

    if-ltz p1, :cond_1

    aget p1, v0, v3

    int-to-float p1, p1

    const/high16 v0, 0x42080000    # 34.0f

    mul-float/2addr p0, v0

    add-float/2addr p1, p0

    cmpg-float p0, p2, p1

    if-gtz p0, :cond_1

    return v1

    :cond_1
    return v3

    :cond_2
    :goto_0
    return v1
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 299
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 300
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v0}, Laurabuyfix/ReportInline;->access$002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 301
    invoke-direct {p0}, Laurabuyfix/ReportInline$CardInlineBox;->attachCardTap()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 305
    invoke-direct {p0}, Laurabuyfix/ReportInline$CardInlineBox;->detachCardTap()V

    .line 306
    invoke-static {}, Laurabuyfix/ReportInline;->access$000()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v0}, Laurabuyfix/ReportInline;->access$002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 307
    :cond_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    return-void
.end method

.method onExpandStateChanged(Z)V
    .locals 0

    return-void
.end method

.method toggleAndReveal()V
    .locals 3

    .line 195
    iget-object v0, p0, Laurabuyfix/ReportInline$CardInlineBox;->host:Laurabuyfix/ReportInline$HostFrame;

    iget-boolean v0, v0, Laurabuyfix/ReportInline$HostFrame;->expanded:Z

    if-eqz v0, :cond_0

    .line 196
    new-instance v0, Laurabuyfix/ReportInline$CardInlineBox$1;

    invoke-direct {v0, p0}, Laurabuyfix/ReportInline$CardInlineBox$1;-><init>(Laurabuyfix/ReportInline$CardInlineBox;)V

    const-wide/16 v1, 0x78

    invoke-virtual {p0, v0, v1, v2}, Laurabuyfix/ReportInline$CardInlineBox;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

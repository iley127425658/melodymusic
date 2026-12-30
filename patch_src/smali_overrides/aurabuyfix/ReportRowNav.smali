.class public final Laurabuyfix/ReportRowNav;
.super Ljava/lang/Object;
.source "ReportRowNav.java"


# static fields
.field private static final TAG_NAV_KEY:I = 0x51f30001

.field private static sOpenRouteM:Ljava/lang/reflect/Method;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;Ljava/lang/String;)V
    .registers 2

    .line 19
    invoke-static {p0, p1}, Laurabuyfix/ReportRowNav;->handleClick(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method public static attach(Landroid/view/ViewGroup;Ljava/lang/Object;)V
    .registers 11

    if-eqz p0, :cond_a1

    if-nez p1, :cond_6

    goto/16 :goto_a1

    .line 29
    :cond_6
    :try_start_6
    invoke-static {p1}, Laurabuyfix/ReportRowNav;->getStats(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_d

    return-void

    .line 31
    :cond_d
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "topSongs"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Ljava/util/List;

    .line 32
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "artists"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/util/List;

    .line 34
    const-string v0, "\u5e38\u542c\u6b4c\u624b"

    invoke-static {p0, v0}, Laurabuyfix/ReportRowNav;->findTextScreenY(Landroid/view/ViewGroup;Ljava/lang/String;)I

    move-result v5

    .line 35
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 36
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    if-eqz v6, :cond_6b

    .line 38
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_45
    :goto_45
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 39
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v8, "title"

    invoke-virtual {v2, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_45

    .line 40
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_45

    :cond_6b
    if-eqz v7, :cond_97

    .line 44
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_71
    :goto_71
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_97

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 45
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v8, "name"

    invoke-virtual {v2, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_71

    .line 46
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_71

    :cond_97
    move-object v2, p0

    move-object v8, p1

    .line 49
    invoke-static/range {v2 .. v8}, Laurabuyfix/ReportRowNav;->scan(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;ILjava/util/List;Ljava/util/List;Ljava/lang/Object;)V
    :try_end_9c
    .catchall {:try_start_6 .. :try_end_9c} :catchall_9d

    goto :goto_a1

    :catchall_9d
    move-exception p0

    .line 51
    :try_start_9e
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_a1

    :catchall_a1
    :cond_a1
    :goto_a1
    return-void
.end method

.method private static dp(Landroid/view/View;F)F
    .registers 2

    .line 263
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method private static extractMediaId(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;I)Ljava/lang/String;
    .registers 6

    if-eqz p1, :cond_13

    .line 123
    :try_start_2
    const-string p3, "cloud:"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_12

    const-string p3, "local:"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_13

    :cond_12
    return-object p1

    .line 125
    :cond_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-string v0, "title"

    invoke-virtual {p3, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p3

    invoke-virtual {p3, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    .line 126
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "artist"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 127
    invoke-static {p2, p3, p0}, Laurabuyfix/ReportRowNav;->findMediaIdFromDb(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_3b
    .catchall {:try_start_2 .. :try_end_3b} :catchall_3e

    if-eqz p0, :cond_3e

    return-object p0

    :catchall_3e
    :cond_3e
    if-eqz p1, :cond_41

    goto :goto_43

    .line 130
    :cond_41
    const-string p1, ""

    :goto_43
    return-object p1
.end method

.method private static findMediaIdFromDb(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    .line 135
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "ctx"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 136
    instance-of v1, p0, Landroid/content/Context;

    if-nez v1, :cond_14

    return-object v0

    .line 137
    :cond_14
    check-cast p0, Landroid/content/Context;

    invoke-static {p0}, Laurabuyfix/ListenStatStore;->queryAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 138
    invoke-static {p1, p2}, Laurabuyfix/StatDedupe;->songKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 139
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_24
    if-ltz p2, :cond_52

    .line 140
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laurabuyfix/ListenStatStore$Ev;

    .line 141
    iget-object v2, v1, Laurabuyfix/ListenStatStore$Ev;->songKey:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    iget-object v2, v1, Laurabuyfix/ListenStatStore$Ev;->mid:Ljava/lang/String;

    if-eqz v2, :cond_4f

    iget-object v2, v1, Laurabuyfix/ListenStatStore$Ev;->mid:Ljava/lang/String;

    const-string v3, "cloud:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4c

    iget-object v2, v1, Laurabuyfix/ListenStatStore$Ev;->mid:Ljava/lang/String;

    const-string v3, "local:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 142
    :cond_4c
    iget-object p0, v1, Laurabuyfix/ListenStatStore$Ev;->mid:Ljava/lang/String;
    :try_end_4e
    .catchall {:try_start_1 .. :try_end_4e} :catchall_52

    return-object p0

    :cond_4f
    add-int/lit8 p2, p2, -0x1

    goto :goto_24

    :catchall_52
    :cond_52
    return-object v0
.end method

.method private static findRowContainer(Landroid/view/View;)Landroid/view/View;
    .registers 9

    const/4 v0, 0x0

    move-object v2, p0

    move v1, v0

    :goto_3
    const/4 v3, 0x4

    if-ge v1, v3, :cond_56

    .line 212
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup;

    if-nez v4, :cond_f

    goto :goto_56

    .line 213
    :cond_f
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 214
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    .line 215
    instance-of v6, v5, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v6, :cond_28

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    iget v5, v5, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-lez v5, :cond_28

    const/4 v5, 0x1

    goto :goto_29

    :cond_28
    move v5, v0

    :goto_29
    if-eq v2, p0, :cond_52

    .line 216
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x42080000    # 34.0f

    invoke-static {p0, v7}, Laurabuyfix/ReportRowNav;->dp(Landroid/view/View;F)F

    move-result v7

    cmpl-float v6, v6, v7

    if-ltz v6, :cond_52

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x42f00000    # 120.0f

    invoke-static {p0, v7}, Laurabuyfix/ReportRowNav;->dp(Landroid/view/View;F)F

    move-result v7

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_52

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-lt v6, v3, :cond_52

    if-nez v5, :cond_52

    return-object v2

    :cond_52
    add-int/lit8 v1, v1, 0x1

    move-object v2, v4

    goto :goto_3

    :cond_56
    :goto_56
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findTextScreenY(Landroid/view/ViewGroup;Ljava/lang/String;)I
    .registers 5

    const/4 v0, 0x0

    .line 241
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_36

    .line 242
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 243
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_26

    move-object v2, v1

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_26

    const/4 p0, 0x2

    .line 244
    new-array p0, p0, [I

    invoke-virtual {v1, p0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 p1, 0x1

    .line 245
    aget p0, p0, p1

    return p0

    .line 247
    :cond_26
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_33

    .line 248
    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {v1, p1}, Laurabuyfix/ReportRowNav;->findTextScreenY(Landroid/view/ViewGroup;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_33

    return v1

    :cond_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_36
    const/4 p0, -0x1

    return p0
.end method

.method private static getStats(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 256
    const-string v0, "lastStats"

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_f

    return-object p0

    .line 258
    :catchall_f
    :try_start_f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_f .. :try_end_1f} :catchall_20

    return-object p0

    :catchall_20
    const/4 p0, 0x0

    return-object p0
.end method

.method private static handleClick(Landroid/view/View;Ljava/lang/String;)V
    .registers 10

    const-string v0, "song_credits:"

    const-string v1, "artistInfo:"

    const/16 v2, 0x7c

    .line 169
    :try_start_6
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_d

    return-void

    :cond_d
    const/4 v3, 0x0

    .line 171
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    add-int/2addr v2, v5

    .line 172
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v2, "\n"

    const/4 v6, 0x2

    invoke-virtual {p1, v2, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 173
    array-length v2, p1
    :try_end_20
    .catchall {:try_start_6 .. :try_end_20} :catchall_84

    const-string v6, ""

    if-lez v2, :cond_27

    :try_start_24
    aget-object v2, p1, v3

    goto :goto_28

    :cond_27
    move-object v2, v6

    .line 174
    :goto_28
    array-length v7, p1

    if-le v7, v5, :cond_2d

    aget-object v6, p1, v5

    .line 175
    :cond_2d
    const-string p1, "song"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_62

    .line 176
    const-string p1, "cloud:"

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_52

    const-string p1, "local:"

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_46

    goto :goto_52

    .line 179
    :cond_46
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v6, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_88

    .line 177
    :cond_52
    :goto_52
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/ReportRowNav;->openRoute(Ljava/lang/String;)V

    goto :goto_88

    .line 182
    :cond_62
    invoke-static {v2}, Laurabuyfix/ReportRowNav;->numericOnly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_78

    .line 184
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Laurabuyfix/ReportRowNav;->openRoute(Ljava/lang/String;)V

    goto :goto_88

    .line 187
    :cond_78
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v6, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_83
    .catchall {:try_start_24 .. :try_end_83} :catchall_84

    goto :goto_88

    :catchall_84
    move-exception p0

    .line 191
    :try_start_85
    invoke-static {p0}, Laurabuyfix/StartupGuard;->logHookError(Ljava/lang/Throwable;)V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_88

    :catchall_88
    :goto_88
    return-void
.end method

.method private static lookupMemArtistMid(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 151
    :try_start_0
    const-string v0, "aurabuyfix.ReportData"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 152
    const-string v1, "memArtistMid"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 153
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v1, 0x0

    .line 154
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 155
    instance-of v1, v0, Ljava/util/Map;

    if-eqz v1, :cond_61

    .line 156
    check-cast v0, Ljava/util/Map;

    .line 157
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_30

    .line 158
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_30

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 159
    :cond_30
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_38
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 160
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_38

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_60
    .catchall {:try_start_0 .. :try_end_60} :catchall_61

    return-object p0

    .line 164
    :catchall_61
    :cond_61
    const-string p0, ""

    return-object p0
.end method

.method private static matchIn(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 236
    invoke-static {p0, p1}, Laurabuyfix/ReportRowNav;->matchIndex(Ljava/lang/String;Ljava/util/List;)I

    move-result p0

    if-ltz p0, :cond_d

    .line 237
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return-object p0
.end method

.method private static matchIndex(Ljava/lang/String;Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    .line 226
    :goto_5
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_35

    .line 227
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 228
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_18

    goto :goto_32

    .line 229
    :cond_18
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f

    return v1

    .line 230
    :cond_1f
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v3, v2

    const/4 v2, 0x5

    if-gt v3, v2, :cond_32

    return v1

    :cond_32
    :goto_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_35
    return v0
.end method

.method private static numericOnly(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 197
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 198
    :try_start_8
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    return-object p0

    :catchall_c
    return-object v0
.end method

.method private static openRoute(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 202
    sget-object v0, Laurabuyfix/ReportRowNav;->sOpenRouteM:Ljava/lang/reflect/Method;

    if-nez v0, :cond_18

    .line 203
    const-string v0, "aurabuyfix.FavNav"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 204
    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "openRoute"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Laurabuyfix/ReportRowNav;->sOpenRouteM:Ljava/lang/reflect/Method;

    .line 206
    :cond_18
    sget-object v0, Laurabuyfix/ReportRowNav;->sOpenRouteM:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static scan(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;ILjava/util/List;Ljava/util/List;Ljava/lang/Object;)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/util/List<",
            "*>;",
            "Ljava/util/List<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    move-object/from16 v7, p2

    move-object/from16 v8, p4

    move-object/from16 v9, p5

    const/4 v0, 0x0

    move v10, v0

    .line 57
    :goto_8
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v10, v0, :cond_161

    move-object/from16 v11, p0

    .line 58
    invoke-virtual {v11, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1c

    :catchall_16
    :cond_16
    :goto_16
    move-object/from16 v12, p1

    :catchall_18
    move-object/from16 v14, p6

    goto/16 :goto_15d

    :cond_1c
    const v1, 0x51f30001

    .line 60
    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_26

    goto :goto_16

    .line 61
    :cond_26
    instance-of v2, v0, Landroid/widget/TextView;

    if-eqz v2, :cond_144

    .line 62
    move-object v2, v0

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 63
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_16

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x3c

    if-gt v3, v4, :cond_16

    const/4 v3, 0x2

    .line 64
    new-array v3, v3, [I

    .line 65
    invoke-virtual {v0, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 69
    :try_start_4d
    invoke-static {v2, v7}, Laurabuyfix/ReportRowNav;->matchIn(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v4
    :try_end_51
    .catchall {:try_start_4d .. :try_end_51} :catchall_16

    const-string v5, "\n"

    const/4 v6, 0x1

    if-eqz v4, :cond_b5

    if-lez p3, :cond_5e

    :try_start_58
    aget v3, v3, v6

    add-int/lit8 v4, p3, -0x8

    if-lt v3, v4, :cond_b5

    .line 70
    :cond_5e
    invoke-static {v2, v7}, Laurabuyfix/ReportRowNav;->matchIndex(Ljava/lang/String;Ljava/util/List;)I

    move-result v2

    .line 71
    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 72
    const-string v4, ""

    if-eqz v9, :cond_92

    .line 73
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v12

    if-ge v2, v12, :cond_92

    .line 74
    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v12

    const-string v13, "mid"

    invoke-virtual {v12, v13}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v12

    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_92

    .line 75
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 77
    :cond_92
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_9c

    invoke-static {v3}, Laurabuyfix/ReportRowNav;->lookupMemArtistMid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 78
    :cond_9c
    const-string v2, "artist"

    .line 79
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_b0
    .catchall {:try_start_58 .. :try_end_b0} :catchall_16

    move-object/from16 v12, p1

    move-object/from16 v14, p6

    goto :goto_10f

    :cond_b5
    move-object/from16 v12, p1

    .line 81
    :try_start_b7
    invoke-static {v2, v12}, Laurabuyfix/ReportRowNav;->matchIndex(Ljava/lang/String;Ljava/util/List;)I

    move-result v2

    if-ltz v2, :cond_10b

    if-eqz v8, :cond_10b

    .line 82
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_10b

    .line 83
    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 84
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v13, "songKey"

    invoke-virtual {v4, v13}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 85
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    const-string v14, "title"

    invoke-virtual {v13, v14}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v13

    invoke-virtual {v13, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13
    :try_end_ed
    .catchall {:try_start_b7 .. :try_end_ed} :catchall_18

    move-object/from16 v14, p6

    .line 87
    :try_start_ef
    invoke-static {v3, v4, v14, v2}, Laurabuyfix/ReportRowNav;->extractMediaId(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v2

    .line 88
    const-string v3, "song"

    .line 89
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v15, v3

    move-object v3, v2

    move-object v2, v15

    goto :goto_10f

    :cond_10b
    move-object/from16 v14, p6

    const/4 v2, 0x0

    move-object v3, v2

    :goto_10f
    if-eqz v2, :cond_15d

    .line 95
    invoke-static {v0}, Laurabuyfix/ReportRowNav;->findRowContainer(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_15d

    .line 97
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 98
    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    .line 99
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15d

    .line 100
    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 101
    invoke-virtual {v0, v6}, Landroid/view/View;->setClickable(Z)V

    .line 102
    new-instance v1, Laurabuyfix/ReportRowNav$1;

    invoke-direct {v1}, Laurabuyfix/ReportRowNav$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_143
    .catchall {:try_start_ef .. :try_end_143} :catchall_15d

    goto :goto_15d

    :cond_144
    move-object/from16 v12, p1

    move-object/from16 v14, p6

    .line 113
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_15d

    .line 114
    check-cast v0, Landroid/view/ViewGroup;

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v6}, Laurabuyfix/ReportRowNav;->scan(Landroid/view/ViewGroup;Ljava/util/List;Ljava/util/List;ILjava/util/List;Ljava/util/List;Ljava/lang/Object;)V

    :catchall_15d
    :cond_15d
    :goto_15d
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_8

    :cond_161
    return-void
.end method

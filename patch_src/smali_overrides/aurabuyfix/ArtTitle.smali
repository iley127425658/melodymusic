.class public final Laurabuyfix/ArtTitle;
.super Ljava/lang/Object;
.source "ArtTitle.java"


# static fields
.field private static sD9N:Ljava/lang/reflect/Method;

.field private static sFontFamilyObj:Ljava/lang/Object;

.field private static sLastLogMs:J

.field private static sTypeface:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized fontFamily()Ljava/lang/Object;
    .locals 8

    const-class v0, Laurabuyfix/ArtTitle;

    monitor-enter v0

    .line 39
    :try_start_0
    sget-object v1, Laurabuyfix/ArtTitle;->sFontFamilyObj:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-object v1

    .line 41
    :cond_0
    const/4 v1, 0x0

    :try_start_1
    sget-object v2, Laurabuyfix/ArtTitle;->sD9N:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_1

    .line 42
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 43
    const-string v5, "d9"

    invoke-static {v5, v4, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 44
    const-string v5, "n"

    new-array v6, v4, [Ljava/lang/Class;

    const-class v7, Landroid/graphics/Typeface;

    aput-object v7, v6, v3

    invoke-virtual {v2, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Laurabuyfix/ArtTitle;->sD9N:Ljava/lang/reflect/Method;

    .line 45
    invoke-virtual {v2, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 47
    :cond_1
    sget-object v2, Laurabuyfix/ArtTitle;->sD9N:Ljava/lang/reflect/Method;

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {}, Laurabuyfix/ArtTitle;->typeface()Landroid/graphics/Typeface;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Laurabuyfix/ArtTitle;->sFontFamilyObj:Ljava/lang/Object;

    .line 48
    const-string v2, "ArtTitle"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "FontFamily object ready: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Laurabuyfix/ArtTitle;->sFontFamilyObj:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    sget-object v1, Laurabuyfix/ArtTitle;->sFontFamilyObj:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    .line 50
    :catchall_0
    move-exception v2

    .line 51
    :try_start_2
    const-string v3, "ArtTitle"

    const-string v4, "fontFamily() failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 52
    monitor-exit v0

    return-object v1

    .line 38
    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static pickFontFamily(Ljava/lang/String;Ljava/lang/Object;J)Ljava/lang/Object;
    .locals 6

    .line 65
    const-string v0, "MelodyMusic"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    return-object p1

    .line 66
    :cond_0
    long-to-int p0, p2

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    .line 67
    const/high16 p2, 0x41a00000    # 20.0f

    cmpg-float p2, p0, p2

    if-gez p2, :cond_1

    return-object p1

    .line 68
    :cond_1
    invoke-static {}, Laurabuyfix/ArtTitle;->fontFamily()Ljava/lang/Object;

    move-result-object p2

    .line 69
    if-eqz p2, :cond_3

    .line 70
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 71
    sget-wide v2, Laurabuyfix/ArtTitle;->sLastLogMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xbb8

    cmp-long p1, v2, v4

    if-lez p1, :cond_2

    .line 72
    sput-wide v0, Laurabuyfix/ArtTitle;->sLastLogMs:J

    .line 73
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "an2.f override applied for MelodyMusic sp="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ArtTitle"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    :cond_2
    return-object p2

    .line 77
    :cond_3
    return-object p1
.end method

.method public static spOf(J)F
    .locals 0

    .line 57
    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method public static declared-synchronized typeface()Landroid/graphics/Typeface;
    .locals 5

    const-class v0, Laurabuyfix/ArtTitle;

    monitor-enter v0

    .line 15
    :try_start_0
    sget-object v1, Laurabuyfix/ArtTitle;->sTypeface:Landroid/graphics/Typeface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    monitor-exit v0

    return-object v1

    .line 16
    :cond_0
    const/4 v1, 0x0

    .line 18
    :try_start_1
    const-string v2, "/system/fonts/DancingScript-Regular.ttf"

    invoke-static {v2}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 21
    goto :goto_0

    .line 19
    :catchall_0
    move-exception v2

    .line 20
    :try_start_2
    const-string v3, "ArtTitle"

    const-string v4, "createFromFile failed, fallback cursive"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 22
    :goto_0
    if-nez v1, :cond_1

    .line 24
    :try_start_3
    const-string v2, "cursive"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 26
    goto :goto_1

    .line 25
    :catchall_1
    move-exception v2

    .line 28
    :cond_1
    :goto_1
    if-nez v1, :cond_2

    :try_start_4
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 29
    :cond_2
    sput-object v1, Laurabuyfix/ArtTitle;->sTypeface:Landroid/graphics/Typeface;

    .line 30
    const-string v2, "ArtTitle"

    const-string v3, "typeface ready"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 31
    monitor-exit v0

    return-object v1

    .line 14
    :catchall_2
    move-exception v1

    monitor-exit v0

    throw v1
.end method

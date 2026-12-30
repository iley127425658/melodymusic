.class public final Laurabuyfix/SettingsPalette;
.super Ljava/lang/Object;
.source "SettingsPalette.java"


# static fields
.field private static final MAIN:[I

.field private static final sIconSlots:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sNext:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Laurabuyfix/SettingsPalette;->MAIN:[I

    .line 24
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Laurabuyfix/SettingsPalette;->sIconSlots:Ljava/util/HashMap;

    .line 25
    const/4 v0, 0x0

    sput v0, Laurabuyfix/SettingsPalette;->sNext:I

    return-void

    :array_0
    .array-data 4
        -0x648120
        -0xc47a0b
        -0x4e9bcd
        -0x4aa4a9
        -0x3400
        -0xc47a0b
        -0x4e9bcd
        -0x4aa4a9
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkedArgb()I
    .locals 1

    .line 45
    const v0, -0xc47a0b

    return v0
.end method

.method public static checkedTrackJ()J
    .locals 2

    .line 41
    const-wide v0, -0xc47a0b00000000L

    return-wide v0
.end method

.method public static declared-synchronized iconColorJ(J)J
    .locals 5

    const-class v0, Laurabuyfix/SettingsPalette;

    monitor-enter v0

    .line 28
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 29
    sget-object v2, Laurabuyfix/SettingsPalette;->sIconSlots:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 30
    if-nez v3, :cond_0

    .line 31
    sget v3, Laurabuyfix/SettingsPalette;->sNext:I

    sget-object v4, Laurabuyfix/SettingsPalette;->MAIN:[I

    array-length v4, v4

    rem-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 32
    sget v4, Laurabuyfix/SettingsPalette;->sNext:I

    add-int/lit8 v4, v4, 0x1

    sput v4, Laurabuyfix/SettingsPalette;->sNext:I

    .line 33
    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    :cond_0
    sget-object v1, Laurabuyfix/SettingsPalette;->MAIN:[I

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aget v1, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    const-wide v2, 0xffffffffL

    and-long/2addr p0, v2

    .line 37
    int-to-long v1, v1

    const/16 v3, 0x20

    shl-long/2addr v1, v3

    or-long/2addr p0, v1

    monitor-exit v0

    return-wide p0

    .line 27
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.class final Laurabuyfix/AiWordLyrics$Timing;
.super Ljava/lang/Object;
.source "AiWordLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AiWordLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Timing"
.end annotation


# instance fields
.field ce:[I

.field se:[I

.field ss:[I


# direct methods
.method constructor <init>([I[I[I)V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/AiWordLyrics$Timing;->ss:[I

    iput-object p2, p0, Laurabuyfix/AiWordLyrics$Timing;->se:[I

    iput-object p3, p0, Laurabuyfix/AiWordLyrics$Timing;->ce:[I

    return-void
.end method

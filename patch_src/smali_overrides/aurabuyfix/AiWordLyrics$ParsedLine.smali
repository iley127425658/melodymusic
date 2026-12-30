.class final Laurabuyfix/AiWordLyrics$ParsedLine;
.super Ljava/lang/Object;
.source "AiWordLyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Laurabuyfix/AiWordLyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ParsedLine"
.end annotation


# instance fields
.field end:I

.field start:I

.field text:Ljava/lang/String;

.field timing:Laurabuyfix/AiWordLyrics$Timing;

.field wordsMeta:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Laurabuyfix/AiWordLyrics$Timing;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Laurabuyfix/AiWordLyrics$ParsedLine;->text:Ljava/lang/String;

    iput p2, p0, Laurabuyfix/AiWordLyrics$ParsedLine;->start:I

    iput p3, p0, Laurabuyfix/AiWordLyrics$ParsedLine;->end:I

    return-void
.end method

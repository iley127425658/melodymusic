.class final Laurabuyfix/ReportInline$1;
.super Ljava/lang/Object;
.source "ReportInline.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/ReportInline;->renderInCard(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$composer:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 63
    iput-object p1, p0, Laurabuyfix/ReportInline$1;->val$composer:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 65
    new-instance v0, Laurabuyfix/ReportInline$1$1;

    invoke-direct {v0, p0}, Laurabuyfix/ReportInline$1$1;-><init>(Laurabuyfix/ReportInline$1;)V

    invoke-static {v0}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v0

    .line 73
    new-instance v1, Laurabuyfix/ReportInline$1$2;

    invoke-direct {v1, p0}, Laurabuyfix/ReportInline$1$2;-><init>(Laurabuyfix/ReportInline$1;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f1(Laurabuyfix/CRef$Cb1;)Ljava/lang/Object;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    .line 79
    invoke-static {v2}, Laurabuyfix/CRef;->fillMaxW(F)Ljava/lang/Object;

    move-result-object v2

    iget-object p0, p0, Laurabuyfix/ReportInline$1;->val$composer:Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, p0, v3}, Laurabuyfix/CRef;->androidView(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    return-void
.end method

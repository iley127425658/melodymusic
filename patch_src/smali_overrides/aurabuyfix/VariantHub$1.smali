.class Laurabuyfix/VariantHub$1;
.super Ljava/lang/Object;
.source "VariantHub.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/VariantHub;->renderVariantRow(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fComp:Ljava/lang/Object;

.field final synthetic val$fFlags:I

.field final synthetic val$fIcon:Ljava/lang/Object;

.field final synthetic val$fJ:J

.field final synthetic val$fMask:I

.field final synthetic val$fNd5:Ljava/lang/Object;

.field final synthetic val$fQa:Ljava/lang/Object;

.field final synthetic val$fQb:Ljava/lang/Object;

.field final synthetic val$fQe6:Ljava/lang/Object;

.field final synthetic val$fZ1:Z

.field final synthetic val$fZ2:Z


# direct methods
.method constructor <init>(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;II)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 117
    iput-object p1, p0, Laurabuyfix/VariantHub$1;->val$fNd5:Ljava/lang/Object;

    iput-boolean p2, p0, Laurabuyfix/VariantHub$1;->val$fZ1:Z

    iput-object p3, p0, Laurabuyfix/VariantHub$1;->val$fQa:Ljava/lang/Object;

    iput-object p4, p0, Laurabuyfix/VariantHub$1;->val$fQb:Ljava/lang/Object;

    iput-wide p5, p0, Laurabuyfix/VariantHub$1;->val$fJ:J

    iput-object p7, p0, Laurabuyfix/VariantHub$1;->val$fIcon:Ljava/lang/Object;

    iput-boolean p8, p0, Laurabuyfix/VariantHub$1;->val$fZ2:Z

    iput-object p9, p0, Laurabuyfix/VariantHub$1;->val$fQe6:Ljava/lang/Object;

    iput-object p10, p0, Laurabuyfix/VariantHub$1;->val$fComp:Ljava/lang/Object;

    iput p11, p0, Laurabuyfix/VariantHub$1;->val$fFlags:I

    iput p12, p0, Laurabuyfix/VariantHub$1;->val$fMask:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 119
    new-instance v1, Laurabuyfix/VariantHub$1$1;

    invoke-direct {v1, v0}, Laurabuyfix/VariantHub$1$1;-><init>(Laurabuyfix/VariantHub$1;)V

    invoke-static {v1}, Laurabuyfix/CRef;->f0(Laurabuyfix/CRef$Cb0;)Ljava/lang/Object;

    move-result-object v13

    .line 125
    iget-object v2, v0, Laurabuyfix/VariantHub$1;->val$fNd5:Ljava/lang/Object;

    iget-boolean v3, v0, Laurabuyfix/VariantHub$1;->val$fZ1:Z

    iget-object v4, v0, Laurabuyfix/VariantHub$1;->val$fQa:Ljava/lang/Object;

    iget-object v5, v0, Laurabuyfix/VariantHub$1;->val$fQb:Ljava/lang/Object;

    iget-wide v6, v0, Laurabuyfix/VariantHub$1;->val$fJ:J

    iget-object v8, v0, Laurabuyfix/VariantHub$1;->val$fIcon:Ljava/lang/Object;

    iget-boolean v11, v0, Laurabuyfix/VariantHub$1;->val$fZ2:Z

    iget-object v12, v0, Laurabuyfix/VariantHub$1;->val$fQe6:Ljava/lang/Object;

    iget-object v14, v0, Laurabuyfix/VariantHub$1;->val$fComp:Ljava/lang/Object;

    iget v15, v0, Laurabuyfix/VariantHub$1;->val$fFlags:I

    iget v1, v0, Laurabuyfix/VariantHub$1;->val$fMask:I

    const-string v9, "\u627e\u8fd9\u9996\u6b4c\u7684\u5176\u4ed6\u7248\u672c"

    const-string v10, "Live \u73b0\u573a \u00b7 \u5f55\u97f3\u5ba4 \u00b7 \u7ffb\u5531 \u00b7 \u4f34\u594f\u7248\u672c\u5bf9\u6bd4"

    move/from16 v16, v1

    # invokes: Laurabuyfix/VariantHub;->invokeRow(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
    invoke-static/range {v2 .. v16}, Laurabuyfix/VariantHub;->access$000(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    return-void
.end method

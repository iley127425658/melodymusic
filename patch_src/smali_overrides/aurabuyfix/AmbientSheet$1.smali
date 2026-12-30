.class Laurabuyfix/AmbientSheet$1;
.super Ljava/lang/Object;
.source "AmbientSheet.java"

# interfaces
.implements Laurabuyfix/CRef$Body;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Laurabuyfix/AmbientSheet;->renderAmbientRow(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V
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
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 186
    iput-object p1, p0, Laurabuyfix/AmbientSheet$1;->val$fNd5:Ljava/lang/Object;

    iput-boolean p2, p0, Laurabuyfix/AmbientSheet$1;->val$fZ1:Z

    iput-object p3, p0, Laurabuyfix/AmbientSheet$1;->val$fQa:Ljava/lang/Object;

    iput-object p4, p0, Laurabuyfix/AmbientSheet$1;->val$fQb:Ljava/lang/Object;

    iput-wide p5, p0, Laurabuyfix/AmbientSheet$1;->val$fJ:J

    iput-object p7, p0, Laurabuyfix/AmbientSheet$1;->val$fIcon:Ljava/lang/Object;

    iput-boolean p8, p0, Laurabuyfix/AmbientSheet$1;->val$fZ2:Z

    iput-object p9, p0, Laurabuyfix/AmbientSheet$1;->val$fQe6:Ljava/lang/Object;

    iput-object p10, p0, Laurabuyfix/AmbientSheet$1;->val$fComp:Ljava/lang/Object;

    iput p11, p0, Laurabuyfix/AmbientSheet$1;->val$fFlags:I

    iput p12, p0, Laurabuyfix/AmbientSheet$1;->val$fMask:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    .line 188
    iget-object v0, p0, Laurabuyfix/AmbientSheet$1;->val$fNd5:Ljava/lang/Object;

    iget-boolean v1, p0, Laurabuyfix/AmbientSheet$1;->val$fZ1:Z

    iget-object v2, p0, Laurabuyfix/AmbientSheet$1;->val$fQa:Ljava/lang/Object;

    iget-object v3, p0, Laurabuyfix/AmbientSheet$1;->val$fQb:Ljava/lang/Object;

    iget-wide v4, p0, Laurabuyfix/AmbientSheet$1;->val$fJ:J

    iget-object v6, p0, Laurabuyfix/AmbientSheet$1;->val$fIcon:Ljava/lang/Object;

    invoke-static {}, Laurabuyfix/AmbientSheet;->access$200()Ljava/lang/String;

    move-result-object v8

    iget-boolean v9, p0, Laurabuyfix/AmbientSheet$1;->val$fZ2:Z

    iget-object v10, p0, Laurabuyfix/AmbientSheet$1;->val$fQe6:Ljava/lang/Object;

    new-instance v7, Laurabuyfix/AmbientSheet$1$1;

    invoke-direct {v7, p0}, Laurabuyfix/AmbientSheet$1$1;-><init>(Laurabuyfix/AmbientSheet$1;)V

    .line 189
    invoke-static {v7}, Laurabuyfix/AmbientSheet;->access$300(Ljava/lang/Runnable;)Ljava/lang/Object;

    move-result-object v11

    iget-object v12, p0, Laurabuyfix/AmbientSheet$1;->val$fComp:Ljava/lang/Object;

    iget v13, p0, Laurabuyfix/AmbientSheet$1;->val$fFlags:I

    iget v14, p0, Laurabuyfix/AmbientSheet$1;->val$fMask:I

    .line 188
    const-string v7, "\u4f34\u542c\u6c1b\u56f4\u58f0"

    invoke-static/range {v0 .. v14}, Laurabuyfix/AmbientSheet;->access$400(Ljava/lang/Object;ZLjava/lang/Object;Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    return-void
.end method

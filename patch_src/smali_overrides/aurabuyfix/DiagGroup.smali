.class public final Laurabuyfix/DiagGroup;
.super Ljava/lang/Object;
.source "r8-map-id-0f75c16ffae9f7d4a9c42e2c89c42ab41df020adb6fd62f14396668bb093b1d0"

# interfaces
.implements Lcd2;


# instance fields
.field public final synthetic i:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Laurabuyfix/DiagGroup;->i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    iget v0, p0, Laurabuyfix/DiagGroup;->i:I

    move-object v1, p2

    check-cast v1, Lyd2;

    move-object v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    and-int/lit8 v3, v2, 0x11

    const/16 v4, 0x10

    if-eq v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    and-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2, v3}, Lyd2;->U(IZ)Z

    move-result v2

    if-eqz v2, :cond_2

    if-eqz v0, :cond_1

    const-string v3, "diag_group_bundle"

    const-string v4, "\u4e00\u952e\u8bca\u65ad"

    invoke-static {v3, v4}, Lrm2;->e0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Laurabuyfix/DiagGroup;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Laurabuyfix/DiagGroup;-><init>(I)V

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    const v5, 0x51a7d1a9

    invoke-static {v5, v4, v1}, Lf53;->Y(ILxc2;Lyd2;)Lj21;

    move-result-object v4

    const/16 v5, 0x30

    invoke-static {v3, v4, v1, v5}, Lh21;->c(Ljava/lang/String;Lcd2;Lyd2;I)V

    goto :goto_1

    :cond_1
    const-string v3, "usage_access_title"

    const-string v4, "\u4f7f\u7528\u60c5\u51b5\u8bbf\u95ee\u6743\u9650"

    invoke-static {v3, v4}, Lrm2;->e0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Laurabuyfix/DiagCenter;->usageAccessSummary()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Laurabuyfix/DiagClick;

    const/4 v11, 0x1

    invoke-direct {v7, v11}, Laurabuyfix/DiagClick;-><init>(I)V

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v8, v1

    const/4 v9, 0x0

    const/16 v10, 0xe

    invoke-static/range {v3 .. v10}, Lh21;->d(Ljava/lang/String;Ljava/lang/String;ZLbd2;Llc2;Lyd2;II)V

    const-string v3, "diagnostics_bundle_export"

    const-string v4, "\u5bfc\u51fa\u8bca\u65ad\u5305"

    invoke-static {v3, v4}, Lrm2;->e0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u5408\u5e76\u5e27\u7387/\u5361\u987f\u3001\u64ad\u653e\u505c\u6ede\u3001\u6df7\u97f3\u65e5\u5fd7\u3001\u6700\u8fd1\u5d29\u6e83\u8bb0\u5f55\u4e0e\u6d41\u91cf\u6d88\u8017\uff0c\u4e00\u6b21\u5bfc\u51fa\u5206\u4eab\u6216\u4fdd\u5b58"

    new-instance v7, Laurabuyfix/DiagClick;

    const/4 v11, 0x2

    invoke-direct {v7, v11}, Laurabuyfix/DiagClick;-><init>(I)V

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v8, v1

    const/4 v9, 0x0

    const/16 v10, 0xe

    invoke-static/range {v3 .. v10}, Lh21;->d(Ljava/lang/String;Ljava/lang/String;ZLbd2;Llc2;Lyd2;II)V

    const-string v3, "traffic_report_export"

    const-string v4, "\u5bfc\u51fa\u6d41\u91cf\u6d88\u8017"

    invoke-static {v3, v4}, Lrm2;->e0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u5bfc\u51fa\u672c\u5e94\u7528\u81ea\u5f00\u673a\u7d2f\u8ba1\u4e0e\u672c\u6b21\u542f\u52a8\u4ee5\u6765\u7684\u6536\u53d1\u6d41\u91cf\u3001\u5f53\u524d\u7f51\u7edc\u7c7b\u578b\u548c\u6d41\u91cf\u76f8\u5173\u8bbe\u7f6e\uff1b\u6388\u6743\u4f7f\u7528\u60c5\u51b5\u8bbf\u95ee\u540e\u9644\u5e26 Wi-Fi / \u79fb\u52a8\u7f51\u7edc\u4e0e\u65f6\u95f4\u6876\u660e\u7ec6"

    new-instance v7, Laurabuyfix/DiagClick;

    const/4 v11, 0x3

    invoke-direct {v7, v11}, Laurabuyfix/DiagClick;-><init>(I)V

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v8, v1

    const/4 v9, 0x0

    const/16 v10, 0xe

    invoke-static/range {v3 .. v10}, Lh21;->d(Ljava/lang/String;Ljava/lang/String;ZLbd2;Llc2;Lyd2;II)V

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Lyd2;->X()V

    :goto_1
    sget-object v0, Ltb7;->a:Ltb7;

    return-object v0
.end method

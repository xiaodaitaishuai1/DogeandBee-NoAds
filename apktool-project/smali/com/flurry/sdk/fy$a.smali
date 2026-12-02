.class public final enum Lcom/flurry/sdk/fy$a;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/fy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/flurry/sdk/fy$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/flurry/sdk/fy$a;

.field public static final enum b:Lcom/flurry/sdk/fy$a;

.field public static final enum c:Lcom/flurry/sdk/fy$a;

.field public static final enum d:Lcom/flurry/sdk/fy$a;

.field public static final enum e:Lcom/flurry/sdk/fy$a;

.field public static final enum f:Lcom/flurry/sdk/fy$a;

.field public static final enum g:Lcom/flurry/sdk/fy$a;

.field public static final enum h:Lcom/flurry/sdk/fy$a;

.field public static final enum i:Lcom/flurry/sdk/fy$a;

.field private static final synthetic k:[Lcom/flurry/sdk/fy$a;


# instance fields
.field public final j:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 8
    new-instance v0, Lcom/flurry/sdk/fy$a;

    const-string v1, "DO_NOT_FLUSH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lcom/flurry/sdk/fy$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fy$a;->a:Lcom/flurry/sdk/fy$a;

    .line 9
    new-instance v0, Lcom/flurry/sdk/fy$a;

    const-string v1, "REASON_STICKY_SET_COMPLETE"

    const/4 v3, 0x1

    const-string v4, "Sticky set is complete"

    invoke-direct {v0, v1, v3, v4}, Lcom/flurry/sdk/fy$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fy$a;->b:Lcom/flurry/sdk/fy$a;

    .line 10
    new-instance v0, Lcom/flurry/sdk/fy$a;

    const-string v1, "REASON_APP_STATE_CHANGE"

    const/4 v4, 0x2

    const-string v5, "App State has changed"

    invoke-direct {v0, v1, v4, v5}, Lcom/flurry/sdk/fy$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fy$a;->c:Lcom/flurry/sdk/fy$a;

    .line 11
    new-instance v0, Lcom/flurry/sdk/fy$a;

    const-string v1, "REASON_SESSION_FINALIZE"

    const/4 v5, 0x3

    const-string v6, "Session Finalized"

    invoke-direct {v0, v1, v5, v6}, Lcom/flurry/sdk/fy$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fy$a;->d:Lcom/flurry/sdk/fy$a;

    .line 12
    new-instance v0, Lcom/flurry/sdk/fy$a;

    const-string v1, "REASON_APP_CRASH"

    const/4 v6, 0x4

    const-string v7, "App crashed"

    invoke-direct {v0, v1, v6, v7}, Lcom/flurry/sdk/fy$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fy$a;->e:Lcom/flurry/sdk/fy$a;

    .line 13
    new-instance v0, Lcom/flurry/sdk/fy$a;

    const-string v1, "REASON_FORCE_FLUSH"

    const/4 v7, 0x5

    const-string v8, "Force to Flush"

    invoke-direct {v0, v1, v7, v8}, Lcom/flurry/sdk/fy$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fy$a;->f:Lcom/flurry/sdk/fy$a;

    .line 14
    new-instance v0, Lcom/flurry/sdk/fy$a;

    const-string v1, "REASON_STARTUP"

    const/4 v8, 0x6

    const-string v9, "App Started"

    invoke-direct {v0, v1, v8, v9}, Lcom/flurry/sdk/fy$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fy$a;->g:Lcom/flurry/sdk/fy$a;

    .line 15
    new-instance v0, Lcom/flurry/sdk/fy$a;

    const-string v1, "REASON_PUSH_TOKEN_REFRESH"

    const/4 v9, 0x7

    const-string v10, "Push Token Refreshed"

    invoke-direct {v0, v1, v9, v10}, Lcom/flurry/sdk/fy$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fy$a;->h:Lcom/flurry/sdk/fy$a;

    .line 16
    new-instance v0, Lcom/flurry/sdk/fy$a;

    const-string v1, "REASON_DATA_DELETION"

    const/16 v10, 0x8

    const-string v11, "Delete Data"

    invoke-direct {v0, v1, v10, v11}, Lcom/flurry/sdk/fy$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fy$a;->i:Lcom/flurry/sdk/fy$a;

    const/16 v1, 0x9

    new-array v1, v1, [Lcom/flurry/sdk/fy$a;

    .line 7
    sget-object v11, Lcom/flurry/sdk/fy$a;->a:Lcom/flurry/sdk/fy$a;

    aput-object v11, v1, v2

    sget-object v2, Lcom/flurry/sdk/fy$a;->b:Lcom/flurry/sdk/fy$a;

    aput-object v2, v1, v3

    sget-object v2, Lcom/flurry/sdk/fy$a;->c:Lcom/flurry/sdk/fy$a;

    aput-object v2, v1, v4

    sget-object v2, Lcom/flurry/sdk/fy$a;->d:Lcom/flurry/sdk/fy$a;

    aput-object v2, v1, v5

    sget-object v2, Lcom/flurry/sdk/fy$a;->e:Lcom/flurry/sdk/fy$a;

    aput-object v2, v1, v6

    sget-object v2, Lcom/flurry/sdk/fy$a;->f:Lcom/flurry/sdk/fy$a;

    aput-object v2, v1, v7

    sget-object v2, Lcom/flurry/sdk/fy$a;->g:Lcom/flurry/sdk/fy$a;

    aput-object v2, v1, v8

    sget-object v2, Lcom/flurry/sdk/fy$a;->h:Lcom/flurry/sdk/fy$a;

    aput-object v2, v1, v9

    aput-object v0, v1, v10

    sput-object v1, Lcom/flurry/sdk/fy$a;->k:[Lcom/flurry/sdk/fy$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 21
    iput-object p3, p0, Lcom/flurry/sdk/fy$a;->j:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/sdk/fy$a;
    .locals 1

    .line 7
    const-class v0, Lcom/flurry/sdk/fy$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/fy$a;

    return-object p0
.end method

.method public static values()[Lcom/flurry/sdk/fy$a;
    .locals 1

    .line 7
    sget-object v0, Lcom/flurry/sdk/fy$a;->k:[Lcom/flurry/sdk/fy$a;

    invoke-virtual {v0}, [Lcom/flurry/sdk/fy$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/sdk/fy$a;

    return-object v0
.end method

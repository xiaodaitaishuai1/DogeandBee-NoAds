.class public final enum Lcom/flurry/sdk/fu$b;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/fu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/flurry/sdk/fu$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/flurry/sdk/fu$b;

.field public static final enum b:Lcom/flurry/sdk/fu$b;

.field public static final enum c:Lcom/flurry/sdk/fu$b;

.field public static final enum d:Lcom/flurry/sdk/fu$b;

.field public static final enum e:Lcom/flurry/sdk/fu$b;

.field public static final enum f:Lcom/flurry/sdk/fu$b;

.field public static final enum g:Lcom/flurry/sdk/fu$b;

.field public static final enum h:Lcom/flurry/sdk/fu$b;

.field public static final enum i:Lcom/flurry/sdk/fu$b;

.field public static final enum j:Lcom/flurry/sdk/fu$b;

.field private static final synthetic l:[Lcom/flurry/sdk/fu$b;


# instance fields
.field public final k:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 19
    new-instance v0, Lcom/flurry/sdk/fu$b;

    const-string v1, "DO_NOT_DROP"

    const/4 v2, 0x0

    const-string v3, "DoNotDrop"

    invoke-direct {v0, v1, v2, v3}, Lcom/flurry/sdk/fu$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fu$b;->a:Lcom/flurry/sdk/fu$b;

    .line 20
    new-instance v0, Lcom/flurry/sdk/fu$b;

    const-string v1, "DROP_EVENTS_UNIQUE_NAME_EXCEEDED"

    const/4 v3, 0x1

    const-string v4, "Unique Event Name exceeded"

    invoke-direct {v0, v1, v3, v4}, Lcom/flurry/sdk/fu$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fu$b;->b:Lcom/flurry/sdk/fu$b;

    .line 21
    new-instance v0, Lcom/flurry/sdk/fu$b;

    const-string v1, "DROP_EVENTS_NAME_INVALID"

    const/4 v4, 0x2

    const-string v5, "Invalid Event Name"

    invoke-direct {v0, v1, v4, v5}, Lcom/flurry/sdk/fu$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fu$b;->c:Lcom/flurry/sdk/fu$b;

    .line 22
    new-instance v0, Lcom/flurry/sdk/fu$b;

    const-string v1, "DROP_EVENTS_COUNT_EXCEEDED"

    const/4 v5, 0x3

    const-string v6, "Events count exceeded"

    invoke-direct {v0, v1, v5, v6}, Lcom/flurry/sdk/fu$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fu$b;->d:Lcom/flurry/sdk/fu$b;

    .line 23
    new-instance v0, Lcom/flurry/sdk/fu$b;

    const-string v1, "DROP_STANDARD_EVENTS_COUNT_EXCEEDED"

    const/4 v6, 0x4

    const-string v7, "Standard events count exceeded"

    invoke-direct {v0, v1, v6, v7}, Lcom/flurry/sdk/fu$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fu$b;->e:Lcom/flurry/sdk/fu$b;

    .line 24
    new-instance v0, Lcom/flurry/sdk/fu$b;

    const-string v1, "DROP_TIMED_EVENTS_START_NOT_FOUND"

    const/4 v7, 0x5

    const-string v8, "End Timed Event but Start not found"

    invoke-direct {v0, v1, v7, v8}, Lcom/flurry/sdk/fu$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fu$b;->f:Lcom/flurry/sdk/fu$b;

    .line 25
    new-instance v0, Lcom/flurry/sdk/fu$b;

    const-string v1, "DROP_EVENTS_REASON_UNKNOWN"

    const/4 v8, 0x6

    const-string v9, "reason unknown"

    invoke-direct {v0, v1, v8, v9}, Lcom/flurry/sdk/fu$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fu$b;->g:Lcom/flurry/sdk/fu$b;

    .line 26
    new-instance v0, Lcom/flurry/sdk/fu$b;

    const-string v1, "DROP_ERROR_COUNT_EXCEEDED"

    const/4 v9, 0x7

    const-string v10, "Error count exceeded"

    invoke-direct {v0, v1, v9, v10}, Lcom/flurry/sdk/fu$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fu$b;->h:Lcom/flurry/sdk/fu$b;

    .line 27
    new-instance v0, Lcom/flurry/sdk/fu$b;

    const-string v1, "DROP_ORIGINS_COUNT_EXCEEDED"

    const/16 v10, 0x8

    const-string v11, "Origins count exceeded"

    invoke-direct {v0, v1, v10, v11}, Lcom/flurry/sdk/fu$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fu$b;->i:Lcom/flurry/sdk/fu$b;

    .line 28
    new-instance v0, Lcom/flurry/sdk/fu$b;

    const-string v1, "DROP_SESSION_PROPERTIES_COUNT_EXCEEDED"

    const/16 v11, 0x9

    const-string v12, "Session properties count exceeded"

    invoke-direct {v0, v1, v11, v12}, Lcom/flurry/sdk/fu$b;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/flurry/sdk/fu$b;->j:Lcom/flurry/sdk/fu$b;

    const/16 v1, 0xa

    new-array v1, v1, [Lcom/flurry/sdk/fu$b;

    .line 18
    sget-object v12, Lcom/flurry/sdk/fu$b;->a:Lcom/flurry/sdk/fu$b;

    aput-object v12, v1, v2

    sget-object v2, Lcom/flurry/sdk/fu$b;->b:Lcom/flurry/sdk/fu$b;

    aput-object v2, v1, v3

    sget-object v2, Lcom/flurry/sdk/fu$b;->c:Lcom/flurry/sdk/fu$b;

    aput-object v2, v1, v4

    sget-object v2, Lcom/flurry/sdk/fu$b;->d:Lcom/flurry/sdk/fu$b;

    aput-object v2, v1, v5

    sget-object v2, Lcom/flurry/sdk/fu$b;->e:Lcom/flurry/sdk/fu$b;

    aput-object v2, v1, v6

    sget-object v2, Lcom/flurry/sdk/fu$b;->f:Lcom/flurry/sdk/fu$b;

    aput-object v2, v1, v7

    sget-object v2, Lcom/flurry/sdk/fu$b;->g:Lcom/flurry/sdk/fu$b;

    aput-object v2, v1, v8

    sget-object v2, Lcom/flurry/sdk/fu$b;->h:Lcom/flurry/sdk/fu$b;

    aput-object v2, v1, v9

    sget-object v2, Lcom/flurry/sdk/fu$b;->i:Lcom/flurry/sdk/fu$b;

    aput-object v2, v1, v10

    aput-object v0, v1, v11

    sput-object v1, Lcom/flurry/sdk/fu$b;->l:[Lcom/flurry/sdk/fu$b;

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

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 33
    iput-object p3, p0, Lcom/flurry/sdk/fu$b;->k:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/sdk/fu$b;
    .locals 1

    .line 18
    const-class v0, Lcom/flurry/sdk/fu$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/fu$b;

    return-object p0
.end method

.method public static values()[Lcom/flurry/sdk/fu$b;
    .locals 1

    .line 18
    sget-object v0, Lcom/flurry/sdk/fu$b;->l:[Lcom/flurry/sdk/fu$b;

    invoke-virtual {v0}, [Lcom/flurry/sdk/fu$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/sdk/fu$b;

    return-object v0
.end method

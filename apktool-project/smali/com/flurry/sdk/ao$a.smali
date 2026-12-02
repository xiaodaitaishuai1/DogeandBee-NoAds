.class public final enum Lcom/flurry/sdk/ao$a;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/ao;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/flurry/sdk/ao$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/flurry/sdk/ao$a;

.field public static final enum b:Lcom/flurry/sdk/ao$a;

.field public static final enum c:Lcom/flurry/sdk/ao$a;

.field public static final enum d:Lcom/flurry/sdk/ao$a;

.field public static final enum e:Lcom/flurry/sdk/ao$a;

.field public static final enum f:Lcom/flurry/sdk/ao$a;

.field public static final enum g:Lcom/flurry/sdk/ao$a;

.field public static final enum h:Lcom/flurry/sdk/ao$a;

.field public static final enum i:Lcom/flurry/sdk/ao$a;

.field public static final enum j:Lcom/flurry/sdk/ao$a;

.field private static final synthetic k:[Lcom/flurry/sdk/ao$a;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 20
    new-instance v0, Lcom/flurry/sdk/ao$a;

    const-string v1, "CREATED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/flurry/sdk/ao$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/ao$a;->a:Lcom/flurry/sdk/ao$a;

    .line 21
    new-instance v0, Lcom/flurry/sdk/ao$a;

    const-string v1, "STARTED"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/flurry/sdk/ao$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/ao$a;->b:Lcom/flurry/sdk/ao$a;

    .line 22
    new-instance v0, Lcom/flurry/sdk/ao$a;

    const-string v1, "RESUMED"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/flurry/sdk/ao$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/ao$a;->c:Lcom/flurry/sdk/ao$a;

    .line 23
    new-instance v0, Lcom/flurry/sdk/ao$a;

    const-string v1, "PAUSED"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/flurry/sdk/ao$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/ao$a;->d:Lcom/flurry/sdk/ao$a;

    .line 24
    new-instance v0, Lcom/flurry/sdk/ao$a;

    const-string v1, "STOPPED"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/flurry/sdk/ao$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/ao$a;->e:Lcom/flurry/sdk/ao$a;

    .line 25
    new-instance v0, Lcom/flurry/sdk/ao$a;

    const-string v1, "DESTROYED"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Lcom/flurry/sdk/ao$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/ao$a;->f:Lcom/flurry/sdk/ao$a;

    .line 26
    new-instance v0, Lcom/flurry/sdk/ao$a;

    const-string v1, "SAVE_STATE"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Lcom/flurry/sdk/ao$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/ao$a;->g:Lcom/flurry/sdk/ao$a;

    .line 27
    new-instance v0, Lcom/flurry/sdk/ao$a;

    const-string v1, "APP_ORIENTATION_CHANGE"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Lcom/flurry/sdk/ao$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/ao$a;->h:Lcom/flurry/sdk/ao$a;

    .line 28
    new-instance v0, Lcom/flurry/sdk/ao$a;

    const-string v1, "APP_BACKGROUND"

    const/16 v10, 0x8

    invoke-direct {v0, v1, v10}, Lcom/flurry/sdk/ao$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/ao$a;->i:Lcom/flurry/sdk/ao$a;

    .line 29
    new-instance v0, Lcom/flurry/sdk/ao$a;

    const-string v1, "TRIM_MEMORY"

    const/16 v11, 0x9

    invoke-direct {v0, v1, v11}, Lcom/flurry/sdk/ao$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/ao$a;->j:Lcom/flurry/sdk/ao$a;

    const/16 v1, 0xa

    new-array v1, v1, [Lcom/flurry/sdk/ao$a;

    .line 19
    sget-object v12, Lcom/flurry/sdk/ao$a;->a:Lcom/flurry/sdk/ao$a;

    aput-object v12, v1, v2

    sget-object v2, Lcom/flurry/sdk/ao$a;->b:Lcom/flurry/sdk/ao$a;

    aput-object v2, v1, v3

    sget-object v2, Lcom/flurry/sdk/ao$a;->c:Lcom/flurry/sdk/ao$a;

    aput-object v2, v1, v4

    sget-object v2, Lcom/flurry/sdk/ao$a;->d:Lcom/flurry/sdk/ao$a;

    aput-object v2, v1, v5

    sget-object v2, Lcom/flurry/sdk/ao$a;->e:Lcom/flurry/sdk/ao$a;

    aput-object v2, v1, v6

    sget-object v2, Lcom/flurry/sdk/ao$a;->f:Lcom/flurry/sdk/ao$a;

    aput-object v2, v1, v7

    sget-object v2, Lcom/flurry/sdk/ao$a;->g:Lcom/flurry/sdk/ao$a;

    aput-object v2, v1, v8

    sget-object v2, Lcom/flurry/sdk/ao$a;->h:Lcom/flurry/sdk/ao$a;

    aput-object v2, v1, v9

    sget-object v2, Lcom/flurry/sdk/ao$a;->i:Lcom/flurry/sdk/ao$a;

    aput-object v2, v1, v10

    aput-object v0, v1, v11

    sput-object v1, Lcom/flurry/sdk/ao$a;->k:[Lcom/flurry/sdk/ao$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/sdk/ao$a;
    .locals 1

    .line 19
    const-class v0, Lcom/flurry/sdk/ao$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/ao$a;

    return-object p0
.end method

.method public static values()[Lcom/flurry/sdk/ao$a;
    .locals 1

    .line 19
    sget-object v0, Lcom/flurry/sdk/ao$a;->k:[Lcom/flurry/sdk/ao$a;

    invoke-virtual {v0}, [Lcom/flurry/sdk/ao$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/sdk/ao$a;

    return-object v0
.end method

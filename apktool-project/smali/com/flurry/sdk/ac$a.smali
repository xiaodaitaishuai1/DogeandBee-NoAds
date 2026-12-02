.class public final enum Lcom/flurry/sdk/ac$a;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/ac;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/flurry/sdk/ac$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/flurry/sdk/ac$a;

.field public static final enum b:Lcom/flurry/sdk/ac$a;

.field public static final enum c:Lcom/flurry/sdk/ac$a;

.field public static final enum d:Lcom/flurry/sdk/ac$a;

.field public static final enum e:Lcom/flurry/sdk/ac$a;

.field public static final enum f:Lcom/flurry/sdk/ac$a;

.field public static final enum g:Lcom/flurry/sdk/ac$a;

.field public static final enum h:Lcom/flurry/sdk/ac$a;

.field private static final synthetic j:[Lcom/flurry/sdk/ac$a;


# instance fields
.field public i:I


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 26
    new-instance v0, Lcom/flurry/sdk/ac$a;

    const-string v1, "UNAVAILABLE"

    const/4 v2, 0x0

    const/4 v3, -0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/flurry/sdk/ac$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/ac$a;->a:Lcom/flurry/sdk/ac$a;

    .line 27
    new-instance v0, Lcom/flurry/sdk/ac$a;

    const-string v1, "UNKNOWN"

    const/4 v3, 0x1

    const/4 v4, -0x1

    invoke-direct {v0, v1, v3, v4}, Lcom/flurry/sdk/ac$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/ac$a;->b:Lcom/flurry/sdk/ac$a;

    .line 29
    new-instance v0, Lcom/flurry/sdk/ac$a;

    const-string v1, "SUCCESS"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v2}, Lcom/flurry/sdk/ac$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/ac$a;->c:Lcom/flurry/sdk/ac$a;

    .line 30
    new-instance v0, Lcom/flurry/sdk/ac$a;

    const-string v1, "SERVICE_MISSING"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v3}, Lcom/flurry/sdk/ac$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/ac$a;->d:Lcom/flurry/sdk/ac$a;

    .line 31
    new-instance v0, Lcom/flurry/sdk/ac$a;

    const-string v1, "SERVICE_UPDATING"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6, v4}, Lcom/flurry/sdk/ac$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/ac$a;->e:Lcom/flurry/sdk/ac$a;

    .line 32
    new-instance v0, Lcom/flurry/sdk/ac$a;

    const-string v1, "SERVICE_VERSION_UPDATE_REQUIRED"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7, v5}, Lcom/flurry/sdk/ac$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/ac$a;->f:Lcom/flurry/sdk/ac$a;

    .line 33
    new-instance v0, Lcom/flurry/sdk/ac$a;

    const-string v1, "SERVICE_DISABLED"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8, v6}, Lcom/flurry/sdk/ac$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/ac$a;->g:Lcom/flurry/sdk/ac$a;

    .line 34
    new-instance v0, Lcom/flurry/sdk/ac$a;

    const-string v1, "SERVICE_INVALID"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9, v7}, Lcom/flurry/sdk/ac$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/ac$a;->h:Lcom/flurry/sdk/ac$a;

    const/16 v1, 0x8

    new-array v1, v1, [Lcom/flurry/sdk/ac$a;

    .line 25
    sget-object v10, Lcom/flurry/sdk/ac$a;->a:Lcom/flurry/sdk/ac$a;

    aput-object v10, v1, v2

    sget-object v2, Lcom/flurry/sdk/ac$a;->b:Lcom/flurry/sdk/ac$a;

    aput-object v2, v1, v3

    sget-object v2, Lcom/flurry/sdk/ac$a;->c:Lcom/flurry/sdk/ac$a;

    aput-object v2, v1, v4

    sget-object v2, Lcom/flurry/sdk/ac$a;->d:Lcom/flurry/sdk/ac$a;

    aput-object v2, v1, v5

    sget-object v2, Lcom/flurry/sdk/ac$a;->e:Lcom/flurry/sdk/ac$a;

    aput-object v2, v1, v6

    sget-object v2, Lcom/flurry/sdk/ac$a;->f:Lcom/flurry/sdk/ac$a;

    aput-object v2, v1, v7

    sget-object v2, Lcom/flurry/sdk/ac$a;->g:Lcom/flurry/sdk/ac$a;

    aput-object v2, v1, v8

    aput-object v0, v1, v9

    sput-object v1, Lcom/flurry/sdk/ac$a;->j:[Lcom/flurry/sdk/ac$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 39
    iput p3, p0, Lcom/flurry/sdk/ac$a;->i:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/sdk/ac$a;
    .locals 1

    .line 25
    const-class v0, Lcom/flurry/sdk/ac$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/ac$a;

    return-object p0
.end method

.method public static values()[Lcom/flurry/sdk/ac$a;
    .locals 1

    .line 25
    sget-object v0, Lcom/flurry/sdk/ac$a;->j:[Lcom/flurry/sdk/ac$a;

    invoke-virtual {v0}, [Lcom/flurry/sdk/ac$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/sdk/ac$a;

    return-object v0
.end method

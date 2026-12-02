.class public final enum Lcom/flurry/sdk/bd;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/flurry/sdk/bd;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/flurry/sdk/bd;

.field public static final enum b:Lcom/flurry/sdk/bd;

.field public static final enum c:Lcom/flurry/sdk/bd;

.field private static final synthetic e:[Lcom/flurry/sdk/bd;


# instance fields
.field public d:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 4
    new-instance v0, Lcom/flurry/sdk/bd;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/flurry/sdk/bd;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/bd;->a:Lcom/flurry/sdk/bd;

    .line 5
    new-instance v0, Lcom/flurry/sdk/bd;

    const-string v1, "FOREGROUND"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v2}, Lcom/flurry/sdk/bd;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/bd;->b:Lcom/flurry/sdk/bd;

    .line 6
    new-instance v0, Lcom/flurry/sdk/bd;

    const-string v1, "BACKGROUND"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v3}, Lcom/flurry/sdk/bd;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/bd;->c:Lcom/flurry/sdk/bd;

    const/4 v1, 0x3

    new-array v1, v1, [Lcom/flurry/sdk/bd;

    .line 3
    sget-object v5, Lcom/flurry/sdk/bd;->a:Lcom/flurry/sdk/bd;

    aput-object v5, v1, v2

    sget-object v2, Lcom/flurry/sdk/bd;->b:Lcom/flurry/sdk/bd;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lcom/flurry/sdk/bd;->e:[Lcom/flurry/sdk/bd;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 11
    iput p3, p0, Lcom/flurry/sdk/bd;->d:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/sdk/bd;
    .locals 1

    .line 3
    const-class v0, Lcom/flurry/sdk/bd;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/bd;

    return-object p0
.end method

.method public static values()[Lcom/flurry/sdk/bd;
    .locals 1

    .line 3
    sget-object v0, Lcom/flurry/sdk/bd;->e:[Lcom/flurry/sdk/bd;

    invoke-virtual {v0}, [Lcom/flurry/sdk/bd;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/sdk/bd;

    return-object v0
.end method

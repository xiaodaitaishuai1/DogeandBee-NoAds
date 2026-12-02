.class final enum Lcom/flurry/sdk/bz$a;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/bz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/flurry/sdk/bz$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/flurry/sdk/bz$a;

.field public static final enum b:Lcom/flurry/sdk/bz$a;

.field public static final enum c:Lcom/flurry/sdk/bz$a;

.field public static final enum d:Lcom/flurry/sdk/bz$a;

.field private static final synthetic g:[Lcom/flurry/sdk/bz$a;


# instance fields
.field e:I

.field private f:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 39
    new-instance v0, Lcom/flurry/sdk/bz$a;

    const-string v1, "Complete"

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v1, v3}, Lcom/flurry/sdk/bz$a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/bz$a;->a:Lcom/flurry/sdk/bz$a;

    .line 42
    new-instance v0, Lcom/flurry/sdk/bz$a;

    const-string v1, "CompleteNoChange"

    const/4 v4, 0x1

    const-string v5, "No Change"

    const/4 v6, 0x2

    invoke-direct {v0, v1, v4, v5, v6}, Lcom/flurry/sdk/bz$a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/bz$a;->b:Lcom/flurry/sdk/bz$a;

    .line 45
    new-instance v0, Lcom/flurry/sdk/bz$a;

    const-string v1, "Fail"

    invoke-direct {v0, v1, v6, v1, v4}, Lcom/flurry/sdk/bz$a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/bz$a;->c:Lcom/flurry/sdk/bz$a;

    .line 48
    new-instance v0, Lcom/flurry/sdk/bz$a;

    const-string v1, "None"

    invoke-direct {v0, v1, v3, v1, v2}, Lcom/flurry/sdk/bz$a;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/bz$a;->d:Lcom/flurry/sdk/bz$a;

    const/4 v1, 0x4

    new-array v1, v1, [Lcom/flurry/sdk/bz$a;

    .line 37
    sget-object v5, Lcom/flurry/sdk/bz$a;->a:Lcom/flurry/sdk/bz$a;

    aput-object v5, v1, v2

    sget-object v2, Lcom/flurry/sdk/bz$a;->b:Lcom/flurry/sdk/bz$a;

    aput-object v2, v1, v4

    sget-object v2, Lcom/flurry/sdk/bz$a;->c:Lcom/flurry/sdk/bz$a;

    aput-object v2, v1, v6

    aput-object v0, v1, v3

    sput-object v1, Lcom/flurry/sdk/bz$a;->g:[Lcom/flurry/sdk/bz$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 53
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 54
    iput-object p3, p0, Lcom/flurry/sdk/bz$a;->f:Ljava/lang/String;

    .line 55
    iput p4, p0, Lcom/flurry/sdk/bz$a;->e:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/sdk/bz$a;
    .locals 1

    .line 37
    const-class v0, Lcom/flurry/sdk/bz$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/bz$a;

    return-object p0
.end method

.method public static values()[Lcom/flurry/sdk/bz$a;
    .locals 1

    .line 37
    sget-object v0, Lcom/flurry/sdk/bz$a;->g:[Lcom/flurry/sdk/bz$a;

    invoke-virtual {v0}, [Lcom/flurry/sdk/bz$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/sdk/bz$a;

    return-object v0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/flurry/sdk/bz$a;->f:Ljava/lang/String;

    return-object v0
.end method

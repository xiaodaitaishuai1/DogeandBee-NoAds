.class public final enum Lcom/flurry/sdk/jl$a;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/jl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/flurry/sdk/jl$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/flurry/sdk/jl$a;

.field public static final enum b:Lcom/flurry/sdk/jl$a;

.field public static final enum c:Lcom/flurry/sdk/jl$a;

.field public static final enum d:Lcom/flurry/sdk/jl$a;

.field public static final enum e:Lcom/flurry/sdk/jl$a;

.field public static final enum f:Lcom/flurry/sdk/jl$a;

.field public static final enum g:Lcom/flurry/sdk/jl$a;

.field private static final synthetic i:[Lcom/flurry/sdk/jl$a;


# instance fields
.field private final h:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 17
    new-instance v0, Lcom/flurry/sdk/jl$a;

    const-string v1, "Set"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/flurry/sdk/jl$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/jl$a;->a:Lcom/flurry/sdk/jl$a;

    .line 18
    new-instance v0, Lcom/flurry/sdk/jl$a;

    const-string v1, "Add"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v3, v4}, Lcom/flurry/sdk/jl$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/jl$a;->b:Lcom/flurry/sdk/jl$a;

    .line 19
    new-instance v0, Lcom/flurry/sdk/jl$a;

    const-string v1, "Remove"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v4, v5}, Lcom/flurry/sdk/jl$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/jl$a;->c:Lcom/flurry/sdk/jl$a;

    .line 20
    new-instance v0, Lcom/flurry/sdk/jl$a;

    const-string v1, "Clear"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v5, v6}, Lcom/flurry/sdk/jl$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/jl$a;->d:Lcom/flurry/sdk/jl$a;

    .line 21
    new-instance v0, Lcom/flurry/sdk/jl$a;

    const-string v1, "Assign"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v6, v7}, Lcom/flurry/sdk/jl$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/jl$a;->e:Lcom/flurry/sdk/jl$a;

    .line 22
    new-instance v0, Lcom/flurry/sdk/jl$a;

    const-string v1, "Flag"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v7, v8}, Lcom/flurry/sdk/jl$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/jl$a;->f:Lcom/flurry/sdk/jl$a;

    .line 23
    new-instance v0, Lcom/flurry/sdk/jl$a;

    const-string v1, "Unknown"

    invoke-direct {v0, v1, v8, v2}, Lcom/flurry/sdk/jl$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/jl$a;->g:Lcom/flurry/sdk/jl$a;

    const/4 v1, 0x7

    new-array v1, v1, [Lcom/flurry/sdk/jl$a;

    .line 16
    sget-object v9, Lcom/flurry/sdk/jl$a;->a:Lcom/flurry/sdk/jl$a;

    aput-object v9, v1, v2

    sget-object v2, Lcom/flurry/sdk/jl$a;->b:Lcom/flurry/sdk/jl$a;

    aput-object v2, v1, v3

    sget-object v2, Lcom/flurry/sdk/jl$a;->c:Lcom/flurry/sdk/jl$a;

    aput-object v2, v1, v4

    sget-object v2, Lcom/flurry/sdk/jl$a;->d:Lcom/flurry/sdk/jl$a;

    aput-object v2, v1, v5

    sget-object v2, Lcom/flurry/sdk/jl$a;->e:Lcom/flurry/sdk/jl$a;

    aput-object v2, v1, v6

    sget-object v2, Lcom/flurry/sdk/jl$a;->f:Lcom/flurry/sdk/jl$a;

    aput-object v2, v1, v7

    aput-object v0, v1, v8

    sput-object v1, Lcom/flurry/sdk/jl$a;->i:[Lcom/flurry/sdk/jl$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 29
    iput p3, p0, Lcom/flurry/sdk/jl$a;->h:I

    return-void
.end method

.method static synthetic a(Lcom/flurry/sdk/jl$a;)I
    .locals 0

    .line 16
    iget p0, p0, Lcom/flurry/sdk/jl$a;->h:I

    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/sdk/jl$a;
    .locals 1

    .line 16
    const-class v0, Lcom/flurry/sdk/jl$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/jl$a;

    return-object p0
.end method

.method public static values()[Lcom/flurry/sdk/jl$a;
    .locals 1

    .line 16
    sget-object v0, Lcom/flurry/sdk/jl$a;->i:[Lcom/flurry/sdk/jl$a;

    invoke-virtual {v0}, [Lcom/flurry/sdk/jl$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/sdk/jl$a;

    return-object v0
.end method

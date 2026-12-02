.class public final enum Lcom/flurry/sdk/be$b;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/be;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/flurry/sdk/be$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/flurry/sdk/be$b;

.field public static final enum b:Lcom/flurry/sdk/be$b;

.field public static final enum c:Lcom/flurry/sdk/be$b;

.field public static final enum d:Lcom/flurry/sdk/be$b;

.field public static final enum e:Lcom/flurry/sdk/be$b;

.field public static final enum f:Lcom/flurry/sdk/be$b;

.field private static final synthetic m:[Lcom/flurry/sdk/be$b;


# instance fields
.field public g:Ljava/lang/String;

.field public h:I

.field public i:I

.field public j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/flurry/sdk/jo;",
            ">;"
        }
    .end annotation
.end field

.field public k:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/flurry/sdk/jo;",
            ">;"
        }
    .end annotation
.end field

.field private final l:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 62
    new-instance v0, Lcom/flurry/sdk/be$b;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/flurry/sdk/be$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/be$b;->a:Lcom/flurry/sdk/be$b;

    .line 63
    new-instance v0, Lcom/flurry/sdk/be$b;

    const-string v1, "SUCCEED"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3, v3}, Lcom/flurry/sdk/be$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/be$b;->b:Lcom/flurry/sdk/be$b;

    .line 64
    new-instance v0, Lcom/flurry/sdk/be$b;

    const-string v1, "IOEXCEPTION"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4, v4}, Lcom/flurry/sdk/be$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/be$b;->c:Lcom/flurry/sdk/be$b;

    .line 65
    new-instance v0, Lcom/flurry/sdk/be$b;

    const-string v1, "EOF"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5, v5}, Lcom/flurry/sdk/be$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/be$b;->d:Lcom/flurry/sdk/be$b;

    .line 66
    new-instance v0, Lcom/flurry/sdk/be$b;

    const-string v1, "PAYLOAD_ERROR"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6, v6}, Lcom/flurry/sdk/be$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/be$b;->e:Lcom/flurry/sdk/be$b;

    .line 67
    new-instance v0, Lcom/flurry/sdk/be$b;

    const-string v1, "FRAME_MISSING"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7, v7}, Lcom/flurry/sdk/be$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/be$b;->f:Lcom/flurry/sdk/be$b;

    const/4 v1, 0x6

    new-array v1, v1, [Lcom/flurry/sdk/be$b;

    .line 61
    sget-object v8, Lcom/flurry/sdk/be$b;->a:Lcom/flurry/sdk/be$b;

    aput-object v8, v1, v2

    sget-object v2, Lcom/flurry/sdk/be$b;->b:Lcom/flurry/sdk/be$b;

    aput-object v2, v1, v3

    sget-object v2, Lcom/flurry/sdk/be$b;->c:Lcom/flurry/sdk/be$b;

    aput-object v2, v1, v4

    sget-object v2, Lcom/flurry/sdk/be$b;->d:Lcom/flurry/sdk/be$b;

    aput-object v2, v1, v5

    sget-object v2, Lcom/flurry/sdk/be$b;->e:Lcom/flurry/sdk/be$b;

    aput-object v2, v1, v6

    aput-object v0, v1, v7

    sput-object v1, Lcom/flurry/sdk/be$b;->m:[Lcom/flurry/sdk/be$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 76
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 70
    iput-object p1, p0, Lcom/flurry/sdk/be$b;->g:Ljava/lang/String;

    const/4 p2, 0x0

    .line 71
    iput p2, p0, Lcom/flurry/sdk/be$b;->h:I

    .line 72
    iput p2, p0, Lcom/flurry/sdk/be$b;->i:I

    .line 73
    iput-object p1, p0, Lcom/flurry/sdk/be$b;->j:Ljava/util/List;

    .line 74
    iput-object p1, p0, Lcom/flurry/sdk/be$b;->k:Ljava/util/Set;

    .line 77
    iput p3, p0, Lcom/flurry/sdk/be$b;->l:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/sdk/be$b;
    .locals 1

    .line 61
    const-class v0, Lcom/flurry/sdk/be$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/be$b;

    return-object p0
.end method

.method public static values()[Lcom/flurry/sdk/be$b;
    .locals 1

    .line 61
    sget-object v0, Lcom/flurry/sdk/be$b;->m:[Lcom/flurry/sdk/be$b;

    invoke-virtual {v0}, [Lcom/flurry/sdk/be$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/sdk/be$b;

    return-object v0
.end method

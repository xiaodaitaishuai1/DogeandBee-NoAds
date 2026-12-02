.class public final enum Lcom/flurry/sdk/gk$a;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/gk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/flurry/sdk/gk$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/flurry/sdk/gk$a;

.field public static final enum b:Lcom/flurry/sdk/gk$a;

.field public static final enum c:Lcom/flurry/sdk/gk$a;

.field private static final synthetic e:[Lcom/flurry/sdk/gk$a;


# instance fields
.field public d:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 31
    new-instance v0, Lcom/flurry/sdk/gk$a;

    const-string v1, "RECOVERABLE_ERROR"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/flurry/sdk/gk$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/gk$a;->a:Lcom/flurry/sdk/gk$a;

    .line 32
    new-instance v0, Lcom/flurry/sdk/gk$a;

    const-string v1, "CAUGHT_EXCEPTION"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v3, v4}, Lcom/flurry/sdk/gk$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/gk$a;->b:Lcom/flurry/sdk/gk$a;

    .line 33
    new-instance v0, Lcom/flurry/sdk/gk$a;

    const-string v1, "UNRECOVERABLE_CRASH"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v4, v5}, Lcom/flurry/sdk/gk$a;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/flurry/sdk/gk$a;->c:Lcom/flurry/sdk/gk$a;

    new-array v1, v5, [Lcom/flurry/sdk/gk$a;

    .line 30
    sget-object v5, Lcom/flurry/sdk/gk$a;->a:Lcom/flurry/sdk/gk$a;

    aput-object v5, v1, v2

    sget-object v2, Lcom/flurry/sdk/gk$a;->b:Lcom/flurry/sdk/gk$a;

    aput-object v2, v1, v3

    aput-object v0, v1, v4

    sput-object v1, Lcom/flurry/sdk/gk$a;->e:[Lcom/flurry/sdk/gk$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 38
    iput p3, p0, Lcom/flurry/sdk/gk$a;->d:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/sdk/gk$a;
    .locals 1

    .line 30
    const-class v0, Lcom/flurry/sdk/gk$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/gk$a;

    return-object p0
.end method

.method public static values()[Lcom/flurry/sdk/gk$a;
    .locals 1

    .line 30
    sget-object v0, Lcom/flurry/sdk/gk$a;->e:[Lcom/flurry/sdk/gk$a;

    invoke-virtual {v0}, [Lcom/flurry/sdk/gk$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/sdk/gk$a;

    return-object v0
.end method

.class final enum Lcom/flurry/sdk/fz$b;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/fz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/flurry/sdk/fz$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/flurry/sdk/fz$b;

.field public static final enum b:Lcom/flurry/sdk/fz$b;

.field public static final enum c:Lcom/flurry/sdk/fz$b;

.field public static final enum d:Lcom/flurry/sdk/fz$b;

.field public static final enum e:Lcom/flurry/sdk/fz$b;

.field private static final synthetic f:[Lcom/flurry/sdk/fz$b;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 72
    new-instance v0, Lcom/flurry/sdk/fz$b;

    const-string v1, "INACTIVE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/flurry/sdk/fz$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/fz$b;->a:Lcom/flurry/sdk/fz$b;

    new-instance v0, Lcom/flurry/sdk/fz$b;

    const-string v1, "FOREGROUND_RUNNING"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/flurry/sdk/fz$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/fz$b;->b:Lcom/flurry/sdk/fz$b;

    new-instance v0, Lcom/flurry/sdk/fz$b;

    const-string v1, "FOREGROUND_ENDING"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/flurry/sdk/fz$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/fz$b;->c:Lcom/flurry/sdk/fz$b;

    new-instance v0, Lcom/flurry/sdk/fz$b;

    const-string v1, "BACKGROUND_RUNNING"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/flurry/sdk/fz$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/fz$b;->d:Lcom/flurry/sdk/fz$b;

    new-instance v0, Lcom/flurry/sdk/fz$b;

    const-string v1, "BACKGROUND_ENDING"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/flurry/sdk/fz$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/flurry/sdk/fz$b;->e:Lcom/flurry/sdk/fz$b;

    const/4 v1, 0x5

    new-array v1, v1, [Lcom/flurry/sdk/fz$b;

    .line 71
    sget-object v7, Lcom/flurry/sdk/fz$b;->a:Lcom/flurry/sdk/fz$b;

    aput-object v7, v1, v2

    sget-object v2, Lcom/flurry/sdk/fz$b;->b:Lcom/flurry/sdk/fz$b;

    aput-object v2, v1, v3

    sget-object v2, Lcom/flurry/sdk/fz$b;->c:Lcom/flurry/sdk/fz$b;

    aput-object v2, v1, v4

    sget-object v2, Lcom/flurry/sdk/fz$b;->d:Lcom/flurry/sdk/fz$b;

    aput-object v2, v1, v5

    aput-object v0, v1, v6

    sput-object v1, Lcom/flurry/sdk/fz$b;->f:[Lcom/flurry/sdk/fz$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 71
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/flurry/sdk/fz$b;
    .locals 1

    .line 71
    const-class v0, Lcom/flurry/sdk/fz$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/fz$b;

    return-object p0
.end method

.method public static values()[Lcom/flurry/sdk/fz$b;
    .locals 1

    .line 71
    sget-object v0, Lcom/flurry/sdk/fz$b;->f:[Lcom/flurry/sdk/fz$b;

    invoke-virtual {v0}, [Lcom/flurry/sdk/fz$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/sdk/fz$b;

    return-object v0
.end method

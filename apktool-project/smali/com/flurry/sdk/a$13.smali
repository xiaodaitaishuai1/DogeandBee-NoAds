.class public final Lcom/flurry/sdk/a$13;
.super Lcom/flurry/sdk/eb;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/flurry/sdk/a;


# direct methods
.method public constructor <init>(Lcom/flurry/sdk/a;Ljava/lang/String;)V
    .locals 0

    .line 655
    iput-object p1, p0, Lcom/flurry/sdk/a$13;->b:Lcom/flurry/sdk/a;

    iput-object p2, p0, Lcom/flurry/sdk/a$13;->a:Ljava/lang/String;

    invoke-direct {p0}, Lcom/flurry/sdk/eb;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 658
    invoke-static {}, Lcom/flurry/sdk/n;->a()Lcom/flurry/sdk/n;

    move-result-object v0

    .line 1163
    iget-object v0, v0, Lcom/flurry/sdk/n;->h:Lcom/flurry/sdk/ac;

    .line 658
    iget-object v1, p0, Lcom/flurry/sdk/a$13;->a:Ljava/lang/String;

    .line 2118
    iput-object v1, v0, Lcom/flurry/sdk/ac;->b:Ljava/lang/String;

    .line 659
    iget-object v0, p0, Lcom/flurry/sdk/a$13;->a:Ljava/lang/String;

    .line 3023
    new-instance v1, Lcom/flurry/sdk/hj;

    invoke-direct {v1, v0}, Lcom/flurry/sdk/hj;-><init>(Ljava/lang/String;)V

    .line 3026
    new-instance v0, Lcom/flurry/sdk/hi;

    invoke-direct {v0, v1}, Lcom/flurry/sdk/hi;-><init>(Lcom/flurry/sdk/jp;)V

    .line 3029
    invoke-static {}, Lcom/flurry/sdk/fb;->a()Lcom/flurry/sdk/fb;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/flurry/sdk/fb;->a(Lcom/flurry/sdk/jq;)V

    return-void
.end method

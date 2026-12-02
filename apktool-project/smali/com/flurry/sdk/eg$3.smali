.class final Lcom/flurry/sdk/eg$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/flurry/sdk/o;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/eg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/flurry/sdk/o<",
        "Lcom/flurry/sdk/ak;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/flurry/sdk/eg;


# direct methods
.method constructor <init>(Lcom/flurry/sdk/eg;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/flurry/sdk/eg$3;->a:Lcom/flurry/sdk/eg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic a(Ljava/lang/Object;)V
    .locals 1

    .line 1117
    invoke-static {}, Lcom/flurry/sdk/n;->a()Lcom/flurry/sdk/n;

    move-result-object p1

    .line 1167
    iget-object p1, p1, Lcom/flurry/sdk/n;->g:Lcom/flurry/sdk/ag;

    .line 1117
    iget-object v0, p0, Lcom/flurry/sdk/eg$3;->a:Lcom/flurry/sdk/eg;

    invoke-static {v0}, Lcom/flurry/sdk/eg;->b(Lcom/flurry/sdk/eg;)Lcom/flurry/sdk/o;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/flurry/sdk/ag;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 1118
    iget-object p1, p0, Lcom/flurry/sdk/eg$3;->a:Lcom/flurry/sdk/eg;

    invoke-static {p1}, Lcom/flurry/sdk/eg;->a(Lcom/flurry/sdk/eg;)V

    return-void
.end method

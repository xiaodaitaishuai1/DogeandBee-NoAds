.class public final Lcom/flurry/sdk/fo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field protected a:Lcom/flurry/sdk/fj;

.field protected b:Lcom/flurry/sdk/fq;

.field protected c:Lcom/flurry/sdk/fp;

.field protected d:Lcom/flurry/sdk/fk;

.field protected e:Lcom/flurry/sdk/fl;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Lcom/flurry/sdk/fl;

    invoke-direct {v0}, Lcom/flurry/sdk/fl;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/fo;->e:Lcom/flurry/sdk/fl;

    .line 32
    new-instance v0, Lcom/flurry/sdk/fq;

    iget-object v1, p0, Lcom/flurry/sdk/fo;->e:Lcom/flurry/sdk/fl;

    invoke-direct {v0, v1}, Lcom/flurry/sdk/fq;-><init>(Lcom/flurry/sdk/fm;)V

    iput-object v0, p0, Lcom/flurry/sdk/fo;->b:Lcom/flurry/sdk/fq;

    .line 33
    new-instance v0, Lcom/flurry/sdk/fk;

    iget-object v1, p0, Lcom/flurry/sdk/fo;->b:Lcom/flurry/sdk/fq;

    invoke-direct {v0, v1}, Lcom/flurry/sdk/fk;-><init>(Lcom/flurry/sdk/fm;)V

    iput-object v0, p0, Lcom/flurry/sdk/fo;->d:Lcom/flurry/sdk/fk;

    .line 34
    new-instance v0, Lcom/flurry/sdk/fp;

    iget-object v1, p0, Lcom/flurry/sdk/fo;->d:Lcom/flurry/sdk/fk;

    invoke-direct {v0, v1}, Lcom/flurry/sdk/fp;-><init>(Lcom/flurry/sdk/fm;)V

    iput-object v0, p0, Lcom/flurry/sdk/fo;->c:Lcom/flurry/sdk/fp;

    .line 35
    new-instance v0, Lcom/flurry/sdk/fj;

    iget-object v1, p0, Lcom/flurry/sdk/fo;->c:Lcom/flurry/sdk/fp;

    invoke-direct {v0, v1}, Lcom/flurry/sdk/fj;-><init>(Lcom/flurry/sdk/fm;)V

    iput-object v0, p0, Lcom/flurry/sdk/fo;->a:Lcom/flurry/sdk/fj;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/flurry/sdk/fo;->a:Lcom/flurry/sdk/fj;

    const/4 v1, 0x0

    .line 1034
    invoke-virtual {v0, v1}, Lcom/flurry/sdk/fj;->a(Lcom/flurry/sdk/fn;)V

    return-void
.end method

.method public final a(Lcom/flurry/sdk/jq;)V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/flurry/sdk/fo;->a:Lcom/flurry/sdk/fj;

    if-eqz v0, :cond_0

    .line 55
    invoke-virtual {v0, p1}, Lcom/flurry/sdk/fj;->c(Lcom/flurry/sdk/jq;)Lcom/flurry/sdk/fm$a;

    :cond_0
    return-void
.end method

.method public final b()V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/flurry/sdk/fo;->a:Lcom/flurry/sdk/fj;

    invoke-virtual {v0}, Lcom/flurry/sdk/fj;->b()V

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/flurry/sdk/fo;->a:Lcom/flurry/sdk/fj;

    .line 47
    iput-object v0, p0, Lcom/flurry/sdk/fo;->c:Lcom/flurry/sdk/fp;

    .line 48
    iput-object v0, p0, Lcom/flurry/sdk/fo;->b:Lcom/flurry/sdk/fq;

    .line 49
    iput-object v0, p0, Lcom/flurry/sdk/fo;->d:Lcom/flurry/sdk/fk;

    .line 50
    iput-object v0, p0, Lcom/flurry/sdk/fo;->e:Lcom/flurry/sdk/fl;

    return-void
.end method

.method public final b(Lcom/flurry/sdk/jq;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/flurry/sdk/fo;->a:Lcom/flurry/sdk/fj;

    if-eqz v0, :cond_0

    .line 61
    invoke-virtual {v0, p1}, Lcom/flurry/sdk/fj;->b(Lcom/flurry/sdk/jq;)Lcom/flurry/sdk/fm$a;

    :cond_0
    return-void
.end method

.method public final c()Lcom/flurry/sdk/be$a;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/flurry/sdk/fo;->d:Lcom/flurry/sdk/fk;

    invoke-virtual {v0}, Lcom/flurry/sdk/fk;->a()Lcom/flurry/sdk/be$a;

    move-result-object v0

    return-object v0
.end method

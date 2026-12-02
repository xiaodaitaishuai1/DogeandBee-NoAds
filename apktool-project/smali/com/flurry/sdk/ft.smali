.class public final Lcom/flurry/sdk/ft;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/flurry/sdk/fu;


# instance fields
.field private final k:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final l:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final m:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final n:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/ft;->k:Ljava/util/Set;

    .line 33
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/ft;->l:Ljava/util/Set;

    .line 34
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/ft;->m:Ljava/util/Set;

    .line 35
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/ft;->n:Ljava/util/Set;

    return-void
.end method

.method private static a(Lcom/flurry/sdk/gn;)Z
    .locals 1

    .line 105
    iget-boolean v0, p0, Lcom/flurry/sdk/gn;->e:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/flurry/sdk/gn;->f:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final a(Lcom/flurry/sdk/jq;)Lcom/flurry/sdk/fu$a;
    .locals 5

    .line 40
    invoke-interface {p1}, Lcom/flurry/sdk/jq;->a()Lcom/flurry/sdk/jo;

    move-result-object v0

    sget-object v1, Lcom/flurry/sdk/jo;->b:Lcom/flurry/sdk/jo;

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/jo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 41
    new-instance p1, Lcom/flurry/sdk/fu$a;

    sget-object v0, Lcom/flurry/sdk/fu$b;->a:Lcom/flurry/sdk/fu$b;

    .line 1100
    iget-object v1, p0, Lcom/flurry/sdk/ft;->l:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    iget-object v2, p0, Lcom/flurry/sdk/ft;->m:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/flurry/sdk/ft;->m:Ljava/util/Set;

    .line 1101
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    .line 2019
    new-instance v3, Lcom/flurry/sdk/go;

    new-instance v4, Lcom/flurry/sdk/gp;

    invoke-direct {v4, v1, v2}, Lcom/flurry/sdk/gp;-><init>(IZ)V

    invoke-direct {v3, v4}, Lcom/flurry/sdk/go;-><init>(Lcom/flurry/sdk/jp;)V

    .line 41
    invoke-direct {p1, v0, v3}, Lcom/flurry/sdk/fu$a;-><init>(Lcom/flurry/sdk/fu$b;Lcom/flurry/sdk/jq;)V

    return-object p1

    .line 45
    :cond_0
    invoke-interface {p1}, Lcom/flurry/sdk/jq;->a()Lcom/flurry/sdk/jo;

    move-result-object v0

    sget-object v1, Lcom/flurry/sdk/jo;->g:Lcom/flurry/sdk/jo;

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/jo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 46
    sget-object p1, Lcom/flurry/sdk/ft;->a:Lcom/flurry/sdk/fu$a;

    return-object p1

    .line 49
    :cond_1
    invoke-interface {p1}, Lcom/flurry/sdk/jq;->f()Lcom/flurry/sdk/jp;

    move-result-object p1

    check-cast p1, Lcom/flurry/sdk/gn;

    .line 50
    iget-object v0, p1, Lcom/flurry/sdk/gn;->a:Ljava/lang/String;

    .line 51
    iget v1, p1, Lcom/flurry/sdk/gn;->b:I

    .line 54
    iget-object v2, p1, Lcom/flurry/sdk/gn;->h:Lcom/flurry/sdk/gn$a;

    sget-object v3, Lcom/flurry/sdk/gn$a;->a:Lcom/flurry/sdk/gn$a;

    const/16 v4, 0x3e8

    if-eq v2, v3, :cond_3

    .line 55
    iget-object v0, p0, Lcom/flurry/sdk/ft;->n:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-lt v0, v4, :cond_2

    invoke-static {p1}, Lcom/flurry/sdk/ft;->a(Lcom/flurry/sdk/gn;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 56
    sget-object p1, Lcom/flurry/sdk/ft;->e:Lcom/flurry/sdk/fu$a;

    return-object p1

    .line 58
    :cond_2
    iget-object p1, p0, Lcom/flurry/sdk/ft;->n:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 60
    sget-object p1, Lcom/flurry/sdk/ft;->a:Lcom/flurry/sdk/fu$a;

    return-object p1

    .line 63
    :cond_3
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 64
    sget-object p1, Lcom/flurry/sdk/ft;->c:Lcom/flurry/sdk/fu$a;

    return-object p1

    .line 67
    :cond_4
    invoke-static {p1}, Lcom/flurry/sdk/ft;->a(Lcom/flurry/sdk/gn;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/flurry/sdk/ft;->l:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 68
    iget-object p1, p0, Lcom/flurry/sdk/ft;->m:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 69
    sget-object p1, Lcom/flurry/sdk/ft;->f:Lcom/flurry/sdk/fu$a;

    return-object p1

    .line 72
    :cond_5
    iget-object v2, p0, Lcom/flurry/sdk/ft;->l:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-lt v2, v4, :cond_6

    invoke-static {p1}, Lcom/flurry/sdk/ft;->a(Lcom/flurry/sdk/gn;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 73
    iget-object p1, p0, Lcom/flurry/sdk/ft;->m:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 74
    sget-object p1, Lcom/flurry/sdk/ft;->d:Lcom/flurry/sdk/fu$a;

    return-object p1

    .line 77
    :cond_6
    iget-object p1, p0, Lcom/flurry/sdk/ft;->k:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/flurry/sdk/ft;->k:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    const/16 v2, 0x1f4

    if-lt p1, v2, :cond_7

    .line 78
    iget-object p1, p0, Lcom/flurry/sdk/ft;->m:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 79
    sget-object p1, Lcom/flurry/sdk/ft;->b:Lcom/flurry/sdk/fu$a;

    return-object p1

    .line 82
    :cond_7
    iget-object p1, p0, Lcom/flurry/sdk/ft;->k:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 83
    iget-object p1, p0, Lcom/flurry/sdk/ft;->l:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 85
    sget-object p1, Lcom/flurry/sdk/ft;->a:Lcom/flurry/sdk/fu$a;

    return-object p1
.end method

.method public final a()V
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/flurry/sdk/ft;->k:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 94
    iget-object v0, p0, Lcom/flurry/sdk/ft;->l:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 95
    iget-object v0, p0, Lcom/flurry/sdk/ft;->m:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 96
    iget-object v0, p0, Lcom/flurry/sdk/ft;->n:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

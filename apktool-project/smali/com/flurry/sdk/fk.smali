.class final Lcom/flurry/sdk/fk;
.super Lcom/flurry/sdk/fr;
.source "SourceFile"


# instance fields
.field protected a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/flurry/sdk/fu;",
            ">;"
        }
    .end annotation
.end field

.field protected final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/flurry/sdk/jq;",
            ">;>;"
        }
    .end annotation
.end field

.field protected d:Lcom/flurry/sdk/be$a;


# direct methods
.method constructor <init>(Lcom/flurry/sdk/fm;)V
    .locals 1

    const-string v0, "DropModule"

    .line 74
    invoke-direct {p0, v0, p1}, Lcom/flurry/sdk/fr;-><init>(Ljava/lang/String;Lcom/flurry/sdk/fm;)V

    .line 76
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/flurry/sdk/fk;->b:Ljava/util/Map;

    .line 79
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/flurry/sdk/fk;->a:Ljava/util/List;

    .line 80
    new-instance v0, Lcom/flurry/sdk/ft;

    invoke-direct {v0}, Lcom/flurry/sdk/ft;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    iget-object p1, p0, Lcom/flurry/sdk/fk;->a:Ljava/util/List;

    new-instance v0, Lcom/flurry/sdk/fs;

    invoke-direct {v0}, Lcom/flurry/sdk/fs;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    iget-object p1, p0, Lcom/flurry/sdk/fk;->a:Ljava/util/List;

    new-instance v0, Lcom/flurry/sdk/fv;

    invoke-direct {v0}, Lcom/flurry/sdk/fv;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    iget-object p1, p0, Lcom/flurry/sdk/fk;->a:Ljava/util/List;

    new-instance v0, Lcom/flurry/sdk/fw;

    invoke-direct {v0}, Lcom/flurry/sdk/fw;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    new-instance p1, Lcom/flurry/sdk/be$a;

    invoke-direct {p1}, Lcom/flurry/sdk/be$a;-><init>()V

    iput-object p1, p0, Lcom/flurry/sdk/fk;->d:Lcom/flurry/sdk/be$a;

    return-void
.end method

.method static synthetic a(Lcom/flurry/sdk/fk;Lcom/flurry/sdk/jq;)Ljava/util/List;
    .locals 5

    .line 2105
    invoke-interface {p1}, Lcom/flurry/sdk/jq;->a()Lcom/flurry/sdk/jo;

    move-result-object v0

    sget-object v1, Lcom/flurry/sdk/jo;->g:Lcom/flurry/sdk/jo;

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/jo;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2106
    invoke-interface {p1}, Lcom/flurry/sdk/jq;->f()Lcom/flurry/sdk/jp;

    move-result-object v0

    check-cast v0, Lcom/flurry/sdk/gn;

    iget-boolean v0, v0, Lcom/flurry/sdk/gn;->e:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_4

    .line 2145
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2147
    invoke-interface {p1}, Lcom/flurry/sdk/jq;->f()Lcom/flurry/sdk/jp;

    move-result-object v2

    check-cast v2, Lcom/flurry/sdk/gn;

    iget-object v2, v2, Lcom/flurry/sdk/gn;->a:Ljava/lang/String;

    .line 2148
    iget-object v3, p0, Lcom/flurry/sdk/fk;->b:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 2150
    invoke-interface {p1}, Lcom/flurry/sdk/jq;->f()Lcom/flurry/sdk/jp;

    move-result-object v4

    check-cast v4, Lcom/flurry/sdk/gn;

    iget-boolean v4, v4, Lcom/flurry/sdk/gn;->f:Z

    if-eqz v4, :cond_2

    if-nez v3, :cond_1

    .line 2155
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 2158
    :cond_1
    invoke-interface {v3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2159
    iget-object p0, p0, Lcom/flurry/sdk/fk;->b:Ljava/util/Map;

    invoke-interface {p0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2161
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    if-eqz v3, :cond_3

    .line 2163
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    .line 2166
    invoke-interface {v3, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/jq;

    .line 2167
    invoke-static {p0, p1}, Lcom/flurry/sdk/fk;->a(Lcom/flurry/sdk/jq;Lcom/flurry/sdk/jq;)V

    .line 2169
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2171
    :cond_3
    sget-object v1, Lcom/flurry/sdk/fu;->f:Lcom/flurry/sdk/fu$a;

    invoke-direct {p0, v1, p1}, Lcom/flurry/sdk/fk;->a(Lcom/flurry/sdk/fu$a;Lcom/flurry/sdk/jq;)V

    goto :goto_1

    .line 2109
    :cond_4
    invoke-static {p1}, Lcom/flurry/sdk/fk;->f(Lcom/flurry/sdk/jq;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2110
    invoke-direct {p0, p1}, Lcom/flurry/sdk/fk;->e(Lcom/flurry/sdk/jq;)Ljava/util/List;

    move-result-object v0

    goto :goto_1

    .line 2112
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2113
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    return-object v0
.end method

.method static synthetic a(Lcom/flurry/sdk/fk;Ljava/util/List;)V
    .locals 5

    .line 3120
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/sdk/jq;

    .line 3212
    iget-object v1, p0, Lcom/flurry/sdk/fk;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/sdk/fu;

    .line 3213
    invoke-interface {v2, v0}, Lcom/flurry/sdk/fu;->a(Lcom/flurry/sdk/jq;)Lcom/flurry/sdk/fu$a;

    move-result-object v2

    .line 3214
    iget-object v3, v2, Lcom/flurry/sdk/fu$a;->a:Lcom/flurry/sdk/fu$b;

    sget-object v4, Lcom/flurry/sdk/fu$b;->a:Lcom/flurry/sdk/fu$b;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/fu$b;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 3215
    invoke-direct {p0, v2, v0}, Lcom/flurry/sdk/fk;->a(Lcom/flurry/sdk/fu$a;Lcom/flurry/sdk/jq;)V

    const/4 v1, 0x1

    goto :goto_2

    .line 3219
    :cond_1
    iget-object v3, v2, Lcom/flurry/sdk/fu$a;->b:Lcom/flurry/sdk/jq;

    if-eqz v3, :cond_0

    .line 3220
    iget-object v2, v2, Lcom/flurry/sdk/fu$a;->b:Lcom/flurry/sdk/jq;

    invoke-virtual {p0, v2}, Lcom/flurry/sdk/fk;->d(Lcom/flurry/sdk/jq;)V

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_2
    const-string v2, "DropModule"

    const/4 v3, 0x4

    if-nez v1, :cond_3

    .line 3123
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Adding Frame:"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lcom/flurry/sdk/jq;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v2, v1}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    .line 3124
    invoke-virtual {p0, v0}, Lcom/flurry/sdk/fk;->d(Lcom/flurry/sdk/jq;)V

    goto :goto_0

    .line 3126
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Dropping Frame: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lcom/flurry/sdk/jq;->a()Lcom/flurry/sdk/jo;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lcom/flurry/sdk/jq;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v2, v0}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    return-void
.end method

.method private a(Lcom/flurry/sdk/fu$a;Lcom/flurry/sdk/jq;)V
    .locals 2

    .line 276
    iget-object v0, p0, Lcom/flurry/sdk/fk;->d:Lcom/flurry/sdk/be$a;

    invoke-interface {p2}, Lcom/flurry/sdk/jq;->a()Lcom/flurry/sdk/jo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/be$a;->a(Lcom/flurry/sdk/jo;)V

    .line 278
    iget-object v0, p1, Lcom/flurry/sdk/fu$a;->a:Lcom/flurry/sdk/fu$b;

    sget-object v1, Lcom/flurry/sdk/fu$b;->e:Lcom/flurry/sdk/fu$b;

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/fu$b;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 282
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 283
    iget-object p1, p1, Lcom/flurry/sdk/fu$a;->a:Lcom/flurry/sdk/fu$b;

    iget-object p1, p1, Lcom/flurry/sdk/fu$b;->k:Ljava/lang/String;

    const-string v1, "fl.drop.reason"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    invoke-interface {p2}, Lcom/flurry/sdk/jq;->a()Lcom/flurry/sdk/jo;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "fl.drop.frame.type"

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    invoke-static {}, Lcom/flurry/sdk/be;->a()Lcom/flurry/sdk/be;

    const-string p1, "Flurry.SDKReport.DropFrame"

    invoke-static {p1, v0}, Lcom/flurry/sdk/be;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private static a(Lcom/flurry/sdk/jq;Lcom/flurry/sdk/jq;)V
    .locals 4

    .line 227
    invoke-interface {p0}, Lcom/flurry/sdk/jq;->f()Lcom/flurry/sdk/jp;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/gn;

    .line 228
    invoke-interface {p1}, Lcom/flurry/sdk/jq;->f()Lcom/flurry/sdk/jp;

    move-result-object p1

    check-cast p1, Lcom/flurry/sdk/gn;

    .line 230
    iget v0, p0, Lcom/flurry/sdk/gn;->b:I

    iput v0, p1, Lcom/flurry/sdk/gn;->b:I

    .line 231
    iget-wide v0, p1, Lcom/flurry/sdk/gn;->i:J

    iget-wide v2, p0, Lcom/flurry/sdk/gn;->i:J

    sub-long/2addr v0, v2

    iput-wide v0, p1, Lcom/flurry/sdk/gn;->g:J

    .line 233
    iget-object v0, p0, Lcom/flurry/sdk/gn;->c:Ljava/util/Map;

    .line 234
    iget-object v1, p1, Lcom/flurry/sdk/gn;->c:Ljava/util/Map;

    if-eqz v0, :cond_4

    if-nez v1, :cond_0

    goto :goto_1

    .line 240
    :cond_0
    iget-object p0, p0, Lcom/flurry/sdk/gn;->d:Ljava/util/Map;

    .line 241
    iget-object p1, p1, Lcom/flurry/sdk/gn;->d:Ljava/util/Map;

    const-string v2, "fl.parameter.limit.exceeded"

    .line 244
    invoke-static {v2}, Lcom/flurry/sdk/dz;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 246
    invoke-interface {p1, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 247
    invoke-interface {v1}, Ljava/util/Map;->clear()V

    return-void

    .line 252
    :cond_1
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    .line 253
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 254
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 255
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 261
    :cond_3
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result p0

    const/16 v2, 0xa

    if-le p0, v2, :cond_4

    const-string p0, "fl.parameter.limit.exceeded.on.endevent"

    .line 263
    invoke-static {p0}, Lcom/flurry/sdk/dz;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 264
    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/flurry/sdk/dz;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 262
    invoke-interface {p1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 266
    invoke-interface {v1, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_4
    :goto_1
    return-void
.end method

.method static synthetic b(Lcom/flurry/sdk/fk;Lcom/flurry/sdk/jq;)V
    .locals 3

    .line 4132
    invoke-static {p1}, Lcom/flurry/sdk/fk;->f(Lcom/flurry/sdk/jq;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x4

    const-string v0, "DropModule"

    const-string v1, "Resetting drop rules"

    .line 4134
    invoke-static {p1, v0, v1}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    .line 4135
    iget-object v1, p0, Lcom/flurry/sdk/fk;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/sdk/fu;

    .line 4136
    invoke-interface {v2}, Lcom/flurry/sdk/fu;->a()V

    goto :goto_0

    :cond_0
    const-string v1, "Reset start timed event record"

    .line 4139
    invoke-static {p1, v0, v1}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    .line 4140
    iget-object p0, p0, Lcom/flurry/sdk/fk;->b:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    :cond_1
    return-void
.end method

.method private e(Lcom/flurry/sdk/jq;)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/sdk/jq;",
            ")",
            "Ljava/util/List<",
            "Lcom/flurry/sdk/jq;",
            ">;"
        }
    .end annotation

    .line 178
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 180
    iget-object v1, p0, Lcom/flurry/sdk/fk;->b:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 181
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/flurry/sdk/jq;

    .line 1192
    invoke-interface {v3}, Lcom/flurry/sdk/jq;->f()Lcom/flurry/sdk/jp;

    move-result-object v3

    check-cast v3, Lcom/flurry/sdk/gn;

    .line 1194
    iget-object v4, v3, Lcom/flurry/sdk/gn;->a:Ljava/lang/String;

    .line 1195
    iget v5, v3, Lcom/flurry/sdk/gn;->b:I

    .line 1196
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1197
    iget-wide v6, v3, Lcom/flurry/sdk/gn;->i:J

    sub-long v10, v8, v6

    .line 1198
    iget-object v6, v3, Lcom/flurry/sdk/gn;->c:Ljava/util/Map;

    .line 1199
    iget-object v7, v3, Lcom/flurry/sdk/gn;->d:Ljava/util/Map;

    .line 1201
    invoke-static/range {v4 .. v11}, Lcom/flurry/sdk/gm;->a(Ljava/lang/String;ILjava/util/Map;Ljava/util/Map;JJ)Lcom/flurry/sdk/gm;

    move-result-object v3

    .line 182
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    iget-object v3, p0, Lcom/flurry/sdk/fk;->d:Lcom/flurry/sdk/be$a;

    invoke-virtual {v3}, Lcom/flurry/sdk/be$a;->a()V

    goto :goto_0

    .line 187
    :cond_1
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static f(Lcom/flurry/sdk/jq;)Z
    .locals 2

    .line 271
    invoke-interface {p0}, Lcom/flurry/sdk/jq;->a()Lcom/flurry/sdk/jo;

    move-result-object v0

    sget-object v1, Lcom/flurry/sdk/jo;->b:Lcom/flurry/sdk/jo;

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/jo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 272
    invoke-interface {p0}, Lcom/flurry/sdk/jq;->f()Lcom/flurry/sdk/jp;

    move-result-object p0

    check-cast p0, Lcom/flurry/sdk/ip;

    iget-object p0, p0, Lcom/flurry/sdk/ip;->b:Ljava/lang/String;

    sget-object v0, Lcom/flurry/sdk/fy$a;->d:Lcom/flurry/sdk/fy$a;

    iget-object v0, v0, Lcom/flurry/sdk/fy$a;->j:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final a()Lcom/flurry/sdk/be$a;
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/flurry/sdk/fk;->d:Lcom/flurry/sdk/be$a;

    return-object v0
.end method

.method public final a(Lcom/flurry/sdk/jq;)V
    .locals 1

    .line 90
    new-instance v0, Lcom/flurry/sdk/fk$1;

    invoke-direct {v0, p0, p1}, Lcom/flurry/sdk/fk$1;-><init>(Lcom/flurry/sdk/fk;Lcom/flurry/sdk/jq;)V

    invoke-virtual {p0, v0}, Lcom/flurry/sdk/fk;->runAsync(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

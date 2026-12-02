.class public final Lcom/flurry/sdk/hu;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field protected static a:Lcom/flurry/sdk/hu;


# instance fields
.field public b:Lcom/flurry/sdk/hk;

.field public c:Lcom/flurry/sdk/hw;

.field public d:Lcom/flurry/sdk/hn;

.field public e:Lcom/flurry/sdk/ho;

.field public f:Lcom/flurry/sdk/hp;

.field public g:Lcom/flurry/sdk/hq;

.field public h:Lcom/flurry/sdk/hr;

.field public i:Lcom/flurry/sdk/hs;

.field public j:Lcom/flurry/sdk/ht;

.field public k:Lcom/flurry/sdk/hx;

.field public l:Lcom/flurry/sdk/hz;

.field public m:Lcom/flurry/sdk/hm;

.field public n:Lcom/flurry/sdk/hy;

.field public o:Lcom/flurry/sdk/hv;

.field public p:Lcom/flurry/sdk/hl;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Lcom/flurry/sdk/hk;

    invoke-direct {v0}, Lcom/flurry/sdk/hk;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->b:Lcom/flurry/sdk/hk;

    .line 33
    new-instance v0, Lcom/flurry/sdk/hw;

    invoke-direct {v0}, Lcom/flurry/sdk/hw;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->c:Lcom/flurry/sdk/hw;

    .line 34
    new-instance v0, Lcom/flurry/sdk/hn;

    invoke-direct {v0}, Lcom/flurry/sdk/hn;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->d:Lcom/flurry/sdk/hn;

    .line 35
    new-instance v0, Lcom/flurry/sdk/ho;

    invoke-direct {v0}, Lcom/flurry/sdk/ho;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->e:Lcom/flurry/sdk/ho;

    .line 36
    new-instance v0, Lcom/flurry/sdk/hp;

    invoke-direct {v0}, Lcom/flurry/sdk/hp;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->f:Lcom/flurry/sdk/hp;

    .line 37
    new-instance v0, Lcom/flurry/sdk/hq;

    invoke-direct {v0}, Lcom/flurry/sdk/hq;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->g:Lcom/flurry/sdk/hq;

    .line 38
    new-instance v0, Lcom/flurry/sdk/hr;

    invoke-direct {v0}, Lcom/flurry/sdk/hr;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->h:Lcom/flurry/sdk/hr;

    .line 39
    new-instance v0, Lcom/flurry/sdk/hs;

    invoke-direct {v0}, Lcom/flurry/sdk/hs;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->i:Lcom/flurry/sdk/hs;

    .line 40
    new-instance v0, Lcom/flurry/sdk/ht;

    invoke-direct {v0}, Lcom/flurry/sdk/ht;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->j:Lcom/flurry/sdk/ht;

    .line 41
    new-instance v0, Lcom/flurry/sdk/hx;

    invoke-direct {v0}, Lcom/flurry/sdk/hx;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->k:Lcom/flurry/sdk/hx;

    .line 42
    new-instance v0, Lcom/flurry/sdk/hz;

    invoke-direct {v0}, Lcom/flurry/sdk/hz;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->l:Lcom/flurry/sdk/hz;

    .line 43
    new-instance v0, Lcom/flurry/sdk/hm;

    invoke-direct {v0}, Lcom/flurry/sdk/hm;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->m:Lcom/flurry/sdk/hm;

    .line 44
    new-instance v0, Lcom/flurry/sdk/hy;

    invoke-direct {v0}, Lcom/flurry/sdk/hy;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->n:Lcom/flurry/sdk/hy;

    .line 45
    new-instance v0, Lcom/flurry/sdk/hv;

    invoke-direct {v0}, Lcom/flurry/sdk/hv;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->o:Lcom/flurry/sdk/hv;

    .line 46
    new-instance v0, Lcom/flurry/sdk/hl;

    invoke-direct {v0}, Lcom/flurry/sdk/hl;-><init>()V

    iput-object v0, p0, Lcom/flurry/sdk/hu;->p:Lcom/flurry/sdk/hl;

    return-void
.end method

.method public static declared-synchronized a()Lcom/flurry/sdk/hu;
    .locals 2

    const-class v0, Lcom/flurry/sdk/hu;

    monitor-enter v0

    .line 50
    :try_start_0
    sget-object v1, Lcom/flurry/sdk/hu;->a:Lcom/flurry/sdk/hu;

    if-nez v1, :cond_0

    .line 51
    new-instance v1, Lcom/flurry/sdk/hu;

    invoke-direct {v1}, Lcom/flurry/sdk/hu;-><init>()V

    sput-object v1, Lcom/flurry/sdk/hu;->a:Lcom/flurry/sdk/hu;

    .line 53
    :cond_0
    sget-object v1, Lcom/flurry/sdk/hu;->a:Lcom/flurry/sdk/hu;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized b()V
    .locals 5

    const-class v0, Lcom/flurry/sdk/hu;

    monitor-enter v0

    .line 57
    :try_start_0
    sget-object v1, Lcom/flurry/sdk/hu;->a:Lcom/flurry/sdk/hu;

    if-eqz v1, :cond_1

    .line 58
    sget-object v1, Lcom/flurry/sdk/hu;->a:Lcom/flurry/sdk/hu;

    .line 1085
    invoke-static {}, Lcom/flurry/sdk/n;->a()Lcom/flurry/sdk/n;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1139
    iget-object v3, v2, Lcom/flurry/sdk/n;->a:Lcom/flurry/sdk/at;

    .line 1087
    iget-object v4, v1, Lcom/flurry/sdk/hu;->h:Lcom/flurry/sdk/hr;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/at;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 1151
    iget-object v3, v2, Lcom/flurry/sdk/n;->b:Lcom/flurry/sdk/av;

    .line 1088
    iget-object v4, v1, Lcom/flurry/sdk/hu;->i:Lcom/flurry/sdk/hs;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/av;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 2143
    iget-object v3, v2, Lcom/flurry/sdk/n;->c:Lcom/flurry/sdk/ap;

    .line 1089
    iget-object v4, v1, Lcom/flurry/sdk/hu;->f:Lcom/flurry/sdk/hp;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/ap;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 2155
    iget-object v3, v2, Lcom/flurry/sdk/n;->d:Lcom/flurry/sdk/ar;

    .line 1090
    iget-object v4, v1, Lcom/flurry/sdk/hu;->g:Lcom/flurry/sdk/hq;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/ar;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 2159
    iget-object v3, v2, Lcom/flurry/sdk/n;->e:Lcom/flurry/sdk/bh;

    .line 1091
    iget-object v4, v1, Lcom/flurry/sdk/hu;->l:Lcom/flurry/sdk/hz;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/bh;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 3135
    iget-object v3, v2, Lcom/flurry/sdk/n;->f:Lcom/flurry/sdk/ab;

    .line 1092
    iget-object v4, v1, Lcom/flurry/sdk/hu;->d:Lcom/flurry/sdk/hn;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/ab;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 3167
    iget-object v3, v2, Lcom/flurry/sdk/n;->g:Lcom/flurry/sdk/ag;

    .line 1093
    iget-object v4, v1, Lcom/flurry/sdk/hu;->e:Lcom/flurry/sdk/ho;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/ag;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 4163
    iget-object v3, v2, Lcom/flurry/sdk/n;->h:Lcom/flurry/sdk/ac;

    .line 1094
    iget-object v4, v1, Lcom/flurry/sdk/hu;->k:Lcom/flurry/sdk/hx;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/ac;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 5147
    iget-object v3, v2, Lcom/flurry/sdk/n;->i:Lcom/flurry/sdk/q;

    .line 1095
    iget-object v4, v1, Lcom/flurry/sdk/hu;->b:Lcom/flurry/sdk/hk;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/q;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 5171
    iget-object v3, v2, Lcom/flurry/sdk/n;->j:Lcom/flurry/sdk/ax;

    .line 1096
    iget-object v4, v1, Lcom/flurry/sdk/hu;->j:Lcom/flurry/sdk/ht;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/ax;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 5175
    iget-object v3, v2, Lcom/flurry/sdk/n;->k:Lcom/flurry/sdk/bb;

    .line 1097
    iget-object v4, v1, Lcom/flurry/sdk/hu;->c:Lcom/flurry/sdk/hw;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/bb;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 5179
    iget-object v3, v2, Lcom/flurry/sdk/n;->l:Lcom/flurry/sdk/u;

    .line 1098
    iget-object v4, v1, Lcom/flurry/sdk/hu;->m:Lcom/flurry/sdk/hm;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/u;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 5187
    iget-object v3, v2, Lcom/flurry/sdk/n;->n:Lcom/flurry/sdk/bg;

    .line 1099
    iget-object v4, v1, Lcom/flurry/sdk/hu;->n:Lcom/flurry/sdk/hy;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/bg;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 5191
    iget-object v3, v2, Lcom/flurry/sdk/n;->o:Lcom/flurry/sdk/az;

    .line 1100
    iget-object v4, v1, Lcom/flurry/sdk/hu;->o:Lcom/flurry/sdk/hv;

    invoke-virtual {v3, v4}, Lcom/flurry/sdk/az;->unsubscribe(Lcom/flurry/sdk/o;)V

    .line 5195
    iget-object v2, v2, Lcom/flurry/sdk/n;->p:Lcom/flurry/sdk/t;

    .line 1101
    iget-object v1, v1, Lcom/flurry/sdk/hu;->p:Lcom/flurry/sdk/hl;

    invoke-virtual {v2, v1}, Lcom/flurry/sdk/t;->unsubscribe(Lcom/flurry/sdk/o;)V

    :cond_0
    const/4 v1, 0x0

    .line 59
    sput-object v1, Lcom/flurry/sdk/hu;->a:Lcom/flurry/sdk/hu;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

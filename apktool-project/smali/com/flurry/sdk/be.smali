.class public final Lcom/flurry/sdk/be;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/sdk/be$a;,
        Lcom/flurry/sdk/be$c;,
        Lcom/flurry/sdk/be$b;
    }
.end annotation


# static fields
.field private static a:Z = false

.field private static b:Z = false

.field private static c:Lcom/flurry/sdk/be;


# instance fields
.field private d:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "invalid.payload.count"

    const/4 v1, 0x0

    .line 188
    invoke-static {v0, v1}, Lcom/flurry/sdk/fe;->b(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/flurry/sdk/be;->d:I

    return-void
.end method

.method public static declared-synchronized a()Lcom/flurry/sdk/be;
    .locals 2

    const-class v0, Lcom/flurry/sdk/be;

    monitor-enter v0

    .line 192
    :try_start_0
    sget-object v1, Lcom/flurry/sdk/be;->c:Lcom/flurry/sdk/be;

    if-nez v1, :cond_0

    .line 193
    new-instance v1, Lcom/flurry/sdk/be;

    invoke-direct {v1}, Lcom/flurry/sdk/be;-><init>()V

    sput-object v1, Lcom/flurry/sdk/be;->c:Lcom/flurry/sdk/be;

    .line 195
    :cond_0
    sget-object v1, Lcom/flurry/sdk/be;->c:Lcom/flurry/sdk/be;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .line 272
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    .line 8276
    invoke-static {}, Lcom/flurry/sdk/a;->i()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 8277
    invoke-static {p0, p1, p2, v0}, Lcom/flurry/android/FlurryAgent;->onError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/util/Map;)V

    const/4 p0, 0x4

    .line 8278
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Log SDK internal errors. "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "SDKLogManager"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 254
    sget-boolean v0, Lcom/flurry/sdk/be;->b:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/flurry/sdk/a;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 255
    invoke-static {}, Lcom/flurry/sdk/a;->a()Lcom/flurry/sdk/a;

    move-result-object v0

    sget-object v1, Lcom/flurry/sdk/gn$a;->e:Lcom/flurry/sdk/gn$a;

    invoke-virtual {v0, p0, v1, p1}, Lcom/flurry/sdk/a;->a(Ljava/lang/String;Lcom/flurry/sdk/gn$a;Ljava/util/Map;)Lcom/flurry/android/FlurryEventRecordStatus;

    const/4 v0, 0x4

    .line 256
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Log SDK events: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " with "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SDKLogManager"

    invoke-static {v0, p1, p0}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static b(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 265
    sget-boolean v0, Lcom/flurry/sdk/be;->a:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/flurry/sdk/a;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 266
    invoke-static {}, Lcom/flurry/sdk/a;->a()Lcom/flurry/sdk/a;

    move-result-object v0

    sget-object v1, Lcom/flurry/sdk/gn$a;->e:Lcom/flurry/sdk/gn$a;

    invoke-virtual {v0, p0, v1, p1}, Lcom/flurry/sdk/a;->a(Ljava/lang/String;Lcom/flurry/sdk/gn$a;Ljava/util/Map;)Lcom/flurry/android/FlurryEventRecordStatus;

    const/4 p1, 0x4

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Log SDK internal events. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "SDKLogManager"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p0, v0}, Lcom/flurry/sdk/cy;->a(ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static synthetic c()Z
    .locals 1

    .line 23
    sget-boolean v0, Lcom/flurry/sdk/be;->b:Z

    return v0
.end method


# virtual methods
.method public final declared-synchronized a(Lcom/flurry/sdk/be$b;)V
    .locals 3

    monitor-enter p0

    .line 199
    :try_start_0
    sget-boolean v0, Lcom/flurry/sdk/be;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 200
    monitor-exit p0

    return-void

    .line 203
    :cond_0
    :try_start_1
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "fl.length"

    .line 205
    iget v2, p1, Lcom/flurry/sdk/be$b;->h:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "fl.frame.count"

    .line 206
    iget v2, p1, Lcom/flurry/sdk/be$b;->i:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    iget-object v1, p1, Lcom/flurry/sdk/be$b;->j:Ljava/util/List;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/flurry/sdk/be$b;->j:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p1, Lcom/flurry/sdk/be$b;->j:Ljava/util/List;

    iget-object v2, p1, Lcom/flurry/sdk/be$b;->j:Ljava/util/List;

    .line 209
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flurry/sdk/jo;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/flurry/sdk/jo;->a:Lcom/flurry/sdk/jo;

    :goto_0
    const-string v2, "fl.last.frame.type"

    .line 210
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "fl.failure.type"

    .line 212
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "fl.failure.reason"

    .line 213
    iget-object v2, p1, Lcom/flurry/sdk/be$b;->g:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "fl.mandatory.frames"

    .line 214
    iget-object v2, p1, Lcom/flurry/sdk/be$b;->k:Ljava/util/Set;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    .line 1095
    iput-object v1, p1, Lcom/flurry/sdk/be$b;->g:Ljava/lang/String;

    const/4 v2, 0x0

    .line 1096
    iput v2, p1, Lcom/flurry/sdk/be$b;->h:I

    .line 1097
    iput v2, p1, Lcom/flurry/sdk/be$b;->i:I

    .line 1098
    iput-object v1, p1, Lcom/flurry/sdk/be$b;->j:Ljava/util/List;

    .line 1099
    iput-object v1, p1, Lcom/flurry/sdk/be$b;->k:Ljava/util/Set;

    .line 217
    iget p1, p0, Lcom/flurry/sdk/be;->d:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/flurry/sdk/be;->d:I

    const-string v1, "invalid.payload.count"

    .line 218
    invoke-static {v1, p1}, Lcom/flurry/sdk/fe;->a(Ljava/lang/String;I)V

    const-string p1, "Flurry.SDKReport.PayloadError"

    .line 220
    invoke-static {p1, v0}, Lcom/flurry/sdk/be;->a(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 221
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized b()V
    .locals 5

    monitor-enter p0

    .line 224
    :try_start_0
    sget-boolean v0, Lcom/flurry/sdk/be;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 225
    monitor-exit p0

    return-void

    .line 228
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/flurry/sdk/fb;->a()Lcom/flurry/sdk/fb;

    move-result-object v0

    .line 2059
    iget-object v0, v0, Lcom/flurry/sdk/fb;->d:Lcom/flurry/sdk/jr;

    invoke-interface {v0}, Lcom/flurry/sdk/jr;->b()Lcom/flurry/sdk/be$c;

    move-result-object v0

    .line 229
    invoke-static {}, Lcom/flurry/sdk/fb;->a()Lcom/flurry/sdk/fb;

    move-result-object v1

    .line 2063
    iget-object v1, v1, Lcom/flurry/sdk/fb;->b:Lcom/flurry/sdk/fi;

    .line 3028
    iget-object v1, v1, Lcom/flurry/sdk/fi;->a:Lcom/flurry/sdk/fo;

    invoke-virtual {v1}, Lcom/flurry/sdk/fo;->c()Lcom/flurry/sdk/be$a;

    move-result-object v1

    .line 231
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, "fl.invalid.payload.count"

    .line 232
    iget v4, p0, Lcom/flurry/sdk/be;->d:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "fl.payload.queue.size"

    .line 3105
    iget v4, v0, Lcom/flurry/sdk/be$c;->a:I

    .line 233
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "fl.drop.frame.count"

    .line 3120
    iget v4, v1, Lcom/flurry/sdk/be$a;->a:I

    .line 234
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "fl.drop.frame.types"

    .line 4120
    iget-object v4, v1, Lcom/flurry/sdk/be$a;->b:Ljava/util/Set;

    .line 235
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "fl.auto.end.timed.events"

    .line 5120
    iget v4, v1, Lcom/flurry/sdk/be$a;->c:I

    .line 236
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x0

    .line 239
    iput v3, p0, Lcom/flurry/sdk/be;->d:I

    .line 6105
    iput v3, v0, Lcom/flurry/sdk/be$c;->a:I

    .line 6120
    iput v3, v1, Lcom/flurry/sdk/be$a;->a:I

    .line 7120
    iget-object v0, v1, Lcom/flurry/sdk/be$a;->b:Ljava/util/Set;

    .line 242
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 8120
    iput v3, v1, Lcom/flurry/sdk/be$a;->c:I

    const-string v0, "invalid.payload.count"

    .line 245
    invoke-static {v0, v3}, Lcom/flurry/sdk/fe;->a(Ljava/lang/String;I)V

    const-string v0, "drop.frame.count"

    .line 246
    invoke-static {v0, v3}, Lcom/flurry/sdk/fe;->a(Ljava/lang/String;I)V

    const-string v0, "drop.frame.types"

    const-string v1, ""

    .line 247
    invoke-static {v0, v1}, Lcom/flurry/sdk/fe;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "auto.end.timed.events"

    .line 248
    invoke-static {v0, v3}, Lcom/flurry/sdk/fe;->a(Ljava/lang/String;I)V

    const-string v0, "Flurry.SDKReport.SessionSummary"

    .line 250
    invoke-static {v0, v2}, Lcom/flurry/sdk/be;->a(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 251
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

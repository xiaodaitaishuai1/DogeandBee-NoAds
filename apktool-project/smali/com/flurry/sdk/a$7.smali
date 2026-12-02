.class final Lcom/flurry/sdk/a$7;
.super Lcom/flurry/sdk/eb;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/flurry/sdk/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;[Ljava/lang/StackTraceElement;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:J

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/Throwable;

.field final synthetic f:Ljava/util/Map;

.field final synthetic g:Lcom/flurry/sdk/a;


# direct methods
.method constructor <init>(Lcom/flurry/sdk/a;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/util/Map;)V
    .locals 0

    .line 554
    iput-object p1, p0, Lcom/flurry/sdk/a$7;->g:Lcom/flurry/sdk/a;

    iput-object p2, p0, Lcom/flurry/sdk/a$7;->a:Ljava/lang/String;

    iput-wide p3, p0, Lcom/flurry/sdk/a$7;->b:J

    iput-object p5, p0, Lcom/flurry/sdk/a$7;->c:Ljava/lang/String;

    iput-object p6, p0, Lcom/flurry/sdk/a$7;->d:Ljava/lang/String;

    iput-object p7, p0, Lcom/flurry/sdk/a$7;->e:Ljava/lang/Throwable;

    iput-object p8, p0, Lcom/flurry/sdk/a$7;->f:Ljava/util/Map;

    invoke-direct {p0}, Lcom/flurry/sdk/eb;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 10

    .line 557
    invoke-static {}, Lcom/flurry/sdk/n;->a()Lcom/flurry/sdk/n;

    move-result-object v0

    .line 1135
    iget-object v1, v0, Lcom/flurry/sdk/n;->f:Lcom/flurry/sdk/ab;

    .line 558
    iget-object v2, p0, Lcom/flurry/sdk/a$7;->a:Ljava/lang/String;

    iget-wide v3, p0, Lcom/flurry/sdk/a$7;->b:J

    iget-object v5, p0, Lcom/flurry/sdk/a$7;->c:Ljava/lang/String;

    iget-object v6, p0, Lcom/flurry/sdk/a$7;->d:Ljava/lang/String;

    iget-object v7, p0, Lcom/flurry/sdk/a$7;->e:Ljava/lang/Throwable;

    iget-object v9, p0, Lcom/flurry/sdk/a$7;->f:Ljava/util/Map;

    const/4 v8, 0x0

    .line 559
    invoke-virtual/range {v1 .. v9}, Lcom/flurry/sdk/ab;->a(Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;Ljava/util/Map;Ljava/util/Map;)V

    return-void
.end method

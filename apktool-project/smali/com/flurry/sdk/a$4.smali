.class final Lcom/flurry/sdk/a$4;
.super Lcom/flurry/sdk/eb;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/flurry/sdk/a;->a(Ljava/lang/String;Lcom/flurry/sdk/gn$a;Ljava/util/Map;ZZ)Lcom/flurry/android/FlurryEventRecordStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/flurry/sdk/gn$a;

.field final synthetic c:Ljava/util/Map;

.field final synthetic d:Z

.field final synthetic e:Z

.field final synthetic f:J

.field final synthetic g:J

.field final synthetic h:Lcom/flurry/sdk/a;


# direct methods
.method constructor <init>(Lcom/flurry/sdk/a;Ljava/lang/String;Lcom/flurry/sdk/gn$a;Ljava/util/Map;ZZJJ)V
    .locals 0

    .line 485
    iput-object p1, p0, Lcom/flurry/sdk/a$4;->h:Lcom/flurry/sdk/a;

    iput-object p2, p0, Lcom/flurry/sdk/a$4;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/flurry/sdk/a$4;->b:Lcom/flurry/sdk/gn$a;

    iput-object p4, p0, Lcom/flurry/sdk/a$4;->c:Ljava/util/Map;

    iput-boolean p5, p0, Lcom/flurry/sdk/a$4;->d:Z

    iput-boolean p6, p0, Lcom/flurry/sdk/a$4;->e:Z

    iput-wide p7, p0, Lcom/flurry/sdk/a$4;->f:J

    iput-wide p9, p0, Lcom/flurry/sdk/a$4;->g:J

    invoke-direct {p0}, Lcom/flurry/sdk/eb;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 9

    .line 488
    iget-object v0, p0, Lcom/flurry/sdk/a$4;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/flurry/sdk/a$4;->b:Lcom/flurry/sdk/gn$a;

    iget-object v2, p0, Lcom/flurry/sdk/a$4;->c:Ljava/util/Map;

    iget-boolean v3, p0, Lcom/flurry/sdk/a$4;->d:Z

    iget-boolean v4, p0, Lcom/flurry/sdk/a$4;->e:Z

    iget-wide v5, p0, Lcom/flurry/sdk/a$4;->f:J

    iget-wide v7, p0, Lcom/flurry/sdk/a$4;->g:J

    invoke-static/range {v0 .. v8}, Lcom/flurry/sdk/gm;->a(Ljava/lang/String;Lcom/flurry/sdk/gn$a;Ljava/util/Map;ZZJJ)Lcom/flurry/android/FlurryEventRecordStatus;

    return-void
.end method

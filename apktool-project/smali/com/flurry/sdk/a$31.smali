.class public final Lcom/flurry/sdk/a$31;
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
.field final synthetic a:Z

.field final synthetic b:Lcom/flurry/sdk/a;


# direct methods
.method public constructor <init>(Lcom/flurry/sdk/a;Z)V
    .locals 0

    .line 263
    iput-object p1, p0, Lcom/flurry/sdk/a$31;->b:Lcom/flurry/sdk/a;

    iput-boolean p2, p0, Lcom/flurry/sdk/a$31;->a:Z

    invoke-direct {p0}, Lcom/flurry/sdk/eb;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 266
    invoke-static {}, Lcom/flurry/sdk/n;->a()Lcom/flurry/sdk/n;

    move-result-object v0

    .line 1139
    iget-object v0, v0, Lcom/flurry/sdk/n;->a:Lcom/flurry/sdk/at;

    .line 266
    iget-boolean v1, p0, Lcom/flurry/sdk/a$31;->a:Z

    .line 2064
    iput-boolean v1, v0, Lcom/flurry/sdk/at;->a:Z

    .line 2065
    invoke-virtual {v0}, Lcom/flurry/sdk/at;->refresh()V

    return-void
.end method

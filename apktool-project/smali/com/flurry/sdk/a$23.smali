.class public final Lcom/flurry/sdk/a$23;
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
.field final synthetic a:I

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lcom/flurry/sdk/a;


# direct methods
.method public constructor <init>(Lcom/flurry/sdk/a;ILandroid/content/Context;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/flurry/sdk/a$23;->c:Lcom/flurry/sdk/a;

    iput p2, p0, Lcom/flurry/sdk/a$23;->a:I

    iput-object p3, p0, Lcom/flurry/sdk/a$23;->b:Landroid/content/Context;

    invoke-direct {p0}, Lcom/flurry/sdk/eb;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 179
    iget v0, p0, Lcom/flurry/sdk/a$23;->a:I

    sget v1, Lcom/flurry/android/FlurryPerformance;->NONE:I

    if-eq v0, v1, :cond_0

    .line 180
    invoke-static {}, Lcom/flurry/sdk/dk;->a()Lcom/flurry/sdk/dk;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/sdk/a$23;->b:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/flurry/sdk/dk;->a(Landroid/content/Context;Landroid/database/Cursor;)V

    .line 182
    :cond_0
    iget v0, p0, Lcom/flurry/sdk/a$23;->a:I

    sget v1, Lcom/flurry/android/FlurryPerformance;->COLD_START:I

    and-int/2addr v0, v1

    sget v1, Lcom/flurry/android/FlurryPerformance;->COLD_START:I

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 183
    invoke-static {}, Lcom/flurry/sdk/di;->a()Lcom/flurry/sdk/di;

    move-result-object v0

    .line 1140
    iput-boolean v2, v0, Lcom/flurry/sdk/di;->a:Z

    .line 1141
    iget-boolean v1, v0, Lcom/flurry/sdk/di;->b:Z

    if-eqz v1, :cond_1

    .line 1142
    invoke-virtual {v0}, Lcom/flurry/sdk/di;->b()V

    .line 185
    :cond_1
    iget v0, p0, Lcom/flurry/sdk/a$23;->a:I

    sget v1, Lcom/flurry/android/FlurryPerformance;->SCREEN_TIME:I

    and-int/2addr v0, v1

    sget v1, Lcom/flurry/android/FlurryPerformance;->SCREEN_TIME:I

    if-ne v0, v1, :cond_2

    .line 186
    invoke-static {}, Lcom/flurry/sdk/dn;->a()Lcom/flurry/sdk/dn;

    move-result-object v0

    .line 1161
    iput-boolean v2, v0, Lcom/flurry/sdk/dn;->c:Z

    :cond_2
    return-void
.end method

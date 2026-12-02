.class final Lcom/flurry/sdk/eg$2;
.super Lcom/flurry/sdk/eb;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/sdk/eg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/flurry/sdk/eg;


# direct methods
.method constructor <init>(Lcom/flurry/sdk/eg;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/flurry/sdk/eg$2;->a:Lcom/flurry/sdk/eg;

    invoke-direct {p0}, Lcom/flurry/sdk/eb;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lcom/flurry/sdk/eg$2;->a:Lcom/flurry/sdk/eg;

    invoke-static {v0}, Lcom/flurry/sdk/eg;->c(Lcom/flurry/sdk/eg;)Lcom/flurry/android/FlurryPrivacySession$Request;

    move-result-object v0

    invoke-static {v0}, Lcom/flurry/sdk/eg;->b(Lcom/flurry/android/FlurryPrivacySession$Request;)Ljava/util/Map;

    move-result-object v0

    .line 78
    new-instance v1, Lcom/flurry/sdk/dd;

    invoke-direct {v1}, Lcom/flurry/sdk/dd;-><init>()V

    const-string v2, "https://api.login.yahoo.com/oauth2/device_session"

    .line 1090
    iput-object v2, v1, Lcom/flurry/sdk/df;->f:Ljava/lang/String;

    .line 80
    sget-object v2, Lcom/flurry/sdk/df$a;->c:Lcom/flurry/sdk/df$a;

    .line 1098
    iput-object v2, v1, Lcom/flurry/sdk/df;->g:Lcom/flurry/sdk/df$a;

    const-string v2, "Content-Type"

    const-string v3, "application/json"

    .line 81
    invoke-virtual {v1, v2, v3}, Lcom/flurry/sdk/dd;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2023
    iput-object v0, v1, Lcom/flurry/sdk/dd;->b:Ljava/lang/Object;

    .line 83
    new-instance v0, Lcom/flurry/sdk/dt;

    invoke-direct {v0}, Lcom/flurry/sdk/dt;-><init>()V

    .line 2031
    iput-object v0, v1, Lcom/flurry/sdk/dd;->d:Lcom/flurry/sdk/ds;

    .line 84
    new-instance v0, Lcom/flurry/sdk/dt;

    invoke-direct {v0}, Lcom/flurry/sdk/dt;-><init>()V

    .line 3027
    iput-object v0, v1, Lcom/flurry/sdk/dd;->c:Lcom/flurry/sdk/ds;

    .line 85
    new-instance v0, Lcom/flurry/sdk/eg$2$1;

    invoke-direct {v0, p0}, Lcom/flurry/sdk/eg$2$1;-><init>(Lcom/flurry/sdk/eg$2;)V

    .line 3035
    iput-object v0, v1, Lcom/flurry/sdk/dd;->a:Lcom/flurry/sdk/dd$a;

    .line 109
    invoke-static {}, Lcom/flurry/sdk/ct;->a()Lcom/flurry/sdk/ct;

    move-result-object v0

    iget-object v2, p0, Lcom/flurry/sdk/eg$2;->a:Lcom/flurry/sdk/eg;

    invoke-virtual {v0, v2, v1}, Lcom/flurry/sdk/ct;->a(Ljava/lang/Object;Lcom/flurry/sdk/ec;)V

    return-void
.end method

.class Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;
.super Landroid/os/AsyncTask;
.source "TenjinSDK.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tenjin/android/TenjinSDK;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AsyncGetAttributionInfo"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Lcom/tenjin/android/Callback;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final attributionInfoCallback:Lcom/tenjin/android/AttributionInfoCallback;

.field final synthetic this$0:Lcom/tenjin/android/TenjinSDK;


# direct methods
.method public constructor <init>(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/AttributionInfoCallback;)V
    .locals 0

    .line 1229
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 1230
    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->attributionInfoCallback:Lcom/tenjin/android/AttributionInfoCallback;

    return-void
.end method

.method private fetchAndReturnUserData()Ljava/lang/String;
    .locals 3

    .line 1257
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-static {v0}, Lcom/tenjin/android/TenjinSDK;->access$1600(Lcom/tenjin/android/TenjinSDK;)Ljava/util/Map;

    move-result-object v0

    .line 1258
    iget-object v1, p0, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-static {v1}, Lcom/tenjin/android/TenjinSDK;->access$800(Lcom/tenjin/android/TenjinSDK;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "api_key"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1259
    new-instance v1, Lcom/tenjin/android/HttpConnection;

    invoke-direct {v1}, Lcom/tenjin/android/HttpConnection;-><init>()V

    const-string v2, "https://track.tenjin.com/v0/user"

    invoke-virtual {v1, v2, v0}, Lcom/tenjin/android/HttpConnection;->getUser(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1261
    iget-object v1, p0, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->this$0:Lcom/tenjin/android/TenjinSDK;

    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->attributionInfoCallback:Lcom/tenjin/android/AttributionInfoCallback;

    invoke-static {v1, v2, v0}, Lcom/tenjin/android/TenjinSDK;->access$2900(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/AttributionInfoCallback;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1225
    check-cast p1, [Lcom/tenjin/android/Callback;

    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->doInBackground([Lcom/tenjin/android/Callback;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Lcom/tenjin/android/Callback;)Ljava/lang/String;
    .locals 6

    const/4 p1, 0x0

    const/4 v0, 0x0

    move-object v1, v0

    :goto_0
    const/4 v2, 0x5

    if-ge p1, v2, :cond_2

    :try_start_0
    const-string v3, "TenjinSDK"

    .line 1238
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Attempting to retrieve getAttributionInfo, attempt "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1239
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-static {v2}, Lcom/tenjin/android/TenjinSDK;->access$1500(Lcom/tenjin/android/TenjinSDK;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1240
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->fetchAndReturnUserData()Ljava/lang/String;

    move-result-object v1

    :cond_0
    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const-wide/16 v2, 0x1388

    .line 1246
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1250
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    return-object v0

    :cond_2
    :goto_1
    return-object v1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 1225
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 3

    .line 1269
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->this$0:Lcom/tenjin/android/TenjinSDK;

    iget-object v1, p0, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->attributionInfoCallback:Lcom/tenjin/android/AttributionInfoCallback;

    const-string v2, "eventGetAttributionInfo"

    invoke-static {v0, p1, v2, v1}, Lcom/tenjin/android/TenjinSDK;->access$2600(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V

    return-void
.end method

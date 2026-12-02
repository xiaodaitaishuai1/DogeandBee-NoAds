.class public Lcom/tenjin/android/TenjinSDK;
.super Ljava/lang/Object;
.source "TenjinSDK.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;,
        Lcom/tenjin/android/TenjinSDK$AsyncGetDeeplink;,
        Lcom/tenjin/android/TenjinSDK$AsyncEvent;,
        Lcom/tenjin/android/TenjinSDK$AsyncConnect;,
        Lcom/tenjin/android/TenjinSDK$AsyncUpdateConversion;,
        Lcom/tenjin/android/TenjinSDK$AppStoreType;
    }
.end annotation


# static fields
.field public static final DEEPLINK_URL:Ljava/lang/String; = "deferred_deeplink_url"

.field private static final FETCH_ATTRIBUTION_INFO_DATA_RETRY_COUNT:I = 0x5

.field private static appStoreType:Lcom/tenjin/android/TenjinSDK$AppStoreType;

.field private static final attributionInfoSent:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final connectSent:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final deepLinkSent:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static tenjinSDK:Lcom/tenjin/android/TenjinSDK;

.field public static wrapperVersion:Ljava/lang/String;


# instance fields
.field private apiKey:Ljava/lang/String;

.field private appSubversion:Ljava/lang/Integer;

.field private async:Lcom/tenjin/android/utils/threading/IThreading;

.field private attributionResult:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private callback:Lcom/tenjin/android/Callback;

.field private clickedTenjinLink:Z

.field private config:Lcom/tenjin/android/config/SDKConfig;

.field private connectTask:Landroid/os/AsyncTask;

.field private connectThreshold:J

.field private final consentParamFilter:Lcom/tenjin/android/params/ConsentParamFilter;

.field private context:Landroid/content/Context;

.field private deferredDeeplink:Ljava/lang/String;

.field private final paramProviders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tenjin/android/params/base/ParamProvider;",
            ">;"
        }
    .end annotation
.end field

.field private requestProcessingQueue:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private requestQueue:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private requestThreshold:J

.field private result:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private sessionId:Ljava/lang/String;

.field private sharedSecret:Ljava/lang/String;

.field private startup:Lcom/tenjin/android/utils/TenjinStartup;

.field private final startupLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 99
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/tenjin/android/TenjinSDK;->deepLinkSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 100
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/tenjin/android/TenjinSDK;->connectSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 101
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/tenjin/android/TenjinSDK;->attributionInfoSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-string v0, ""

    .line 102
    sput-object v0, Lcom/tenjin/android/TenjinSDK;->wrapperVersion:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V
    .locals 1

    .line 701
    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK;->getStandardParams(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3, p4}, Lcom/tenjin/android/TenjinSDK;-><init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 703
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK;->context:Landroid/content/Context;

    return-void
.end method

.method private constructor <init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tenjin/android/params/base/ParamProvider;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    .line 706
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    new-instance v0, Lcom/tenjin/android/params/ConsentParamFilter;

    invoke-direct {v0}, Lcom/tenjin/android/params/ConsentParamFilter;-><init>()V

    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK;->consentParamFilter:Lcom/tenjin/android/params/ConsentParamFilter;

    const/4 v0, 0x0

    .line 142
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK;->deferredDeeplink:Ljava/lang/String;

    const/4 v1, 0x0

    .line 144
    iput-boolean v1, p0, Lcom/tenjin/android/TenjinSDK;->clickedTenjinLink:Z

    const-wide/16 v1, 0x7530

    .line 145
    iput-wide v1, p0, Lcom/tenjin/android/TenjinSDK;->connectThreshold:J

    const-wide/16 v1, 0x3e8

    .line 146
    iput-wide v1, p0, Lcom/tenjin/android/TenjinSDK;->requestThreshold:J

    .line 147
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/tenjin/android/TenjinSDK;->requestProcessingQueue:Ljava/util/Map;

    .line 148
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    .line 149
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/tenjin/android/TenjinSDK;->result:Ljava/util/Map;

    .line 150
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/tenjin/android/TenjinSDK;->attributionResult:Ljava/util/Map;

    .line 152
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    .line 708
    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK;->apiKey:Ljava/lang/String;

    .line 709
    iput-object p3, p0, Lcom/tenjin/android/TenjinSDK;->sharedSecret:Ljava/lang/String;

    .line 710
    iput-object p4, p0, Lcom/tenjin/android/TenjinSDK;->appSubversion:Ljava/lang/Integer;

    .line 711
    new-instance p2, Ljava/lang/Object;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK;->startupLock:Ljava/lang/Object;

    .line 712
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK;->sessionId:Ljava/lang/String;

    .line 714
    new-instance p2, Lcom/tenjin/android/config/SDKConfig;

    invoke-direct {p2}, Lcom/tenjin/android/config/SDKConfig;-><init>()V

    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK;->config:Lcom/tenjin/android/config/SDKConfig;

    .line 715
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK;->paramProviders:Ljava/util/List;

    .line 717
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide p1

    sput-wide p1, Lcom/tenjin/android/utils/TenjinUtils;->startTime:J

    return-void
.end method

.method static synthetic access$1000(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;)Z
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->removeRequestQueue(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1100(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;)Z
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lcom/tenjin/android/TenjinSDK;)Ljava/util/List;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK;->paramProviders:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/tenjin/android/TenjinSDK;)Ljava/lang/Object;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK;->startupLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/tenjin/android/TenjinSDK;)Lcom/tenjin/android/utils/TenjinStartup;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK;->startup:Lcom/tenjin/android/utils/TenjinStartup;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/tenjin/android/TenjinSDK;)Z
    .locals 0

    .line 95
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isReadyToConnect()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Lcom/tenjin/android/TenjinSDK;)Ljava/util/Map;
    .locals 0

    .line 95
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->getParams()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Lcom/tenjin/android/TenjinSDK;)Landroid/content/Context;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1800()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 95
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->connectSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$1902(Lcom/tenjin/android/TenjinSDK;Landroid/os/AsyncTask;)Landroid/os/AsyncTask;
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    return-object p1
.end method

.method static synthetic access$2000(Lcom/tenjin/android/TenjinSDK;)V
    .locals 0

    .line 95
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->processQueue()V

    return-void
.end method

.method static synthetic access$2100(Lcom/tenjin/android/TenjinSDK;)Ljava/lang/String;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK;->sessionId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;)Z
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2300(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Z
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2400(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/Callback;Ljava/lang/String;Z)V
    .locals 0

    .line 95
    invoke-direct {p0, p1, p2, p3}, Lcom/tenjin/android/TenjinSDK;->sendResultToCallback(Lcom/tenjin/android/Callback;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$2502(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/Callback;)Lcom/tenjin/android/Callback;
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK;->callback:Lcom/tenjin/android/Callback;

    return-object p1
.end method

.method static synthetic access$2600(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V
    .locals 0

    .line 95
    invoke-direct {p0, p1, p2, p3}, Lcom/tenjin/android/TenjinSDK;->processOnPostExecuteCallback(Ljava/lang/String;Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V

    return-void
.end method

.method static synthetic access$2700(Lcom/tenjin/android/TenjinSDK;)Z
    .locals 0

    .line 95
    iget-boolean p0, p0, Lcom/tenjin/android/TenjinSDK;->clickedTenjinLink:Z

    return p0
.end method

.method static synthetic access$2800(Lcom/tenjin/android/TenjinSDK;)Ljava/util/Map;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK;->result:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/AttributionInfoCallback;Ljava/lang/String;)V
    .locals 0

    .line 95
    invoke-direct {p0, p1, p2}, Lcom/tenjin/android/TenjinSDK;->sendResultToAttributionInfoCallback(Lcom/tenjin/android/AttributionInfoCallback;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3000(Lcom/tenjin/android/TenjinSDK;)Ljava/util/Map;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK;->attributionResult:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$800(Lcom/tenjin/android/TenjinSDK;)Ljava/lang/String;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK;->apiKey:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Lcom/tenjin/android/TenjinSDK;Ljava/util/Map;)Ljava/util/Map;
    .locals 0

    .line 95
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->getParams(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private addAppSubversionToParams(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 894
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->appSubversion:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_0

    .line 895
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->appSubversion:Ljava/lang/Integer;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "app_subversion"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private addConversionUpdateRequestQueue(I)Z
    .locals 4

    .line 1401
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    const-string v1, "requestConversionUpdate"

    .line 1402
    invoke-static {v1, p1}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 1403
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x0

    .line 1404
    monitor-exit v0

    return p1

    .line 1406
    :cond_0
    new-instance v2, Lcom/tenjin/android/model/EventName;

    const-string v3, "requestConversionUpdate"

    invoke-direct {v2, v1, v3, p1}, Lcom/tenjin/android/model/EventName;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1407
    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 1408
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 1410
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private addDeeplinkToParams(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 900
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->deferredDeeplink:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 901
    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->decodeDeeplink(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "deeplink_url"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private addEphemeralDataToParams(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 889
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->sessionId:Ljava/lang/String;

    const-string v1, "session_id"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 890
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "sent_at"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private addRequestQueue(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Z
    .locals 8

    .line 1452
    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3100(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v0

    .line 1453
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "eventNameTransaction"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_1
    const-string v1, "eventName"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2
    const-string v1, "eventNameIntValue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_3
    const-string v1, "eventNameTransactionData"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_4
    const-string v1, "eventNameValue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_5

    if-eq v0, v6, :cond_4

    if-eq v0, v5, :cond_3

    if-eq v0, v4, :cond_2

    if-eq v0, v3, :cond_1

    return v2

    .line 1463
    :cond_1
    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3500(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3600(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3700(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)I

    move-result v3

    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3800(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)D

    move-result-wide v4

    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3900(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$4000(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v7

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 1461
    :cond_2
    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3500(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3600(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3700(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)I

    move-result v3

    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3800(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)D

    move-result-wide v4

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Ljava/lang/String;ID)Z

    move-result v0

    return v0

    .line 1459
    :cond_3
    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3200(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3400(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;I)Z

    move-result v0

    return v0

    .line 1457
    :cond_4
    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3200(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3300(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 1455
    :cond_5
    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->access$3200(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;)Z

    move-result v0

    return v0

    :sswitch_data_0
    .sparse-switch
        -0x7e01ffd4 -> :sswitch_4
        -0x62d0e75d -> :sswitch_3
        -0x357685d9 -> :sswitch_2
        0x1dc8445 -> :sswitch_1
        0xbd50959 -> :sswitch_0
    .end sparse-switch
.end method

.method private addRequestQueue(Ljava/lang/String;)Z
    .locals 3

    .line 1362
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    monitor-enter v0

    .line 1363
    :try_start_0
    invoke-static {p1}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1364
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x0

    .line 1365
    monitor-exit v0

    return p1

    .line 1367
    :cond_0
    new-instance v2, Lcom/tenjin/android/model/EventName;

    invoke-direct {v2, p1}, Lcom/tenjin/android/model/EventName;-><init>(Ljava/lang/String;)V

    .line 1368
    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 1369
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 1371
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private addRequestQueue(Ljava/lang/String;I)Z
    .locals 3

    .line 1388
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    monitor-enter v0

    .line 1389
    :try_start_0
    invoke-static {p1, p2}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 1390
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x0

    .line 1391
    monitor-exit v0

    return p1

    .line 1393
    :cond_0
    new-instance v2, Lcom/tenjin/android/model/EventName;

    invoke-direct {v2, p1, p2}, Lcom/tenjin/android/model/EventName;-><init>(Ljava/lang/String;I)V

    .line 1394
    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 1395
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 1397
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private addRequestQueue(Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)Z
    .locals 2

    .line 1440
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    monitor-enter v0

    .line 1441
    :try_start_0
    iget-object v1, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x0

    .line 1442
    monitor-exit v0

    return p1

    .line 1444
    :cond_0
    new-instance v1, Lcom/tenjin/android/model/EventName;

    invoke-direct {v1, p1, p2}, Lcom/tenjin/android/model/EventName;-><init>(Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V

    .line 1445
    iget-object p2, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 1446
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 1448
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private addRequestQueue(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 1375
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    monitor-enter v0

    .line 1376
    :try_start_0
    invoke-static {p1, p2}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1377
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x0

    .line 1378
    monitor-exit v0

    return p1

    .line 1380
    :cond_0
    new-instance v2, Lcom/tenjin/android/model/EventName;

    invoke-direct {v2, p1, p2}, Lcom/tenjin/android/model/EventName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1381
    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 1382
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 1384
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private addRequestQueue(Ljava/lang/String;Ljava/lang/String;ID)Z
    .locals 9

    .line 1414
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    monitor-enter v0

    .line 1415
    :try_start_0
    invoke-static {p1, p2, p3, p4, p5}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;ID)Ljava/lang/String;

    move-result-object v1

    .line 1416
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x0

    .line 1417
    monitor-exit v0

    return p1

    .line 1419
    :cond_0
    new-instance v8, Lcom/tenjin/android/model/EventName;

    move-object v2, v8

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-direct/range {v2 .. v7}, Lcom/tenjin/android/model/EventName;-><init>(Ljava/lang/String;Ljava/lang/String;ID)V

    .line 1420
    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {p1, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 1421
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 1423
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private addRequestQueue(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)Z
    .locals 12

    move-object v1, p0

    .line 1427
    iget-object v2, v1, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    monitor-enter v2

    .line 1428
    :try_start_0
    invoke-static/range {p1 .. p7}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1429
    iget-object v3, v1, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v0, 0x0

    .line 1430
    monitor-exit v2

    return v0

    .line 1432
    :cond_0
    new-instance v11, Lcom/tenjin/android/model/EventName;

    move-object v3, v11

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-wide/from16 v7, p4

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    invoke-direct/range {v3 .. v10}, Lcom/tenjin/android/model/EventName;-><init>(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)V

    .line 1433
    iget-object v3, v1, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v3, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    .line 1434
    monitor-exit v2

    return v0

    :catchall_0
    move-exception v0

    .line 1436
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private addSignatureToParams(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 907
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->sharedSecret:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 908
    invoke-static {p1, v0}, Lcom/tenjin/android/utils/TenjinUtils;->getHMACSignature(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "signature"

    .line 909
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private applyTrackingParams(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 879
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->paramProviders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tenjin/android/params/base/ParamProvider;

    .line 880
    invoke-interface {v1, p1}, Lcom/tenjin/android/params/base/ParamProvider;->apply(Ljava/util/Map;)Ljava/util/Map;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private decodeDeeplink(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, "UTF-8"

    .line 825
    :try_start_0
    invoke-static {p1, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 826
    invoke-static {v1, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 827
    invoke-static {v2, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 831
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 832
    invoke-static {v1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 834
    :cond_0
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 835
    invoke-static {v2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 837
    :cond_1
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 838
    invoke-static {v3, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 840
    :cond_2
    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object p1

    :catch_0
    move-exception p1

    .line 845
    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const-string p1, ""

    return-object p1
.end method

.method private executeRequestWithCallback(Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V
    .locals 1

    .line 1302
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->requestIsProcessing(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1305
    :cond_0
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->connectSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1306
    invoke-direct {p0, p1, p2}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)Z

    .line 1307
    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    if-eqz p1, :cond_2

    .line 1308
    invoke-virtual {p0}, Lcom/tenjin/android/TenjinSDK;->connect()V

    goto :goto_0

    .line 1311
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/tenjin/android/TenjinSDK;->startAsyncTask(Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static getAppStore()Lcom/tenjin/android/TenjinSDK$AppStoreType;
    .locals 1

    .line 242
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->appStoreType:Lcom/tenjin/android/TenjinSDK$AppStoreType;

    return-object v0
.end method

.method public static getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/tenjin/android/TenjinSDK;
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 163
    :cond_0
    sget-object v1, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    if-nez v1, :cond_1

    .line 164
    new-instance v1, Lcom/tenjin/android/TenjinSDK;

    invoke-direct {v1, p0, p1, v0, v0}, Lcom/tenjin/android/TenjinSDK;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    sput-object v1, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    .line 167
    :cond_1
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->startup()V

    .line 169
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    return-object p0

    :cond_2
    :goto_0
    return-object v0
.end method

.method public static getInstanceWithAppSubversion(Landroid/content/Context;Ljava/lang/String;I)Lcom/tenjin/android/TenjinSDK;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    sget-object v1, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    if-nez v1, :cond_1

    .line 203
    new-instance v1, Lcom/tenjin/android/TenjinSDK;

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, p2}, Ljava/lang/Integer;-><init>(I)V

    invoke-direct {v1, p0, p1, v0, v2}, Lcom/tenjin/android/TenjinSDK;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    sput-object v1, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    .line 206
    :cond_1
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->startup()V

    .line 208
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    return-object p0

    :cond_2
    :goto_0
    return-object v0
.end method

.method public static getInstanceWithAppSubversion(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;)Lcom/tenjin/android/TenjinSDK;
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    sget-object v1, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    if-nez v1, :cond_1

    .line 190
    new-instance v1, Lcom/tenjin/android/TenjinSDK;

    invoke-direct {v1, p0, p1, v0, p2}, Lcom/tenjin/android/TenjinSDK;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    sput-object v1, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    .line 193
    :cond_1
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->startup()V

    .line 195
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    return-object p0

    :cond_2
    :goto_0
    return-object v0
.end method

.method public static getInstanceWithSharedSecret(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/tenjin/android/TenjinSDK;
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 176
    :cond_0
    sget-object v1, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    if-nez v1, :cond_1

    .line 177
    new-instance v1, Lcom/tenjin/android/TenjinSDK;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/tenjin/android/TenjinSDK;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    sput-object v1, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    .line 180
    :cond_1
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->startup()V

    .line 182
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    return-object p0

    :cond_2
    :goto_0
    return-object v0
.end method

.method public static getInstanceWithSharedSecretAppSubversion(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Lcom/tenjin/android/TenjinSDK;
    .locals 2

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 228
    :cond_0
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    if-nez v0, :cond_1

    .line 229
    new-instance v0, Lcom/tenjin/android/TenjinSDK;

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p3}, Ljava/lang/Integer;-><init>(I)V

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/tenjin/android/TenjinSDK;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    sput-object v0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    .line 232
    :cond_1
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->startup()V

    .line 234
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    return-object p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getInstanceWithSharedSecretAppSubversion(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Lcom/tenjin/android/TenjinSDK;
    .locals 1

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 215
    :cond_0
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    if-nez v0, :cond_1

    .line 216
    new-instance v0, Lcom/tenjin/android/TenjinSDK;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/tenjin/android/TenjinSDK;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)V

    sput-object v0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    .line 219
    :cond_1
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->startup()V

    .line 221
    sget-object p0, Lcom/tenjin/android/TenjinSDK;->tenjinSDK:Lcom/tenjin/android/TenjinSDK;

    return-object p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getJsonObjectFromJsonString(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 627
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "TenjinSDK"

    const-string v1, "Error while creating JSON object from string"

    .line 629
    invoke-static {v0, v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private getParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 855
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 856
    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->getParams(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private getParams(Ljava/util/Map;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 861
    :try_start_0
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->applyTrackingParams(Ljava/util/Map;)V

    .line 862
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->addEphemeralDataToParams(Ljava/util/Map;)V

    .line 863
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->addAppSubversionToParams(Ljava/util/Map;)V

    .line 864
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->addDeeplinkToParams(Ljava/util/Map;)V

    .line 867
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->consentParamFilter:Lcom/tenjin/android/params/ConsentParamFilter;

    invoke-virtual {v0, p1}, Lcom/tenjin/android/params/ConsentParamFilter;->apply(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    .line 869
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->addSignatureToParams(Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 872
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-object p1
.end method

.method private static getStandardParams(Landroid/content/Context;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/tenjin/android/params/base/ParamProvider;",
            ">;"
        }
    .end annotation

    .line 721
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 723
    new-instance v1, Lcom/tenjin/android/params/AndroidParams;

    invoke-direct {v1, p0}, Lcom/tenjin/android/params/AndroidParams;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 724
    new-instance v1, Lcom/tenjin/android/params/TenjinParams;

    new-instance v2, Lcom/tenjin/android/store/SharedPrefsStore;

    invoke-direct {v2, p0}, Lcom/tenjin/android/store/SharedPrefsStore;-><init>(Landroid/content/Context;)V

    invoke-direct {v1, v2}, Lcom/tenjin/android/params/TenjinParams;-><init>(Lcom/tenjin/android/store/DataStore;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private hasJsonData(Ljava/lang/String;)Z
    .locals 2

    .line 1339
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 1344
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1345
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p1, :cond_1

    const/4 p1, 0x1

    const/4 v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1349
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return v1
.end method

.method private inRequestQueue(Ljava/lang/String;)Z
    .locals 1

    .line 1477
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private isILRDfeatureEnabled()Z
    .locals 2

    .line 645
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->config:Lcom/tenjin/android/config/SDKConfig;

    sget-object v1, Lcom/tenjin/android/config/SDKConfigKeys;->TenjinConfigKeyILRDEnabled:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tenjin/android/config/SDKConfig;->boolForKey(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "TenjinSDK"

    const-string v1, "Received ILRD data, but ILRD feature is not enabled"

    .line 646
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private isReadyToConnect()Z
    .locals 1

    .line 814
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->startup:Lcom/tenjin/android/utils/TenjinStartup;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 817
    :cond_0
    invoke-virtual {v0}, Lcom/tenjin/android/utils/TenjinStartup;->completed()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method private processOnPostExecuteCallback(Ljava/lang/String;Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V
    .locals 0

    .line 1329
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->hasJsonData(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1332
    invoke-direct {p0, p2}, Lcom/tenjin/android/TenjinSDK;->removeRequestQueue(Ljava/lang/String;)Z

    goto :goto_0

    .line 1334
    :cond_0
    invoke-direct {p0, p2, p3}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)Z

    :goto_0
    return-void
.end method

.method private processQueue()V
    .locals 12

    .line 1517
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    monitor-enter v0

    .line 1518
    :try_start_0
    iget-object v1, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1519
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tenjin/android/model/EventName;

    .line 1520
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getType()Ljava/lang/String;

    move-result-object v3

    const-string v4, "eventName"

    .line 1521
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1522
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1523
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/tenjin/android/TenjinSDK;->eventWithName(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v4, "eventNameValue"

    .line 1524
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1525
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1526
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Lcom/tenjin/android/TenjinSDK;->eventWithNameAndValue(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string v4, "eventNameIntValue"

    .line 1527
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1528
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getIntValue()I

    move-result v4

    invoke-static {v3, v4}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1529
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getIntValue()I

    move-result v2

    invoke-virtual {p0, v3, v2}, Lcom/tenjin/android/TenjinSDK;->eventWithNameAndValue(Ljava/lang/String;I)V

    goto :goto_0

    :cond_3
    const-string v4, "eventNameTransaction"

    .line 1530
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1531
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getProductId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getCurrencyCode()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getQuantity()I

    move-result v5

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getUnitPrice()D

    move-result-wide v6

    invoke-static {v3, v4, v5, v6, v7}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;ID)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1532
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getProductId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getCurrencyCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getQuantity()I

    move-result v7

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getUnitPrice()D

    move-result-wide v8

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Lcom/tenjin/android/TenjinSDK;->transaction(Ljava/lang/String;Ljava/lang/String;ID)V

    goto/16 :goto_0

    :cond_4
    const-string v4, "eventNameTransactionData"

    .line 1533
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 1534
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getProductId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getCurrencyCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getQuantity()I

    move-result v7

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getUnitPrice()D

    move-result-wide v8

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getPurchaseData()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getDataSignature()Ljava/lang/String;

    move-result-object v11

    invoke-static/range {v5 .. v11}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1535
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getProductId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getCurrencyCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getQuantity()I

    move-result v7

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getUnitPrice()D

    move-result-wide v8

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getPurchaseData()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getDataSignature()Ljava/lang/String;

    move-result-object v11

    move-object v4, p0

    invoke-virtual/range {v4 .. v11}, Lcom/tenjin/android/TenjinSDK;->transaction(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_5
    const-string v4, "eventGetDeeplink"

    .line 1536
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const-string v3, "eventGetDeeplink"

    .line 1537
    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1538
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getDeferredDeeplinkCallback()Lcom/tenjin/android/Callback;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/tenjin/android/TenjinSDK;->getDeeplink(Lcom/tenjin/android/Callback;)V

    goto/16 :goto_0

    :cond_6
    const-string v4, "eventGetAttributionInfo"

    .line 1539
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const-string v3, "eventGetAttributionInfo"

    .line 1540
    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1541
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAttributionInfoCallback()Lcom/tenjin/android/AttributionInfoCallback;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/tenjin/android/TenjinSDK;->getAttributionInfo(Lcom/tenjin/android/AttributionInfoCallback;)V

    goto/16 :goto_0

    :cond_7
    const-string v4, "eventAdImpressionDataAppLovin"

    .line 1542
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 1543
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionAdNetwork()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v4

    iget-object v5, p0, Lcom/tenjin/android/TenjinSDK;->sessionId:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1544
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionAppLovin(Lorg/json/JSONObject;)V

    goto/16 :goto_0

    :cond_8
    const-string v4, "eventAdImpressionDataIronSource"

    .line 1545
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 1546
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionAdNetwork()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v4

    iget-object v5, p0, Lcom/tenjin/android/TenjinSDK;->sessionId:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1547
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionIronSource(Lorg/json/JSONObject;)V

    goto/16 :goto_0

    :cond_9
    const-string v4, "eventAdImpressionDataHyperBid"

    .line 1548
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 1549
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionAdNetwork()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v4

    iget-object v5, p0, Lcom/tenjin/android/TenjinSDK;->sessionId:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1550
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionHyperBid(Lorg/json/JSONObject;)V

    goto/16 :goto_0

    :cond_a
    const-string v4, "eventAdImpressionDataAdMob"

    .line 1551
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 1552
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionAdNetwork()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v4

    iget-object v5, p0, Lcom/tenjin/android/TenjinSDK;->sessionId:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1553
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionAdMob(Lorg/json/JSONObject;)V

    goto/16 :goto_0

    :cond_b
    const-string v4, "eventAdImpressionDataTopOn"

    .line 1554
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 1555
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionAdNetwork()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v4

    iget-object v5, p0, Lcom/tenjin/android/TenjinSDK;->sessionId:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1556
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionTopOn(Lorg/json/JSONObject;)V

    goto/16 :goto_0

    :cond_c
    const-string v4, "eventAdImpressionData"

    .line 1557
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionAdNetwork()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_d

    .line 1558
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionAdNetwork()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v4

    iget-object v5, p0, Lcom/tenjin/android/TenjinSDK;->sessionId:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1559
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionAdNetwork()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getAdImpressionData()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p0, v3, v2}, Lcom/tenjin/android/TenjinSDK;->eventAdImpression(Ljava/lang/String;Lorg/json/JSONObject;)V

    goto/16 :goto_0

    :cond_d
    const-string v4, "requestConversionUpdate"

    .line 1560
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1561
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    .line 1562
    invoke-virtual {v2}, Lcom/tenjin/android/model/EventName;->getIntValue()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/tenjin/android/TenjinSDK;->updateConversionValue(I)V

    goto/16 :goto_0

    .line 1565
    :cond_e
    iget-object v1, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 1566
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private queueProcessingEvent(Ljava/lang/String;)Z
    .locals 3

    .line 1503
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    .line 1504
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK;->requestProcessingQueue:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1
.end method

.method private removeProcessingRequest(Ljava/lang/String;)Z
    .locals 1

    .line 1509
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestProcessingQueue:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1510
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestProcessingQueue:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private removeRequestQueue(Ljava/lang/String;)Z
    .locals 1

    .line 1469
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1470
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestQueue:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private requestIsProcessing(Ljava/lang/String;)Z
    .locals 6

    .line 1485
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestProcessingQueue:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1486
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    .line 1487
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->requestProcessingQueue:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-string v0, "connect"

    .line 1489
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v4, p0, Lcom/tenjin/android/TenjinSDK;->connectThreshold:J

    goto :goto_0

    :cond_0
    iget-wide v4, p0, Lcom/tenjin/android/TenjinSDK;->requestThreshold:J

    :goto_0
    cmp-long v0, v2, v4

    if-ltz v0, :cond_1

    .line 1491
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->removeProcessingRequest(Ljava/lang/String;)Z

    return v1

    :cond_1
    const/4 p1, 0x1

    return p1

    .line 1497
    :cond_2
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->queueProcessingEvent(Ljava/lang/String;)Z

    return v1
.end method

.method private sendResultToAttributionInfoCallback(Lcom/tenjin/android/AttributionInfoCallback;Ljava/lang/String;)V
    .locals 7

    const-string v0, "advertising_id"

    const-string v1, "campaign_id"

    const-string v2, "campaign_name"

    const-string v3, "ad_network"

    .line 1274
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    if-eqz p2, :cond_0

    .line 1277
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1278
    invoke-virtual {v5}, Lorg/json/JSONObject;->length()I

    move-result p2

    if-lez p2, :cond_0

    const/4 p2, 0x0

    .line 1279
    invoke-virtual {v5, v3, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1280
    invoke-virtual {v5, v2, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1281
    invoke-virtual {v5, v1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1282
    invoke-virtual {v5, v0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v4, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1284
    iput-object v4, p0, Lcom/tenjin/android/TenjinSDK;->attributionResult:Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 1287
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 1290
    :cond_0
    :goto_0
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1291
    new-instance v0, Lcom/tenjin/android/TenjinSDK$4;

    invoke-direct {v0, p0, p1}, Lcom/tenjin/android/TenjinSDK$4;-><init>(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/AttributionInfoCallback;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private sendResultToCallback(Lcom/tenjin/android/Callback;Ljava/lang/String;Z)V
    .locals 7

    .line 1186
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->deepLinkSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1189
    :cond_0
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->deepLinkSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1190
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p2, :cond_3

    const/4 v2, 0x0

    .line 1193
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1194
    invoke-virtual {v3}, Lorg/json/JSONObject;->length()I

    move-result p2

    if-lez p2, :cond_2

    .line 1195
    invoke-virtual {v3}, Lorg/json/JSONObject;->names()Lorg/json/JSONArray;

    move-result-object p2

    const/4 v4, 0x0

    .line 1196
    :goto_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 1197
    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1199
    :cond_1
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK;->result:Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 1202
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 1205
    :cond_2
    :goto_1
    iget-object p2, p0, Lcom/tenjin/android/TenjinSDK;->context:Landroid/content/Context;

    const-string v3, "tenjinInstallPreferences"

    invoke-virtual {p2, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v3, "tenjinInstallReferrerSent"

    .line 1206
    invoke-interface {p2, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tenjin/android/TenjinSDK;->clickedTenjinLink:Z

    const-string p2, "ad_network"

    .line 1208
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 1209
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    const-string v0, "organic"

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    xor-int/2addr p2, v1

    iput-boolean p2, p0, Lcom/tenjin/android/TenjinSDK;->clickedTenjinLink:Z

    .line 1212
    :cond_3
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1213
    new-instance v0, Lcom/tenjin/android/TenjinSDK$3;

    invoke-direct {v0, p0, p1, p3}, Lcom/tenjin/android/TenjinSDK$3;-><init>(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/Callback;Z)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static setWrapperVersion(Ljava/lang/String;)V
    .locals 0

    .line 641
    sput-object p0, Lcom/tenjin/android/TenjinSDK;->wrapperVersion:Ljava/lang/String;

    return-void
.end method

.method private startAsyncTask(Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V
    .locals 4

    .line 1316
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x7c3efa9e

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_1

    const v1, 0x10d25fd1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "eventGetAttributionInfo"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const-string v0, "eventGetDeeplink"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_4

    if-ne v0, v2, :cond_3

    .line 1321
    new-instance p1, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;

    check-cast p2, Lcom/tenjin/android/AttributionInfoCallback;

    invoke-direct {p1, p0, p2}, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;-><init>(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/AttributionInfoCallback;)V

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v0, v3, [Lcom/tenjin/android/Callback;

    invoke-virtual {p1, p2, v0}, Lcom/tenjin/android/TenjinSDK$AsyncGetAttributionInfo;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_2

    .line 1324
    :cond_3
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected event name in executing request with callback: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1318
    :cond_4
    new-instance p1, Lcom/tenjin/android/TenjinSDK$AsyncGetDeeplink;

    check-cast p2, Lcom/tenjin/android/Callback;

    invoke-direct {p1, p0, p2}, Lcom/tenjin/android/TenjinSDK$AsyncGetDeeplink;-><init>(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/Callback;)V

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v0, v3, [Lcom/tenjin/android/Callback;

    invoke-virtual {p1, p2, v0}, Lcom/tenjin/android/TenjinSDK$AsyncGetDeeplink;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :goto_2
    return-void
.end method

.method private startup()V
    .locals 3

    .line 730
    new-instance v0, Lcom/tenjin/android/utils/TenjinStartup;

    iget-object v1, p0, Lcom/tenjin/android/TenjinSDK;->context:Landroid/content/Context;

    new-instance v2, Lcom/tenjin/android/store/SharedPrefsStore;

    invoke-direct {v2, v1}, Lcom/tenjin/android/store/SharedPrefsStore;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1, v2}, Lcom/tenjin/android/utils/TenjinStartup;-><init>(Landroid/content/Context;Lcom/tenjin/android/store/DataStore;)V

    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK;->startup:Lcom/tenjin/android/utils/TenjinStartup;

    .line 732
    new-instance v1, Lcom/tenjin/android/TenjinSDK$1;

    invoke-direct {v1, p0}, Lcom/tenjin/android/TenjinSDK$1;-><init>(Lcom/tenjin/android/TenjinSDK;)V

    iput-object v1, v0, Lcom/tenjin/android/utils/TenjinStartup;->callback:Lcom/tenjin/android/utils/TenjinStartup$StartupCallback;

    .line 747
    new-instance v0, Lcom/tenjin/android/TenjinSDK$2;

    invoke-direct {v0, p0}, Lcom/tenjin/android/TenjinSDK$2;-><init>(Lcom/tenjin/android/TenjinSDK;)V

    .line 757
    invoke-static {v0}, Lcom/tenjin/android/utils/TenjinUtils;->runAsync(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public appendAppSubversion(I)V
    .locals 1

    .line 275
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK;->appSubversion:Ljava/lang/Integer;

    return-void
.end method

.method public appendAppSubversion(Ljava/lang/Integer;)V
    .locals 0

    .line 271
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK;->appSubversion:Ljava/lang/Integer;

    return-void
.end method

.method public connect()V
    .locals 1

    const/4 v0, 0x0

    .line 305
    invoke-virtual {p0, v0, v0}, Lcom/tenjin/android/TenjinSDK;->connect(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public connect(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 309
    invoke-virtual {p0, p1, v0}, Lcom/tenjin/android/TenjinSDK;->connect(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public connect(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "TenjinSDK"

    const-string v1, "Connecting..."

    .line 313
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_1

    .line 316
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "optin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 317
    invoke-virtual {p0}, Lcom/tenjin/android/TenjinSDK;->optIn()V

    goto :goto_0

    .line 318
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p2

    const-string v1, "optout"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 319
    invoke-virtual {p0}, Lcom/tenjin/android/TenjinSDK;->optOut()V

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 323
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK;->deferredDeeplink:Ljava/lang/String;

    :cond_2
    const-string p1, "connect"

    .line 325
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->requestIsProcessing(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    if-eqz p1, :cond_3

    goto :goto_1

    .line 330
    :cond_3
    new-instance p1, Lcom/tenjin/android/TenjinSDK$AsyncConnect;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/tenjin/android/TenjinSDK$AsyncConnect;-><init>(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/TenjinSDK$1;)V

    sget-object p2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    invoke-virtual {p1, p2, v0}, Lcom/tenjin/android/TenjinSDK$AsyncConnect;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object p1

    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    return-void

    :cond_4
    :goto_1
    const-string p1, "Dropping duplicate connect call"

    .line 326
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public eventAdImpression(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    .line 620
    new-instance v0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Lorg/json/JSONObject;Lcom/tenjin/android/TenjinSDK$1;)V

    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public eventAdImpressionAdMob(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 570
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 571
    invoke-static {p1, p2}, Lcom/tenjin/android/utils/adnetwork/AdMobHelper;->convertToJsonObject(Ljava/lang/Object;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 572
    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionAdMob(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionAdMob(Ljava/lang/String;)V
    .locals 1

    .line 577
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 578
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->getJsonObjectFromJsonString(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 579
    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionAdMob(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionAdMob(Lorg/json/JSONObject;)V
    .locals 1

    .line 584
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "admob"

    .line 585
    invoke-virtual {p0, v0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpression(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionAppLovin(Ljava/lang/Object;)V
    .locals 1

    .line 501
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 502
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->context:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/tenjin/android/utils/adnetwork/AppLovinHelper;->convertToJsonObject(Landroid/content/Context;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 503
    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionAppLovin(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionAppLovin(Ljava/lang/String;)V
    .locals 1

    .line 508
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 509
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->getJsonObjectFromJsonString(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 510
    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionAppLovin(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionAppLovin(Lorg/json/JSONObject;)V
    .locals 1

    .line 515
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "applovin"

    .line 516
    invoke-virtual {p0, v0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpression(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionHyperBid(Ljava/lang/Object;)V
    .locals 1

    .line 547
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 548
    invoke-static {p1}, Lcom/tenjin/android/utils/adnetwork/HyperBidHelper;->convertToJsonObject(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 549
    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionHyperBid(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionHyperBid(Ljava/lang/String;)V
    .locals 1

    .line 554
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 555
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->getJsonObjectFromJsonString(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 556
    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionHyperBid(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionHyperBid(Lorg/json/JSONObject;)V
    .locals 1

    .line 561
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "hyperbid"

    .line 562
    invoke-virtual {p0, v0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpression(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionIronSource(Ljava/lang/Object;)V
    .locals 1

    .line 524
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 525
    invoke-static {p1}, Lcom/tenjin/android/utils/adnetwork/IronSourceHelper;->convertToJsonObject(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 526
    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionIronSource(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionIronSource(Ljava/lang/String;)V
    .locals 1

    .line 531
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 532
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->getJsonObjectFromJsonString(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 533
    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionIronSource(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionIronSource(Lorg/json/JSONObject;)V
    .locals 1

    .line 538
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ironsource"

    .line 539
    invoke-virtual {p0, v0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpression(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionTopOn(Ljava/lang/Object;)V
    .locals 1

    .line 593
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 594
    invoke-static {p1}, Lcom/tenjin/android/utils/adnetwork/TopOnHelper;->convertToJsonObject(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 595
    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionTopOn(Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventAdImpressionTopOn(Ljava/lang/String;)V
    .locals 2

    .line 600
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 602
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 603
    invoke-virtual {p0, v0}, Lcom/tenjin/android/TenjinSDK;->eventAdImpressionTopOn(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "TenjinSDK"

    const-string v1, "Error while creating JSON TopOn object from string"

    .line 605
    invoke-static {v0, v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public eventAdImpressionTopOn(Lorg/json/JSONObject;)V
    .locals 1

    .line 611
    invoke-direct {p0}, Lcom/tenjin/android/TenjinSDK;->isILRDfeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "topon"

    .line 612
    invoke-virtual {p0, v0, p1}, Lcom/tenjin/android/TenjinSDK;->eventAdImpression(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method public eventWithName(Ljava/lang/String;)V
    .locals 2

    .line 339
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 340
    invoke-static {p1}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 341
    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->requestIsProcessing(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->inRequestQueue(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 344
    :cond_0
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->connectSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 347
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    if-eqz v0, :cond_1

    .line 348
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;)Z

    goto :goto_0

    .line 350
    :cond_1
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;)Z

    .line 351
    invoke-virtual {p0}, Lcom/tenjin/android/TenjinSDK;->connect()V

    goto :goto_0

    .line 354
    :cond_2
    new-instance v0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Lcom/tenjin/android/TenjinSDK$1;)V

    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, p1, v1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    :cond_3
    const-string p1, "TenjinSDK"

    const-string v0, "Tenjin WARNING: Your event was not sent because the eventName was not valid."

    .line 357
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public eventWithNameAndValue(Ljava/lang/String;I)V
    .locals 2

    .line 396
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 397
    invoke-static {p1, p2}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 398
    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->requestIsProcessing(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->inRequestQueue(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 401
    :cond_0
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->connectSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 402
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    if-eqz v0, :cond_1

    .line 403
    invoke-direct {p0, p1, p2}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;I)Z

    goto :goto_0

    .line 405
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;I)Z

    .line 406
    invoke-virtual {p0}, Lcom/tenjin/android/TenjinSDK;->connect()V

    goto :goto_0

    .line 409
    :cond_2
    new-instance v0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;ILcom/tenjin/android/TenjinSDK$1;)V

    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    :cond_3
    const-string p1, "TenjinSDK"

    const-string p2, "Tenjin WARNING: Your event was not sent because the eventName or eventValue is not valid."

    .line 412
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public eventWithNameAndValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 368
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 369
    invoke-static {p1, p2}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 370
    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->requestIsProcessing(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->inRequestQueue(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 373
    :cond_0
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->connectSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 374
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    if-eqz v0, :cond_1

    .line 375
    invoke-direct {p0, p1, p2}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    .line 377
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Ljava/lang/String;)Z

    .line 378
    invoke-virtual {p0}, Lcom/tenjin/android/TenjinSDK;->connect()V

    goto :goto_0

    .line 381
    :cond_2
    new-instance v0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;Lcom/tenjin/android/TenjinSDK$1;)V

    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    :cond_3
    const-string p1, "TenjinSDK"

    const-string p2, "Tenjin WARNING: Your event was not sent because the eventName or eventValue was not valid."

    .line 384
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public getAnalyticsInstallationId()Ljava/lang/String;
    .locals 3

    .line 246
    new-instance v0, Lcom/tenjin/android/params/TenjinParams;

    new-instance v1, Lcom/tenjin/android/store/SharedPrefsStore;

    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/tenjin/android/store/SharedPrefsStore;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1}, Lcom/tenjin/android/params/TenjinParams;-><init>(Lcom/tenjin/android/store/DataStore;)V

    .line 247
    invoke-virtual {v0}, Lcom/tenjin/android/params/TenjinParams;->getAnalyticsInstallationID()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAttributionInfo(Lcom/tenjin/android/AttributionInfoCallback;)V
    .locals 1

    const-string v0, "eventGetAttributionInfo"

    .line 251
    invoke-direct {p0, v0, p1}, Lcom/tenjin/android/TenjinSDK;->executeRequestWithCallback(Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V

    return-void
.end method

.method public getDeeplink(Lcom/tenjin/android/Callback;)V
    .locals 1

    const-string v0, "eventGetDeeplink"

    .line 636
    invoke-direct {p0, v0, p1}, Lcom/tenjin/android/TenjinSDK;->executeRequestWithCallback(Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V

    return-void
.end method

.method public optIn()V
    .locals 1

    .line 259
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->consentParamFilter:Lcom/tenjin/android/params/ConsentParamFilter;

    invoke-virtual {v0}, Lcom/tenjin/android/params/ConsentParamFilter;->optIn()V

    return-void
.end method

.method public optInParams([Ljava/lang/String;)V
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->consentParamFilter:Lcom/tenjin/android/params/ConsentParamFilter;

    invoke-virtual {v0, p1}, Lcom/tenjin/android/params/ConsentParamFilter;->optInToParameters([Ljava/lang/String;)V

    return-void
.end method

.method public optOut()V
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->consentParamFilter:Lcom/tenjin/android/params/ConsentParamFilter;

    invoke-virtual {v0}, Lcom/tenjin/android/params/ConsentParamFilter;->optOut()V

    return-void
.end method

.method public optOutParams([Ljava/lang/String;)V
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->consentParamFilter:Lcom/tenjin/android/params/ConsentParamFilter;

    invoke-virtual {v0, p1}, Lcom/tenjin/android/params/ConsentParamFilter;->outOutOfParameters([Ljava/lang/String;)V

    return-void
.end method

.method public setAppStore(Lcom/tenjin/android/TenjinSDK$AppStoreType;)V
    .locals 0

    .line 238
    sput-object p1, Lcom/tenjin/android/TenjinSDK;->appStoreType:Lcom/tenjin/android/TenjinSDK$AppStoreType;

    return-void
.end method

.method public setSessionTime(J)V
    .locals 0

    .line 301
    iput-wide p1, p0, Lcom/tenjin/android/TenjinSDK;->connectThreshold:J

    return-void
.end method

.method public transaction(Ljava/lang/String;Ljava/lang/String;ID)V
    .locals 9

    .line 432
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lcom/tenjin/android/config/TenjinConsts;->CUR_SET:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-lez p3, :cond_3

    .line 433
    invoke-static {p1, p2, p3, p4, p5}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;ID)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->requestIsProcessing(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 436
    :cond_0
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->connectSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 437
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    if-eqz v0, :cond_1

    .line 438
    invoke-direct/range {p0 .. p5}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Ljava/lang/String;ID)Z

    goto :goto_0

    .line 440
    :cond_1
    invoke-direct/range {p0 .. p5}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Ljava/lang/String;ID)Z

    .line 441
    invoke-virtual {p0}, Lcom/tenjin/android/TenjinSDK;->connect()V

    goto :goto_0

    .line 444
    :cond_2
    new-instance v0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;

    const/4 v8, 0x0

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-direct/range {v1 .. v8}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;IDLcom/tenjin/android/TenjinSDK$1;)V

    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    invoke-virtual {v0, p1, p2}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    :cond_3
    const-string p1, "TenjinSDK"

    const-string p2, "Tenjin WARNING: Your purchase was not sent because you didn\'t have valid parameters."

    .line 447
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public transaction(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)V
    .locals 13

    move-object v11, p0

    const-string v0, "UTF-8"

    move-object/from16 v1, p6

    .line 466
    :try_start_0
    invoke-static {v1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v1, p7

    .line 467
    invoke-static {v1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 478
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lcom/tenjin/android/config/TenjinConsts;->CUR_SET:Ljava/util/Set;

    move-object v10, p2

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-lez p3, :cond_3

    move-object v1, p1

    move-object v2, p2

    move/from16 v3, p3

    move-wide/from16 v4, p4

    move-object v6, v8

    move-object v7, v9

    .line 479
    invoke-static/range {v1 .. v7}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->requestIsProcessing(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 482
    :cond_0
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->connectSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 483
    iget-object v0, v11, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    if-eqz v0, :cond_1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move/from16 v4, p3

    move-wide/from16 v5, p4

    move-object v7, v8

    move-object v8, v9

    .line 484
    invoke-direct/range {v1 .. v8}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    :cond_1
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move/from16 v4, p3

    move-wide/from16 v5, p4

    move-object v7, v8

    move-object v8, v9

    .line 486
    invoke-direct/range {v1 .. v8}, Lcom/tenjin/android/TenjinSDK;->addRequestQueue(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)Z

    .line 487
    invoke-virtual {p0}, Lcom/tenjin/android/TenjinSDK;->connect()V

    goto :goto_0

    .line 490
    :cond_2
    new-instance v0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;

    const/4 v12, 0x0

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move/from16 v5, p3

    move-wide/from16 v6, p4

    move-object v10, v12

    invoke-direct/range {v1 .. v10}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;Lcom/tenjin/android/TenjinSDK$1;)V

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    :cond_3
    const-string v0, "TenjinSDK"

    const-string v1, "Tenjin WARNING: Your purchase was not sent because you didn\'t have valid parameters."

    .line 493
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :catch_0
    move-exception v0

    move-object v10, p2

    .line 469
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 471
    invoke-virtual/range {p0 .. p5}, Lcom/tenjin/android/TenjinSDK;->transaction(Ljava/lang/String;Ljava/lang/String;ID)V

    return-void
.end method

.method public updateConversionValue(I)V
    .locals 2

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "update conversion value "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TenjinSDK"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "requestConversionUpdate"

    .line 282
    invoke-static {v0, p1}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 284
    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->requestIsProcessing(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lcom/tenjin/android/TenjinSDK;->inRequestQueue(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 288
    :cond_0
    sget-object v0, Lcom/tenjin/android/TenjinSDK;->connectSent:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 289
    new-instance v0, Lcom/tenjin/android/TenjinSDK$AsyncUpdateConversion;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/tenjin/android/TenjinSDK$AsyncUpdateConversion;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/Integer;Lcom/tenjin/android/TenjinSDK$1;)V

    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, p1, v1}, Lcom/tenjin/android/TenjinSDK$AsyncUpdateConversion;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void

    .line 293
    :cond_1
    invoke-direct {p0, p1}, Lcom/tenjin/android/TenjinSDK;->addConversionUpdateRequestQueue(I)Z

    .line 295
    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK;->connectTask:Landroid/os/AsyncTask;

    if-nez p1, :cond_2

    .line 296
    invoke-virtual {p0}, Lcom/tenjin/android/TenjinSDK;->connect()V

    :cond_2
    return-void
.end method

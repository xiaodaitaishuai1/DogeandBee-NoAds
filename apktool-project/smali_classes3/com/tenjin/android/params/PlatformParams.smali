.class public Lcom/tenjin/android/params/PlatformParams;
.super Lcom/tenjin/android/params/base/AParamProvider;
.source "PlatformParams.java"


# instance fields
.field private adInfo:Lcom/tenjin/android/model/AdvertiserInfo;


# direct methods
.method public constructor <init>(Lcom/tenjin/android/model/AdvertiserInfo;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/tenjin/android/params/base/AParamProvider;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/tenjin/android/params/PlatformParams;->adInfo:Lcom/tenjin/android/model/AdvertiserInfo;

    return-void
.end method

.method public static GetParamsForPlatform(Landroid/content/Context;)Lcom/tenjin/android/params/PlatformParams;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 55
    new-instance v0, Lcom/tenjin/android/model/AdvertiserInfo;

    invoke-direct {v0}, Lcom/tenjin/android/model/AdvertiserInfo;-><init>()V

    const-string v1, ""

    .line 56
    invoke-virtual {v0, v1}, Lcom/tenjin/android/model/AdvertiserInfo;->setAdvertisingId(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 57
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tenjin/android/model/AdvertiserInfo;->setLimitAdTracking(Ljava/lang/Boolean;)V

    .line 58
    invoke-static {}, Lcom/tenjin/android/params/AndroidParams;->getPlatform()Ljava/lang/String;

    move-result-object v0

    const-string v1, "amazon"

    .line 60
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "Tenjin"

    if-eqz v0, :cond_0

    .line 61
    invoke-static {p0}, Lcom/tenjin/android/params/PlatformParams;->adInfoForAmazon(Landroid/content/Context;)Lcom/tenjin/android/model/AdvertiserInfo;

    move-result-object p0

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Got Amazon Advertising id "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/tenjin/android/model/AdvertiserInfo;->getAdvertisingId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 64
    :cond_0
    invoke-static {p0}, Lcom/tenjin/android/params/PlatformParams;->getAdvertisingInfoObject(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v0

    .line 65
    invoke-static {v0}, Lcom/tenjin/android/params/PlatformParams;->adInfoForGooglePlay(Ljava/lang/Object;)Lcom/tenjin/android/model/AdvertiserInfo;

    move-result-object v0

    .line 66
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Google Play Advertising id "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/tenjin/android/model/AdvertiserInfo;->getAdvertisingId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    new-instance v1, Lcom/tenjin/android/utils/OaidRequester;

    invoke-direct {v1, p0}, Lcom/tenjin/android/utils/OaidRequester;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {v1}, Lcom/tenjin/android/utils/OaidRequester;->getOaid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tenjin/android/model/AdvertiserInfo;->setOaid(Ljava/lang/String;)V

    .line 72
    new-instance v1, Lcom/tenjin/android/utils/ImeiRequester;

    invoke-direct {v1, p0}, Lcom/tenjin/android/utils/ImeiRequester;-><init>(Landroid/content/Context;)V

    .line 73
    invoke-virtual {v1}, Lcom/tenjin/android/utils/ImeiRequester;->getImei()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/tenjin/android/model/AdvertiserInfo;->setImei(Ljava/lang/String;)V

    move-object p0, v0

    .line 76
    :goto_0
    new-instance v0, Lcom/tenjin/android/params/PlatformParams;

    invoke-direct {v0, p0}, Lcom/tenjin/android/params/PlatformParams;-><init>(Lcom/tenjin/android/model/AdvertiserInfo;)V

    return-object v0
.end method

.method private static adInfoForAmazon(Landroid/content/Context;)Lcom/tenjin/android/model/AdvertiserInfo;
    .locals 5

    const-string v0, ""

    const/4 v1, 0x0

    .line 91
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 92
    new-instance v2, Lcom/tenjin/android/model/AdvertiserInfo;

    invoke-direct {v2}, Lcom/tenjin/android/model/AdvertiserInfo;-><init>()V

    .line 95
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v3, "limit_ad_tracking"

    const/4 v4, 0x2

    .line 96
    invoke-static {p0, v3, v4}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "advertising_id"

    .line 98
    invoke-static {p0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_0
    const/4 p0, 0x1

    if-ne v3, v4, :cond_1

    .line 101
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    goto :goto_0

    .line 104
    :cond_1
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move-object v1, p0

    .line 110
    :catch_0
    :goto_1
    invoke-virtual {v2, v0}, Lcom/tenjin/android/model/AdvertiserInfo;->setAdvertisingId(Ljava/lang/String;)V

    .line 111
    invoke-virtual {v2, v1}, Lcom/tenjin/android/model/AdvertiserInfo;->setLimitAdTracking(Ljava/lang/Boolean;)V

    return-object v2
.end method

.method private static adInfoForGooglePlay(Ljava/lang/Object;)Lcom/tenjin/android/model/AdvertiserInfo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "getId"

    const/4 v3, 0x0

    .line 81
    invoke-static {p0, v2, v3, v1}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "isLimitAdTrackingEnabled"

    .line 82
    invoke-static {p0, v2, v3, v0}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    .line 83
    new-instance v0, Lcom/tenjin/android/model/AdvertiserInfo;

    invoke-direct {v0}, Lcom/tenjin/android/model/AdvertiserInfo;-><init>()V

    .line 84
    invoke-virtual {v0, v1}, Lcom/tenjin/android/model/AdvertiserInfo;->setAdvertisingId(Ljava/lang/String;)V

    .line 85
    invoke-virtual {v0, p0}, Lcom/tenjin/android/model/AdvertiserInfo;->setLimitAdTracking(Ljava/lang/Boolean;)V

    return-object v0
.end method

.method private static getAdvertisingInfoObject(Landroid/content/Context;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x3

    .line 118
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/tenjin/android/params/PlatformParams;->getAdvertisingInfoObjectWithRetry(Landroid/content/Context;Ljava/lang/Integer;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static getAdvertisingInfoObjectWithRetry(Landroid/content/Context;Ljava/lang/Integer;)Ljava/lang/Object;
    .locals 8

    .line 122
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x0

    const-string v2, "Tenjin"

    if-gtz v0, :cond_0

    const-string p0, "Failed to retrieve advertising ID - giving up"

    .line 123
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 127
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Attempting ad id retrieval, will retry "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " more times"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    :try_start_0
    const-string v3, "com.google.android.gms.ads.identifier.AdvertisingIdClient"

    const-string v4, "getAdvertisingIdInfo"

    new-array v5, v0, [Ljava/lang/Class;

    .line 130
    const-class v6, Landroid/content/Context;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    new-array v6, v0, [Ljava/lang/Object;

    aput-object p0, v6, v7

    invoke-static {v3, v4, v5, v6}, Lcom/tenjin/android/utils/Reflection;->runStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v3

    .line 134
    instance-of v4, v3, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v4, :cond_2

    .line 135
    check-cast v3, Ljava/lang/reflect/InvocationTargetException;

    .line 136
    invoke-virtual {v3}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object v3

    .line 138
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Ad id retrieval failed "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    instance-of v2, v3, Ljava/io/IOException;

    if-nez v2, :cond_1

    instance-of v2, v3, Lcom/google/android/gms/common/GooglePlayServicesRepairableException;

    if-eqz v2, :cond_2

    .line 141
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sub-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/tenjin/android/params/PlatformParams;->getAdvertisingInfoObjectWithRetry(Landroid/content/Context;Ljava/lang/Integer;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v1
.end method


# virtual methods
.method public apply(Ljava/util/Map;)Ljava/util/Map;
    .locals 2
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

    .line 37
    iget-object v0, p0, Lcom/tenjin/android/params/PlatformParams;->adInfo:Lcom/tenjin/android/model/AdvertiserInfo;

    invoke-virtual {v0}, Lcom/tenjin/android/model/AdvertiserInfo;->getAdvertisingId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "advertising_id"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    iget-object v0, p0, Lcom/tenjin/android/params/PlatformParams;->adInfo:Lcom/tenjin/android/model/AdvertiserInfo;

    invoke-virtual {v0}, Lcom/tenjin/android/model/AdvertiserInfo;->getLimitAdTracking()Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "limit_ad_tracking"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    iget-object v0, p0, Lcom/tenjin/android/params/PlatformParams;->adInfo:Lcom/tenjin/android/model/AdvertiserInfo;

    invoke-virtual {v0}, Lcom/tenjin/android/model/AdvertiserInfo;->getOaid()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "oaid"

    .line 42
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/tenjin/android/params/PlatformParams;->adInfo:Lcom/tenjin/android/model/AdvertiserInfo;

    invoke-virtual {v0}, Lcom/tenjin/android/model/AdvertiserInfo;->getImei()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "imei"

    .line 47
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object p1
.end method

.method public isReady()Ljava/lang/Boolean;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/tenjin/android/params/PlatformParams;->adInfo:Lcom/tenjin/android/model/AdvertiserInfo;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

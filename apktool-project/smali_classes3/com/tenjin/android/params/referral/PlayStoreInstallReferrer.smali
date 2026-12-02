.class public Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;
.super Ljava/lang/Object;
.source "PlayStoreInstallReferrer.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer$GooglePlayInstallReferrerResponse;,
        Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer$PlayStoreAttributionCallback;
    }
.end annotation


# static fields
.field private static final REFERRER_LOG_TAG:Ljava/lang/String; = "Tenjin"

.field private static final referrerRetryLimit:I = 0x3


# instance fields
.field public callback:Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer$PlayStoreAttributionCallback;

.field private final context:Landroid/content/Context;

.field private googleInstallReferrerClient:Ljava/lang/Object;

.field private final installReferrerLock:Ljava/lang/Object;

.field private installReferrerReceived:Z

.field private referrerRetryCount:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->referrerRetryCount:I

    .line 24
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->context:Landroid/content/Context;

    .line 25
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->installReferrerLock:Ljava/lang/Object;

    .line 26
    iput-boolean v0, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->installReferrerReceived:Z

    return-void
.end method

.method private closeInstallReferrerClient()V
    .locals 4

    .line 119
    iget-object v0, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->googleInstallReferrerClient:Ljava/lang/Object;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    const-string v2, "endConnection"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 123
    invoke-static {v0, v2, v1, v3}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 125
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 127
    :goto_0
    iput-object v1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->googleInstallReferrerClient:Ljava/lang/Object;

    return-void
.end method

.method private createInstallReferrerClient(Landroid/content/Context;)Ljava/lang/Object;
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.android.installreferrer.api.InstallReferrerClient"

    const-string v2, "newBuilder"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    .line 109
    const-class v5, Landroid/content/Context;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v6

    invoke-static {v1, v2, v4, v3}, Lcom/tenjin/android/utils/Reflection;->runStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "build"

    new-array v2, v6, [Ljava/lang/Object;

    .line 110
    invoke-static {p1, v1, v0, v2}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 112
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method

.method private createProxyInstallReferrerStateListener(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 3

    .line 142
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1, p0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 144
    :goto_0
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->printStackTrace()V

    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method private getInstallReferrerDetails()Ljava/lang/Object;
    .locals 4

    .line 160
    iget-object v0, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->googleInstallReferrerClient:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    const-string v2, "getInstallReferrer"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 164
    invoke-static {v0, v2, v1, v3}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 166
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-object v1
.end method

.method private getInstallReferrerStateListenerClass()Ljava/lang/Class;
    .locals 1

    :try_start_0
    const-string v0, "com.android.installreferrer.api.InstallReferrerStateListener"

    .line 132
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 134
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method private getReferralData(Ljava/lang/Object;)Lcom/tenjin/android/params/referral/InstallReferrerDetails;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "getInstallReferrer"

    .line 176
    invoke-static {p1, v3, v0, v2}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "getReferrerClickTimestampSeconds"

    .line 177
    invoke-static {p1, v3, v0, v2}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "getInstallBeginTimestampSeconds"

    .line 178
    invoke-static {p1, v2, v0, v1}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 180
    new-instance p1, Lcom/tenjin/android/params/referral/InstallReferrerDetails;

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, Lcom/tenjin/android/params/referral/InstallReferrerDetails;-><init>(Ljava/lang/String;JJ)V

    return-object p1
.end method

.method private handleGooglePlayReferrerClientResponse(I)V
    .locals 2

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "installReferrer client response: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tenjin"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_2

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 208
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->closeInstallReferrerClient()V

    goto :goto_0

    .line 198
    :cond_0
    iget-object p1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->callback:Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer$PlayStoreAttributionCallback;

    if-eqz p1, :cond_3

    .line 199
    invoke-interface {p1}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer$PlayStoreAttributionCallback;->onFail()V

    goto :goto_0

    .line 191
    :cond_1
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->tryExtractReferralDetails()V

    goto :goto_0

    .line 204
    :cond_2
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->retryGoogleInstallClientConnection()V

    :cond_3
    :goto_0
    return-void
.end method

.method private retryGoogleInstallClientConnection()V
    .locals 2

    .line 239
    iget-object v0, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->installReferrerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 240
    :try_start_0
    iget-boolean v1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->installReferrerReceived:Z

    if-eqz v1, :cond_0

    .line 241
    monitor-exit v0

    return-void

    .line 243
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 244
    iget v0, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->referrerRetryCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->referrerRetryCount:I

    const/4 v1, 0x3

    if-le v0, v1, :cond_1

    return-void

    :cond_1
    const-wide/16 v0, 0x3e8

    .line 250
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 251
    invoke-virtual {p0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->startConnection()Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 253
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void

    :catchall_0
    move-exception v1

    .line 243
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private startGoogleInstallReferrerConnection(Ljava/lang/Class;Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    .line 151
    :try_start_0
    iget-object v1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->googleInstallReferrerClient:Ljava/lang/Object;

    const-string v2, "startConnection"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    aput-object p1, v4, v0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p2, p1, v0

    invoke-static {v1, v2, v4, p1}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    :catch_0
    move-exception p1

    .line 154
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v0
.end method

.method private tryExtractReferralDetails()V
    .locals 8

    .line 215
    :try_start_0
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->getInstallReferrerDetails()Ljava/lang/Object;

    move-result-object v0

    .line 216
    invoke-direct {p0, v0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->getReferralData(Ljava/lang/Object;)Lcom/tenjin/android/params/referral/InstallReferrerDetails;

    move-result-object v0

    const-string v1, "Tenjin"

    .line 218
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "installReferrer: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "Tenjin"

    .line 219
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "clickTime: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v0, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->clickTimestamp:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "Tenjin"

    .line 220
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "installBeginTime: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v0, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->installTimestamp:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    iget-object v1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->callback:Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer$PlayStoreAttributionCallback;

    if-eqz v1, :cond_0

    .line 224
    iget-object v2, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->callback:Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer$PlayStoreAttributionCallback;

    iget-object v3, v0, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->url:Ljava/lang/String;

    iget-wide v4, v0, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->clickTimestamp:J

    iget-wide v6, v0, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->installTimestamp:J

    invoke-interface/range {v2 .. v7}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer$PlayStoreAttributionCallback;->onComplete(Ljava/lang/String;JJ)V

    .line 227
    :cond_0
    iget-object v0, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->installReferrerLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    .line 228
    :try_start_1
    iput-boolean v1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->installReferrerReceived:Z

    .line 229
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 231
    :try_start_2
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->closeInstallReferrerClient()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 229
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 234
    :catch_0
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->retryGoogleInstallClientConnection()V

    :goto_0
    return-void
.end method


# virtual methods
.method public getInstallReferrer(Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer$PlayStoreAttributionCallback;)Z
    .locals 1

    if-nez p1, :cond_0

    const-string p1, "Tenjin"

    const-string v0, "getInstallReferrer callback is null"

    .line 31
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1

    .line 34
    :cond_0
    iput-object p1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->callback:Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer$PlayStoreAttributionCallback;

    .line 35
    invoke-virtual {p0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->startConnection()Z

    move-result p1

    return p1
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p1, 0x0

    if-nez p2, :cond_0

    return-object p1

    .line 73
    :cond_0
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    return-object p1

    :cond_1
    const/4 v0, 0x0

    if-nez p3, :cond_2

    new-array p3, v0, [Ljava/lang/Object;

    :cond_2
    const-string v1, "onInstallReferrerSetupFinished"

    .line 82
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "Tenjin"

    if-eqz v1, :cond_5

    .line 83
    array-length p2, p3

    const/4 v1, 0x1

    if-eq p2, v1, :cond_3

    const-string p2, "InstallReferrer onInstallReferrerSetupFinished responseCode no result"

    .line 84
    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    .line 89
    :cond_3
    aget-object p2, p3, v0

    .line 90
    instance-of p3, p2, Ljava/lang/Integer;

    if-nez p3, :cond_4

    const-string p2, "InstallReferrer onInstallReferrerSetupFinished responseCode not int"

    .line 91
    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    .line 94
    :cond_4
    check-cast p2, Ljava/lang/Integer;

    .line 96
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->handleGooglePlayReferrerClientResponse(I)V

    goto :goto_0

    :cond_5
    const-string p3, "onInstallReferrerServiceDisconnected"

    .line 98
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    const-string p2, "InstallReferrer onInstallReferrerServiceDisconnected"

    .line 99
    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_0
    return-object p1
.end method

.method public startConnection()Z
    .locals 4

    const-string v0, "Tenjin"

    .line 39
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempting to retrieve Play Store referral info, attempt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->referrerRetryCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    iget-object v0, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->installReferrerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 42
    :try_start_0
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->closeInstallReferrerClient()V

    .line 44
    iget-boolean v1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->installReferrerReceived:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 45
    monitor-exit v0

    return v2

    .line 48
    :cond_0
    iget-object v1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->context:Landroid/content/Context;

    if-nez v1, :cond_1

    .line 49
    monitor-exit v0

    return v2

    .line 51
    :cond_1
    iget-object v1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->context:Landroid/content/Context;

    invoke-direct {p0, v1}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->createInstallReferrerClient(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->googleInstallReferrerClient:Ljava/lang/Object;

    if-nez v1, :cond_2

    .line 53
    monitor-exit v0

    return v2

    .line 55
    :cond_2
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->getInstallReferrerStateListenerClass()Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_3

    .line 57
    monitor-exit v0

    return v2

    .line 59
    :cond_3
    invoke-direct {p0, v1}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->createProxyInstallReferrerStateListener(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_4

    .line 61
    monitor-exit v0

    return v2

    .line 63
    :cond_4
    invoke-direct {p0, v1, v3}, Lcom/tenjin/android/params/referral/PlayStoreInstallReferrer;->startGoogleInstallReferrerConnection(Ljava/lang/Class;Ljava/lang/Object;)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 64
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

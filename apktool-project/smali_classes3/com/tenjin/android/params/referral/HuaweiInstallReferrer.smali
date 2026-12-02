.class public Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;
.super Ljava/lang/Object;
.source "HuaweiInstallReferrer.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tenjin/android/params/referral/HuaweiInstallReferrer$InstallReferrerResponse;,
        Lcom/tenjin/android/params/referral/HuaweiInstallReferrer$HuaweiAttributionCallback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "HuaweiInstallReferrer"

.field private static final referrerRetryLimit:I = 0x3


# instance fields
.field private final IS_TEST:Z

.field public callback:Lcom/tenjin/android/params/referral/HuaweiInstallReferrer$HuaweiAttributionCallback;

.field private final context:Landroid/content/Context;

.field private installReferrerClient:Ljava/lang/Object;

.field private final installReferrerLock:Ljava/lang/Object;

.field private installReferrerReceived:Z

.field private referrerRetryCount:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->referrerRetryCount:I

    .line 29
    iput-boolean v0, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->IS_TEST:Z

    .line 32
    iput-object p1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->context:Landroid/content/Context;

    .line 33
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerLock:Ljava/lang/Object;

    .line 34
    iput-boolean v0, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerReceived:Z

    return-void
.end method

.method private closeInstallReferrerClient()V
    .locals 4

    .line 130
    iget-object v0, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerClient:Ljava/lang/Object;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    const-string v2, "endConnection"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 134
    invoke-static {v0, v2, v1, v3}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 136
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 138
    :goto_0
    iput-object v1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerClient:Ljava/lang/Object;

    return-void
.end method

.method private createInstallReferrerClient(Landroid/content/Context;)Ljava/lang/Object;
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "com.huawei.hms.ads.installreferrer.api.InstallReferrerClient"

    const-string v2, "newBuilder"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    .line 117
    const-class v5, Landroid/content/Context;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    new-array v5, v3, [Ljava/lang/Object;

    aput-object p1, v5, v6

    invoke-static {v1, v2, v4, v5}, Lcom/tenjin/android/utils/Reflection;->runStaticMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v0

    .line 121
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setTest"

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v6

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "build"

    new-array v2, v6, [Ljava/lang/Object;

    .line 122
    invoke-static {p1, v1, v0, v2}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 124
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method

.method private createProxyInstallReferrerStateListener(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 3

    .line 153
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

    .line 155
    :goto_0
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->printStackTrace()V

    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method private getInstallReferrerDetails()Ljava/lang/Object;
    .locals 4

    .line 171
    iget-object v0, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerClient:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    :try_start_0
    const-string v2, "getInstallReferrer"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 175
    invoke-static {v0, v2, v1, v3}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 178
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-object v1
.end method

.method private getInstallReferrerStateListenerClass()Ljava/lang/Class;
    .locals 1

    :try_start_0
    const-string v0, "com.huawei.hms.ads.installreferrer.api.InstallReferrerStateListener"

    .line 143
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 145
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

    .line 188
    invoke-static {p1, v3, v0, v2}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "getReferrerClickTimestampSeconds"

    .line 189
    invoke-static {p1, v3, v0, v2}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "getInstallBeginTimestampSeconds"

    .line 190
    invoke-static {p1, v2, v0, v1}, Lcom/tenjin/android/utils/Reflection;->runInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 192
    new-instance p1, Lcom/tenjin/android/params/referral/InstallReferrerDetails;

    move-object v3, p1

    invoke-direct/range {v3 .. v8}, Lcom/tenjin/android/params/referral/InstallReferrerDetails;-><init>(Ljava/lang/String;JJ)V

    return-object p1
.end method

.method private handleInstallReferrerClientResponse(I)V
    .locals 2

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "installReferrer client response: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HuaweiInstallReferrer"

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

    .line 218
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->closeInstallReferrerClient()V

    goto :goto_0

    .line 208
    :cond_0
    iget-object p1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->callback:Lcom/tenjin/android/params/referral/HuaweiInstallReferrer$HuaweiAttributionCallback;

    if-eqz p1, :cond_3

    .line 209
    invoke-interface {p1}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer$HuaweiAttributionCallback;->onFail()V

    goto :goto_0

    .line 201
    :cond_1
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->tryExtractReferralDetails()V

    goto :goto_0

    .line 214
    :cond_2
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->retryInstallClientConnection()V

    :cond_3
    :goto_0
    return-void
.end method

.method private handleReferralDetails(Lcom/tenjin/android/params/referral/InstallReferrerDetails;)V
    .locals 8

    if-eqz p1, :cond_0

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "installReferrer: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HuaweiInstallReferrer"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clickTime: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->clickTimestamp:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "installBeginTime: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->installTimestamp:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    :cond_0
    iget-object v2, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->callback:Lcom/tenjin/android/params/referral/HuaweiInstallReferrer$HuaweiAttributionCallback;

    if-eqz v2, :cond_2

    if-eqz p1, :cond_1

    .line 249
    iget-object v3, p1, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->url:Ljava/lang/String;

    iget-wide v4, p1, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->clickTimestamp:J

    iget-wide v6, p1, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->installTimestamp:J

    invoke-interface/range {v2 .. v7}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer$HuaweiAttributionCallback;->onComplete(Ljava/lang/String;JJ)V

    goto :goto_0

    .line 251
    :cond_1
    invoke-interface {v2}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer$HuaweiAttributionCallback;->onFail()V

    :cond_2
    :goto_0
    return-void
.end method

.method private retryInstallClientConnection()V
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 258
    :try_start_0
    iget-boolean v1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerReceived:Z

    if-eqz v1, :cond_0

    .line 259
    monitor-exit v0

    return-void

    .line 261
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 262
    iget v0, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->referrerRetryCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->referrerRetryCount:I

    const/4 v1, 0x3

    if-le v0, v1, :cond_1

    return-void

    :cond_1
    const-wide/16 v0, 0x3e8

    .line 268
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 269
    invoke-virtual {p0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->startConnection()Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 271
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void

    :catchall_0
    move-exception v1

    .line 261
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private startInstallReferrerConnection(Ljava/lang/Class;Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    .line 162
    :try_start_0
    iget-object v1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerClient:Ljava/lang/Object;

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

    .line 165
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return v0
.end method

.method private tryExtractReferralDetails()V
    .locals 2

    .line 225
    :try_start_0
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->getInstallReferrerDetails()Ljava/lang/Object;

    move-result-object v0

    .line 226
    invoke-direct {p0, v0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->getReferralData(Ljava/lang/Object;)Lcom/tenjin/android/params/referral/InstallReferrerDetails;

    move-result-object v0

    .line 227
    invoke-direct {p0, v0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->handleReferralDetails(Lcom/tenjin/android/params/referral/InstallReferrerDetails;)V

    .line 229
    iget-object v0, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x1

    .line 230
    :try_start_1
    iput-boolean v1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerReceived:Z

    .line 231
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 233
    :try_start_2
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->closeInstallReferrerClient()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 231
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 236
    :catch_0
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->retryInstallClientConnection()V

    :goto_0
    return-void
.end method


# virtual methods
.method public getInstallReferrer(Lcom/tenjin/android/params/referral/HuaweiInstallReferrer$HuaweiAttributionCallback;)Z
    .locals 1

    if-nez p1, :cond_0

    const-string p1, "HuaweiInstallReferrer"

    const-string v0, "getInstallReferrer callback is null"

    .line 39
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return p1

    .line 42
    :cond_0
    iput-object p1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->callback:Lcom/tenjin/android/params/referral/HuaweiInstallReferrer$HuaweiAttributionCallback;

    .line 43
    invoke-virtual {p0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->startConnection()Z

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

    .line 83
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

    .line 92
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "HuaweiInstallReferrer"

    if-eqz v1, :cond_5

    .line 93
    array-length p2, p3

    const/4 v1, 0x1

    if-eq p2, v1, :cond_3

    const-string p2, "InstallReferrer onInstallReferrerSetupFinished responseCode no result"

    .line 94
    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    .line 99
    :cond_3
    aget-object p2, p3, v0

    .line 100
    instance-of p3, p2, Ljava/lang/Integer;

    if-nez p3, :cond_4

    const-string p2, "InstallReferrer onInstallReferrerSetupFinished responseCode not int"

    .line 101
    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    .line 104
    :cond_4
    check-cast p2, Ljava/lang/Integer;

    .line 106
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p2}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->handleInstallReferrerClientResponse(I)V

    goto :goto_0

    :cond_5
    const-string p3, "onInstallReferrerServiceDisconnected"

    .line 108
    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    const-string p2, "InstallReferrer onInstallReferrerServiceDisconnected"

    .line 109
    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_0
    return-object p1
.end method

.method public startConnection()Z
    .locals 4

    const-string v0, "HuaweiInstallReferrer"

    .line 47
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempting to retrieve Huawei referral info, attempt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->referrerRetryCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    iget-object v0, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 50
    :try_start_0
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->closeInstallReferrerClient()V

    .line 52
    iget-boolean v1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerReceived:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 53
    monitor-exit v0

    return v2

    .line 56
    :cond_0
    iget-object v1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->context:Landroid/content/Context;

    if-nez v1, :cond_1

    .line 57
    monitor-exit v0

    return v2

    .line 60
    :cond_1
    iget-object v1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->context:Landroid/content/Context;

    invoke-direct {p0, v1}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->createInstallReferrerClient(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->installReferrerClient:Ljava/lang/Object;

    if-nez v1, :cond_2

    .line 62
    monitor-exit v0

    return v2

    .line 65
    :cond_2
    invoke-direct {p0}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->getInstallReferrerStateListenerClass()Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_3

    .line 67
    monitor-exit v0

    return v2

    .line 69
    :cond_3
    invoke-direct {p0, v1}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->createProxyInstallReferrerStateListener(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_4

    .line 71
    monitor-exit v0

    return v2

    .line 73
    :cond_4
    invoke-direct {p0, v1, v3}, Lcom/tenjin/android/params/referral/HuaweiInstallReferrer;->startInstallReferrerConnection(Ljava/lang/Class;Ljava/lang/Object;)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 74
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

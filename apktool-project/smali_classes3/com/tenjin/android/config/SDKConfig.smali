.class public Lcom/tenjin/android/config/SDKConfig;
.super Ljava/lang/Object;
.source "SDKConfig.java"


# static fields
.field private static final ILRD_ENABLED:Ljava/lang/Boolean;

.field private static final SUBSCRIPTION_ENABLED:Ljava/lang/Boolean;


# instance fields
.field private final _store:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    .line 13
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/tenjin/android/config/SDKConfig;->ILRD_ENABLED:Ljava/lang/Boolean;

    const/4 v0, 0x0

    .line 14
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/tenjin/android/config/SDKConfig;->SUBSCRIPTION_ENABLED:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    .line 21
    invoke-direct {p0}, Lcom/tenjin/android/config/SDKConfig;->loadDefaults()V

    .line 22
    invoke-direct {p0}, Lcom/tenjin/android/config/SDKConfig;->loadOverrides()V

    return-void
.end method

.method private loadDefaults()V
    .locals 3

    .line 38
    iget-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    sget-object v1, Lcom/tenjin/android/config/SDKConfigKeys;->TenjinConfigKeyILRDEnabled:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    iget-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    sget-object v1, Lcom/tenjin/android/config/SDKConfigKeys;->TenjinConfigKeySubscriptionEnabled:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    iget-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    sget-object v1, Lcom/tenjin/android/config/SDKConfigKeys;->TenjinConfigKeySubscriptionHost:Ljava/lang/String;

    const-string v2, "https://subscription-server.staging.tenjin.com"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    iget-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    sget-object v1, Lcom/tenjin/android/config/SDKConfigKeys;->TenjinConfigKeySubscriptionEndpoint:Ljava/lang/String;

    const-string v2, "subscriptions"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    iget-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    sget-object v1, Lcom/tenjin/android/config/SDKConfigKeys;->TenjinConfigKeyBaseHost:Ljava/lang/String;

    const-string v2, "https://track.tenjin.com"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private loadOverrides()V
    .locals 3

    .line 26
    sget-object v0, Lcom/tenjin/android/config/SDKConfig;->ILRD_ENABLED:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/tenjin/android/config/SDKConfigKeys;->TenjinConfigKeyILRDEnabled:Ljava/lang/String;

    .line 27
    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tenjin/android/utils/TenjinUtils;->isNullOrEmpty(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    .line 28
    :cond_0
    iget-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    sget-object v1, Lcom/tenjin/android/config/SDKConfigKeys;->TenjinConfigKeyILRDEnabled:Ljava/lang/String;

    sget-object v2, Lcom/tenjin/android/config/SDKConfig;->ILRD_ENABLED:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    :cond_1
    sget-object v0, Lcom/tenjin/android/config/SDKConfig;->SUBSCRIPTION_ENABLED:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/tenjin/android/config/SDKConfigKeys;->TenjinConfigKeySubscriptionEnabled:Ljava/lang/String;

    .line 32
    invoke-static {v0}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/tenjin/android/utils/TenjinUtils;->isNullOrEmpty(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_3

    .line 33
    :cond_2
    iget-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    sget-object v1, Lcom/tenjin/android/config/SDKConfigKeys;->TenjinConfigKeySubscriptionEnabled:Ljava/lang/String;

    sget-object v2, Lcom/tenjin/android/config/SDKConfig;->SUBSCRIPTION_ENABLED:Ljava/lang/Boolean;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-void
.end method


# virtual methods
.method public boolForKey(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 58
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 59
    check-cast p1, Ljava/lang/Boolean;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    .line 66
    iget-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Set "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " = "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TenjinSDK"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public stringForKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/tenjin/android/config/SDKConfig;->_store:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 48
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 49
    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

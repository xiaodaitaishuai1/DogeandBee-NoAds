.class public Lcom/tenjin/android/model/AdvertiserInfo;
.super Ljava/lang/Object;
.source "AdvertiserInfo.java"


# instance fields
.field private advertisingId:Ljava/lang/String;

.field private imei:Ljava/lang/String;

.field private limitAdTracking:Ljava/lang/Boolean;

.field private oaid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAdvertisingId()Ljava/lang/String;
    .locals 1

    .line 10
    iget-object v0, p0, Lcom/tenjin/android/model/AdvertiserInfo;->advertisingId:Ljava/lang/String;

    return-object v0
.end method

.method public getImei()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/tenjin/android/model/AdvertiserInfo;->imei:Ljava/lang/String;

    return-object v0
.end method

.method public getLimitAdTracking()Ljava/lang/Boolean;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/tenjin/android/model/AdvertiserInfo;->limitAdTracking:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getOaid()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/tenjin/android/model/AdvertiserInfo;->oaid:Ljava/lang/String;

    return-object v0
.end method

.method public setAdvertisingId(Ljava/lang/String;)V
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/tenjin/android/model/AdvertiserInfo;->advertisingId:Ljava/lang/String;

    return-void
.end method

.method public setImei(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/tenjin/android/model/AdvertiserInfo;->imei:Ljava/lang/String;

    return-void
.end method

.method public setLimitAdTracking(Ljava/lang/Boolean;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/tenjin/android/model/AdvertiserInfo;->limitAdTracking:Ljava/lang/Boolean;

    return-void
.end method

.method public setOaid(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/tenjin/android/model/AdvertiserInfo;->oaid:Ljava/lang/String;

    return-void
.end method

.class public Lcom/tenjin/android/model/EventName;
.super Ljava/lang/Object;
.source "EventName.java"


# instance fields
.field private adImpressionAdNetwork:Ljava/lang/String;

.field private adImpressionData:Lorg/json/JSONObject;

.field private attributionInfoCallback:Lcom/tenjin/android/AttributionInfoCallback;

.field private currencyCode:Ljava/lang/String;

.field private dataSignature:Ljava/lang/String;

.field private deferredDeeplinkCallback:Lcom/tenjin/android/Callback;

.field private intValue:I

.field private name:Ljava/lang/String;

.field private productId:Ljava/lang/String;

.field private purchaseData:Ljava/lang/String;

.field private quantity:I

.field private final type:Ljava/lang/String;

.field private unitPrice:D

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    .line 36
    iput v0, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    const-string v0, "eventName"

    .line 46
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    .line 47
    iput-object p1, p0, Lcom/tenjin/android/model/EventName;->name:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    .line 36
    iput v0, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    const-string v0, "eventNameIntValue"

    .line 57
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    .line 58
    iput-object p1, p0, Lcom/tenjin/android/model/EventName;->name:Ljava/lang/String;

    .line 59
    iput p2, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/tenjin/android/BasicCallback;)V
    .locals 2

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    .line 36
    iput v0, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    .line 111
    iput-object p1, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    .line 113
    instance-of p1, p2, Lcom/tenjin/android/Callback;

    if-eqz p1, :cond_0

    .line 114
    check-cast p2, Lcom/tenjin/android/Callback;

    iput-object p2, p0, Lcom/tenjin/android/model/EventName;->deferredDeeplinkCallback:Lcom/tenjin/android/Callback;

    goto :goto_0

    .line 115
    :cond_0
    instance-of p1, p2, Lcom/tenjin/android/AttributionInfoCallback;

    if-eqz p1, :cond_1

    .line 116
    check-cast p2, Lcom/tenjin/android/AttributionInfoCallback;

    iput-object p2, p0, Lcom/tenjin/android/model/EventName;->attributionInfoCallback:Lcom/tenjin/android/AttributionInfoCallback;

    :goto_0
    return-void

    .line 117
    :cond_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Missing callback implementation"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    .line 36
    iput v0, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    const-string v0, "eventNameValue"

    .line 51
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    .line 52
    iput-object p1, p0, Lcom/tenjin/android/model/EventName;->name:Ljava/lang/String;

    .line 53
    iput-object p2, p0, Lcom/tenjin/android/model/EventName;->value:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    .line 36
    iput v0, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    .line 63
    iput-object p2, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    .line 64
    iput-object p1, p0, Lcom/tenjin/android/model/EventName;->name:Ljava/lang/String;

    .line 65
    iput p3, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ID)V
    .locals 2

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    .line 36
    iput v0, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    const-string v0, "eventNameTransaction"

    .line 69
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    .line 70
    iput-object p1, p0, Lcom/tenjin/android/model/EventName;->productId:Ljava/lang/String;

    .line 71
    iput-object p2, p0, Lcom/tenjin/android/model/EventName;->currencyCode:Ljava/lang/String;

    .line 72
    iput p3, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    .line 73
    iput-wide p4, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    .line 36
    iput v0, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    const-string v0, "eventNameTransactionData"

    .line 77
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    .line 78
    iput-object p1, p0, Lcom/tenjin/android/model/EventName;->productId:Ljava/lang/String;

    .line 79
    iput-object p2, p0, Lcom/tenjin/android/model/EventName;->currencyCode:Ljava/lang/String;

    .line 80
    iput p3, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    .line 81
    iput-wide p4, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    .line 82
    iput-object p6, p0, Lcom/tenjin/android/model/EventName;->purchaseData:Ljava/lang/String;

    .line 83
    iput-object p7, p0, Lcom/tenjin/android/model/EventName;->dataSignature:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 6

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    .line 36
    iput v0, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    const-wide/16 v1, 0x0

    .line 37
    iput-wide v1, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    .line 87
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "applovin"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :sswitch_1
    const-string v0, "topon"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "admob"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_3
    const-string v0, "hyperbid"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_4
    const-string v0, "ironsource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_5

    if-eq v0, v5, :cond_4

    if-eq v0, v4, :cond_3

    if-eq v0, v3, :cond_2

    if-eq v0, v2, :cond_1

    const-string v0, "eventAdImpressionData"

    .line 104
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    goto :goto_2

    :cond_1
    const-string v0, "eventAdImpressionDataTopOn"

    .line 101
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    goto :goto_2

    :cond_2
    const-string v0, "eventAdImpressionDataAdMob"

    .line 98
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    goto :goto_2

    :cond_3
    const-string v0, "eventAdImpressionDataHyperBid"

    .line 95
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    goto :goto_2

    :cond_4
    const-string v0, "eventAdImpressionDataIronSource"

    .line 92
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    goto :goto_2

    :cond_5
    const-string v0, "eventAdImpressionDataAppLovin"

    .line 89
    iput-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    .line 106
    :goto_2
    iput-object p1, p0, Lcom/tenjin/android/model/EventName;->adImpressionAdNetwork:Ljava/lang/String;

    .line 107
    iput-object p2, p0, Lcom/tenjin/android/model/EventName;->adImpressionData:Lorg/json/JSONObject;

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x3746d91d -> :sswitch_4
        -0x6d068ef -> :sswitch_3
        0x58603fd -> :sswitch_2
        0x696cdf4 -> :sswitch_1
        0x4650da37 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public getAdImpressionAdNetwork()Ljava/lang/String;
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->adImpressionAdNetwork:Ljava/lang/String;

    return-object v0
.end method

.method public getAdImpressionData()Lorg/json/JSONObject;
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->adImpressionData:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getAttributionInfoCallback()Lcom/tenjin/android/AttributionInfoCallback;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->attributionInfoCallback:Lcom/tenjin/android/AttributionInfoCallback;

    return-object v0
.end method

.method public getCurrencyCode()Ljava/lang/String;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->currencyCode:Ljava/lang/String;

    return-object v0
.end method

.method public getDataSignature()Ljava/lang/String;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->dataSignature:Ljava/lang/String;

    return-object v0
.end method

.method public getDeferredDeeplinkCallback()Lcom/tenjin/android/Callback;
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->deferredDeeplinkCallback:Lcom/tenjin/android/Callback;

    return-object v0
.end method

.method public getIntValue()I
    .locals 1

    .line 133
    iget v0, p0, Lcom/tenjin/android/model/EventName;->intValue:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getProductId()Ljava/lang/String;
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->productId:Ljava/lang/String;

    return-object v0
.end method

.method public getPurchaseData()Ljava/lang/String;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->purchaseData:Ljava/lang/String;

    return-object v0
.end method

.method public getQuantity()I
    .locals 1

    .line 145
    iget v0, p0, Lcom/tenjin/android/model/EventName;->quantity:I

    return v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->type:Ljava/lang/String;

    return-object v0
.end method

.method public getUnitPrice()D
    .locals 2

    .line 149
    iget-wide v0, p0, Lcom/tenjin/android/model/EventName;->unitPrice:D

    return-wide v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/tenjin/android/model/EventName;->value:Ljava/lang/String;

    return-object v0
.end method

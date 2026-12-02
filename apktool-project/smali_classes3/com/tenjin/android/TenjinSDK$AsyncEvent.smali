.class Lcom/tenjin/android/TenjinSDK$AsyncEvent;
.super Landroid/os/AsyncTask;
.source "TenjinSDK.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tenjin/android/TenjinSDK;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AsyncEvent"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private adImpressionData:Lorg/json/JSONObject;

.field private adRevenueAdNetwork:Ljava/lang/String;

.field private currencyCode:Ljava/lang/String;

.field private dataSignature:Ljava/lang/String;

.field private eventId:Ljava/lang/String;

.field private intValue:I

.field private name:Ljava/lang/String;

.field private postURL:Ljava/lang/String;

.field private productId:Ljava/lang/String;

.field private purchaseData:Ljava/lang/String;

.field private quantity:I

.field final synthetic this$0:Lcom/tenjin/android/TenjinSDK;

.field private type:Ljava/lang/String;

.field private unitPrice:D

.field private value:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;)V
    .locals 0

    .line 938
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string p1, "https://track.tenjin.com/v0/event"

    .line 924
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    const/4 p1, 0x0

    .line 927
    iput p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->intValue:I

    const-string p1, "eventName"

    .line 939
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    .line 940
    invoke-static {p2}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->eventId:Ljava/lang/String;

    .line 941
    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->name:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;I)V
    .locals 0

    .line 951
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string p1, "https://track.tenjin.com/v0/event"

    .line 924
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    const/4 p1, 0x0

    .line 927
    iput p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->intValue:I

    const-string p1, "eventNameIntValue"

    .line 952
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    .line 953
    invoke-static {p2, p3}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->eventId:Ljava/lang/String;

    .line 954
    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->name:Ljava/lang/String;

    .line 955
    iput p3, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->intValue:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;ILcom/tenjin/android/TenjinSDK$1;)V
    .locals 0

    .line 921
    invoke-direct {p0, p1, p2, p3}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Lcom/tenjin/android/TenjinSDK$1;)V
    .locals 0

    .line 921
    invoke-direct {p0, p1, p2}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 944
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string p1, "https://track.tenjin.com/v0/event"

    .line 924
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    const/4 p1, 0x0

    .line 927
    iput p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->intValue:I

    const-string p1, "eventNameValue"

    .line 945
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    .line 946
    invoke-static {p2, p3}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->eventId:Ljava/lang/String;

    .line 947
    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->name:Ljava/lang/String;

    .line 948
    iput-object p3, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->value:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;ID)V
    .locals 0

    .line 958
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string p1, "https://track.tenjin.com/v0/event"

    .line 924
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    const/4 p1, 0x0

    .line 927
    iput p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->intValue:I

    const-string p1, "eventNameTransaction"

    .line 959
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    .line 960
    invoke-static {p2, p3, p4, p5, p6}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;ID)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->eventId:Ljava/lang/String;

    const-string p1, "https://track.tenjin.com/v0/purchase"

    .line 961
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    .line 962
    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->productId:Ljava/lang/String;

    .line 963
    iput-object p3, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->currencyCode:Ljava/lang/String;

    .line 964
    iput p4, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->quantity:I

    .line 965
    iput-wide p5, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->unitPrice:D

    return-void
.end method

.method synthetic constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;IDLcom/tenjin/android/TenjinSDK$1;)V
    .locals 0

    .line 921
    invoke-direct/range {p0 .. p6}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;ID)V

    return-void
.end method

.method private constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 968
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string p1, "https://track.tenjin.com/v0/event"

    .line 924
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    const/4 p1, 0x0

    .line 927
    iput p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->intValue:I

    const-string p1, "eventNameTransactionData"

    .line 969
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    .line 970
    invoke-static/range {p2 .. p8}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->eventId:Ljava/lang/String;

    const-string p1, "https://track.tenjin.com/v0/purchase"

    .line 971
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    .line 972
    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->productId:Ljava/lang/String;

    .line 973
    iput-object p3, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->currencyCode:Ljava/lang/String;

    .line 974
    iput p4, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->quantity:I

    .line 975
    iput-wide p5, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->unitPrice:D

    .line 976
    iput-object p7, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->purchaseData:Ljava/lang/String;

    .line 977
    iput-object p8, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->dataSignature:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;Lcom/tenjin/android/TenjinSDK$1;)V
    .locals 0

    .line 921
    invoke-direct/range {p0 .. p8}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;Lcom/tenjin/android/TenjinSDK$1;)V
    .locals 0

    .line 921
    invoke-direct {p0, p1, p2, p3}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 6

    .line 980
    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const-string v0, "https://track.tenjin.com/v0/event"

    .line 924
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    const/4 v0, 0x0

    .line 927
    iput v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->intValue:I

    .line 981
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "applovin"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :sswitch_1
    const-string v0, "topon"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "admob"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_3
    const-string v0, "hyperbid"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_4
    const-string v0, "ironsource"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

    .line 1003
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    const-string v0, "https://track.tenjin.com/v0/ad_impression"

    .line 1004
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    goto :goto_2

    :cond_1
    const-string v0, "eventAdImpressionDataTopOn"

    .line 999
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    const-string v0, "https://track.tenjin.com/v0/ad_impressions/topon"

    .line 1000
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    goto :goto_2

    :cond_2
    const-string v0, "eventAdImpressionDataAdMob"

    .line 995
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    const-string v0, "https://track.tenjin.com/v0/ad_impressions/admob"

    .line 996
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    goto :goto_2

    :cond_3
    const-string v0, "eventAdImpressionDataHyperBid"

    .line 991
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    const-string v0, "https://track.tenjin.com/v0/ad_impressions/hyperbid"

    .line 992
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    goto :goto_2

    :cond_4
    const-string v0, "eventAdImpressionDataIronSource"

    .line 987
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    const-string v0, "https://track.tenjin.com/v0/ad_impressions/ironsource"

    .line 988
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    goto :goto_2

    :cond_5
    const-string v0, "eventAdImpressionDataAppLovin"

    .line 983
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    const-string v0, "https://track.tenjin.com/v0/ad_impressions/max"

    .line 984
    iput-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    .line 1006
    :goto_2
    iput-object p2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adRevenueAdNetwork:Ljava/lang/String;

    .line 1007
    invoke-static {p1}, Lcom/tenjin/android/TenjinSDK;->access$2100(Lcom/tenjin/android/TenjinSDK;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p3, p1}, Lcom/tenjin/android/model/EventKey;->getEventKey(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->eventId:Ljava/lang/String;

    .line 1008
    iput-object p3, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adImpressionData:Lorg/json/JSONObject;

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

.method synthetic constructor <init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Lorg/json/JSONObject;Lcom/tenjin/android/TenjinSDK$1;)V
    .locals 0

    .line 921
    invoke-direct {p0, p1, p2, p3}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;-><init>(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$3100(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;
    .locals 0

    .line 921
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->type:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;
    .locals 0

    .line 921
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->name:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;
    .locals 0

    .line 921
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->value:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3400(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)I
    .locals 0

    .line 921
    iget p0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->intValue:I

    return p0
.end method

.method static synthetic access$3500(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;
    .locals 0

    .line 921
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->productId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3600(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;
    .locals 0

    .line 921
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->currencyCode:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3700(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)I
    .locals 0

    .line 921
    iget p0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->quantity:I

    return p0
.end method

.method static synthetic access$3800(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)D
    .locals 2

    .line 921
    iget-wide v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->unitPrice:D

    return-wide v0
.end method

.method static synthetic access$3900(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;
    .locals 0

    .line 921
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->purchaseData:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Ljava/lang/String;
    .locals 0

    .line 921
    iget-object p0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->dataSignature:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;
    .locals 12

    const/4 p1, 0x0

    .line 1014
    :try_start_0
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->name:Ljava/lang/String;

    .line 1015
    iget-object v1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->name:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v0, ""

    .line 1018
    :cond_0
    iget-object v1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-static {v1}, Lcom/tenjin/android/TenjinSDK;->access$1600(Lcom/tenjin/android/TenjinSDK;)Ljava/util/Map;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    const-string v2, "event"

    .line 1020
    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1021
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->value:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    const-string v2, "value"

    if-nez v0, :cond_1

    :try_start_2
    iget v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->intValue:I

    if-eqz v0, :cond_1

    .line 1022
    iget v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->intValue:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1024
    :cond_1
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->value:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 1025
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->value:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1027
    :cond_2
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    const-string v2, "https://track.tenjin.com/v0/purchase"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "currency"

    .line 1028
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->currencyCode:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "product_id"

    .line 1029
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->productId:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "quantity"

    .line 1030
    iget v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->quantity:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "price"

    .line 1031
    iget-wide v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->unitPrice:D

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1032
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->dataSignature:Ljava/lang/String;

    if-eqz v0, :cond_3

    const-string v0, "signature"

    .line 1033
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->dataSignature:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1035
    :cond_3
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->purchaseData:Ljava/lang/String;

    if-eqz v0, :cond_4

    const-string v0, "receipt"

    .line 1036
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->purchaseData:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1041
    :cond_4
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adRevenueAdNetwork:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adImpressionData:Lorg/json/JSONObject;

    if-eqz v0, :cond_e

    .line 1045
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adRevenueAdNetwork:Ljava/lang/String;

    const/4 v2, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const-string v4, "topon"

    const-string v5, "hyperbid"

    const-string v6, "ironsource"

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, 0x1

    const-string v11, "admob"

    sparse-switch v3, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    :try_start_3
    const-string v3, "applovin"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v2, 0x0

    goto :goto_0

    :sswitch_1
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v2, 0x4

    goto :goto_0

    :sswitch_2
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v2, 0x3

    goto :goto_0

    :sswitch_3
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v2, 0x2

    goto :goto_0

    :sswitch_4
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    if-eqz v0, :cond_5

    const/4 v2, 0x1

    :cond_5
    :goto_0
    const-string v0, "revenue"

    const-string v3, "publisher_revenue"

    if-eqz v2, :cond_a

    if-eq v2, v10, :cond_9

    if-eq v2, v9, :cond_8

    if-eq v2, v8, :cond_7

    if-eq v2, v7, :cond_6

    .line 1067
    :try_start_4
    iget-object v4, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adRevenueAdNetwork:Ljava/lang/String;

    :cond_6
    move-object v0, v3

    goto :goto_1

    :cond_7
    const-string v0, "value_micros"

    move-object v4, v11

    goto :goto_1

    :cond_8
    move-object v0, v3

    move-object v4, v5

    goto :goto_1

    :cond_9
    move-object v4, v6

    goto :goto_1

    :cond_a
    const-string v4, "max"

    :goto_1
    const-string v2, "ad_revenue_mediation"

    .line 1071
    iget-object v3, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adRevenueAdNetwork:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 1076
    :try_start_5
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adRevenueAdNetwork:Ljava/lang/String;

    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-wide v5, 0x412e848000000000L    # 1000000.0

    if-eqz v2, :cond_b

    .line 1077
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adImpressionData:Lorg/json/JSONObject;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 1078
    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    div-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    goto :goto_2

    .line 1080
    :cond_b
    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adImpressionData:Lorg/json/JSONObject;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 1081
    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    mul-double v7, v7, v5

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    .line 1084
    :goto_2
    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v3}, Ljava/text/DecimalFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v3

    .line 1085
    move-object v5, v3

    check-cast v5, Ljava/text/DecimalFormat;

    const-string v6, "################################################.###########################################"

    invoke-virtual {v5, v6}, Ljava/text/DecimalFormat;->applyPattern(Ljava/lang/String;)V

    .line 1086
    invoke-virtual {v3, v2}, Ljava/text/NumberFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_c

    .line 1088
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "[publisher_revenue_decimal]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1090
    :cond_c
    invoke-virtual {v3, v0}, Ljava/text/NumberFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 1092
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "[publisher_revenue_micro]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 1095
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1097
    :cond_d
    :goto_3
    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adImpressionData:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 1098
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    .line 1099
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1100
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->adImpressionData:Lorg/json/JSONObject;

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_e
    const-string v0, "Authorization"

    .line 1104
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Basic "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-static {v3}, Lcom/tenjin/android/TenjinSDK;->access$800(Lcom/tenjin/android/TenjinSDK;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const/16 v4, 0xa

    invoke-static {v3, v4}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1105
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 1106
    invoke-interface {v3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1108
    new-instance v0, Lcom/tenjin/android/HttpConnection;

    invoke-direct {v0}, Lcom/tenjin/android/HttpConnection;-><init>()V

    iget-object v2, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->postURL:Ljava/lang/String;

    invoke-virtual {v0, v2, v1, v3}, Lcom/tenjin/android/HttpConnection;->connect(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Z

    move-result v0

    .line 1109
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    return-object p1

    :catch_1
    move-exception v0

    .line 1114
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1116
    :catch_2
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3746d91d -> :sswitch_4
        -0x6d068ef -> :sswitch_3
        0x58603fd -> :sswitch_2
        0x696cdf4 -> :sswitch_1
        0x4650da37 -> :sswitch_0
    .end sparse-switch
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 921
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 1

    .line 1121
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1122
    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->eventId:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/tenjin/android/TenjinSDK;->access$1000(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;)Z

    .line 1123
    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    iget-object v0, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->eventId:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/tenjin/android/TenjinSDK;->access$2200(Lcom/tenjin/android/TenjinSDK;Ljava/lang/String;)Z

    goto :goto_0

    .line 1125
    :cond_0
    iget-object p1, p0, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->this$0:Lcom/tenjin/android/TenjinSDK;

    invoke-static {p1, p0}, Lcom/tenjin/android/TenjinSDK;->access$2300(Lcom/tenjin/android/TenjinSDK;Lcom/tenjin/android/TenjinSDK$AsyncEvent;)Z

    :goto_0
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 921
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/tenjin/android/TenjinSDK$AsyncEvent;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method

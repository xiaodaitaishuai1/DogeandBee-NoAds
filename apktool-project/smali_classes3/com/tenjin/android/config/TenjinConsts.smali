.class public Lcom/tenjin/android/config/TenjinConsts;
.super Ljava/lang/Object;
.source "TenjinConsts.java"


# static fields
.field public static final AD_NETWORK_ADMOB:Ljava/lang/String; = "admob"

.field public static final AD_NETWORK_APPLOVIN:Ljava/lang/String; = "applovin"

.field public static final AD_NETWORK_HYPERBID:Ljava/lang/String; = "hyperbid"

.field public static final AD_NETWORK_IRONSOURCE:Ljava/lang/String; = "ironsource"

.field public static final AD_NETWORK_TOPON:Ljava/lang/String; = "topon"

.field public static final ANALYTICS_INSTALLATION_ID:Ljava/lang/String; = "analyticsInstallationId"

.field public static final ATTR_PARAM_ADVERTISING_ID:Ljava/lang/String; = "advertising_id"

.field public static final ATTR_PARAM_AD_NETWORK:Ljava/lang/String; = "ad_network"

.field public static final ATTR_PARAM_CAMPAIGN_ID:Ljava/lang/String; = "campaign_id"

.field public static final ATTR_PARAM_CAMPAIGN_NAME:Ljava/lang/String; = "campaign_name"

.field public static final CUR_SET:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final CUR_VALUES:[Ljava/lang/String;

.field public static final DEVICE_ALL_PARAMS:[Ljava/lang/String;

.field public static final DEV_SDK_VERSION:Ljava/lang/String; = "8.8008.88"

.field public static final EVENT_AD_IMPRESSION_DATA:Ljava/lang/String; = "eventAdImpressionData"

.field public static final EVENT_AD_IMPRESSION_DATA_ADMOB:Ljava/lang/String; = "eventAdImpressionDataAdMob"

.field public static final EVENT_AD_IMPRESSION_DATA_APPLOVIN:Ljava/lang/String; = "eventAdImpressionDataAppLovin"

.field public static final EVENT_AD_IMPRESSION_DATA_HYPERBID:Ljava/lang/String; = "eventAdImpressionDataHyperBid"

.field public static final EVENT_AD_IMPRESSION_DATA_IRONSOURCE:Ljava/lang/String; = "eventAdImpressionDataIronSource"

.field public static final EVENT_AD_IMPRESSION_DATA_TOPON:Ljava/lang/String; = "eventAdImpressionDataTopOn"

.field public static final EVENT_GET_ATTRIBUTION_INFO:Ljava/lang/String; = "eventGetAttributionInfo"

.field public static final EVENT_GET_DEEP_LINK:Ljava/lang/String; = "eventGetDeeplink"

.field public static final EVENT_NAME:Ljava/lang/String; = "eventName"

.field public static final EVENT_NAME_INT_VALUE:Ljava/lang/String; = "eventNameIntValue"

.field public static final EVENT_NAME_TRANSACTION:Ljava/lang/String; = "eventNameTransaction"

.field public static final EVENT_NAME_TRANSACTION_DATA:Ljava/lang/String; = "eventNameTransactionData"

.field public static final EVENT_NAME_VALUE:Ljava/lang/String; = "eventNameValue"

.field public static final FIRST_LAUNCH_KEY:Ljava/lang/String; = "tenjinFirstLaunchKey"

.field public static final GOOGLE_INSTALL_REFERRAL_KEY:Ljava/lang/String; = "tenjinGoogleInstallReferrer"

.field public static final HUAWEI_INSTALL_REFERRAL_KEY:Ljava/lang/String; = "tenjinHuaweiInstallReferrer"

.field public static final INSTALL_CLICK_TS_SUFFIX:Ljava/lang/String; = "ClickTs"

.field public static final INSTALL_INSTALL_TS_SUFFIX:Ljava/lang/String; = "InstallTs"

.field public static final INSTALL_PREFERENCE:Ljava/lang/String; = "tenjinInstallPreferences"

.field public static final LOG_TAG:Ljava/lang/String; = "TenjinSDK"

.field public static final MAX_WAIT:D = 3600.0

.field public static REFERRAL_PARAMS:[Ljava/lang/String; = null

.field public static final REFERRAL_SENT_KEY:Ljava/lang/String; = "tenjinInstallReferrerSent"

.field public static final REFERRER_PARAM:Ljava/lang/String; = "referrer"

.field public static final REFERRER_PARAM_CLICK_SUFFIX:Ljava/lang/String; = "_click_ts"

.field public static final REFERRER_PARAM_HUAWEI:Ljava/lang/String; = "huawei_referrer"

.field public static final REFERRER_PARAM_INSTALL_SUFFIX:Ljava/lang/String; = "_install_ts"

.field public static final REQUEST_CONVERSION_UPDATE:Ljava/lang/String; = "requestConversionUpdate"

.field public static REQUIRED_PARAMS:[Ljava/lang/String; = null

.field public static final TENJIN_APP_STORE_META_NAME:Ljava/lang/String; = "TENJIN_APP_STORE"

.field public static final TENJIN_REFERENCE_ID:Ljava/lang/String; = "tenjinReferenceId"

.field public static final adRevenueAdMobURL:Ljava/lang/String; = "https://track.tenjin.com/v0/ad_impressions/admob"

.field public static final adRevenueAppLovinURL:Ljava/lang/String; = "https://track.tenjin.com/v0/ad_impressions/max"

.field public static final adRevenueHyperBidURL:Ljava/lang/String; = "https://track.tenjin.com/v0/ad_impressions/hyperbid"

.field public static final adRevenueIronSourceURL:Ljava/lang/String; = "https://track.tenjin.com/v0/ad_impressions/ironsource"

.field public static final adRevenueTopOnURL:Ljava/lang/String; = "https://track.tenjin.com/v0/ad_impressions/topon"

.field public static final adRevenueURL:Ljava/lang/String; = "https://track.tenjin.com/v0/ad_impression"

.field public static final conversionURL:Ljava/lang/String; = "https://track.tenjin.com/v0/conversion-values"

.field public static final eventUrl:Ljava/lang/String; = "https://track.tenjin.com/v0/event"

.field public static final purchaseURL:Ljava/lang/String; = "https://track.tenjin.com/v0/purchase"

.field public static final sdkVersion:Ljava/lang/String; = "1.12.16"

.field public static final userUrl:Ljava/lang/String; = "https://track.tenjin.com/v0/user"


# direct methods
.method static constructor <clinit>()V
    .locals 164

    const-string v0, "app_version"

    const-string v1, "app_subversion"

    const-string v2, "bundle_id"

    const-string v3, "platform"

    const-string v4, "sdk_version"

    const-string v5, "sent_at"

    const-string v6, "session_id"

    const-string v7, "analytics_installation_id"

    const-string v8, "product_id"

    const-string v9, "currency"

    const-string v10, "quantity"

    const-string v11, "price"

    const-string v12, "transaction_id"

    const-string v13, "receipt"

    const-string v14, "signature"

    const-string v15, "event"

    const-string v16, "value"

    .line 8
    filled-new-array/range {v0 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tenjin/android/config/TenjinConsts;->REQUIRED_PARAMS:[Ljava/lang/String;

    const-string v1, "referrer"

    const-string v2, "referrer_click_ts"

    const-string v3, "referrer_install_ts"

    const-string v4, "referrer_load_time"

    const-string v5, "broadcast_referrer"

    const-string v6, "broadcast_referrer_load_time"

    .line 28
    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tenjin/android/config/TenjinConsts;->REFERRAL_PARAMS:[Ljava/lang/String;

    const-string v1, "device"

    const-string v2, "build_id"

    const-string v3, "device_info"

    const-string v4, "screen_width"

    const-string v5, "screen_height"

    const-string v6, "device_model"

    const-string v7, "screen_width"

    const-string v8, "screen_height"

    const-string v9, "device_manufacturer"

    const-string v10, "device_model"

    const-string v11, "device_brand"

    const-string v12, "device_product"

    .line 37
    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tenjin/android/config/TenjinConsts;->DEVICE_ALL_PARAMS:[Ljava/lang/String;

    const-string v1, "AED"

    const-string v2, "AFN"

    const-string v3, "ALL"

    const-string v4, "AMD"

    const-string v5, "ANG"

    const-string v6, "AOA"

    const-string v7, "ARS"

    const-string v8, "AUD"

    const-string v9, "AWG"

    const-string v10, "AZN"

    const-string v11, "BAM"

    const-string v12, "BBD"

    const-string v13, "BDT"

    const-string v14, "BGN"

    const-string v15, "BHD"

    const-string v16, "BIF"

    const-string v17, "BMD"

    const-string v18, "BND"

    const-string v19, "BOB"

    const-string v20, "BRL"

    const-string v21, "BSD"

    const-string v22, "BTN"

    const-string v23, "BWP"

    const-string v24, "BYR"

    const-string v25, "BZD"

    const-string v26, "CAD"

    const-string v27, "CDF"

    const-string v28, "CHF"

    const-string v29, "CLP"

    const-string v30, "CNY"

    const-string v31, "COP"

    const-string v32, "CRC"

    const-string v33, "CUC"

    const-string v34, "CUP"

    const-string v35, "CVE"

    const-string v36, "CZK"

    const-string v37, "DJF"

    const-string v38, "DKK"

    const-string v39, "DOP"

    const-string v40, "DZD"

    const-string v41, "EGP"

    const-string v42, "ERN"

    const-string v43, "ETB"

    const-string v44, "EUR"

    const-string v45, "FJD"

    const-string v46, "FKP"

    const-string v47, "GBP"

    const-string v48, "GEL"

    const-string v49, "GGP"

    const-string v50, "GHS"

    const-string v51, "GIP"

    const-string v52, "GMD"

    const-string v53, "GNF"

    const-string v54, "GTQ"

    const-string v55, "GYD"

    const-string v56, "HKD"

    const-string v57, "HNL"

    const-string v58, "HRK"

    const-string v59, "HTG"

    const-string v60, "HUF"

    const-string v61, "IDR"

    const-string v62, "ILS"

    const-string v63, "IMP"

    const-string v64, "INR"

    const-string v65, "IQD"

    const-string v66, "IRR"

    const-string v67, "ISK"

    const-string v68, "JEP"

    const-string v69, "JMD"

    const-string v70, "JOD"

    const-string v71, "JPY"

    const-string v72, "KES"

    const-string v73, "KGS"

    const-string v74, "KHR"

    const-string v75, "KMF"

    const-string v76, "KPW"

    const-string v77, "KRW"

    const-string v78, "KWD"

    const-string v79, "KYD"

    const-string v80, "KZT"

    const-string v81, "LAK"

    const-string v82, "LBP"

    const-string v83, "LKR"

    const-string v84, "LRD"

    const-string v85, "LSL"

    const-string v86, "LTL"

    const-string v87, "LYD"

    const-string v88, "MAD"

    const-string v89, "MDL"

    const-string v90, "MGA"

    const-string v91, "MKD"

    const-string v92, "MMK"

    const-string v93, "MNT"

    const-string v94, "MOP"

    const-string v95, "MRO"

    const-string v96, "MUR"

    const-string v97, "MVR"

    const-string v98, "MWK"

    const-string v99, "MXN"

    const-string v100, "MYR"

    const-string v101, "MZN"

    const-string v102, "NAD"

    const-string v103, "NGN"

    const-string v104, "NIO"

    const-string v105, "NOK"

    const-string v106, "NPR"

    const-string v107, "NZD"

    const-string v108, "OMR"

    const-string v109, "PAB"

    const-string v110, "PEN"

    const-string v111, "PGK"

    const-string v112, "PHP"

    const-string v113, "PKR"

    const-string v114, "PLN"

    const-string v115, "PYG"

    const-string v116, "QAR"

    const-string v117, "RON"

    const-string v118, "RSD"

    const-string v119, "RUB"

    const-string v120, "RWF"

    const-string v121, "SAR"

    const-string v122, "SBD"

    const-string v123, "SCR"

    const-string v124, "SDG"

    const-string v125, "SEK"

    const-string v126, "SGD"

    const-string v127, "SHP"

    const-string v128, "SLL"

    const-string v129, "SOS"

    const-string v130, "SPL"

    const-string v131, "SRD"

    const-string v132, "STD"

    const-string v133, "SVC"

    const-string v134, "SYP"

    const-string v135, "SZL"

    const-string v136, "THB"

    const-string v137, "TJS"

    const-string v138, "TMT"

    const-string v139, "TND"

    const-string v140, "TOP"

    const-string v141, "TRY"

    const-string v142, "TTD"

    const-string v143, "TVD"

    const-string v144, "TWD"

    const-string v145, "TZS"

    const-string v146, "UAH"

    const-string v147, "UGX"

    const-string v148, "USD"

    const-string v149, "UYU"

    const-string v150, "UZS"

    const-string v151, "VEF"

    const-string v152, "VND"

    const-string v153, "VUV"

    const-string v154, "WST"

    const-string v155, "XAF"

    const-string v156, "XCD"

    const-string v157, "XDR"

    const-string v158, "XOF"

    const-string v159, "XPF"

    const-string v160, "YER"

    const-string v161, "ZAR"

    const-string v162, "ZMW"

    const-string v163, "ZWD"

    .line 52
    filled-new-array/range {v1 .. v163}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/tenjin/android/config/TenjinConsts;->CUR_VALUES:[Ljava/lang/String;

    .line 53
    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Lcom/tenjin/android/config/TenjinConsts;->CUR_VALUES:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/tenjin/android/config/TenjinConsts;->CUR_SET:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.class public Lcom/unity3d/player/TenjinAnalysis;
.super Ljava/lang/Object;
.source "TenjinAnalysis.java"


# static fields
.field private static final API_KEY:Ljava/lang/String; = "QAAEGKS6RVAZYK9UKZL6XFZOMDMWJWAU"

.field private static sTenjinInstance:Lcom/tenjin/android/TenjinSDK;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static init(Landroid/content/Context;)V
    .locals 1

    const-string v0, "QAAEGKS6RVAZYK9UKZL6XFZOMDMWJWAU"

    .line 19
    invoke-static {p0, v0}, Lcom/tenjin/android/TenjinSDK;->getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/tenjin/android/TenjinSDK;

    move-result-object p0

    sput-object p0, Lcom/unity3d/player/TenjinAnalysis;->sTenjinInstance:Lcom/tenjin/android/TenjinSDK;

    .line 20
    sget-object v0, Lcom/tenjin/android/TenjinSDK$AppStoreType;->googleplay:Lcom/tenjin/android/TenjinSDK$AppStoreType;

    invoke-virtual {p0, v0}, Lcom/tenjin/android/TenjinSDK;->setAppStore(Lcom/tenjin/android/TenjinSDK$AppStoreType;)V

    .line 21
    sget-object p0, Lcom/unity3d/player/TenjinAnalysis;->sTenjinInstance:Lcom/tenjin/android/TenjinSDK;

    invoke-virtual {p0}, Lcom/tenjin/android/TenjinSDK;->connect()V

    return-void
.end method

.method public static postMessage(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 30
    sget-object v0, Lcom/unity3d/player/TenjinAnalysis;->sTenjinInstance:Lcom/tenjin/android/TenjinSDK;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/tenjin/android/TenjinSDK;->eventWithName(Ljava/lang/String;)V

    return-void
.end method

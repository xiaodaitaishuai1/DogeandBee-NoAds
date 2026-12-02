.class public Lcom/tenjin/android/utils/TenjinStartup;
.super Ljava/lang/Object;
.source "TenjinStartup.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tenjin/android/utils/TenjinStartup$PlatformParameterWrapper;,
        Lcom/tenjin/android/utils/TenjinStartup$StartupCallback;
    }
.end annotation


# instance fields
.field private final attribution:Lcom/tenjin/android/params/AttributionParams;

.field public callback:Lcom/tenjin/android/utils/TenjinStartup$StartupCallback;

.field private final context:Landroid/content/Context;

.field private final startupComplete:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/tenjin/android/store/DataStore;)V
    .locals 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/tenjin/android/utils/TenjinStartup;->startupComplete:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 20
    iput-object p1, p0, Lcom/tenjin/android/utils/TenjinStartup;->context:Landroid/content/Context;

    .line 21
    new-instance v0, Lcom/tenjin/android/params/AttributionParams;

    invoke-direct {v0, p1, p2}, Lcom/tenjin/android/params/AttributionParams;-><init>(Landroid/content/Context;Lcom/tenjin/android/store/DataStore;)V

    iput-object v0, p0, Lcom/tenjin/android/utils/TenjinStartup;->attribution:Lcom/tenjin/android/params/AttributionParams;

    return-void
.end method

.method static synthetic access$100(Lcom/tenjin/android/utils/TenjinStartup;)Lcom/tenjin/android/params/AttributionParams;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/tenjin/android/utils/TenjinStartup;->attribution:Lcom/tenjin/android/params/AttributionParams;

    return-object p0
.end method

.method static synthetic access$200(Lcom/tenjin/android/utils/TenjinStartup;)Landroid/content/Context;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/tenjin/android/utils/TenjinStartup;->context:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public completed()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/tenjin/android/utils/TenjinStartup;->startupComplete:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method public doStartup()V
    .locals 5

    const-string v0, "TenjinStartup"

    .line 25
    new-instance v1, Lcom/tenjin/android/utils/TenjinStartup$PlatformParameterWrapper;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/tenjin/android/utils/TenjinStartup$PlatformParameterWrapper;-><init>(Lcom/tenjin/android/utils/TenjinStartup;Lcom/tenjin/android/utils/TenjinStartup$1;)V

    .line 27
    new-instance v2, Lcom/tenjin/android/utils/TenjinStartup$1;

    invoke-direct {v2, p0}, Lcom/tenjin/android/utils/TenjinStartup$1;-><init>(Lcom/tenjin/android/utils/TenjinStartup;)V

    .line 35
    new-instance v3, Lcom/tenjin/android/utils/TenjinStartup$2;

    invoke-direct {v3, p0, v1}, Lcom/tenjin/android/utils/TenjinStartup$2;-><init>(Lcom/tenjin/android/utils/TenjinStartup;Lcom/tenjin/android/utils/TenjinStartup$PlatformParameterWrapper;)V

    .line 49
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 50
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 52
    invoke-virtual {v3}, Ljava/lang/Thread;->join()V

    .line 53
    invoke-virtual {v2}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 55
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error on retrieving ad id + referral "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const-string v2, "Set complete"

    .line 58
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    iget-object v0, p0, Lcom/tenjin/android/utils/TenjinStartup;->startupComplete:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 61
    iget-object v0, p0, Lcom/tenjin/android/utils/TenjinStartup;->callback:Lcom/tenjin/android/utils/TenjinStartup$StartupCallback;

    if-eqz v0, :cond_0

    .line 62
    iget-object v2, p0, Lcom/tenjin/android/utils/TenjinStartup;->attribution:Lcom/tenjin/android/params/AttributionParams;

    invoke-virtual {v1}, Lcom/tenjin/android/utils/TenjinStartup$PlatformParameterWrapper;->getParams()Lcom/tenjin/android/params/PlatformParams;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Lcom/tenjin/android/utils/TenjinStartup$StartupCallback;->onStartupComplete(Lcom/tenjin/android/params/AttributionParams;Lcom/tenjin/android/params/PlatformParams;)V

    :cond_0
    return-void
.end method

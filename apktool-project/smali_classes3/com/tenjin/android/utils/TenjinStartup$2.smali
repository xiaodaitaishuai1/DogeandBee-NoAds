.class Lcom/tenjin/android/utils/TenjinStartup$2;
.super Ljava/lang/Thread;
.source "TenjinStartup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tenjin/android/utils/TenjinStartup;->doStartup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tenjin/android/utils/TenjinStartup;

.field final synthetic val$wrapper:Lcom/tenjin/android/utils/TenjinStartup$PlatformParameterWrapper;


# direct methods
.method constructor <init>(Lcom/tenjin/android/utils/TenjinStartup;Lcom/tenjin/android/utils/TenjinStartup$PlatformParameterWrapper;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/tenjin/android/utils/TenjinStartup$2;->this$0:Lcom/tenjin/android/utils/TenjinStartup;

    iput-object p2, p0, Lcom/tenjin/android/utils/TenjinStartup$2;->val$wrapper:Lcom/tenjin/android/utils/TenjinStartup$PlatformParameterWrapper;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "TenjinStartup"

    const-string v1, "Starting advertising id retrieval"

    .line 38
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    :try_start_0
    iget-object v1, p0, Lcom/tenjin/android/utils/TenjinStartup$2;->val$wrapper:Lcom/tenjin/android/utils/TenjinStartup$PlatformParameterWrapper;

    iget-object v2, p0, Lcom/tenjin/android/utils/TenjinStartup$2;->this$0:Lcom/tenjin/android/utils/TenjinStartup;

    invoke-static {v2}, Lcom/tenjin/android/utils/TenjinStartup;->access$200(Lcom/tenjin/android/utils/TenjinStartup;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/tenjin/android/params/PlatformParams;->GetParamsForPlatform(Landroid/content/Context;)Lcom/tenjin/android/params/PlatformParams;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/tenjin/android/utils/TenjinStartup$PlatformParameterWrapper;->setParams(Lcom/tenjin/android/params/PlatformParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 42
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const-string v1, "Completed advertising id retrieval"

    .line 44
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

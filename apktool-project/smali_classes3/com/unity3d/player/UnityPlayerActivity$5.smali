.class Lcom/unity3d/player/UnityPlayerActivity$5;
.super Ljava/lang/Object;
.source "UnityPlayerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unity3d/player/UnityPlayerActivity;->postMessage_PYH(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/unity3d/player/UnityPlayerActivity;

.field final synthetic val$event_name:Ljava/lang/String;

.field final synthetic val$event_page:Ljava/lang/String;

.field final synthetic val$event_type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/unity3d/player/UnityPlayerActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 389
    iput-object p1, p0, Lcom/unity3d/player/UnityPlayerActivity$5;->this$0:Lcom/unity3d/player/UnityPlayerActivity;

    iput-object p2, p0, Lcom/unity3d/player/UnityPlayerActivity$5;->val$event_page:Ljava/lang/String;

    iput-object p3, p0, Lcom/unity3d/player/UnityPlayerActivity$5;->val$event_type:Ljava/lang/String;

    iput-object p4, p0, Lcom/unity3d/player/UnityPlayerActivity$5;->val$event_name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 392
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 393
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayerActivity$5;->val$event_page:Ljava/lang/String;

    const-string v2, "location"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 394
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayerActivity$5;->val$event_type:Ljava/lang/String;

    const-string v2, "type"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayerActivity$5;->val$event_name:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/unity3d/player/TenjinAnalysis;->postMessage(Ljava/lang/String;Ljava/util/Map;)V

    .line 397
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayerActivity$5;->val$event_name:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/unity3d/player/FireBaseAnalysis;->postMessage(Ljava/lang/String;Ljava/util/Map;)V

    .line 398
    iget-object v1, p0, Lcom/unity3d/player/UnityPlayerActivity$5;->val$event_name:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/unity3d/player/FlurryAnalysis;->postMessage(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

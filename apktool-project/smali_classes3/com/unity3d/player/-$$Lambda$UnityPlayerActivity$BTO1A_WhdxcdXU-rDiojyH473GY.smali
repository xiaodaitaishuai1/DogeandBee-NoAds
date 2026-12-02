.class public final synthetic Lcom/unity3d/player/-$$Lambda$UnityPlayerActivity$BTO1A_WhdxcdXU-rDiojyH473GY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# instance fields
.field public final synthetic f$0:Lcom/unity3d/player/UnityPlayerActivity;

.field public final synthetic f$1:Lcom/google/android/play/core/appupdate/AppUpdateManager;


# direct methods
.method public synthetic constructor <init>(Lcom/unity3d/player/UnityPlayerActivity;Lcom/google/android/play/core/appupdate/AppUpdateManager;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/-$$Lambda$UnityPlayerActivity$BTO1A_WhdxcdXU-rDiojyH473GY;->f$0:Lcom/unity3d/player/UnityPlayerActivity;

    iput-object p2, p0, Lcom/unity3d/player/-$$Lambda$UnityPlayerActivity$BTO1A_WhdxcdXU-rDiojyH473GY;->f$1:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lcom/unity3d/player/-$$Lambda$UnityPlayerActivity$BTO1A_WhdxcdXU-rDiojyH473GY;->f$0:Lcom/unity3d/player/UnityPlayerActivity;

    iget-object v1, p0, Lcom/unity3d/player/-$$Lambda$UnityPlayerActivity$BTO1A_WhdxcdXU-rDiojyH473GY;->f$1:Lcom/google/android/play/core/appupdate/AppUpdateManager;

    check-cast p1, Lcom/google/android/play/core/appupdate/AppUpdateInfo;

    invoke-virtual {v0, v1, p1}, Lcom/unity3d/player/UnityPlayerActivity;->lambda$onCreate$0$UnityPlayerActivity(Lcom/google/android/play/core/appupdate/AppUpdateManager;Lcom/google/android/play/core/appupdate/AppUpdateInfo;)V

    return-void
.end method

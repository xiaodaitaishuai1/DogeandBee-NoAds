.class public Lcom/flurry/android/FlurryAgent$UserProperties;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/android/FlurryAgent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UserProperties"
.end annotation


# static fields
.field public static final PROPERTY_CURRENCY_PREFERENCE:Ljava/lang/String; = "Flurry.CurrencyPreference"

.field public static final PROPERTY_PURCHASER:Ljava/lang/String; = "Flurry.Purchaser"

.field public static final PROPERTY_REGISTERED_USER:Ljava/lang/String; = "Flurry.RegisteredUser"

.field public static final PROPERTY_SUBSCRIBER:Ljava/lang/String; = "Flurry.Subscriber"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1074
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1151
    invoke-static {}, Lcom/flurry/android/FlurryAgent;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1155
    :cond_0
    invoke-static {}, Lcom/flurry/sdk/a;->a()Lcom/flurry/sdk/a;

    move-result-object v0

    .line 3888
    sget-object v1, Lcom/flurry/sdk/a;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "FlurryAgentImpl"

    const-string p1, "Invalid call to UserProperties.add. Flurry is not initialized"

    .line 3747
    invoke-static {p0, p1}, Lcom/flurry/sdk/cy;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 3751
    :cond_1
    new-instance v1, Lcom/flurry/sdk/a$19;

    invoke-direct {v1, v0, p0, p1}, Lcom/flurry/sdk/a$19;-><init>(Lcom/flurry/sdk/a;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/a;->runAsync(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static add(Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1166
    invoke-static {}, Lcom/flurry/android/FlurryAgent;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1170
    :cond_0
    invoke-static {}, Lcom/flurry/sdk/a;->a()Lcom/flurry/sdk/a;

    move-result-object v0

    .line 4888
    sget-object v1, Lcom/flurry/sdk/a;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "FlurryAgentImpl"

    const-string p1, "Invalid call to UserProperties.add. Flurry is not initialized"

    .line 4762
    invoke-static {p0, p1}, Lcom/flurry/sdk/cy;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 4766
    :cond_1
    new-instance v1, Lcom/flurry/sdk/a$20;

    invoke-direct {v1, v0, p0, p1}, Lcom/flurry/sdk/a$20;-><init>(Lcom/flurry/sdk/a;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/a;->runAsync(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static flag(Ljava/lang/String;)V
    .locals 2

    .line 1223
    invoke-static {}, Lcom/flurry/android/FlurryAgent;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1227
    :cond_0
    invoke-static {}, Lcom/flurry/sdk/a;->a()Lcom/flurry/sdk/a;

    move-result-object v0

    .line 8888
    sget-object v1, Lcom/flurry/sdk/a;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "FlurryAgentImpl"

    const-string v0, "Invalid call to UserProperties.flag. Flurry is not initialized"

    .line 8852
    invoke-static {p0, v0}, Lcom/flurry/sdk/cy;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 8856
    :cond_1
    new-instance v1, Lcom/flurry/sdk/a$27;

    invoke-direct {v1, v0, p0}, Lcom/flurry/sdk/a$27;-><init>(Lcom/flurry/sdk/a;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/a;->runAsync(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static remove(Ljava/lang/String;)V
    .locals 2

    .line 1209
    invoke-static {}, Lcom/flurry/android/FlurryAgent;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1213
    :cond_0
    invoke-static {}, Lcom/flurry/sdk/a;->a()Lcom/flurry/sdk/a;

    move-result-object v0

    .line 7888
    sget-object v1, Lcom/flurry/sdk/a;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "FlurryAgentImpl"

    const-string v0, "Invalid call to UserProperties.remove. Flurry is not initialized"

    .line 7807
    invoke-static {p0, v0}, Lcom/flurry/sdk/cy;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 7811
    :cond_1
    new-instance v1, Lcom/flurry/sdk/a$24;

    invoke-direct {v1, v0, p0}, Lcom/flurry/sdk/a$24;-><init>(Lcom/flurry/sdk/a;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/a;->runAsync(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static remove(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1181
    invoke-static {}, Lcom/flurry/android/FlurryAgent;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1185
    :cond_0
    invoke-static {}, Lcom/flurry/sdk/a;->a()Lcom/flurry/sdk/a;

    move-result-object v0

    .line 5888
    sget-object v1, Lcom/flurry/sdk/a;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "FlurryAgentImpl"

    const-string p1, "Invalid call to UserProperties.remove. Flurry is not initialized"

    .line 5777
    invoke-static {p0, p1}, Lcom/flurry/sdk/cy;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 5781
    :cond_1
    new-instance v1, Lcom/flurry/sdk/a$21;

    invoke-direct {v1, v0, p0, p1}, Lcom/flurry/sdk/a$21;-><init>(Lcom/flurry/sdk/a;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/a;->runAsync(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static remove(Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1196
    invoke-static {}, Lcom/flurry/android/FlurryAgent;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1200
    :cond_0
    invoke-static {}, Lcom/flurry/sdk/a;->a()Lcom/flurry/sdk/a;

    move-result-object v0

    .line 6888
    sget-object v1, Lcom/flurry/sdk/a;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "FlurryAgentImpl"

    const-string p1, "Invalid call to UserProperties.remove. Flurry is not initialized"

    .line 6792
    invoke-static {p0, p1}, Lcom/flurry/sdk/cy;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 6796
    :cond_1
    new-instance v1, Lcom/flurry/sdk/a$22;

    invoke-direct {v1, v0, p0, p1}, Lcom/flurry/sdk/a$22;-><init>(Lcom/flurry/sdk/a;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/a;->runAsync(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static set(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1121
    invoke-static {}, Lcom/flurry/android/FlurryAgent;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1125
    :cond_0
    invoke-static {}, Lcom/flurry/sdk/a;->a()Lcom/flurry/sdk/a;

    move-result-object v0

    .line 1888
    sget-object v1, Lcom/flurry/sdk/a;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "FlurryAgentImpl"

    const-string p1, "Invalid call to UserProperties.set. Flurry is not initialized"

    .line 1717
    invoke-static {p0, p1}, Lcom/flurry/sdk/cy;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1721
    :cond_1
    new-instance v1, Lcom/flurry/sdk/a$17;

    invoke-direct {v1, v0, p0, p1}, Lcom/flurry/sdk/a$17;-><init>(Lcom/flurry/sdk/a;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/a;->runAsync(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static set(Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1136
    invoke-static {}, Lcom/flurry/android/FlurryAgent;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1140
    :cond_0
    invoke-static {}, Lcom/flurry/sdk/a;->a()Lcom/flurry/sdk/a;

    move-result-object v0

    .line 2888
    sget-object v1, Lcom/flurry/sdk/a;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "FlurryAgentImpl"

    const-string p1, "Invalid call to UserProperties.set. Flurry is not initialized"

    .line 2732
    invoke-static {p0, p1}, Lcom/flurry/sdk/cy;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 2736
    :cond_1
    new-instance v1, Lcom/flurry/sdk/a$18;

    invoke-direct {v1, v0, p0, p1}, Lcom/flurry/sdk/a$18;-><init>(Lcom/flurry/sdk/a;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lcom/flurry/sdk/a;->runAsync(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

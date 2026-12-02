.class public abstract Lcom/tenjin/android/params/base/AParamProvider;
.super Ljava/lang/Object;
.source "AParamProvider.java"

# interfaces
.implements Lcom/tenjin/android/params/base/ParamProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p0, v0}, Lcom/tenjin/android/params/base/AParamProvider;->apply(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

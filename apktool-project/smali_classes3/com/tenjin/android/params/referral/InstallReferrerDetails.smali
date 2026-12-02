.class public Lcom/tenjin/android/params/referral/InstallReferrerDetails;
.super Ljava/lang/Object;
.source "InstallReferrerDetails.java"


# instance fields
.field clickTimestamp:J

.field installTimestamp:J

.field url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;JJ)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->url:Ljava/lang/String;

    .line 10
    iput-wide p2, p0, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->installTimestamp:J

    .line 11
    iput-wide p4, p0, Lcom/tenjin/android/params/referral/InstallReferrerDetails;->clickTimestamp:J

    return-void
.end method

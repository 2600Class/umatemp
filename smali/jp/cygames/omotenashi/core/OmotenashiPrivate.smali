###### Class jp.cygames.omotenashi.core.OmotenashiPrivate (jp.cygames.omotenashi.core.OmotenashiPrivate)
.class public final Ljp/cygames/omotenashi/core/OmotenashiPrivate;
.super Ljava/lang/Object;
.source "OmotenashiPrivate.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearDebugInfo()V
    .registers 0

    return-void
.end method

.method public static getDebugRequestTimeoutMsec()I
    .registers 1

    const/4 v0, 0x0

    return v0
.end method

.method public static setDebugRequestTimeoutMsec(I)V
    .registers 1

    return-void
.end method

###### Class com.google.android.gms.internal.p002firebaseauthapi.zzbc (com.google.android.gms.internal.firebase-auth-api.zzbc)
.class public final Lcom/google/android/gms/internal/firebase-auth-api/zzbc;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static zza(JJ)J
    .registers 14

    add-long v0, p0, p2

    xor-long v2, p0, p2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    const/4 v6, 0x0

    if-gez v2, :cond_e

    move v2, v3

    goto :goto_f

    :cond_e
    move v2, v6

    :goto_f
    xor-long v7, p0, v0

    cmp-long v4, v7, v4

    if-ltz v4, :cond_16

    goto :goto_17

    :cond_16
    move v3, v6

    :goto_17
    or-int v4, v2, v3

    .line 2
    const-string v5, "checkedAdd"

    move-wide v6, p0

    move-wide v8, p2

    invoke-static/range {v4 .. v9}, Lcom/google/android/gms/internal/firebase-auth-api/zzbb;->zza(ZLjava/lang/String;JJ)V

    return-wide v0
.end method

.method public static zzb(JJ)J
    .registers 12

    const-wide/16 p2, 0x1

    sub-long v0, p0, p2

    xor-long/2addr p2, p0

    const-wide/16 v2, 0x0

    cmp-long p2, p2, v2

    const/4 p3, 0x1

    const/4 v4, 0x0

    if-ltz p2, :cond_f

    move p2, p3

    goto :goto_10

    :cond_f
    move p2, v4

    :goto_10
    xor-long v5, p0, v0

    cmp-long v2, v5, v2

    if-ltz v2, :cond_17

    goto :goto_18

    :cond_17
    move p3, v4

    :goto_18
    or-int v2, p2, p3

    .line 5
    const-string v3, "checkedSubtract"

    const-wide/16 v6, 0x1

    move-wide v4, p0

    invoke-static/range {v2 .. v7}, Lcom/google/android/gms/internal/firebase-auth-api/zzbb;->zza(ZLjava/lang/String;JJ)V

    return-wide v0
.end method

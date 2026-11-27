###### Class com.google.android.gms.internal.p002firebaseauthapi.zzkw (com.google.android.gms.internal.firebase-auth-api.zzkw)
.class public final Lcom/google/android/gms/internal/firebase-auth-api/zzkw;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"


# static fields
.field private static final zza:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 9
    new-array v0, v0, [B

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzkw;->zza:[B

    return-void
.end method

.method public static zza(Lcom/google/android/gms/internal/firebase-auth-api/zzjq;)Lcom/google/android/gms/internal/firebase-auth-api/zzla;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzjq;->zzb()Lcom/google/android/gms/internal/firebase-auth-api/zzcg;

    move-result-object p0

    .line 2
    instance-of v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzdr;

    if-eqz v0, :cond_10

    .line 3
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzky;

    check-cast p0, Lcom/google/android/gms/internal/firebase-auth-api/zzdr;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzky;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzdr;)V

    return-object v0

    .line 4
    :cond_10
    instance-of v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzdc;

    if-eqz v0, :cond_1c

    .line 5
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzkz;

    check-cast p0, Lcom/google/android/gms/internal/firebase-auth-api/zzdc;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzkz;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzdc;)V

    return-object v0

    .line 6
    :cond_1c
    instance-of v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzit;

    if-eqz v0, :cond_28

    .line 7
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzlb;

    check-cast p0, Lcom/google/android/gms/internal/firebase-auth-api/zzit;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzlb;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzit;)V

    return-object v0

    .line 8
    :cond_28
    new-instance v0, Ljava/security/GeneralSecurityException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported DEM parameters: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static bridge synthetic zza()[B
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzkw;->zza:[B

    return-object v0
.end method

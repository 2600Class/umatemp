###### Class com.google.android.gms.internal.p002firebaseauthapi.zzr (com.google.android.gms.internal.firebase-auth-api.zzr)
.class final Lcom/google/android/gms/internal/firebase-auth-api/zzr;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"


# static fields
.field private static final zza:Lcom/google/android/gms/internal/firebase-auth-api/zzs;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 5
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzu;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/firebase-auth-api/zzu;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzt;)V

    .line 6
    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzr;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzs;

    return-void
.end method

.method static zza(Ljava/lang/String;)Lcom/google/android/gms/internal/firebase-auth-api/zzl;
    .registers 2

    .line 1
    invoke-static {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzw;->zza(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzr;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzs;

    invoke-interface {v0, p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzs;->zza(Ljava/lang/String;)Lcom/google/android/gms/internal/firebase-auth-api/zzl;

    move-result-object p0

    return-object p0
.end method

.method static zzb(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 3
    invoke-static {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzr;->zzd(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 p0, 0x0

    :cond_7
    return-object p0
.end method

.method static zzc(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    if-nez p0, :cond_4

    .line 4
    const-string p0, ""

    :cond_4
    return-object p0
.end method

.method static zzd(Ljava/lang/String;)Z
    .registers 1

    if-eqz p0, :cond_b

    .line 7
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

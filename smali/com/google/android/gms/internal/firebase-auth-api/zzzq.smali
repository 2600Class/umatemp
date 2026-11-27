###### Class com.google.android.gms.internal.p002firebaseauthapi.zzzq (com.google.android.gms.internal.firebase-auth-api.zzzq)
.class public final Lcom/google/android/gms/internal/firebase-auth-api/zzzq;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"


# instance fields
.field private zza:Lcom/google/firebase/auth/PhoneMultiFactorInfo;

.field private final zzb:Ljava/lang/String;

.field private final zzc:Ljava/lang/String;

.field private final zzd:J

.field private final zze:Z

.field private final zzf:Ljava/lang/String;

.field private final zzg:Ljava/lang/String;

.field private final zzh:Ljava/lang/String;

.field private final zzi:Z


# direct methods
.method public constructor <init>(Lcom/google/firebase/auth/PhoneMultiFactorInfo;Ljava/lang/String;Ljava/lang/String;JZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 12

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zza:Lcom/google/firebase/auth/PhoneMultiFactorInfo;

    .line 10
    iput-object p2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzb:Ljava/lang/String;

    .line 11
    iput-object p3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzc:Ljava/lang/String;

    .line 12
    iput-wide p4, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzd:J

    .line 13
    iput-boolean p6, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zze:Z

    .line 14
    iput-object p8, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzf:Ljava/lang/String;

    .line 15
    iput-object p9, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzg:Ljava/lang/String;

    .line 16
    iput-object p10, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzh:Ljava/lang/String;

    .line 17
    iput-boolean p11, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzi:Z

    return-void
.end method


# virtual methods
.method public final zza()J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzd:J

    return-wide v0
.end method

.method public final zzb()Lcom/google/firebase/auth/PhoneMultiFactorInfo;
    .registers 2

    .line 2
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zza:Lcom/google/firebase/auth/PhoneMultiFactorInfo;

    return-object v0
.end method

.method public final zzc()Ljava/lang/String;
    .registers 2

    .line 3
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzh:Ljava/lang/String;

    return-object v0
.end method

.method public final zzd()Ljava/lang/String;
    .registers 2

    .line 4
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzc:Ljava/lang/String;

    return-object v0
.end method

.method public final zze()Ljava/lang/String;
    .registers 2

    .line 5
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzb:Ljava/lang/String;

    return-object v0
.end method

.method public final zzf()Ljava/lang/String;
    .registers 2

    .line 6
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzg:Ljava/lang/String;

    return-object v0
.end method

.method public final zzg()Ljava/lang/String;
    .registers 2

    .line 7
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzf:Ljava/lang/String;

    return-object v0
.end method

.method public final zzh()Z
    .registers 2

    .line 19
    iget-boolean v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zze:Z

    return v0
.end method

.method public final zzi()Z
    .registers 2

    .line 20
    iget-boolean v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzzq;->zzi:Z

    return v0
.end method

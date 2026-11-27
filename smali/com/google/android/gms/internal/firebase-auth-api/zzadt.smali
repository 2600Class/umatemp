###### Class com.google.android.gms.internal.p002firebaseauthapi.zzadt (com.google.android.gms.internal.firebase-auth-api.zzadt)
.class public final Lcom/google/android/gms/internal/firebase-auth-api/zzadt;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"


# instance fields
.field private zza:Ljava/lang/String;

.field private zzb:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static zza(Ljava/lang/String;)Lcom/google/android/gms/internal/firebase-auth-api/zzadt;
    .registers 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzadt;

    invoke-direct {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzadt;-><init>()V

    .line 2
    iput-object p0, v0, Lcom/google/android/gms/internal/firebase-auth-api/zzadt;->zza:Ljava/lang/String;

    return-object v0
.end method

.method public static zzb(Ljava/lang/String;)Lcom/google/android/gms/internal/firebase-auth-api/zzadt;
    .registers 2

    .line 4
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzadt;

    invoke-direct {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzadt;-><init>()V

    .line 5
    iput-object p0, v0, Lcom/google/android/gms/internal/firebase-auth-api/zzadt;->zzb:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final zza()Ljava/lang/String;
    .registers 2

    .line 7
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzadt;->zza:Ljava/lang/String;

    return-object v0
.end method

.method public final zzb()Ljava/lang/String;
    .registers 2

    .line 8
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzadt;->zzb:Ljava/lang/String;

    return-object v0
.end method

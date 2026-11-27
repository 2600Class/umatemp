###### Class com.google.android.gms.internal.p002firebaseauthapi.zzafl (com.google.android.gms.internal.firebase-auth-api.zzafl)
.class final Lcom/google/android/gms/internal/firebase-auth-api/zzafl;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"


# instance fields
.field private final zza:Ljava/lang/String;

.field private final zzb:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzafl;->zza:Ljava/lang/String;

    .line 5
    iput p2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzafl;->zzb:I

    return-void
.end method


# virtual methods
.method final zza()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzafl;->zzb:I

    return v0
.end method

.method final zzb()Ljava/lang/String;
    .registers 2

    .line 2
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzafl;->zza:Ljava/lang/String;

    return-object v0
.end method

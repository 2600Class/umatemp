###### Class com.google.android.gms.internal.p002firebaseauthapi.zzajz (com.google.android.gms.internal.firebase-auth-api.zzajz)
.class final Lcom/google/android/gms/internal/firebase-auth-api/zzajz;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"


# static fields
.field private static final zza:Lcom/google/android/gms/internal/firebase-auth-api/zzajx;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/internal/firebase-auth-api/zzajx<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 2
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzajw;

    invoke-direct {v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzajw;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzajz;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzajx;

    return-void
.end method

.method static zza()Lcom/google/android/gms/internal/firebase-auth-api/zzajx;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/internal/firebase-auth-api/zzajx<",
            "*>;"
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zzajz;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zzajx;

    return-object v0
.end method

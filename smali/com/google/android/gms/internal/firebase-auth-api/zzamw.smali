###### Class com.google.android.gms.internal.p002firebaseauthapi.zzamw (com.google.android.gms.internal.firebase-auth-api.zzamw)
.class public final Lcom/google/android/gms/internal/firebase-auth-api/zzamw;
.super Ljava/lang/RuntimeException;
.source "com.google.firebase:firebase-auth@@23.2.0"


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/firebase-auth-api/zzaln;)V
    .registers 2

    .line 2
    const-string p1, "Message was missing required fields.  (Lite runtime could not determine which fields were missing)."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final zza()Lcom/google/android/gms/internal/firebase-auth-api/zzakm;
    .registers 3

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzamw;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/firebase-auth-api/zzakm;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

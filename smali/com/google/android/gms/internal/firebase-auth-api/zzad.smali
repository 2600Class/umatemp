###### Class com.google.android.gms.internal.p002firebaseauthapi.zzad (com.google.android.gms.internal.firebase-auth-api.zzad)
.class abstract Lcom/google/android/gms/internal/firebase-auth-api/zzad;
.super Lcom/google/android/gms/internal/firebase-auth-api/zzaz;
.source "com.google.firebase:firebase-auth@@23.2.0"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/google/android/gms/internal/firebase-auth-api/zzaz<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private final zza:I

.field private zzb:I


# direct methods
.method protected constructor <init>(II)V
    .registers 3

    .line 9
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzaz;-><init>()V

    .line 10
    invoke-static {p2, p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzw;->zzb(II)I

    .line 11
    iput p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zza:I

    .line 12
    iput p2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zzb:I

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .registers 3

    .line 14
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zzb:I

    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zza:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final hasPrevious()Z
    .registers 2

    .line 15
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zzb:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 5
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zzb:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zzb:I

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zza(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 4
    :cond_11
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final nextIndex()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zzb:I

    return v0
.end method

.method public final previous()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 6
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 8
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zzb:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zzb:I

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zza(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 7
    :cond_11
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final previousIndex()I
    .registers 2

    .line 2
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzad;->zzb:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method protected abstract zza(I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation
.end method

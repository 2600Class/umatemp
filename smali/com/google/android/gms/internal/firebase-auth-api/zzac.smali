###### Class com.google.android.gms.internal.p002firebaseauthapi.zzac (com.google.android.gms.internal.firebase-auth-api.zzac)
.class abstract Lcom/google/android/gms/internal/firebase-auth-api/zzac;
.super Lcom/google/android/gms/internal/firebase-auth-api/zzd;
.source "com.google.firebase:firebase-auth@@23.2.0"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/android/gms/internal/firebase-auth-api/zzd<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final zza:Ljava/lang/CharSequence;

.field private final zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzf;

.field private final zzc:Z

.field private zzd:I

.field private zze:I


# direct methods
.method protected constructor <init>(Lcom/google/android/gms/internal/firebase-auth-api/zzv;Ljava/lang/CharSequence;)V
    .registers 5

    .line 28
    invoke-direct {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzd;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzd:I

    .line 30
    invoke-static {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzv;->zzb(Lcom/google/android/gms/internal/firebase-auth-api/zzv;)Lcom/google/android/gms/internal/firebase-auth-api/zzf;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzf;

    .line 33
    iput-boolean v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzc:Z

    .line 34
    invoke-static {p1}, Lcom/google/android/gms/internal/firebase-auth-api/zzv;->zza(Lcom/google/android/gms/internal/firebase-auth-api/zzv;)I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zze:I

    .line 35
    iput-object p2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zza:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method abstract zza(I)I
.end method

.method protected final synthetic zza()Ljava/lang/Object;
    .registers 7

    .line 2
    iget v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzd:I

    .line 3
    :cond_2
    :goto_2
    iget v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzd:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_87

    .line 5
    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzb(I)I

    move-result v1

    if-ne v1, v2, :cond_16

    .line 7
    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zza:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 8
    iput v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzd:I

    goto :goto_1c

    .line 10
    :cond_16
    invoke-virtual {p0, v1}, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zza(I)I

    move-result v3

    iput v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzd:I

    .line 11
    :goto_1c
    iget v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzd:I

    if-ne v3, v0, :cond_2f

    add-int/lit8 v3, v3, 0x1

    .line 12
    iput v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzd:I

    .line 13
    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zza:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-le v3, v1, :cond_2

    .line 14
    iput v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzd:I

    goto :goto_2

    :cond_2f
    :goto_2f
    if-ge v0, v1, :cond_42

    .line 15
    iget-object v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzf;

    iget-object v4, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zza:Ljava/lang/CharSequence;

    invoke-interface {v4, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzf;->zza(C)Z

    move-result v3

    if-eqz v3, :cond_42

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    :cond_42
    :goto_42
    if-le v1, v0, :cond_57

    .line 17
    iget-object v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzf;

    iget-object v4, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zza:Ljava/lang/CharSequence;

    add-int/lit8 v5, v1, -0x1

    invoke-interface {v4, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zzf;->zza(C)Z

    move-result v3

    if-eqz v3, :cond_57

    add-int/lit8 v1, v1, -0x1

    goto :goto_42

    .line 19
    :cond_57
    iget v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zze:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_79

    .line 20
    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zza:Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    .line 21
    iput v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzd:I

    :goto_64
    if-le v1, v0, :cond_7c

    .line 22
    iget-object v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zzf;

    iget-object v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zza:Ljava/lang/CharSequence;

    add-int/lit8 v4, v1, -0x1

    invoke-interface {v3, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/firebase-auth-api/zzf;->zza(C)Z

    move-result v2

    if-eqz v2, :cond_7c

    add-int/lit8 v1, v1, -0x1

    goto :goto_64

    :cond_79
    sub-int/2addr v3, v4

    .line 24
    iput v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zze:I

    .line 25
    :cond_7c
    iget-object v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zzac;->zza:Ljava/lang/CharSequence;

    invoke-interface {v2, v0, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 26
    :cond_87
    invoke-virtual {p0}, Lcom/google/android/gms/internal/firebase-auth-api/zzd;->zzb()Ljava/lang/Object;

    const/4 v0, 0x0

    return-object v0
.end method

.method abstract zzb(I)I
.end method

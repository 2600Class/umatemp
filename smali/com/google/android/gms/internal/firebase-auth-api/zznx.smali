###### Class com.google.android.gms.internal.p002firebaseauthapi.zznx (com.google.android.gms.internal.firebase-auth-api.zznx)
.class public final Lcom/google/android/gms/internal/firebase-auth-api/zznx;
.super Ljava/lang/Object;
.source "com.google.firebase:firebase-auth@@23.2.0"


# instance fields
.field private zza:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/google/android/gms/internal/firebase-auth-api/zznw;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private zzb:Lcom/google/android/gms/internal/firebase-auth-api/zznr;

.field private zzc:Ljava/lang/Integer;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zza:Ljava/util/ArrayList;

    .line 30
    sget-object v0, Lcom/google/android/gms/internal/firebase-auth-api/zznr;->zza:Lcom/google/android/gms/internal/firebase-auth-api/zznr;

    iput-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zznr;

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zzc:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final zza()Lcom/google/android/gms/internal/firebase-auth-api/zznu;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zza:Ljava/util/ArrayList;

    if-eqz v0, :cond_42

    .line 15
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zzc:Ljava/lang/Integer;

    if-eqz v0, :cond_2f

    .line 16
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 17
    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zza:Ljava/util/ArrayList;

    move-object v2, v1

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_16
    if-ge v3, v2, :cond_27

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/google/android/gms/internal/firebase-auth-api/zznw;

    .line 18
    invoke-virtual {v4}, Lcom/google/android/gms/internal/firebase-auth-api/zznw;->zza()I

    move-result v4

    if-ne v4, v0, :cond_16

    goto :goto_2f

    .line 23
    :cond_27
    new-instance v0, Ljava/security/GeneralSecurityException;

    const-string v1, "primary key ID is not present in entries"

    invoke-direct {v0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 24
    :cond_2f
    :goto_2f
    new-instance v0, Lcom/google/android/gms/internal/firebase-auth-api/zznu;

    iget-object v1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zznr;

    iget-object v2, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zza:Ljava/util/ArrayList;

    .line 25
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zzc:Ljava/lang/Integer;

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/google/android/gms/internal/firebase-auth-api/zznu;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zznr;Ljava/util/List;Ljava/lang/Integer;Lcom/google/android/gms/internal/firebase-auth-api/zznz;)V

    .line 26
    iput-object v4, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zza:Ljava/util/ArrayList;

    return-object v0

    .line 14
    :cond_42
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "cannot call build() twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final zza(I)Lcom/google/android/gms/internal/firebase-auth-api/zznx;
    .registers 3

    .line 9
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zza:Ljava/util/ArrayList;

    if-eqz v0, :cond_b

    .line 11
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zzc:Ljava/lang/Integer;

    return-object p0

    .line 10
    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "setPrimaryKeyId cannot be called after build()"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final zza(Lcom/google/android/gms/internal/firebase-auth-api/zzbq;ILjava/lang/String;Ljava/lang/String;)Lcom/google/android/gms/internal/firebase-auth-api/zznx;
    .registers 13

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zza:Ljava/util/ArrayList;

    if-eqz v0, :cond_13

    .line 3
    new-instance v7, Lcom/google/android/gms/internal/firebase-auth-api/zznw;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/firebase-auth-api/zznw;-><init>(Lcom/google/android/gms/internal/firebase-auth-api/zzbq;ILjava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/firebase-auth-api/zznz;)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 2
    :cond_13
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "addEntry cannot be called after build()"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final zza(Lcom/google/android/gms/internal/firebase-auth-api/zznr;)Lcom/google/android/gms/internal/firebase-auth-api/zznx;
    .registers 3

    .line 5
    iget-object v0, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zza:Ljava/util/ArrayList;

    if-eqz v0, :cond_7

    .line 7
    iput-object p1, p0, Lcom/google/android/gms/internal/firebase-auth-api/zznx;->zzb:Lcom/google/android/gms/internal/firebase-auth-api/zznr;

    return-object p0

    .line 6
    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "setAnnotations cannot be called after build()"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

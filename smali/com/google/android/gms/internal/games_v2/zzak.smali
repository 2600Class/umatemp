###### Class com.google.android.gms.internal.games_v2.zzak (com.google.android.gms.internal.games_v2.zzak)
.class public abstract Lcom/google/android/gms/internal/games_v2/zzak;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-games-v2@@17.0.0"


# instance fields
.field private final zza:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/games_v2/zzak;->zza:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method


# virtual methods
.method protected abstract zza()Lcom/google/android/gms/internal/games_v2/zzaj;
.end method

.method public final zzb()V
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/games_v2/zzak;->zza:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/games_v2/zzaj;

    if-eqz v0, :cond_d

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/games_v2/zzaj;->zzd()V

    :cond_d
    return-void
.end method

.method public final zzc(Ljava/lang/String;I)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/games_v2/zzak;->zza:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/games_v2/zzaj;

    if-nez v0, :cond_27

    .line 2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/games_v2/zzak;->zza()Lcom/google/android/gms/internal/games_v2/zzaj;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/internal/games_v2/zzak;->zza:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_10
    const/4 v0, 0x0

    .line 3
    invoke-static {v2, v0, v1}, Lcom/facebook/internal/FetchedAppSettingsManager$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    move-object v0, v1

    goto :goto_27

    :cond_19
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/google/android/gms/internal/games_v2/zzak;->zza:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/games_v2/zzaj;

    .line 5
    :cond_27
    :goto_27
    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/games_v2/zzaj;->zzc(Ljava/lang/String;I)V

    return-void
.end method

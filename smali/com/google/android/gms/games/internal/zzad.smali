###### Class com.google.android.gms.games.internal.zzad (com.google.android.gms.games.internal.zzad)
.class final Lcom/google/android/gms/games/internal/zzad;
.super Lcom/google/android/gms/games/internal/zza;
.source "com.google.android.gms:play-services-games-v2@@17.0.0"


# instance fields
.field private final zza:Lcom/google/android/gms/tasks/TaskCompletionSource;


# direct methods
.method constructor <init>(Lcom/google/android/gms/tasks/TaskCompletionSource;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/games/internal/zza;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/games/internal/zzad;->zza:Lcom/google/android/gms/tasks/TaskCompletionSource;

    return-void
.end method


# virtual methods
.method public final zzi(Lcom/google/android/gms/common/data/DataHolder;)V
    .registers 8

    .line 1
    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->getStatusCode()I

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_13

    if-ne v0, v1, :cond_a

    goto :goto_13

    .line 8
    :cond_a
    iget-object v1, p0, Lcom/google/android/gms/games/internal/zzad;->zza:Lcom/google/android/gms/tasks/TaskCompletionSource;

    .line 9
    invoke-static {v1, v0}, Lcom/google/android/gms/games/GamesStatusUtils;->zza(Lcom/google/android/gms/tasks/TaskCompletionSource;I)V

    .line 10
    invoke-virtual {p1}, Lcom/google/android/gms/common/data/DataHolder;->close()V

    return-void

    .line 2
    :cond_13
    :goto_13
    new-instance v2, Lcom/google/android/gms/games/stats/PlayerStatsBuffer;

    invoke-direct {v2, p1}, Lcom/google/android/gms/games/stats/PlayerStatsBuffer;-><init>(Lcom/google/android/gms/common/data/DataHolder;)V

    const/4 p1, 0x1

    const/4 v3, 0x0

    .line 3
    :try_start_1a
    invoke-virtual {v2}, Lcom/google/android/gms/games/stats/PlayerStatsBuffer;->getCount()I

    move-result v4

    if-lez v4, :cond_2a

    .line 4
    invoke-virtual {v2, v3}, Lcom/google/android/gms/games/stats/PlayerStatsBuffer;->zza(I)Lcom/google/android/gms/games/stats/PlayerStats;

    move-result-object v4

    .line 5
    new-instance v5, Lcom/google/android/gms/games/stats/PlayerStatsEntity;

    invoke-direct {v5, v4}, Lcom/google/android/gms/games/stats/PlayerStatsEntity;-><init>(Lcom/google/android/gms/games/stats/PlayerStats;)V
    :try_end_29
    .catchall {:try_start_1a .. :try_end_29} :catchall_3d

    goto :goto_2b

    :cond_2a
    const/4 v5, 0x0

    .line 7
    :goto_2b
    invoke-virtual {v2}, Lcom/google/android/gms/games/stats/PlayerStatsBuffer;->close()V

    if-ne v0, v1, :cond_31

    goto :goto_32

    :cond_31
    move p1, v3

    :goto_32
    iget-object v0, p0, Lcom/google/android/gms/games/internal/zzad;->zza:Lcom/google/android/gms/tasks/TaskCompletionSource;

    new-instance v1, Lcom/google/android/gms/games/AnnotatedData;

    invoke-direct {v1, v5, p1}, Lcom/google/android/gms/games/AnnotatedData;-><init>(Ljava/lang/Object;Z)V

    .line 8
    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-void

    :catchall_3d
    move-exception v0

    .line 2
    :try_start_3e
    invoke-virtual {v2}, Lcom/google/android/gms/games/stats/PlayerStatsBuffer;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_58

    :catchall_42
    move-exception v1

    :try_start_43
    new-array p1, p1, [Ljava/lang/Class;

    const-class v2, Ljava/lang/Throwable;

    aput-object v2, p1, v3

    const-class v2, Ljava/lang/Throwable;

    const-string v3, "addSuppressed"

    .line 6
    invoke-virtual {v2, v3, p1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_58} :catch_58

    .line 2
    :catch_58
    :goto_58
    throw v0
.end method

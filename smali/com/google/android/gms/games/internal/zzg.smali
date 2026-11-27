###### Class com.google.android.gms.games.internal.zzg (com.google.android.gms.games.internal.zzg)
.class public final Lcom/google/android/gms/games/internal/zzg;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-games-v2@@17.0.0"


# static fields
.field private static final zza:Ljava/util/concurrent/atomic/AtomicReference;


# instance fields
.field private final zzb:Landroid/app/Application;

.field private final zzc:Landroid/app/Application$ActivityLifecycleCallbacks;

.field private final zzd:Ljava/lang/Object;

.field private final zze:Ljava/util/Set;

.field private zzf:Ljava/lang/ref/WeakReference;

.field private zzg:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lcom/google/android/gms/games/internal/zzg;->zza:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method public constructor <init>(Landroid/app/Application;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/google/android/gms/games/internal/zzf;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/games/internal/zzf;-><init>(Lcom/google/android/gms/games/internal/zzg;Lcom/google/android/gms/games/internal/zze;)V

    iput-object v0, p0, Lcom/google/android/gms/games/internal/zzg;->zzc:Landroid/app/Application$ActivityLifecycleCallbacks;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/games/internal/zzg;->zzd:Ljava/lang/Object;

    new-instance v0, Ljava/util/WeakHashMap;

    .line 2
    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 3
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/games/internal/zzg;->zze:Ljava/util/Set;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/games/internal/zzg;->zzg:Z

    iput-object p1, p0, Lcom/google/android/gms/games/internal/zzg;->zzb:Landroid/app/Application;

    return-void
.end method

.method public static zzb(Landroid/app/Application;)Lcom/google/android/gms/games/internal/zzg;
    .registers 3

    .line 1
    invoke-static {p0}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/google/android/gms/games/internal/zzg;->zza:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/games/internal/zzg;

    if-eqz v1, :cond_e

    return-object v1

    :cond_e
    new-instance v1, Lcom/google/android/gms/games/internal/zzg;

    .line 3
    invoke-direct {v1, p0}, Lcom/google/android/gms/games/internal/zzg;-><init>(Landroid/app/Application;)V

    :cond_13
    const/4 p0, 0x0

    .line 4
    invoke-static {v0, p0, v1}, Lcom/facebook/internal/FetchedAppSettingsManager$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1b

    goto :goto_21

    :cond_1b
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_13

    :goto_21
    sget-object p0, Lcom/google/android/gms/games/internal/zzg;->zza:Ljava/util/concurrent/atomic/AtomicReference;

    .line 5
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/games/internal/zzg;

    return-object p0
.end method

.method public static zzc(Landroid/content/Context;)Lcom/google/android/gms/games/internal/zzg;
    .registers 1

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Application;

    invoke-static {p0}, Lcom/google/android/gms/games/internal/zzg;->zzb(Landroid/app/Application;)Lcom/google/android/gms/games/internal/zzg;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic zzd(Lcom/google/android/gms/games/internal/zzg;Landroid/app/Activity;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/games/internal/zzg;->zzd:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/google/android/gms/games/internal/zzg;->zzf:Ljava/lang/ref/WeakReference;

    if-nez v1, :cond_9

    .line 4
    monitor-exit v0

    return-void

    .line 2
    :cond_9
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_12

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/games/internal/zzg;->zzf:Ljava/lang/ref/WeakReference;

    .line 3
    :cond_12
    monitor-exit v0

    return-void

    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p0
.end method

.method static bridge synthetic zze(Lcom/google/android/gms/games/internal/zzg;Landroid/app/Activity;)V
    .registers 4

    .line 1
    invoke-static {p1}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/games/internal/zzg;->zzd:Ljava/lang/Object;

    .line 2
    monitor-enter v0

    .line 3
    :try_start_6
    invoke-virtual {p0}, Lcom/google/android/gms/games/internal/zzg;->zza()Landroid/app/Activity;

    move-result-object v1

    if-ne v1, p1, :cond_e

    .line 4
    monitor-exit v0

    return-void

    :cond_e
    new-instance v1, Ljava/lang/ref/WeakReference;

    .line 5
    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/google/android/gms/games/internal/zzg;->zzf:Ljava/lang/ref/WeakReference;

    iget-object p0, p0, Lcom/google/android/gms/games/internal/zzg;->zze:Ljava/util/Set;

    .line 6
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/games/internal/zzd;

    .line 7
    invoke-interface {v1, p1}, Lcom/google/android/gms/games/internal/zzd;->zza(Landroid/app/Activity;)V

    goto :goto_1b

    .line 8
    :cond_2b
    monitor-exit v0

    return-void

    :catchall_2d
    move-exception p0

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_6 .. :try_end_2f} :catchall_2d

    throw p0
.end method

.method private final zzi(Lcom/google/android/gms/games/internal/zzd;)V
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/games/internal/zzg;->zza()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 2
    :cond_7
    invoke-interface {p1, v0}, Lcom/google/android/gms/games/internal/zzd;->zza(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method public final zza()Landroid/app/Activity;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/games/internal/zzg;->zzd:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/google/android/gms/games/internal/zzg;->zzf:Ljava/lang/ref/WeakReference;

    if-nez v1, :cond_9

    const/4 v1, 0x0

    goto :goto_f

    .line 2
    :cond_9
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    :goto_f
    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    .line 3
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public final zzf(Lcom/google/android/gms/games/internal/zzd;)V
    .registers 4

    .line 1
    invoke-static {p1}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/games/internal/zzg;->zzd:Ljava/lang/Object;

    .line 2
    monitor-enter v0

    :try_start_6
    iget-object v1, p0, Lcom/google/android/gms/games/internal/zzg;->zze:Ljava/util/Set;

    .line 3
    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 4
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_25

    .line 5
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1a

    .line 7
    invoke-direct {p0, p1}, Lcom/google/android/gms/games/internal/zzg;->zzi(Lcom/google/android/gms/games/internal/zzd;)V

    return-void

    .line 6
    :cond_1a
    sget-object v0, Lcom/google/android/gms/tasks/TaskExecutors;->MAIN_THREAD:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/google/android/gms/games/internal/zzc;

    invoke-direct {v1, p0, p1}, Lcom/google/android/gms/games/internal/zzc;-><init>(Lcom/google/android/gms/games/internal/zzg;Lcom/google/android/gms/games/internal/zzd;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_25
    move-exception p1

    .line 4
    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw p1
.end method

.method final synthetic zzg(Lcom/google/android/gms/games/internal/zzd;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/google/android/gms/games/internal/zzg;->zzi(Lcom/google/android/gms/games/internal/zzd;)V

    return-void
.end method

.method public final zzh()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/games/internal/zzg;->zzd:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/google/android/gms/games/internal/zzg;->zzg:Z

    if-nez v1, :cond_11

    iget-object v1, p0, Lcom/google/android/gms/games/internal/zzg;->zzb:Landroid/app/Application;

    iget-object v2, p0, Lcom/google/android/gms/games/internal/zzg;->zzc:Landroid/app/Application$ActivityLifecycleCallbacks;

    .line 2
    invoke-virtual {v1, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/google/android/gms/games/internal/zzg;->zzg:Z

    .line 3
    :cond_11
    monitor-exit v0

    return-void

    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw v1
.end method

###### Class com.google.android.gms.games.internal.zzc (com.google.android.gms.games.internal.zzc)
.class public final synthetic Lcom/google/android/gms/games/internal/zzc;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-games-v2@@17.0.0"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic zza:Lcom/google/android/gms/games/internal/zzg;

.field public final synthetic zzb:Lcom/google/android/gms/games/internal/zzd;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/games/internal/zzg;Lcom/google/android/gms/games/internal/zzd;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/games/internal/zzc;->zza:Lcom/google/android/gms/games/internal/zzg;

    iput-object p2, p0, Lcom/google/android/gms/games/internal/zzc;->zzb:Lcom/google/android/gms/games/internal/zzd;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/games/internal/zzc;->zza:Lcom/google/android/gms/games/internal/zzg;

    iget-object v1, p0, Lcom/google/android/gms/games/internal/zzc;->zzb:Lcom/google/android/gms/games/internal/zzd;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/games/internal/zzg;->zzg(Lcom/google/android/gms/games/internal/zzd;)V

    return-void
.end method

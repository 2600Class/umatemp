###### Class com.google.android.gms.internal.nearby.zzet (com.google.android.gms.internal.nearby.zzet)
.class public final Lcom/google/android/gms/internal/nearby/zzet;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-nearby@@18.0.0"


# static fields
.field private static final zza:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/app/Activity;",
            "Lcom/google/android/gms/internal/nearby/zzet;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final zzb:Landroid/content/Context;

.field private final zzc:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final zzd:Landroid/nfc/NfcAdapter;

.field private zze:Z

.field private zzf:Z

.field private zzg:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    .line 1
    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzet;->zza:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zze:Z

    .line 1
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzb:Landroid/content/Context;

    new-instance v1, Ljava/lang/ref/WeakReference;

    .line 2
    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzc:Ljava/lang/ref/WeakReference;

    .line 3
    invoke-static {v0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzd:Landroid/nfc/NfcAdapter;

    .line 4
    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p1

    new-instance v0, Lcom/google/android/gms/internal/nearby/zzes;

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/nearby/zzes;-><init>(Lcom/google/android/gms/internal/nearby/zzet;Ljava/lang/ref/WeakReference;)V

    .line 5
    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    const-string p1, "NearbyConnections"

    const-string v0, "NfcDispatcher created."

    .line 6
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static declared-synchronized zza(Landroid/app/Activity;)Lcom/google/android/gms/internal/nearby/zzet;
    .registers 4

    const-class v0, Lcom/google/android/gms/internal/nearby/zzet;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/google/android/gms/internal/nearby/zzet;->zza:Ljava/util/WeakHashMap;

    .line 1
    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    new-instance v2, Lcom/google/android/gms/internal/nearby/zzet;

    .line 2
    invoke-direct {v2, p0}, Lcom/google/android/gms/internal/nearby/zzet;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    :cond_13
    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/internal/nearby/zzet;
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_1b

    monitor-exit v0

    return-object p0

    :catchall_1b
    move-exception p0

    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw p0
.end method

.method static synthetic zzd(Lcom/google/android/gms/internal/nearby/zzet;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/google/android/gms/internal/nearby/zzet;->zze:Z

    return p1
.end method

.method static synthetic zze(Lcom/google/android/gms/internal/nearby/zzet;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/nearby/zzet;->zzg()V

    return-void
.end method

.method private final zzg()V
    .registers 7

    const-string v0, "Invalidating dispatch state."

    .line 1
    const-string v1, "NearbyConnections"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zze:Z

    if-eqz v0, :cond_77

    iget-boolean v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzf:Z

    if-eqz v0, :cond_77

    const-string v0, "Starting NFC dispatching."

    .line 7
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzg:Z

    if-nez v0, :cond_71

    iget-object v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzb:Landroid/content/Context;

    .line 8
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "android.hardware.nfc"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6b

    iget-object v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzb:Landroid/content/Context;

    const-string v2, "android.permission.NFC"

    .line 9
    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_6b

    iget-object v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzd:Landroid/nfc/NfcAdapter;

    if-eqz v0, :cond_6b

    .line 10
    invoke-virtual {v0}, Landroid/nfc/NfcAdapter;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_6b

    iget-object v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzc:Ljava/lang/ref/WeakReference;

    .line 12
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_4a

    const-string v0, "Cannot dispatch NFC events. Activity is gone."

    .line 13
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_4a
    new-instance v2, Landroid/os/Bundle;

    .line 14
    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "presence"

    const/16 v4, 0x64

    .line 15
    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v3, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzd:Landroid/nfc/NfcAdapter;

    .line 16
    new-instance v4, Lcom/google/android/gms/internal/nearby/zzer;

    invoke-direct {v4, p0}, Lcom/google/android/gms/internal/nearby/zzer;-><init>(Lcom/google/android/gms/internal/nearby/zzet;)V

    const/16 v5, 0x181

    invoke-virtual {v3, v0, v4, v5, v2}, Landroid/nfc/NfcAdapter;->enableReaderMode(Landroid/app/Activity;Landroid/nfc/NfcAdapter$ReaderCallback;ILandroid/os/Bundle;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzg:Z

    const-string v0, "Dispatching NFC events"

    .line 17
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_6b
    const-string v0, "Cannot dispatch NFC events. NFC is not supported."

    .line 11
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_71
    const-string v0, "Can\'t start NFC dispatching. Already dispatching."

    .line 18
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_77
    const-string v0, "Stopping NFC dispatching."

    .line 2
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzg:Z

    if-nez v0, :cond_86

    const-string v0, "Can\'t stop NFC dispatching. Not dispatching."

    .line 3
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_86
    iget-object v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzc:Ljava/lang/ref/WeakReference;

    .line 4
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_95

    iget-object v2, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzd:Landroid/nfc/NfcAdapter;

    .line 5
    invoke-virtual {v2, v0}, Landroid/nfc/NfcAdapter;->disableReaderMode(Landroid/app/Activity;)V

    :cond_95
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzg:Z

    const-string v0, "No longer dispatching NFC events"

    .line 6
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public final zzb()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzf:Z

    const-string v0, "NearbyConnections"

    const-string v1, "NFC discovery started."

    .line 1
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/nearby/zzet;->zzg()V

    return-void
.end method

.method public final zzc()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzf:Z

    const-string v0, "NearbyConnections"

    const-string v1, "NFC discovery stopped."

    .line 1
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/nearby/zzet;->zzg()V

    return-void
.end method

.method final bridge synthetic zzf(Landroid/nfc/Tag;)V
    .registers 4

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.nfc.action.TAG_DISCOVERED"

    .line 1
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.google.android.gms"

    .line 2
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.nfc.extra.TAG"

    .line 3
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/google/android/gms/internal/nearby/zzet;->zzb:Landroid/content/Context;

    .line 4
    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    const-string p1, "NearbyConnections"

    const-string v0, "Dispatching discovered NFC tag"

    .line 5
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

###### Class com.google.android.gms.internal.nearby.zzer (com.google.android.gms.internal.nearby.zzer)
.class final synthetic Lcom/google/android/gms/internal/nearby/zzer;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-nearby@@18.0.0"

# interfaces
.implements Landroid/nfc/NfcAdapter$ReaderCallback;


# instance fields
.field private final zza:Lcom/google/android/gms/internal/nearby/zzet;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/nearby/zzet;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/nearby/zzer;->zza:Lcom/google/android/gms/internal/nearby/zzet;

    return-void
.end method


# virtual methods
.method public final onTagDiscovered(Landroid/nfc/Tag;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/nearby/zzer;->zza:Lcom/google/android/gms/internal/nearby/zzet;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/nearby/zzet;->zzf(Landroid/nfc/Tag;)V

    return-void
.end method

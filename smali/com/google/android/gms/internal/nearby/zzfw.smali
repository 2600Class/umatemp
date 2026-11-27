###### Class com.google.android.gms.internal.nearby.zzfw (com.google.android.gms.internal.nearby.zzfw)
.class final Lcom/google/android/gms/internal/nearby/zzfw;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-nearby@@18.0.0"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic zza:Ljava/io/InputStream;

.field final synthetic zzb:Ljava/io/OutputStream;

.field final synthetic zzc:J

.field final synthetic zzd:Ljava/io/OutputStream;

.field final synthetic zze:Lcom/google/android/gms/internal/nearby/zzfx;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/nearby/zzfx;Ljava/io/InputStream;Ljava/io/OutputStream;JLjava/io/OutputStream;)V
    .registers 7

    iput-object p1, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zze:Lcom/google/android/gms/internal/nearby/zzfx;

    iput-object p2, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zza:Ljava/io/InputStream;

    iput-object p3, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzb:Ljava/io/OutputStream;

    iput-wide p4, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzc:J

    iput-object p6, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzd:Ljava/io/OutputStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zze:Lcom/google/android/gms/internal/nearby/zzfx;

    iget-object v1, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zza:Ljava/io/InputStream;

    .line 1
    invoke-static {v0, v1}, Lcom/google/android/gms/internal/nearby/zzfx;->zzd(Lcom/google/android/gms/internal/nearby/zzfx;Ljava/io/InputStream;)Ljava/io/InputStream;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_9
    iget-object v2, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zza:Ljava/io/InputStream;

    iget-object v3, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzb:Ljava/io/OutputStream;

    const/high16 v4, 0x10000

    .line 2
    invoke-static {v2, v3, v1, v4}, Lcom/google/android/gms/common/util/IOUtils;->copyStream(Ljava/io/InputStream;Ljava/io/OutputStream;ZI)J
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_12} :catch_2d
    .catchall {:try_start_9 .. :try_end_12} :catchall_2b

    iget-object v2, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zza:Ljava/io/InputStream;

    .line 8
    invoke-static {v2}, Lcom/google/android/gms/common/util/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zze:Lcom/google/android/gms/internal/nearby/zzfx;

    iget-object v3, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzd:Ljava/io/OutputStream;

    iget-wide v4, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzc:J

    .line 9
    invoke-static {v2, v3, v1, v4, v5}, Lcom/google/android/gms/internal/nearby/zzfx;->zzf(Lcom/google/android/gms/internal/nearby/zzfx;Ljava/io/OutputStream;ZJ)V

    :goto_20
    iget-object v1, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzb:Ljava/io/OutputStream;

    .line 10
    invoke-static {v1}, Lcom/google/android/gms/common/util/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zze:Lcom/google/android/gms/internal/nearby/zzfx;

    .line 11
    invoke-static {v1, v0}, Lcom/google/android/gms/internal/nearby/zzfx;->zzd(Lcom/google/android/gms/internal/nearby/zzfx;Ljava/io/InputStream;)Ljava/io/InputStream;

    return-void

    :catchall_2b
    move-exception v2

    goto :goto_73

    :catch_2d
    move-exception v1

    const/4 v2, 0x1

    :try_start_2f
    iget-object v3, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zze:Lcom/google/android/gms/internal/nearby/zzfx;

    .line 3
    invoke-static {v3}, Lcom/google/android/gms/internal/nearby/zzfx;->zze(Lcom/google/android/gms/internal/nearby/zzfx;)Z

    move-result v3
    :try_end_35
    .catchall {:try_start_2f .. :try_end_35} :catchall_6f

    const-string v4, "NearbyConnections"

    if-nez v3, :cond_4d

    :try_start_39
    iget-wide v5, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzc:J

    .line 4
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "Exception copying stream for Payload %d"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_60

    .line 12
    :cond_4d
    iget-wide v5, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzc:J

    .line 5
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "Terminating copying stream for Payload %d due to shutdown of OutgoingPayloadStreamer."

    .line 6
    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 7
    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_60
    .catchall {:try_start_39 .. :try_end_60} :catchall_6f

    .line 4
    :goto_60
    iget-object v1, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zza:Ljava/io/InputStream;

    .line 8
    invoke-static {v1}, Lcom/google/android/gms/common/util/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zze:Lcom/google/android/gms/internal/nearby/zzfx;

    iget-object v3, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzd:Ljava/io/OutputStream;

    iget-wide v4, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzc:J

    .line 9
    invoke-static {v1, v3, v2, v4, v5}, Lcom/google/android/gms/internal/nearby/zzfx;->zzf(Lcom/google/android/gms/internal/nearby/zzfx;Ljava/io/OutputStream;ZJ)V

    goto :goto_20

    :catchall_6f
    move-exception v1

    move v7, v2

    move-object v2, v1

    move v1, v7

    .line 11
    :goto_73
    iget-object v3, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zza:Ljava/io/InputStream;

    .line 8
    invoke-static {v3}, Lcom/google/android/gms/common/util/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    iget-object v3, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zze:Lcom/google/android/gms/internal/nearby/zzfx;

    iget-object v4, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzd:Ljava/io/OutputStream;

    iget-wide v5, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzc:J

    .line 9
    invoke-static {v3, v4, v1, v5, v6}, Lcom/google/android/gms/internal/nearby/zzfx;->zzf(Lcom/google/android/gms/internal/nearby/zzfx;Ljava/io/OutputStream;ZJ)V

    iget-object v1, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zzb:Ljava/io/OutputStream;

    .line 10
    invoke-static {v1}, Lcom/google/android/gms/common/util/IOUtils;->closeQuietly(Ljava/io/Closeable;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/nearby/zzfw;->zze:Lcom/google/android/gms/internal/nearby/zzfx;

    .line 11
    invoke-static {v1, v0}, Lcom/google/android/gms/internal/nearby/zzfx;->zzd(Lcom/google/android/gms/internal/nearby/zzfx;Ljava/io/InputStream;)Ljava/io/InputStream;

    .line 12
    throw v2
.end method

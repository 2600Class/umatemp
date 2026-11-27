###### Class com.google.android.gms.measurement.internal.zzgv (com.google.android.gms.measurement.internal.zzgv)
.class public final Lcom/google/android/gms/measurement/internal/zzgv;
.super Lcom/google/android/gms/measurement/internal/zzg;
.source "com.google.android.gms:play-services-measurement-impl@@22.4.0"


# static fields
.field private static final zza:[Ljava/lang/String;


# instance fields
.field private final zzb:Lcom/google/android/gms/measurement/internal/zzgt;

.field private zzc:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "app_version"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "ALTER TABLE messages ADD COLUMN app_version TEXT;"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "app_version_int"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "ALTER TABLE messages ADD COLUMN app_version_int INTEGER;"

    aput-object v2, v0, v1

    sput-object v0, Lcom/google/android/gms/measurement/internal/zzgv;->zza:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/google/android/gms/measurement/internal/zzio;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Lcom/google/android/gms/measurement/internal/zzg;-><init>(Lcom/google/android/gms/measurement/internal/zzio;)V

    new-instance p1, Lcom/google/android/gms/measurement/internal/zzgt;

    iget-object v0, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaT()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 3
    invoke-virtual {v1}, Lcom/google/android/gms/measurement/internal/zzio;->zzf()Lcom/google/android/gms/measurement/internal/zzam;

    const-string v1, "google_app_measurement_local.db"

    .line 4
    invoke-direct {p1, p0, v0, v1}, Lcom/google/android/gms/measurement/internal/zzgt;-><init>(Lcom/google/android/gms/measurement/internal/zzgv;Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/gms/measurement/internal/zzgv;->zzb:Lcom/google/android/gms/measurement/internal/zzgt;

    return-void
.end method

.method static bridge synthetic zzr()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/google/android/gms/measurement/internal/zzgv;->zza:[Ljava/lang/String;

    return-object v0
.end method

.method private final zzs(I[B)Z
    .registers 21

    move-object/from16 v1, p0

    .line 1
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/measurement/internal/zzjq;->zzg()V

    iget-boolean v0, v1, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_b

    goto :goto_6c

    :cond_b
    iget-object v3, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 2
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzio;->zzf()Lcom/google/android/gms/measurement/internal/zzam;

    move-result-object v0

    .line 3
    sget-object v4, Lcom/google/android/gms/measurement/internal/zzgi;->zzbl:Lcom/google/android/gms/measurement/internal/zzgg;

    const/4 v5, 0x0

    .line 4
    invoke-virtual {v0, v5, v4}, Lcom/google/android/gms/measurement/internal/zzam;->zzx(Ljava/lang/String;Lcom/google/android/gms/measurement/internal/zzgg;)Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, v1, Lcom/google/android/gms/measurement/internal/zzf;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzh()Lcom/google/android/gms/measurement/internal/zzgs;

    move-result-object v0

    .line 6
    invoke-virtual {v0, v5}, Lcom/google/android/gms/measurement/internal/zzgs;->zzk(Ljava/lang/String;)Lcom/google/android/gms/measurement/internal/zzr;

    move-result-object v0

    goto :goto_26

    :cond_25
    move-object v0, v5

    :goto_26
    new-instance v4, Landroid/content/ContentValues;

    .line 7
    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 8
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "type"

    invoke-virtual {v4, v7, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v6, "entry"

    move-object/from16 v7, p2

    .line 9
    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 10
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzio;->zzf()Lcom/google/android/gms/measurement/internal/zzam;

    move-result-object v6

    sget-object v7, Lcom/google/android/gms/measurement/internal/zzgi;->zzbl:Lcom/google/android/gms/measurement/internal/zzgg;

    .line 11
    invoke-virtual {v6, v5, v7}, Lcom/google/android/gms/measurement/internal/zzam;->zzx(Ljava/lang/String;Lcom/google/android/gms/measurement/internal/zzgg;)Z

    move-result v6

    if-eqz v6, :cond_5b

    if-eqz v0, :cond_5b

    const-string v6, "app_version"

    iget-object v7, v0, Lcom/google/android/gms/measurement/internal/zzr;->zzc:Ljava/lang/String;

    .line 12
    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    iget-wide v6, v0, Lcom/google/android/gms/measurement/internal/zzr;->zzj:J

    const-string v0, "app_version_int"

    .line 13
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v4, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 14
    :cond_5b
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzio;->zzf()Lcom/google/android/gms/measurement/internal/zzam;

    const/4 v6, 0x5

    move v7, v2

    move v8, v6

    :goto_61
    if-ge v7, v6, :cond_15d

    const/4 v9, 0x1

    .line 15
    :try_start_64
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/measurement/internal/zzgv;->zzh()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v10
    :try_end_68
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_64 .. :try_end_68} :catch_12e
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_64 .. :try_end_68} :catch_11b
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_64 .. :try_end_68} :catch_f4
    .catchall {:try_start_64 .. :try_end_68} :catchall_f1

    if-nez v10, :cond_6d

    :try_start_6a
    iput-boolean v9, v1, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z

    :goto_6c
    return v2

    .line 16
    :cond_6d
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    const-string v0, "select count(1) from messages"

    .line 17
    invoke-virtual {v10, v0, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11
    :try_end_76
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_6a .. :try_end_76} :catch_ee
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_6a .. :try_end_76} :catch_ec
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_6a .. :try_end_76} :catch_e9
    .catchall {:try_start_6a .. :try_end_76} :catchall_e6

    const-wide/16 v12, 0x0

    if-eqz v11, :cond_8b

    .line 18
    :try_start_7a
    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_8b

    .line 19
    invoke-interface {v11, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12
    :try_end_84
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_7a .. :try_end_84} :catch_88
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_7a .. :try_end_84} :catch_11d
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_7a .. :try_end_84} :catch_85
    .catchall {:try_start_7a .. :try_end_84} :catchall_150

    goto :goto_8b

    :catch_85
    move-exception v0

    goto/16 :goto_f7

    :catch_88
    move-exception v0

    goto/16 :goto_131

    :cond_8b
    :goto_8b
    const-wide/32 v14, 0x186a0

    cmp-long v0, v12, v14

    const-string v14, "messages"

    if-ltz v0, :cond_d4

    .line 20
    :try_start_94
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 21
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v15, "Data loss, local db full"

    invoke-virtual {v0, v15}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    const-string v0, "rowid in (select rowid from messages order by rowid asc limit ?)"

    new-array v15, v9, [Ljava/lang/String;

    const-wide/32 v16, 0x186a1

    sub-long v16, v16, v12

    .line 22
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v15, v2

    .line 23
    invoke-virtual {v10, v14, v0, v15}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    int-to-long v12, v0

    cmp-long v0, v12, v16

    if-eqz v0, :cond_d4

    .line 24
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 25
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v15, "Different delete count than expected in local db. expected, received, difference"

    .line 26
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 27
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sub-long v16, v16, v12

    .line 28
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    .line 29
    invoke-virtual {v0, v15, v6, v2, v12}, Lcom/google/android/gms/measurement/internal/zzhc;->zzd(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 30
    :cond_d4
    invoke-virtual {v10, v14, v5, v4}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 31
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 32
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_dd
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_94 .. :try_end_dd} :catch_88
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_94 .. :try_end_dd} :catch_11d
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_94 .. :try_end_dd} :catch_85
    .catchall {:try_start_94 .. :try_end_dd} :catchall_150

    if-eqz v11, :cond_e2

    .line 37
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 38
    :cond_e2
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return v9

    :catchall_e6
    move-exception v0

    goto/16 :goto_152

    :catch_e9
    move-exception v0

    move-object v11, v5

    goto :goto_f7

    :catch_ec
    move-object v11, v5

    goto :goto_11d

    :catch_ee
    move-exception v0

    move-object v11, v5

    goto :goto_131

    :catchall_f1
    move-exception v0

    move-object v10, v5

    goto :goto_152

    :catch_f4
    move-exception v0

    move-object v10, v5

    move-object v11, v10

    :goto_f7
    if-eqz v10, :cond_102

    .line 33
    :try_start_f9
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v2

    if-eqz v2, :cond_102

    .line 34
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    :cond_102
    iget-object v2, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 35
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v2

    .line 36
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v2

    const-string v6, "Error writing entry to local database"

    invoke-virtual {v2, v6, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V

    iput-boolean v9, v1, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z
    :try_end_113
    .catchall {:try_start_f9 .. :try_end_113} :catchall_150

    if-eqz v11, :cond_118

    .line 37
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    :cond_118
    if-eqz v10, :cond_14a

    goto :goto_12a

    :catch_11b
    move-object v10, v5

    move-object v11, v10

    :catch_11d
    :goto_11d
    int-to-long v12, v8

    .line 39
    :try_start_11e
    invoke-static {v12, v13}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_121
    .catchall {:try_start_11e .. :try_end_121} :catchall_150

    add-int/lit8 v8, v8, 0x14

    if-eqz v11, :cond_128

    .line 37
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    :cond_128
    if-eqz v10, :cond_14a

    .line 38
    :goto_12a
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_14a

    :catch_12e
    move-exception v0

    move-object v10, v5

    move-object v11, v10

    .line 43
    :goto_131
    :try_start_131
    iget-object v2, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 40
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v2

    .line 41
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v2

    const-string v6, "Error writing entry; local database full"

    invoke-virtual {v2, v6, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V

    iput-boolean v9, v1, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z
    :try_end_142
    .catchall {:try_start_131 .. :try_end_142} :catchall_150

    if-eqz v11, :cond_147

    .line 37
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    :cond_147
    if-eqz v10, :cond_14a

    goto :goto_12a

    :cond_14a
    :goto_14a
    add-int/lit8 v7, v7, 0x1

    const/4 v2, 0x0

    const/4 v6, 0x5

    goto/16 :goto_61

    :catchall_150
    move-exception v0

    move-object v5, v11

    :goto_152
    if-eqz v5, :cond_157

    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_157
    if-eqz v10, :cond_15c

    .line 38
    invoke-virtual {v10}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 44
    :cond_15c
    throw v0

    .line 38
    :cond_15d
    iget-object v0, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 42
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zzj()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v2, "Failed to write entry to local database"

    invoke-virtual {v0, v2}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    const/4 v2, 0x0

    return v2
.end method


# virtual methods
.method protected final zzf()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method final zzh()Landroid/database/sqlite/SQLiteDatabase;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/database/sqlite/SQLiteException;
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return-object v1

    :cond_6
    iget-object v0, p0, Lcom/google/android/gms/measurement/internal/zzgv;->zzb:Lcom/google/android/gms/measurement/internal/zzgt;

    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzgt;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z

    return-object v1

    :cond_12
    return-object v0
.end method

.method public final zzi(I)Ljava/util/List;
    .registers 29

    move-object/from16 v1, p0

    .line 1
    const-string v2, "entry"

    const-string v3, "type"

    const-string v4, "Error reading entries from local database"

    const-string v5, "rowid"

    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/measurement/internal/zzjq;->zzg()V

    iget-boolean v0, v1, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z

    const/4 v6, 0x0

    if-eqz v0, :cond_13

    return-object v6

    :cond_13
    new-instance v7, Ljava/util/ArrayList;

    .line 2
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 3
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/measurement/internal/zzgv;->zzl()Z

    move-result v0

    if-eqz v0, :cond_34e

    const/4 v8, 0x5

    const/4 v9, 0x0

    move v11, v8

    move v10, v9

    :goto_22
    if-ge v10, v8, :cond_33d

    const/4 v12, 0x1

    .line 4
    :try_start_25
    invoke-virtual/range {p0 .. p0}, Lcom/google/android/gms/measurement/internal/zzgv;->zzh()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v15
    :try_end_29
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_25 .. :try_end_29} :catch_30b
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_25 .. :try_end_29} :catch_2f6
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_25 .. :try_end_29} :catch_2cb
    .catchall {:try_start_25 .. :try_end_29} :catchall_2c6

    if-nez v15, :cond_2e

    :try_start_2b
    iput-boolean v12, v1, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z

    return-object v6

    .line 5
    :cond_2e
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    const-string v0, "3"
    :try_end_33
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_2b .. :try_end_33} :catch_2be
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_2b .. :try_end_33} :catch_2b7
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2b .. :try_end_33} :catch_2b0
    .catchall {:try_start_2b .. :try_end_33} :catchall_2ab

    :try_start_33
    const-string v14, "messages"

    new-array v13, v12, [Ljava/lang/String;

    aput-object v5, v13, v9

    const-string v16, "type=?"

    new-array v8, v12, [Ljava/lang/String;

    aput-object v0, v8, v9

    const-string v20, "rowid desc"

    const-string v21, "1"
    :try_end_43
    .catchall {:try_start_33 .. :try_end_43} :catchall_298

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v0, v13

    move-object v13, v15

    move-object/from16 v22, v15

    move-object v15, v0

    move-object/from16 v17, v8

    .line 6
    :try_start_4e
    invoke-virtual/range {v13 .. v21}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8
    :try_end_52
    .catchall {:try_start_4e .. :try_end_52} :catchall_293

    .line 7
    :try_start_52
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    const-wide/16 v23, -0x1

    if-eqz v0, :cond_64

    .line 9
    invoke-interface {v8, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13
    :try_end_5e
    .catchall {:try_start_52 .. :try_end_5e} :catchall_28e

    if-eqz v8, :cond_82

    .line 8
    :try_start_60
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    goto :goto_82

    :cond_64
    if-eqz v8, :cond_80

    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    goto :goto_80

    :catchall_6a
    move-exception v0

    move-object/from16 v7, v22

    goto/16 :goto_2ad

    :catch_6f
    move-exception v0

    move-object v15, v7

    move-object/from16 v7, v22

    goto/16 :goto_2ce

    :catch_75
    move-object v15, v7

    move-object/from16 v7, v22

    goto/16 :goto_2bc

    :catch_7a
    move-exception v0

    move-object v15, v7

    move-object/from16 v7, v22

    goto/16 :goto_2c4

    :cond_80
    :goto_80
    move-wide/from16 v13, v23

    :cond_82
    :goto_82
    cmp-long v0, v13, v23

    if-eqz v0, :cond_95

    const-string v0, "rowid<?"

    new-array v8, v12, [Ljava/lang/String;

    .line 11
    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v8, v9

    move-object/from16 v16, v0

    move-object/from16 v17, v8

    goto :goto_99

    :cond_95
    move-object/from16 v16, v6

    move-object/from16 v17, v16

    :goto_99
    const/4 v0, 0x3

    new-array v8, v0, [Ljava/lang/String;

    aput-object v5, v8, v9

    aput-object v3, v8, v12

    const/4 v15, 0x2

    aput-object v2, v8, v15

    iget-object v14, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 12
    invoke-virtual {v14}, Lcom/google/android/gms/measurement/internal/zzio;->zzf()Lcom/google/android/gms/measurement/internal/zzam;

    move-result-object v13

    .line 13
    sget-object v0, Lcom/google/android/gms/measurement/internal/zzgi;->zzbl:Lcom/google/android/gms/measurement/internal/zzgg;

    .line 14
    invoke-virtual {v13, v6, v0}, Lcom/google/android/gms/measurement/internal/zzam;->zzx(Ljava/lang/String;Lcom/google/android/gms/measurement/internal/zzgg;)Z

    move-result v0

    const/4 v13, 0x4

    if-eqz v0, :cond_c6

    const/4 v6, 0x5

    new-array v0, v6, [Ljava/lang/String;

    aput-object v5, v0, v9

    aput-object v3, v0, v12

    aput-object v2, v0, v15

    const-string v8, "app_version"

    const/16 v18, 0x3

    aput-object v8, v0, v18

    const-string v8, "app_version_int"

    aput-object v8, v0, v13

    goto :goto_c8

    :cond_c6
    const/4 v6, 0x5

    move-object v0, v8

    :goto_c8
    const-string v8, "messages"

    const-string v20, "rowid asc"

    const/16 v18, 0x64

    .line 15
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v21

    const/16 v18, 0x0

    const/16 v19, 0x0

    move v6, v13

    move-object/from16 v13, v22

    move-object/from16 v25, v14

    move-object v14, v8

    move v8, v15

    move-object v15, v0

    .line 16
    invoke-virtual/range {v13 .. v21}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v13
    :try_end_e2
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_60 .. :try_end_e2} :catch_7a
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_60 .. :try_end_e2} :catch_75
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_60 .. :try_end_e2} :catch_6f
    .catchall {:try_start_60 .. :try_end_e2} :catchall_6a

    .line 17
    :goto_e2
    :try_start_e2
    invoke-interface {v13}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_235

    .line 18
    invoke-interface {v13, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v23

    .line 19
    invoke-interface {v13, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 20
    invoke-interface {v13, v8}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v14

    .line 21
    invoke-virtual/range {v25 .. v25}, Lcom/google/android/gms/measurement/internal/zzio;->zzf()Lcom/google/android/gms/measurement/internal/zzam;

    move-result-object v15

    sget-object v8, Lcom/google/android/gms/measurement/internal/zzgi;->zzbl:Lcom/google/android/gms/measurement/internal/zzgg;

    const/4 v12, 0x0

    .line 22
    invoke-virtual {v15, v12, v8}, Lcom/google/android/gms/measurement/internal/zzam;->zzx(Ljava/lang/String;Lcom/google/android/gms/measurement/internal/zzgg;)Z

    move-result v8

    if-eqz v8, :cond_10e

    const/4 v8, 0x3

    .line 23
    invoke-interface {v13, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 24
    invoke-interface {v13, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v18
    :try_end_10a
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_e2 .. :try_end_10a} :catch_287
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_e2 .. :try_end_10a} :catch_281
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_e2 .. :try_end_10a} :catch_27b
    .catchall {:try_start_e2 .. :try_end_10a} :catchall_276

    move-object v15, v7

    move-wide/from16 v6, v18

    goto :goto_114

    :cond_10e
    const-wide/16 v18, 0x0

    move-object v15, v7

    move-wide/from16 v6, v18

    const/4 v12, 0x0

    :goto_114
    if-nez v0, :cond_152

    .line 25
    :try_start_116
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8
    :try_end_11a
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_116 .. :try_end_11a} :catch_274
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_116 .. :try_end_11a} :catch_282
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_116 .. :try_end_11a} :catch_272
    .catchall {:try_start_116 .. :try_end_11a} :catchall_276

    .line 26
    :try_start_11a
    array-length v0, v14

    invoke-virtual {v8, v14, v9, v0}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 27
    invoke-virtual {v8, v9}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 28
    sget-object v0, Lcom/google/android/gms/measurement/internal/zzbh;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, v8}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/measurement/internal/zzbh;
    :try_end_129
    .catch Lcom/google/android/gms/common/internal/safeparcel/SafeParcelReader$ParseException; {:try_start_11a .. :try_end_129} :catch_139
    .catchall {:try_start_11a .. :try_end_129} :catchall_137

    .line 31
    :try_start_129
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    if-eqz v0, :cond_14b

    new-instance v8, Lcom/google/android/gms/measurement/internal/zzgu;

    invoke-direct {v8, v0, v12, v6, v7}, Lcom/google/android/gms/measurement/internal/zzgu;-><init>(Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;Ljava/lang/String;J)V

    .line 32
    invoke-interface {v15, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_136
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_129 .. :try_end_136} :catch_274
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_129 .. :try_end_136} :catch_282
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_129 .. :try_end_136} :catch_272
    .catchall {:try_start_129 .. :try_end_136} :catchall_276

    goto :goto_14b

    :catchall_137
    move-exception v0

    goto :goto_14e

    .line 10
    :catch_139
    :try_start_139
    iget-object v0, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 29
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 30
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v6, "Failed to load event from local database"

    invoke-virtual {v0, v6}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V
    :try_end_148
    .catchall {:try_start_139 .. :try_end_148} :catchall_137

    .line 31
    :try_start_148
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    :cond_14b
    :goto_14b
    const/4 v6, 0x3

    goto/16 :goto_22f

    :goto_14e
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 64
    throw v0

    :cond_152
    const/4 v8, 0x1

    if-ne v0, v8, :cond_190

    .line 33
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8
    :try_end_159
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_148 .. :try_end_159} :catch_274
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_148 .. :try_end_159} :catch_282
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_148 .. :try_end_159} :catch_272
    .catchall {:try_start_148 .. :try_end_159} :catchall_276

    .line 34
    :try_start_159
    array-length v0, v14

    invoke-virtual {v8, v14, v9, v0}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 35
    invoke-virtual {v8, v9}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 36
    sget-object v0, Lcom/google/android/gms/measurement/internal/zzqb;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, v8}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/measurement/internal/zzqb;
    :try_end_168
    .catch Lcom/google/android/gms/common/internal/safeparcel/SafeParcelReader$ParseException; {:try_start_159 .. :try_end_168} :catch_16e
    .catchall {:try_start_159 .. :try_end_168} :catchall_16c

    .line 39
    :try_start_168
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V
    :try_end_16b
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_168 .. :try_end_16b} :catch_274
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_168 .. :try_end_16b} :catch_282
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_168 .. :try_end_16b} :catch_272
    .catchall {:try_start_168 .. :try_end_16b} :catchall_276

    goto :goto_181

    :catchall_16c
    move-exception v0

    goto :goto_18c

    .line 64
    :catch_16e
    :try_start_16e
    iget-object v0, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 37
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 38
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v14, "Failed to load user property from local database"

    invoke-virtual {v0, v14}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V
    :try_end_17d
    .catchall {:try_start_16e .. :try_end_17d} :catchall_16c

    .line 39
    :try_start_17d
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    const/4 v0, 0x0

    :goto_181
    if-eqz v0, :cond_14b

    new-instance v8, Lcom/google/android/gms/measurement/internal/zzgu;

    invoke-direct {v8, v0, v12, v6, v7}, Lcom/google/android/gms/measurement/internal/zzgu;-><init>(Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;Ljava/lang/String;J)V

    .line 40
    invoke-interface {v15, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14b

    .line 39
    :goto_18c
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 65
    throw v0

    :cond_190
    const/4 v8, 0x2

    if-ne v0, v8, :cond_1ce

    .line 41
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8
    :try_end_197
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_17d .. :try_end_197} :catch_274
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_17d .. :try_end_197} :catch_282
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_17d .. :try_end_197} :catch_272
    .catchall {:try_start_17d .. :try_end_197} :catchall_276

    .line 42
    :try_start_197
    array-length v0, v14

    invoke-virtual {v8, v14, v9, v0}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 43
    invoke-virtual {v8, v9}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 44
    sget-object v0, Lcom/google/android/gms/measurement/internal/zzai;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 45
    invoke-interface {v0, v8}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/measurement/internal/zzai;
    :try_end_1a6
    .catch Lcom/google/android/gms/common/internal/safeparcel/SafeParcelReader$ParseException; {:try_start_197 .. :try_end_1a6} :catch_1ac
    .catchall {:try_start_197 .. :try_end_1a6} :catchall_1aa

    .line 49
    :try_start_1a6
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V
    :try_end_1a9
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_1a6 .. :try_end_1a9} :catch_274
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_1a6 .. :try_end_1a9} :catch_282
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1a6 .. :try_end_1a9} :catch_272
    .catchall {:try_start_1a6 .. :try_end_1a9} :catchall_276

    goto :goto_1bf

    :catchall_1aa
    move-exception v0

    goto :goto_1ca

    .line 65
    :catch_1ac
    :try_start_1ac
    iget-object v0, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 46
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v14, "Failed to load conditional user property from local database"

    .line 48
    invoke-virtual {v0, v14}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V
    :try_end_1bb
    .catchall {:try_start_1ac .. :try_end_1bb} :catchall_1aa

    .line 49
    :try_start_1bb
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    const/4 v0, 0x0

    :goto_1bf
    if-eqz v0, :cond_14b

    new-instance v8, Lcom/google/android/gms/measurement/internal/zzgu;

    invoke-direct {v8, v0, v12, v6, v7}, Lcom/google/android/gms/measurement/internal/zzgu;-><init>(Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;Ljava/lang/String;J)V

    .line 50
    invoke-interface {v15, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14b

    .line 49
    :goto_1ca
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 66
    throw v0

    :cond_1ce
    const/4 v8, 0x4

    if-ne v0, v8, :cond_20d

    .line 51
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8
    :try_end_1d5
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_1bb .. :try_end_1d5} :catch_274
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_1bb .. :try_end_1d5} :catch_282
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1bb .. :try_end_1d5} :catch_272
    .catchall {:try_start_1bb .. :try_end_1d5} :catchall_276

    .line 52
    :try_start_1d5
    array-length v0, v14

    invoke-virtual {v8, v14, v9, v0}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 53
    invoke-virtual {v8, v9}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 54
    sget-object v0, Lcom/google/android/gms/measurement/internal/zzbf;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, v8}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/measurement/internal/zzbf;
    :try_end_1e4
    .catch Lcom/google/android/gms/common/internal/safeparcel/SafeParcelReader$ParseException; {:try_start_1d5 .. :try_end_1e4} :catch_1ea
    .catchall {:try_start_1d5 .. :try_end_1e4} :catchall_1e8

    .line 58
    :try_start_1e4
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V
    :try_end_1e7
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_1e4 .. :try_end_1e7} :catch_274
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_1e4 .. :try_end_1e7} :catch_282
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1e4 .. :try_end_1e7} :catch_272
    .catchall {:try_start_1e4 .. :try_end_1e7} :catchall_276

    goto :goto_1fd

    :catchall_1e8
    move-exception v0

    goto :goto_209

    .line 66
    :catch_1ea
    :try_start_1ea
    iget-object v0, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 55
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 56
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v14, "Failed to load default event parameters from local database"

    .line 57
    invoke-virtual {v0, v14}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V
    :try_end_1f9
    .catchall {:try_start_1ea .. :try_end_1f9} :catchall_1e8

    .line 58
    :try_start_1f9
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    const/4 v0, 0x0

    :goto_1fd
    if-eqz v0, :cond_14b

    new-instance v8, Lcom/google/android/gms/measurement/internal/zzgu;

    invoke-direct {v8, v0, v12, v6, v7}, Lcom/google/android/gms/measurement/internal/zzgu;-><init>(Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;Ljava/lang/String;J)V

    .line 59
    invoke-interface {v15, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_14b

    .line 58
    :goto_209
    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    .line 67
    throw v0

    :cond_20d
    const/4 v6, 0x3

    if-ne v0, v6, :cond_220

    .line 59
    iget-object v0, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 62
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zzk()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v7, "Skipping app launch break"

    invoke-virtual {v0, v7}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    goto :goto_22f

    :cond_220
    iget-object v0, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 60
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v7, "Unknown record type in local database"

    invoke-virtual {v0, v7}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    :goto_22f
    move-object v7, v15

    const/4 v6, 0x4

    const/4 v8, 0x2

    const/4 v12, 0x1

    goto/16 :goto_e2

    :cond_235
    move-object v15, v7

    const-string v0, "messages"

    const-string v6, "rowid <= ?"

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/String;

    .line 68
    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v8, v9
    :try_end_243
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_1f9 .. :try_end_243} :catch_274
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_1f9 .. :try_end_243} :catch_282
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1f9 .. :try_end_243} :catch_272
    .catchall {:try_start_1f9 .. :try_end_243} :catchall_276

    move-object/from16 v7, v22

    .line 69
    :try_start_245
    invoke-virtual {v7, v0, v6, v8}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 70
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v6

    if-ge v0, v6, :cond_25e

    iget-object v0, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 71
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 72
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v6, "Fewer entries removed from local database than expected"

    invoke-virtual {v0, v6}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    .line 73
    :cond_25e
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 74
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_264
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_245 .. :try_end_264} :catch_270
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_245 .. :try_end_264} :catch_284
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_245 .. :try_end_264} :catch_26d
    .catchall {:try_start_245 .. :try_end_264} :catchall_330

    if-eqz v13, :cond_269

    .line 79
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    .line 80
    :cond_269
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return-object v15

    :catch_26d
    move-exception v0

    goto/16 :goto_2cf

    :catch_270
    move-exception v0

    goto :goto_28b

    :catch_272
    move-exception v0

    goto :goto_27d

    :catch_274
    move-exception v0

    goto :goto_289

    :catchall_276
    move-exception v0

    move-object/from16 v7, v22

    goto/16 :goto_331

    :catch_27b
    move-exception v0

    move-object v15, v7

    :goto_27d
    move-object/from16 v7, v22

    goto/16 :goto_2cf

    :catch_281
    move-object v15, v7

    :catch_282
    move-object/from16 v7, v22

    :catch_284
    move v8, v10

    goto/16 :goto_2fa

    :catch_287
    move-exception v0

    move-object v15, v7

    :goto_289
    move-object/from16 v7, v22

    :goto_28b
    move v8, v10

    goto/16 :goto_310

    :catchall_28e
    move-exception v0

    move-object v15, v7

    move-object/from16 v7, v22

    goto :goto_29f

    :catchall_293
    move-exception v0

    move-object v15, v7

    move-object/from16 v7, v22

    goto :goto_29e

    :catchall_298
    move-exception v0

    move-object/from16 v26, v15

    move-object v15, v7

    move-object/from16 v7, v26

    :goto_29e
    const/4 v8, 0x0

    :goto_29f
    if-eqz v8, :cond_2a4

    .line 8
    :try_start_2a1
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 10
    :cond_2a4
    throw v0
    :try_end_2a5
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_2a1 .. :try_end_2a5} :catch_2a9
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_2a1 .. :try_end_2a5} :catch_2bc
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2a1 .. :try_end_2a5} :catch_2a7
    .catchall {:try_start_2a1 .. :try_end_2a5} :catchall_2a5

    :catchall_2a5
    move-exception v0

    goto :goto_2ad

    :catch_2a7
    move-exception v0

    goto :goto_2ce

    :catch_2a9
    move-exception v0

    goto :goto_2c4

    :catchall_2ab
    move-exception v0

    move-object v7, v15

    :goto_2ad
    const/4 v6, 0x0

    goto/16 :goto_332

    :catch_2b0
    move-exception v0

    move-object/from16 v26, v15

    move-object v15, v7

    move-object/from16 v7, v26

    goto :goto_2ce

    :catch_2b7
    move-object/from16 v26, v15

    move-object v15, v7

    move-object/from16 v7, v26

    :catch_2bc
    :goto_2bc
    move v8, v10

    goto :goto_2f9

    :catch_2be
    move-exception v0

    move-object/from16 v26, v15

    move-object v15, v7

    move-object/from16 v7, v26

    :goto_2c4
    move v8, v10

    goto :goto_30f

    :catchall_2c6
    move-exception v0

    const/4 v6, 0x0

    const/4 v7, 0x0

    goto/16 :goto_332

    :catch_2cb
    move-exception v0

    move-object v15, v7

    const/4 v7, 0x0

    :goto_2ce
    const/4 v13, 0x0

    :goto_2cf
    if-eqz v7, :cond_2da

    .line 75
    :try_start_2d1
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v6

    if-eqz v6, :cond_2da

    .line 76
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    :cond_2da
    iget-object v6, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 77
    invoke-virtual {v6}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v6

    .line 78
    invoke-virtual {v6}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v6

    invoke-virtual {v6, v4, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v6, 0x1

    iput-boolean v6, v1, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z
    :try_end_2ea
    .catchall {:try_start_2d1 .. :try_end_2ea} :catchall_330

    if-eqz v13, :cond_2ef

    .line 79
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    :cond_2ef
    if-eqz v7, :cond_2f4

    .line 80
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_2f4
    move v8, v10

    goto :goto_328

    :catch_2f6
    move-object v15, v7

    move v8, v10

    const/4 v7, 0x0

    :goto_2f9
    const/4 v13, 0x0

    :goto_2fa
    int-to-long v9, v11

    .line 81
    :try_start_2fb
    invoke-static {v9, v10}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_2fe
    .catchall {:try_start_2fb .. :try_end_2fe} :catchall_330

    add-int/lit8 v11, v11, 0x14

    if-eqz v13, :cond_305

    .line 79
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    :cond_305
    if-eqz v7, :cond_328

    .line 80
    :goto_307
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_328

    :catch_30b
    move-exception v0

    move-object v15, v7

    move v8, v10

    const/4 v7, 0x0

    :goto_30f
    const/4 v13, 0x0

    .line 85
    :goto_310
    :try_start_310
    iget-object v9, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 82
    invoke-virtual {v9}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v9

    .line 83
    invoke-virtual {v9}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v9

    invoke-virtual {v9, v4, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v9, 0x1

    iput-boolean v9, v1, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z
    :try_end_320
    .catchall {:try_start_310 .. :try_end_320} :catchall_330

    if-eqz v13, :cond_325

    .line 79
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    :cond_325
    if-eqz v7, :cond_328

    goto :goto_307

    :cond_328
    :goto_328
    add-int/lit8 v10, v8, 0x1

    move-object v7, v15

    const/4 v6, 0x0

    const/4 v8, 0x5

    const/4 v9, 0x0

    goto/16 :goto_22

    :catchall_330
    move-exception v0

    :goto_331
    move-object v6, v13

    :goto_332
    if-eqz v6, :cond_337

    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    :cond_337
    if-eqz v7, :cond_33c

    .line 80
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 86
    :cond_33c
    throw v0

    .line 8
    :cond_33d
    iget-object v0, v1, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 84
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 85
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zzk()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v2, "Failed to read events from database in reasonable time"

    invoke-virtual {v0, v2}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    const/4 v2, 0x0

    return-object v2

    :cond_34e
    move-object v15, v7

    return-object v15
.end method

.method public final zzj()V
    .registers 4

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/measurement/internal/zzjq;->zzg()V

    .line 2
    :try_start_3
    invoke-virtual {p0}, Lcom/google/android/gms/measurement/internal/zzgv;->zzh()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    if-eqz v0, :cond_25

    const-string v1, "messages"

    const/4 v2, 0x0

    .line 3
    invoke-virtual {v0, v1, v2, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_25

    iget-object v1, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 4
    invoke-virtual {v1}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v1

    .line 5
    invoke-virtual {v1}, Lcom/google/android/gms/measurement/internal/zzhe;->zzj()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v1

    const-string v2, "Reset local analytics data. records"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_25
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_3 .. :try_end_25} :catch_26

    :cond_25
    return-void

    :catch_26
    move-exception v0

    iget-object v1, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 6
    invoke-virtual {v1}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v1

    .line 7
    invoke-virtual {v1}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v1

    const-string v2, "Error resetting local analytics data. error"

    invoke-virtual {v1, v2, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public final zzk()Z
    .registers 3

    const/4 v0, 0x0

    .line 1
    new-array v0, v0, [B

    const/4 v1, 0x3

    invoke-direct {p0, v1, v0}, Lcom/google/android/gms/measurement/internal/zzgv;->zzs(I[B)Z

    move-result v0

    return v0
.end method

.method final zzl()Z
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaT()Landroid/content/Context;

    move-result-object v1

    .line 2
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzf()Lcom/google/android/gms/measurement/internal/zzam;

    const-string v0, "google_app_measurement_local.db"

    .line 3
    invoke-virtual {v1, v0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method public final zzm()Z
    .registers 12

    .line 1
    const-string v0, "Error deleting app launch break from local database"

    invoke-virtual {p0}, Lcom/google/android/gms/measurement/internal/zzjq;->zzg()V

    iget-boolean v1, p0, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    goto/16 :goto_99

    .line 2
    :cond_c
    invoke-virtual {p0}, Lcom/google/android/gms/measurement/internal/zzgv;->zzl()Z

    move-result v1

    if-eqz v1, :cond_99

    const/4 v1, 0x5

    move v4, v1

    move v3, v2

    :goto_15
    if-ge v3, v1, :cond_8a

    const/4 v5, 0x0

    const/4 v6, 0x1

    .line 3
    :try_start_19
    invoke-virtual {p0}, Lcom/google/android/gms/measurement/internal/zzgv;->zzh()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    if-nez v5, :cond_23

    iput-boolean v6, p0, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z

    goto/16 :goto_99

    .line 4
    :cond_23
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    const-string v7, "messages"

    const-string v8, "type == ?"

    new-array v9, v6, [Ljava/lang/String;

    const/4 v10, 0x3

    .line 5
    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v2

    .line 6
    invoke-virtual {v5, v7, v8, v9}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 7
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 8
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_3c
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_19 .. :try_end_3c} :catch_44
    .catch Landroid/database/sqlite/SQLiteDatabaseLockedException; {:try_start_19 .. :try_end_3c} :catch_63
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_19 .. :try_end_3c} :catch_42
    .catchall {:try_start_19 .. :try_end_3c} :catchall_40

    .line 13
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    return v6

    :catchall_40
    move-exception v0

    goto :goto_84

    :catch_42
    move-exception v7

    goto :goto_46

    :catch_44
    move-exception v7

    goto :goto_6f

    :goto_46
    if-eqz v5, :cond_51

    .line 9
    :try_start_48
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z

    move-result v8

    if-eqz v8, :cond_51

    .line 10
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    :cond_51
    iget-object v8, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 11
    invoke-virtual {v8}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v8

    .line 12
    invoke-virtual {v8}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v8

    invoke-virtual {v8, v0, v7}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V

    iput-boolean v6, p0, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z

    if-eqz v5, :cond_81

    goto :goto_6b

    :catch_63
    int-to-long v6, v4

    .line 14
    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V
    :try_end_67
    .catchall {:try_start_48 .. :try_end_67} :catchall_40

    add-int/lit8 v4, v4, 0x14

    if-eqz v5, :cond_81

    .line 13
    :goto_6b
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    goto :goto_81

    .line 19
    :goto_6f
    :try_start_6f
    iget-object v8, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 15
    invoke-virtual {v8}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v8

    .line 16
    invoke-virtual {v8}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v8

    invoke-virtual {v8, v0, v7}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V

    iput-boolean v6, p0, Lcom/google/android/gms/measurement/internal/zzgv;->zzc:Z
    :try_end_7e
    .catchall {:try_start_6f .. :try_end_7e} :catchall_40

    if-eqz v5, :cond_81

    goto :goto_6b

    :cond_81
    :goto_81
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :goto_84
    if-eqz v5, :cond_89

    .line 13
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 20
    :cond_89
    throw v0

    .line 13
    :cond_8a
    iget-object v0, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 17
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 18
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zzk()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v1, "Error deleting app launch break from local database in reasonable time"

    .line 19
    invoke-virtual {v0, v1}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    :cond_99
    :goto_99
    return v2
.end method

.method public final zzn(Lcom/google/android/gms/measurement/internal/zzai;)Z
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzw()Lcom/google/android/gms/measurement/internal/zzqf;

    move-result-object v1

    .line 2
    invoke-virtual {v1, p1}, Lcom/google/android/gms/measurement/internal/zzqf;->zzay(Landroid/os/Parcelable;)[B

    move-result-object p1

    .line 3
    array-length v1, p1

    const/high16 v2, 0x20000

    if-le v1, v2, :cond_1e

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object p1

    .line 5
    invoke-virtual {p1}, Lcom/google/android/gms/measurement/internal/zzhe;->zzh()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object p1

    const-string v0, "Conditional user property too long for local database. Sending directly to service"

    .line 6
    invoke-virtual {p1, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_1e
    const/4 v0, 0x2

    .line 7
    invoke-direct {p0, v0, p1}, Lcom/google/android/gms/measurement/internal/zzgv;->zzs(I[B)Z

    move-result p1

    return p1
.end method

.method public final zzo(Lcom/google/android/gms/measurement/internal/zzbf;)Z
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzw()Lcom/google/android/gms/measurement/internal/zzqf;

    move-result-object v1

    .line 2
    invoke-virtual {v1, p1}, Lcom/google/android/gms/measurement/internal/zzqf;->zzay(Landroid/os/Parcelable;)[B

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_1b

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object p1

    .line 4
    invoke-virtual {p1}, Lcom/google/android/gms/measurement/internal/zzhe;->zzh()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object p1

    const-string v0, "Null default event parameters; not writing to database"

    invoke-virtual {p1, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    return v1

    :cond_1b
    array-length v2, p1

    const/high16 v3, 0x20000

    if-le v2, v3, :cond_2e

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object p1

    .line 6
    invoke-virtual {p1}, Lcom/google/android/gms/measurement/internal/zzhe;->zzh()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object p1

    const-string v0, "Default event parameters too long for local database. Sending directly to service"

    .line 7
    invoke-virtual {p1, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    return v1

    :cond_2e
    const/4 v0, 0x4

    .line 8
    invoke-direct {p0, v0, p1}, Lcom/google/android/gms/measurement/internal/zzgv;->zzs(I[B)Z

    move-result p1

    return p1
.end method

.method public final zzp(Lcom/google/android/gms/measurement/internal/zzbh;)Z
    .registers 5

    .line 1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const/4 v1, 0x0

    .line 2
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/measurement/internal/zzbi;->zza(Lcom/google/android/gms/measurement/internal/zzbh;Landroid/os/Parcel;I)V

    .line 3
    invoke-virtual {v0}, Landroid/os/Parcel;->marshall()[B

    move-result-object p1

    .line 4
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5
    array-length v0, p1

    const/high16 v2, 0x20000

    if-le v0, v2, :cond_24

    iget-object p1, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 6
    invoke-virtual {p1}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object p1

    .line 7
    invoke-virtual {p1}, Lcom/google/android/gms/measurement/internal/zzhe;->zzh()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object p1

    const-string v0, "Event is too long for local database. Sending event directly to service"

    .line 8
    invoke-virtual {p1, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    return v1

    .line 9
    :cond_24
    invoke-direct {p0, v1, p1}, Lcom/google/android/gms/measurement/internal/zzgv;->zzs(I[B)Z

    move-result p1

    return p1
.end method

.method public final zzq(Lcom/google/android/gms/measurement/internal/zzqb;)Z
    .registers 5

    .line 1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const/4 v1, 0x0

    .line 2
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/measurement/internal/zzqc;->zza(Lcom/google/android/gms/measurement/internal/zzqb;Landroid/os/Parcel;I)V

    .line 3
    invoke-virtual {v0}, Landroid/os/Parcel;->marshall()[B

    move-result-object p1

    .line 4
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 5
    array-length v0, p1

    const/high16 v2, 0x20000

    if-le v0, v2, :cond_24

    iget-object p1, p0, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 6
    invoke-virtual {p1}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object p1

    .line 7
    invoke-virtual {p1}, Lcom/google/android/gms/measurement/internal/zzhe;->zzh()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object p1

    const-string v0, "User property too long for local database. Sending directly to service"

    .line 8
    invoke-virtual {p1, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zza(Ljava/lang/String;)V

    return v1

    :cond_24
    const/4 v0, 0x1

    .line 9
    invoke-direct {p0, v0, p1}, Lcom/google/android/gms/measurement/internal/zzgv;->zzs(I[B)Z

    move-result p1

    return p1
.end method

###### Class com.google.android.gms.measurement.internal.zzae (com.google.android.gms.measurement.internal.zzae)
.class final Lcom/google/android/gms/measurement/internal/zzae;
.super Lcom/google/android/gms/measurement/internal/zzpg;
.source "com.google.android.gms:play-services-measurement@@22.4.0"


# instance fields
.field private zza:Ljava/lang/String;

.field private zzb:Ljava/util/Set;

.field private zzc:Ljava/util/Map;

.field private zzd:Ljava/lang/Long;

.field private zze:Ljava/lang/Long;


# direct methods
.method constructor <init>(Lcom/google/android/gms/measurement/internal/zzpv;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/google/android/gms/measurement/internal/zzpg;-><init>(Lcom/google/android/gms/measurement/internal/zzpv;)V

    return-void
.end method

.method private final zzd(Ljava/lang/Integer;)Lcom/google/android/gms/measurement/internal/zzy;
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/measurement/internal/zzae;->zzc:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/google/android/gms/measurement/internal/zzae;->zzc:Ljava/util/Map;

    .line 2
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/measurement/internal/zzy;

    return-object p1

    :cond_11
    new-instance v0, Lcom/google/android/gms/measurement/internal/zzy;

    iget-object v1, p0, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    const/4 v2, 0x0

    .line 3
    invoke-direct {v0, p0, v1, v2}, Lcom/google/android/gms/measurement/internal/zzy;-><init>(Lcom/google/android/gms/measurement/internal/zzae;Ljava/lang/String;Lcom/google/android/gms/measurement/internal/zzad;)V

    iget-object v1, p0, Lcom/google/android/gms/measurement/internal/zzae;->zzc:Ljava/util/Map;

    .line 4
    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private final zzf(II)Z
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/measurement/internal/zzae;->zzc:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/measurement/internal/zzy;

    if-nez p1, :cond_10

    const/4 p1, 0x0

    return p1

    :cond_10
    invoke-static {p1}, Lcom/google/android/gms/measurement/internal/zzy;->zzb(Lcom/google/android/gms/measurement/internal/zzy;)Ljava/util/BitSet;

    move-result-object p1

    .line 2
    invoke-virtual {p1, p2}, Ljava/util/BitSet;->get(I)Z

    move-result p1

    return p1
.end method


# virtual methods
.method final zza(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/lang/Long;Ljava/lang/Long;Z)Ljava/util/List;
    .registers 36

    move-object/from16 v10, p0

    .line 1
    const-string v11, "current_results"

    invoke-static/range {p1 .. p1}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    .line 2
    invoke-static/range {p2 .. p2}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    invoke-static/range {p3 .. p3}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, p1

    iput-object v0, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    new-instance v0, Ljava/util/HashSet;

    .line 4
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzb:Ljava/util/Set;

    .line 5
    new-instance v0, Landroidx/collection/ArrayMap;

    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object v0, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzc:Ljava/util/Map;

    move-object/from16 v0, p4

    iput-object v0, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzd:Ljava/lang/Long;

    move-object/from16 v0, p5

    iput-object v0, v10, Lcom/google/android/gms/measurement/internal/zzae;->zze:Ljava/lang/Long;

    .line 6
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v1, :cond_47

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/measurement/zzhm;

    .line 7
    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/zzhm;->zzh()Ljava/lang/String;

    move-result-object v1

    const-string v2, "_s"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    move v1, v13

    goto :goto_48

    :cond_47
    move v1, v12

    .line 8
    :goto_48
    invoke-static {}, Lcom/google/android/gms/internal/measurement/zzpq;->zzb()Z

    iget-object v0, v10, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 9
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzf()Lcom/google/android/gms/measurement/internal/zzam;

    move-result-object v2

    iget-object v3, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    .line 10
    sget-object v4, Lcom/google/android/gms/measurement/internal/zzgi;->zzaE:Lcom/google/android/gms/measurement/internal/zzgg;

    .line 11
    invoke-virtual {v2, v3, v4}, Lcom/google/android/gms/measurement/internal/zzam;->zzx(Ljava/lang/String;Lcom/google/android/gms/measurement/internal/zzgg;)Z

    move-result v14

    .line 12
    invoke-static {}, Lcom/google/android/gms/internal/measurement/zzpq;->zzb()Z

    .line 13
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzf()Lcom/google/android/gms/measurement/internal/zzam;

    move-result-object v0

    iget-object v2, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    sget-object v3, Lcom/google/android/gms/measurement/internal/zzgi;->zzaD:Lcom/google/android/gms/measurement/internal/zzgg;

    .line 14
    invoke-virtual {v0, v2, v3}, Lcom/google/android/gms/measurement/internal/zzam;->zzx(Ljava/lang/String;Lcom/google/android/gms/measurement/internal/zzgg;)Z

    move-result v15

    if-eqz v1, :cond_ad

    iget-object v0, v10, Lcom/google/android/gms/measurement/internal/zzoz;->zzg:Lcom/google/android/gms/measurement/internal/zzpv;

    .line 15
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzpv;->zzj()Lcom/google/android/gms/measurement/internal/zzaw;

    move-result-object v2

    iget-object v3, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    .line 16
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzpg;->zzav()V

    .line 17
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzjq;->zzg()V

    .line 18
    invoke-static {v3}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Landroid/content/ContentValues;

    .line 19
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v4, "current_session_count"

    .line 20
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 21
    :try_start_89
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzaw;->zzj()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    const-string v5, "events"

    const-string v6, "app_id = ?"

    new-array v7, v13, [Ljava/lang/String;

    aput-object v3, v7, v12

    .line 22
    invoke-virtual {v4, v5, v0, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_98
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_89 .. :try_end_98} :catch_99

    goto :goto_ad

    :catch_99
    move-exception v0

    .line 45
    iget-object v2, v2, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 23
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v2

    .line 24
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v2

    invoke-static {v3}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Error resetting session-scoped event counts. appId"

    .line 25
    invoke-virtual {v2, v4, v3, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 26
    :cond_ad
    :goto_ad
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    const-string v9, "Failed to merge filter. appId"

    const-string v8, "Database error querying filters. appId"

    const-string v16, "data"

    const-string v7, "audience_id"

    const/4 v6, 0x2

    if-eqz v15, :cond_181

    if-eqz v14, :cond_181

    iget-object v0, v10, Lcom/google/android/gms/measurement/internal/zzoz;->zzg:Lcom/google/android/gms/measurement/internal/zzpv;

    .line 27
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzpv;->zzj()Lcom/google/android/gms/measurement/internal/zzaw;

    move-result-object v2

    iget-object v3, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    .line 28
    invoke-static {v3}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Landroidx/collection/ArrayMap;

    .line 29
    invoke-direct {v4}, Landroidx/collection/ArrayMap;-><init>()V

    .line 30
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzaw;->zzj()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v17

    :try_start_d2
    const-string v18, "event_filters"

    new-array v0, v6, [Ljava/lang/String;

    aput-object v7, v0, v12

    aput-object v16, v0, v13

    const-string v20, "app_id=?"

    new-array v5, v13, [Ljava/lang/String;

    aput-object v3, v5, v12

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v22, 0x0

    move-object/from16 v19, v0

    move-object/from16 v21, v5

    .line 31
    invoke-virtual/range {v17 .. v24}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_ee
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_d2 .. :try_end_ee} :catch_161
    .catchall {:try_start_d2 .. :try_end_ee} :catchall_15e

    .line 32
    :try_start_ee
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_150

    .line 33
    :goto_f4
    invoke-interface {v5, v13}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v0
    :try_end_f8
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_ee .. :try_end_f8} :catch_15c
    .catchall {:try_start_ee .. :try_end_f8} :catchall_15a

    .line 34
    :try_start_f8
    invoke-static {}, Lcom/google/android/gms/internal/measurement/zzfj;->zzc()Lcom/google/android/gms/internal/measurement/zzfi;

    move-result-object v13

    invoke-static {v13, v0}, Lcom/google/android/gms/measurement/internal/zzqa;->zzp(Lcom/google/android/gms/internal/measurement/zzng;[B)Lcom/google/android/gms/internal/measurement/zzng;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/measurement/zzfi;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/measurement/zzlz;->zzba()Lcom/google/android/gms/internal/measurement/zzmd;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/measurement/zzfj;
    :try_end_108
    .catch Ljava/io/IOException; {:try_start_f8 .. :try_end_108} :catch_12e
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_f8 .. :try_end_108} :catch_15c
    .catchall {:try_start_f8 .. :try_end_108} :catchall_15a

    .line 38
    :try_start_108
    invoke-virtual {v0}, Lcom/google/android/gms/internal/measurement/zzfj;->zzo()Z

    move-result v13

    if-nez v13, :cond_10f

    goto :goto_140

    .line 39
    :cond_10f
    invoke-interface {v5, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    .line 40
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v4, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/List;

    if-nez v17, :cond_128

    new-instance v12, Ljava/util/ArrayList;

    .line 41
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 42
    invoke-interface {v4, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12a

    :cond_128
    move-object/from16 v12, v17

    .line 43
    :goto_12a
    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_140

    :catch_12e
    move-exception v0

    .line 51
    iget-object v12, v2, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 35
    invoke-virtual {v12}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v12

    .line 36
    invoke-virtual {v12}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v12

    invoke-static {v3}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    .line 37
    invoke-virtual {v12, v9, v13, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 44
    :goto_140
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_144
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_108 .. :try_end_144} :catch_15c
    .catchall {:try_start_108 .. :try_end_144} :catchall_15a

    if-nez v0, :cond_14d

    if-eqz v5, :cond_14b

    .line 45
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_14b
    move-object v12, v4

    goto :goto_182

    :cond_14d
    const/4 v12, 0x0

    const/4 v13, 0x1

    goto :goto_f4

    .line 46
    :cond_150
    :try_start_150
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_154
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_150 .. :try_end_154} :catch_15c
    .catchall {:try_start_150 .. :try_end_154} :catchall_15a

    if-eqz v5, :cond_181

    .line 45
    :goto_156
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    goto :goto_181

    :catchall_15a
    move-exception v0

    goto :goto_17b

    :catch_15c
    move-exception v0

    goto :goto_163

    :catchall_15e
    move-exception v0

    const/4 v5, 0x0

    goto :goto_17b

    :catch_161
    move-exception v0

    const/4 v5, 0x0

    .line 25
    :goto_163
    :try_start_163
    iget-object v2, v2, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 47
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v2

    .line 48
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v2

    invoke-static {v3}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 49
    invoke-virtual {v2, v8, v3, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 50
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_178
    .catchall {:try_start_163 .. :try_end_178} :catchall_15a

    if-eqz v5, :cond_181

    goto :goto_156

    :goto_17b
    if-eqz v5, :cond_180

    .line 45
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 51
    :cond_180
    throw v0

    :cond_181
    :goto_181
    move-object v12, v0

    .line 45
    :goto_182
    iget-object v0, v10, Lcom/google/android/gms/measurement/internal/zzoz;->zzg:Lcom/google/android/gms/measurement/internal/zzpv;

    .line 52
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzpv;->zzj()Lcom/google/android/gms/measurement/internal/zzaw;

    move-result-object v2

    iget-object v3, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    .line 53
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzpg;->zzav()V

    .line 54
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzjq;->zzg()V

    .line 55
    invoke-static {v3}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    .line 56
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzaw;->zzj()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v17

    :try_start_197
    const-string v18, "audience_filter_values"

    new-array v0, v6, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v7, v0, v4

    const/4 v5, 0x1

    aput-object v11, v0, v5

    const-string v20, "app_id=?"

    new-array v13, v5, [Ljava/lang/String;

    aput-object v3, v13, v4

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v22, 0x0

    move-object/from16 v19, v0

    move-object/from16 v21, v13

    .line 57
    invoke-virtual/range {v17 .. v24}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_1b5
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_197 .. :try_end_1b5} :catch_22e
    .catchall {:try_start_197 .. :try_end_1b5} :catchall_22a

    .line 58
    :try_start_1b5
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-nez v0, :cond_1c9

    .line 70
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_1bf
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1b5 .. :try_end_1bf} :catch_226
    .catchall {:try_start_1b5 .. :try_end_1bf} :catchall_a75

    if-eqz v4, :cond_1c4

    .line 69
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    :cond_1c4
    move-object v13, v0

    move-object/from16 v20, v7

    goto/16 :goto_24f

    .line 93
    :cond_1c9
    :try_start_1c9
    new-instance v5, Landroidx/collection/ArrayMap;

    .line 59
    invoke-direct {v5}, Landroidx/collection/ArrayMap;-><init>()V

    :goto_1ce
    const/4 v13, 0x0

    .line 60
    invoke-interface {v4, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    const/4 v13, 0x1

    .line 61
    invoke-interface {v4, v13}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v0
    :try_end_1d8
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1c9 .. :try_end_1d8} :catch_226
    .catchall {:try_start_1c9 .. :try_end_1d8} :catchall_a75

    .line 62
    :try_start_1d8
    invoke-static {}, Lcom/google/android/gms/internal/measurement/zzic;->zze()Lcom/google/android/gms/internal/measurement/zzib;

    move-result-object v13

    invoke-static {v13, v0}, Lcom/google/android/gms/measurement/internal/zzqa;->zzp(Lcom/google/android/gms/internal/measurement/zzng;[B)Lcom/google/android/gms/internal/measurement/zzng;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/measurement/zzib;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/measurement/zzlz;->zzba()Lcom/google/android/gms/internal/measurement/zzmd;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/measurement/zzic;
    :try_end_1e8
    .catch Ljava/io/IOException; {:try_start_1d8 .. :try_end_1e8} :catch_1f4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1d8 .. :try_end_1e8} :catch_226
    .catchall {:try_start_1d8 .. :try_end_1e8} :catchall_a75

    .line 67
    :try_start_1e8
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v5, v13, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v19, v5

    move-object/from16 v20, v7

    goto :goto_210

    :catch_1f4
    move-exception v0

    .line 99
    iget-object v13, v2, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 63
    invoke-virtual {v13}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v13

    .line 64
    invoke-virtual {v13}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v13

    const-string v6, "Failed to merge filter results. appId, audienceId, error"

    move-object/from16 v19, v5

    invoke-static {v3}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5
    :try_end_207
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1e8 .. :try_end_207} :catch_226
    .catchall {:try_start_1e8 .. :try_end_207} :catchall_a75

    move-object/from16 v20, v7

    .line 65
    :try_start_209
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 66
    invoke-virtual {v13, v6, v5, v7, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzd(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 68
    :goto_210
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_214
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_209 .. :try_end_214} :catch_224
    .catchall {:try_start_209 .. :try_end_214} :catchall_a75

    if-nez v0, :cond_21e

    if-eqz v4, :cond_21b

    .line 69
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    :cond_21b
    move-object/from16 v13, v19

    goto :goto_24f

    :cond_21e
    move-object/from16 v5, v19

    move-object/from16 v7, v20

    const/4 v6, 0x2

    goto :goto_1ce

    :catch_224
    move-exception v0

    goto :goto_232

    :catch_226
    move-exception v0

    move-object/from16 v20, v7

    goto :goto_232

    :catchall_22a
    move-exception v0

    const/4 v5, 0x0

    goto/16 :goto_a77

    :catch_22e
    move-exception v0

    move-object/from16 v20, v7

    const/4 v4, 0x0

    .line 37
    :goto_232
    :try_start_232
    iget-object v2, v2, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 71
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v2

    .line 72
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v2

    const-string v5, "Database error querying filter results. appId"

    invoke-static {v3}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 73
    invoke-virtual {v2, v5, v3, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 74
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_249
    .catchall {:try_start_232 .. :try_end_249} :catchall_a75

    if-eqz v4, :cond_24e

    .line 69
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    :cond_24e
    move-object v13, v0

    .line 76
    :goto_24f
    invoke-interface {v13}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_25b

    move-object v12, v8

    move-object v13, v9

    :goto_257
    move-object/from16 v28, v20

    goto/16 :goto_5ad

    .line 199
    :cond_25b
    new-instance v2, Ljava/util/HashSet;

    .line 77
    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    if-eqz v1, :cond_40a

    iget-object v1, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    iget-object v0, v10, Lcom/google/android/gms/measurement/internal/zzoz;->zzg:Lcom/google/android/gms/measurement/internal/zzpv;

    .line 78
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzpv;->zzj()Lcom/google/android/gms/measurement/internal/zzaw;

    move-result-object v3

    iget-object v4, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    .line 79
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzpg;->zzav()V

    .line 80
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzjq;->zzg()V

    .line 81
    invoke-static {v4}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Landroidx/collection/ArrayMap;

    .line 82
    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    .line 83
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzaw;->zzj()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    :try_start_282
    const-string v6, "select audience_id, filter_id from event_filters where app_id = ? and session_scoped = 1 UNION select audience_id, filter_id from property_filters where app_id = ? and session_scoped = 1;"
    :try_end_284
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_282 .. :try_end_284} :catch_2de
    .catchall {:try_start_282 .. :try_end_284} :catchall_2da

    move-object/from16 v17, v8

    const/4 v7, 0x2

    :try_start_287
    new-array v8, v7, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v4, v8, v7

    const/16 v19, 0x1

    aput-object v4, v8, v19

    .line 84
    invoke-virtual {v5, v6, v8}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_294
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_287 .. :try_end_294} :catch_2d8
    .catchall {:try_start_287 .. :try_end_294} :catchall_2da

    .line 85
    :try_start_294
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_2cc

    .line 86
    :goto_29a
    invoke-interface {v5, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 87
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    if-nez v7, :cond_2b2

    new-instance v7, Ljava/util/ArrayList;

    .line 88
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 89
    invoke-interface {v0, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b2
    const/4 v6, 0x1

    .line 90
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 91
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6
    :try_end_2c2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_294 .. :try_end_2c2} :catch_2d6
    .catchall {:try_start_294 .. :try_end_2c2} :catchall_2d3

    if-nez v6, :cond_2ca

    if-eqz v5, :cond_2fc

    .line 93
    :goto_2c6
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    goto :goto_2fc

    :cond_2ca
    const/4 v7, 0x0

    goto :goto_29a

    .line 94
    :cond_2cc
    :try_start_2cc
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_2d0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2cc .. :try_end_2d0} :catch_2d6
    .catchall {:try_start_2cc .. :try_end_2d0} :catchall_2d3

    if-eqz v5, :cond_2fc

    goto :goto_2c6

    :catchall_2d3
    move-exception v0

    goto/16 :goto_404

    :catch_2d6
    move-exception v0

    goto :goto_2e2

    :catch_2d8
    move-exception v0

    goto :goto_2e1

    :catchall_2da
    move-exception v0

    const/4 v5, 0x0

    goto/16 :goto_404

    :catch_2de
    move-exception v0

    move-object/from16 v17, v8

    :goto_2e1
    const/4 v5, 0x0

    .line 192
    :goto_2e2
    :try_start_2e2
    iget-object v3, v3, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 95
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v3

    .line 96
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v3

    const-string v6, "Database error querying scoped filters. appId"

    invoke-static {v4}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 97
    invoke-virtual {v3, v6, v4, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 98
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_2f9
    .catchall {:try_start_2e2 .. :try_end_2f9} :catchall_2d3

    if-eqz v5, :cond_2fc

    goto :goto_2c6

    .line 100
    :cond_2fc
    :goto_2fc
    invoke-static {v1}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    .line 101
    invoke-static {v13}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Landroidx/collection/ArrayMap;

    .line 102
    invoke-direct {v1}, Landroidx/collection/ArrayMap;-><init>()V

    .line 103
    invoke-interface {v13}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_30f

    goto/16 :goto_402

    .line 104
    :cond_30f
    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_317
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_402

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 105
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v13, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/gms/internal/measurement/zzic;

    .line 106
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    if-eqz v7, :cond_3f5

    .line 107
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_341

    goto/16 :goto_3f5

    .line 108
    :cond_341
    iget-object v5, v10, Lcom/google/android/gms/measurement/internal/zzoz;->zzg:Lcom/google/android/gms/measurement/internal/zzpv;

    .line 109
    invoke-virtual {v5}, Lcom/google/android/gms/measurement/internal/zzpv;->zzA()Lcom/google/android/gms/measurement/internal/zzqa;

    move-result-object v8

    move-object/from16 v19, v0

    .line 110
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/zzic;->zzi()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v8, v0, v7}, Lcom/google/android/gms/measurement/internal/zzqa;->zzt(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 111
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_3f1

    .line 112
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/zzmd;->zzch()Lcom/google/android/gms/internal/measurement/zzlz;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/measurement/zzib;

    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzib;->zzf()Lcom/google/android/gms/internal/measurement/zzib;

    invoke-virtual {v8, v0}, Lcom/google/android/gms/internal/measurement/zzib;->zzb(Ljava/lang/Iterable;)Lcom/google/android/gms/internal/measurement/zzib;

    .line 113
    invoke-virtual {v5}, Lcom/google/android/gms/measurement/internal/zzpv;->zzA()Lcom/google/android/gms/measurement/internal/zzqa;

    move-result-object v0

    .line 114
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/zzic;->zzk()Ljava/util/List;

    move-result-object v5

    invoke-virtual {v0, v5, v7}, Lcom/google/android/gms/measurement/internal/zzqa;->zzt(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 115
    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzib;->zzh()Lcom/google/android/gms/internal/measurement/zzib;

    invoke-virtual {v8, v0}, Lcom/google/android/gms/internal/measurement/zzib;->zzd(Ljava/lang/Iterable;)Lcom/google/android/gms/internal/measurement/zzib;

    new-instance v0, Ljava/util/ArrayList;

    .line 116
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 117
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/zzic;->zzh()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_382
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_3aa

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v22, v3

    move-object/from16 v3, v21

    check-cast v3, Lcom/google/android/gms/internal/measurement/zzhk;

    .line 118
    invoke-virtual {v3}, Lcom/google/android/gms/internal/measurement/zzhk;->zza()I

    move-result v21

    move-object/from16 v23, v5

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v7, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3a5

    .line 119
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3a5
    move-object/from16 v3, v22

    move-object/from16 v5, v23

    goto :goto_382

    :cond_3aa
    move-object/from16 v22, v3

    .line 120
    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzib;->zze()Lcom/google/android/gms/internal/measurement/zzib;

    .line 121
    invoke-virtual {v8, v0}, Lcom/google/android/gms/internal/measurement/zzib;->zza(Ljava/lang/Iterable;)Lcom/google/android/gms/internal/measurement/zzib;

    new-instance v0, Ljava/util/ArrayList;

    .line 122
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 123
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/zzic;->zzj()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3bf
    :goto_3bf
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3dd

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/measurement/zzie;

    .line 124
    invoke-virtual {v5}, Lcom/google/android/gms/internal/measurement/zzie;->zzb()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v7, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3bf

    .line 125
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3bf

    .line 126
    :cond_3dd
    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzib;->zzg()Lcom/google/android/gms/internal/measurement/zzib;

    .line 127
    invoke-virtual {v8, v0}, Lcom/google/android/gms/internal/measurement/zzib;->zzc(Ljava/lang/Iterable;)Lcom/google/android/gms/internal/measurement/zzib;

    .line 128
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzlz;->zzba()Lcom/google/android/gms/internal/measurement/zzmd;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/measurement/zzic;

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3fc

    :cond_3f1
    move-object/from16 v0, v19

    goto/16 :goto_317

    :cond_3f5
    :goto_3f5
    move-object/from16 v19, v0

    move-object/from16 v22, v3

    .line 108
    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3fc
    move-object/from16 v0, v19

    move-object/from16 v3, v22

    goto/16 :goto_317

    :cond_402
    :goto_402
    move-object v0, v1

    goto :goto_40d

    :goto_404
    if-eqz v5, :cond_409

    .line 93
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 99
    :cond_409
    throw v0

    :cond_40a
    move-object/from16 v17, v8

    move-object v0, v13

    .line 129
    :goto_40d
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_411
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a8

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v21

    .line 130
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/measurement/zzic;

    new-instance v5, Ljava/util/BitSet;

    .line 131
    invoke-direct {v5}, Ljava/util/BitSet;-><init>()V

    new-instance v6, Ljava/util/BitSet;

    .line 132
    invoke-direct {v6}, Ljava/util/BitSet;-><init>()V

    new-instance v7, Landroidx/collection/ArrayMap;

    .line 133
    invoke-direct {v7}, Landroidx/collection/ArrayMap;-><init>()V

    if-eqz v1, :cond_479

    .line 134
    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/zzic;->zza()I

    move-result v2

    if-nez v2, :cond_443

    goto :goto_479

    .line 147
    :cond_443
    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/zzic;->zzh()Ljava/util/List;

    move-result-object v2

    .line 135
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_44b
    :goto_44b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_479

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/measurement/zzhk;

    .line 136
    invoke-virtual {v3}, Lcom/google/android/gms/internal/measurement/zzhk;->zzh()Z

    move-result v4

    if-eqz v4, :cond_44b

    .line 137
    invoke-virtual {v3}, Lcom/google/android/gms/internal/measurement/zzhk;->zza()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 138
    invoke-virtual {v3}, Lcom/google/android/gms/internal/measurement/zzhk;->zzg()Z

    move-result v8

    if-eqz v8, :cond_474

    .line 139
    invoke-virtual {v3}, Lcom/google/android/gms/internal/measurement/zzhk;->zzb()J

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    goto :goto_475

    :cond_474
    const/4 v3, 0x0

    .line 140
    :goto_475
    invoke-interface {v7, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_44b

    .line 134
    :cond_479
    :goto_479
    new-instance v8, Landroidx/collection/ArrayMap;

    .line 141
    invoke-direct {v8}, Landroidx/collection/ArrayMap;-><init>()V

    if-eqz v1, :cond_4c5

    .line 142
    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/zzic;->zzc()I

    move-result v2

    if-nez v2, :cond_487

    goto :goto_4c5

    .line 167
    :cond_487
    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/zzic;->zzj()Ljava/util/List;

    move-result-object v2

    .line 143
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_48f
    :goto_48f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/measurement/zzie;

    .line 144
    invoke-virtual {v3}, Lcom/google/android/gms/internal/measurement/zzie;->zzi()Z

    move-result v4

    if-eqz v4, :cond_48f

    invoke-virtual {v3}, Lcom/google/android/gms/internal/measurement/zzie;->zza()I

    move-result v4

    if-lez v4, :cond_48f

    .line 145
    invoke-virtual {v3}, Lcom/google/android/gms/internal/measurement/zzie;->zzb()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 146
    invoke-virtual {v3}, Lcom/google/android/gms/internal/measurement/zzie;->zza()I

    move-result v22

    move-object/from16 v23, v0

    add-int/lit8 v0, v22, -0x1

    invoke-virtual {v3, v0}, Lcom/google/android/gms/internal/measurement/zzie;->zzc(I)J

    move-result-wide v24

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 147
    invoke-interface {v8, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v23

    goto :goto_48f

    :cond_4c5
    :goto_4c5
    move-object/from16 v23, v0

    if-eqz v1, :cond_514

    const/4 v0, 0x0

    .line 148
    :goto_4ca
    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/zzic;->zzd()I

    move-result v2

    mul-int/lit8 v2, v2, 0x40

    if-ge v0, v2, :cond_514

    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/zzic;->zzk()Ljava/util/List;

    move-result-object v2

    .line 149
    invoke-static {v2, v0}, Lcom/google/android/gms/measurement/internal/zzqa;->zzy(Ljava/util/List;I)Z

    move-result v2

    if-eqz v2, :cond_506

    iget-object v2, v10, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 150
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v2

    .line 151
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzhe;->zzj()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v2

    .line 152
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object/from16 v22, v9

    const-string v9, "Filter already evaluated. audience ID, filter ID"

    invoke-virtual {v2, v9, v3, v4}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 153
    invoke-virtual {v6, v0}, Ljava/util/BitSet;->set(I)V

    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/zzic;->zzi()Ljava/util/List;

    move-result-object v2

    .line 154
    invoke-static {v2, v0}, Lcom/google/android/gms/measurement/internal/zzqa;->zzy(Ljava/util/List;I)Z

    move-result v2

    if-eqz v2, :cond_508

    .line 156
    invoke-virtual {v5, v0}, Ljava/util/BitSet;->set(I)V

    goto :goto_50f

    :cond_506
    move-object/from16 v22, v9

    .line 155
    :cond_508
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_50f
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v9, v22

    goto :goto_4ca

    :cond_514
    move-object/from16 v22, v9

    .line 157
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/google/android/gms/internal/measurement/zzic;

    if-eqz v15, :cond_581

    if-eqz v14, :cond_581

    .line 158
    invoke-interface {v12, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_581

    iget-object v1, v10, Lcom/google/android/gms/measurement/internal/zzae;->zze:Ljava/lang/Long;

    if-eqz v1, :cond_581

    iget-object v1, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzd:Ljava/lang/Long;

    if-nez v1, :cond_536

    goto :goto_581

    .line 159
    :cond_536
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_53a
    :goto_53a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_581

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/measurement/zzfj;

    .line 160
    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/zzfj;->zzb()I

    move-result v2

    iget-object v3, v10, Lcom/google/android/gms/measurement/internal/zzae;->zze:Ljava/lang/Long;

    .line 161
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v24

    const-wide/16 v26, 0x3e8

    div-long v24, v24, v26

    .line 162
    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/zzfj;->zzm()Z

    move-result v1

    if-eqz v1, :cond_562

    iget-object v1, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzd:Ljava/lang/Long;

    .line 163
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v24

    div-long v24, v24, v26

    .line 164
    :cond_562
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v7, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_573

    .line 165
    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v7, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    :cond_573
    invoke-interface {v8, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_53a

    .line 167
    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v8, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53a

    .line 158
    :cond_581
    :goto_581
    new-instance v0, Lcom/google/android/gms/measurement/internal/zzy;

    iget-object v3, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    const/4 v9, 0x0

    move-object v1, v0

    move-object/from16 v2, p0

    move-object/from16 v28, v20

    move-object/from16 v18, v12

    move-object/from16 v12, v17

    move-object/from16 p1, v13

    move-object/from16 v13, v22

    .line 168
    invoke-direct/range {v1 .. v9}, Lcom/google/android/gms/measurement/internal/zzy;-><init>(Lcom/google/android/gms/measurement/internal/zzae;Ljava/lang/String;Lcom/google/android/gms/internal/measurement/zzic;Ljava/util/BitSet;Ljava/util/BitSet;Ljava/util/Map;Ljava/util/Map;Lcom/google/android/gms/measurement/internal/zzad;)V

    iget-object v1, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzc:Ljava/util/Map;

    .line 169
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v9, v13

    move-object/from16 v12, v18

    move-object/from16 v0, v23

    move-object/from16 v13, p1

    goto/16 :goto_411

    :cond_5a8
    move-object v13, v9

    move-object/from16 v12, v17

    goto/16 :goto_257

    .line 170
    :goto_5ad
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const-string v1, "Skipping failed audience ID"

    if-eqz v0, :cond_5b9

    :cond_5b5
    move-object/from16 v25, v11

    goto/16 :goto_79d

    .line 307
    :cond_5b9
    new-instance v2, Lcom/google/android/gms/measurement/internal/zzz;

    const/4 v3, 0x0

    invoke-direct {v2, v10, v3}, Lcom/google/android/gms/measurement/internal/zzz;-><init>(Lcom/google/android/gms/measurement/internal/zzae;Lcom/google/android/gms/measurement/internal/zzad;)V

    new-instance v4, Landroidx/collection/ArrayMap;

    .line 171
    invoke-direct {v4}, Landroidx/collection/ArrayMap;-><init>()V

    .line 172
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_5c8
    :goto_5c8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/measurement/zzhm;

    iget-object v6, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    .line 173
    invoke-virtual {v2, v6, v0}, Lcom/google/android/gms/measurement/internal/zzz;->zza(Ljava/lang/String;Lcom/google/android/gms/internal/measurement/zzhm;)Lcom/google/android/gms/internal/measurement/zzhm;

    move-result-object v6

    if-eqz v6, :cond_5c8

    iget-object v7, v10, Lcom/google/android/gms/measurement/internal/zzoz;->zzg:Lcom/google/android/gms/measurement/internal/zzpv;

    .line 174
    invoke-virtual {v7}, Lcom/google/android/gms/measurement/internal/zzpv;->zzj()Lcom/google/android/gms/measurement/internal/zzaw;

    move-result-object v8

    iget-object v9, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/zzhm;->zzh()Ljava/lang/String;

    move-result-object v14

    .line 175
    invoke-virtual {v8, v9, v0, v14}, Lcom/google/android/gms/measurement/internal/zzaw;->zzr(Ljava/lang/String;Lcom/google/android/gms/internal/measurement/zzhm;Ljava/lang/String;)Lcom/google/android/gms/measurement/internal/zzbd;

    move-result-object v8

    .line 176
    invoke-virtual {v7}, Lcom/google/android/gms/measurement/internal/zzpv;->zzj()Lcom/google/android/gms/measurement/internal/zzaw;

    move-result-object v0

    .line 177
    invoke-virtual {v0, v8}, Lcom/google/android/gms/measurement/internal/zzaw;->zzV(Lcom/google/android/gms/measurement/internal/zzbd;)V

    if-nez p6, :cond_5c8

    iget-wide v14, v8, Lcom/google/android/gms/measurement/internal/zzbd;->zzc:J

    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/zzhm;->zzh()Ljava/lang/String;

    move-result-object v9

    .line 178
    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_6fc

    .line 179
    invoke-virtual {v7}, Lcom/google/android/gms/measurement/internal/zzpv;->zzj()Lcom/google/android/gms/measurement/internal/zzaw;

    move-result-object v7

    iget-object v3, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    .line 180
    invoke-virtual {v7}, Lcom/google/android/gms/measurement/internal/zzpg;->zzav()V

    .line 181
    invoke-virtual {v7}, Lcom/google/android/gms/measurement/internal/zzjq;->zzg()V

    .line 182
    invoke-static {v3}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    .line 183
    invoke-static {v9}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    move-object/from16 p1, v2

    new-instance v2, Landroidx/collection/ArrayMap;

    .line 184
    invoke-direct {v2}, Landroidx/collection/ArrayMap;-><init>()V

    .line 185
    invoke-virtual {v7}, Lcom/google/android/gms/measurement/internal/zzaw;->zzj()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v17

    :try_start_620
    const-string v18, "event_filters"
    :try_end_622
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_620 .. :try_end_622} :catch_6d2
    .catchall {:try_start_620 .. :try_end_622} :catchall_6cf

    move-object/from16 p2, v5

    const/4 v5, 0x2

    :try_start_625
    new-array v0, v5, [Ljava/lang/String;
    :try_end_627
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_625 .. :try_end_627} :catch_6cd
    .catchall {:try_start_625 .. :try_end_627} :catchall_6cf

    move-object/from16 v5, v28

    const/16 v19, 0x0

    :try_start_62b
    aput-object v5, v0, v19

    const/16 v20, 0x1

    aput-object v16, v0, v20

    const-string v21, "app_id=? AND event_name=?"
    :try_end_633
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_62b .. :try_end_633} :catch_6c9
    .catchall {:try_start_62b .. :try_end_633} :catchall_6cf

    move-object/from16 v28, v5

    move-object/from16 v25, v11

    const/4 v11, 0x2

    :try_start_638
    new-array v5, v11, [Ljava/lang/String;

    aput-object v3, v5, v19

    aput-object v9, v5, v20

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v22, 0x0

    move-object/from16 v19, v0

    move-object/from16 v20, v21

    move-object/from16 v21, v5

    .line 186
    invoke-virtual/range {v17 .. v24}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5
    :try_end_64e
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_638 .. :try_end_64e} :catch_6c5
    .catchall {:try_start_638 .. :try_end_64e} :catchall_6cf

    .line 187
    :try_start_64e
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_6b1

    :goto_654
    const/4 v11, 0x1

    .line 188
    invoke-interface {v5, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v0
    :try_end_659
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_64e .. :try_end_659} :catch_6c1
    .catchall {:try_start_64e .. :try_end_659} :catchall_6bf

    .line 189
    :try_start_659
    invoke-static {}, Lcom/google/android/gms/internal/measurement/zzfj;->zzc()Lcom/google/android/gms/internal/measurement/zzfi;

    move-result-object v11

    invoke-static {v11, v0}, Lcom/google/android/gms/measurement/internal/zzqa;->zzp(Lcom/google/android/gms/internal/measurement/zzng;[B)Lcom/google/android/gms/internal/measurement/zzng;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/measurement/zzfi;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/measurement/zzlz;->zzba()Lcom/google/android/gms/internal/measurement/zzmd;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/measurement/zzfj;
    :try_end_669
    .catch Ljava/io/IOException; {:try_start_659 .. :try_end_669} :catch_68d
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_659 .. :try_end_669} :catch_6c1
    .catchall {:try_start_659 .. :try_end_669} :catchall_6bf

    const/4 v11, 0x0

    .line 193
    :try_start_66a
    invoke-interface {v5, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    .line 194
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/List;
    :try_end_678
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_66a .. :try_end_678} :catch_6c1
    .catchall {:try_start_66a .. :try_end_678} :catchall_6bf

    if-nez v17, :cond_685

    move-object/from16 v26, v8

    :try_start_67c
    new-instance v8, Ljava/util/ArrayList;

    .line 195
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 196
    invoke-interface {v2, v11, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_689

    :cond_685
    move-object/from16 v26, v8

    move-object/from16 v8, v17

    .line 197
    :goto_689
    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6a1

    :catch_68d
    move-exception v0

    move-object/from16 v26, v8

    .line 308
    iget-object v8, v7, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 190
    invoke-virtual {v8}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v8

    .line 191
    invoke-virtual {v8}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v8

    invoke-static {v3}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .line 192
    invoke-virtual {v8, v13, v11, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 198
    :goto_6a1
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_6a5
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_67c .. :try_end_6a5} :catch_6bd
    .catchall {:try_start_67c .. :try_end_6a5} :catchall_6bf

    if-nez v0, :cond_6ae

    if-eqz v5, :cond_6ac

    .line 199
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_6ac
    move-object v0, v2

    goto :goto_6f2

    :cond_6ae
    move-object/from16 v8, v26

    goto :goto_654

    :cond_6b1
    move-object/from16 v26, v8

    .line 200
    :try_start_6b3
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_6b7
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_6b3 .. :try_end_6b7} :catch_6bd
    .catchall {:try_start_6b3 .. :try_end_6b7} :catchall_6bf

    if-eqz v5, :cond_6f2

    .line 199
    :goto_6b9
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    goto :goto_6f2

    :catch_6bd
    move-exception v0

    goto :goto_6da

    :catchall_6bf
    move-exception v0

    goto :goto_6f6

    :catch_6c1
    move-exception v0

    move-object/from16 v26, v8

    goto :goto_6da

    :catch_6c5
    move-exception v0

    move-object/from16 v26, v8

    goto :goto_6d9

    :catch_6c9
    move-exception v0

    move-object/from16 v28, v5

    goto :goto_6d5

    :catch_6cd
    move-exception v0

    goto :goto_6d5

    :catchall_6cf
    move-exception v0

    const/4 v5, 0x0

    goto :goto_6f6

    :catch_6d2
    move-exception v0

    move-object/from16 p2, v5

    :goto_6d5
    move-object/from16 v26, v8

    move-object/from16 v25, v11

    :goto_6d9
    const/4 v5, 0x0

    .line 235
    :goto_6da
    :try_start_6da
    iget-object v2, v7, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 201
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v2

    .line 202
    invoke-virtual {v2}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v2

    invoke-static {v3}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 203
    invoke-virtual {v2, v12, v3, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 204
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_6ef
    .catchall {:try_start_6da .. :try_end_6ef} :catchall_6bf

    if-eqz v5, :cond_6f2

    goto :goto_6b9

    .line 205
    :cond_6f2
    :goto_6f2
    invoke-interface {v4, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_704

    :goto_6f6
    if-eqz v5, :cond_6fb

    .line 199
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 308
    :cond_6fb
    throw v0

    :cond_6fc
    move-object/from16 p1, v2

    move-object/from16 p2, v5

    move-object/from16 v26, v8

    move-object/from16 v25, v11

    .line 206
    :goto_704
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_70c
    :goto_70c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_794

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v5, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzb:Ljava/util/Set;

    .line 207
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_736

    iget-object v3, v10, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 208
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v3

    .line 209
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzhe;->zzj()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v3

    invoke-virtual {v3, v1, v7}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_70c

    .line 210
    :cond_736
    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 211
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v7, 0x1

    :goto_741
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_787

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/android/gms/internal/measurement/zzfj;

    new-instance v8, Lcom/google/android/gms/measurement/internal/zzaa;

    iget-object v9, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    invoke-direct {v8, v10, v9, v3, v7}, Lcom/google/android/gms/measurement/internal/zzaa;-><init>(Lcom/google/android/gms/measurement/internal/zzae;Ljava/lang/String;ILcom/google/android/gms/internal/measurement/zzfj;)V

    iget-object v9, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzd:Ljava/lang/Long;

    iget-object v11, v10, Lcom/google/android/gms/measurement/internal/zzae;->zze:Ljava/lang/Long;

    .line 212
    invoke-virtual {v7}, Lcom/google/android/gms/internal/measurement/zzfj;->zzb()I

    move-result v7

    invoke-direct {v10, v3, v7}, Lcom/google/android/gms/measurement/internal/zzae;->zzf(II)Z

    move-result v24

    move-object/from16 v17, v8

    move-object/from16 v18, v9

    move-object/from16 v19, v11

    move-object/from16 v20, v6

    move-wide/from16 v21, v14

    move-object/from16 v23, v26

    .line 213
    invoke-virtual/range {v17 .. v24}, Lcom/google/android/gms/measurement/internal/zzaa;->zzd(Ljava/lang/Long;Ljava/lang/Long;Lcom/google/android/gms/internal/measurement/zzhm;JLcom/google/android/gms/measurement/internal/zzbd;Z)Z

    move-result v7

    if-eqz v7, :cond_77e

    .line 214
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-direct {v10, v9}, Lcom/google/android/gms/measurement/internal/zzae;->zzd(Ljava/lang/Integer;)Lcom/google/android/gms/measurement/internal/zzy;

    move-result-object v9

    .line 215
    invoke-virtual {v9, v8}, Lcom/google/android/gms/measurement/internal/zzy;->zzc(Lcom/google/android/gms/measurement/internal/zzab;)V

    goto :goto_741

    :cond_77e
    iget-object v5, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzb:Ljava/util/Set;

    .line 216
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_787
    if-nez v7, :cond_70c

    iget-object v5, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzb:Ljava/util/Set;

    .line 217
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_70c

    :cond_794
    move-object/from16 v2, p1

    move-object/from16 v5, p2

    move-object/from16 v11, v25

    const/4 v3, 0x0

    goto/16 :goto_5c8

    :goto_79d
    if-nez p6, :cond_a6f

    .line 218
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7a7

    goto/16 :goto_9c1

    .line 302
    :cond_7a7
    new-instance v2, Landroidx/collection/ArrayMap;

    .line 219
    invoke-direct {v2}, Landroidx/collection/ArrayMap;-><init>()V

    .line 220
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7b0
    :goto_7b0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9c1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/google/android/gms/internal/measurement/zzio;

    .line 221
    invoke-virtual {v4}, Lcom/google/android/gms/internal/measurement/zzio;->zzg()Ljava/lang/String;

    move-result-object v5

    .line 222
    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_89e

    iget-object v0, v10, Lcom/google/android/gms/measurement/internal/zzoz;->zzg:Lcom/google/android/gms/measurement/internal/zzpv;

    .line 223
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzpv;->zzj()Lcom/google/android/gms/measurement/internal/zzaw;

    move-result-object v6

    iget-object v7, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    .line 224
    invoke-virtual {v6}, Lcom/google/android/gms/measurement/internal/zzpg;->zzav()V

    .line 225
    invoke-virtual {v6}, Lcom/google/android/gms/measurement/internal/zzjq;->zzg()V

    .line 226
    invoke-static {v7}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    .line 227
    invoke-static {v5}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    new-instance v8, Landroidx/collection/ArrayMap;

    .line 228
    invoke-direct {v8}, Landroidx/collection/ArrayMap;-><init>()V

    .line 229
    invoke-virtual {v6}, Lcom/google/android/gms/measurement/internal/zzaw;->zzj()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v17

    :try_start_7e6
    const-string v18, "property_filters"

    const/4 v9, 0x2

    new-array v0, v9, [Ljava/lang/String;
    :try_end_7eb
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_7e6 .. :try_end_7eb} :catch_877
    .catchall {:try_start_7e6 .. :try_end_7eb} :catchall_874

    const/4 v11, 0x0

    :try_start_7ec
    aput-object v28, v0, v11

    const/4 v13, 0x1

    aput-object v16, v0, v13

    const-string v20, "app_id=? AND property_name=?"

    new-array v14, v9, [Ljava/lang/String;

    aput-object v7, v14, v11
    :try_end_7f7
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_7ec .. :try_end_7f7} :catch_871
    .catchall {:try_start_7ec .. :try_end_7f7} :catchall_874

    :try_start_7f7
    aput-object v5, v14, v13

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v22, 0x0

    move-object/from16 v19, v0

    move-object/from16 v21, v14

    .line 230
    invoke-virtual/range {v17 .. v24}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9
    :try_end_807
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_7f7 .. :try_end_807} :catch_877
    .catchall {:try_start_7f7 .. :try_end_807} :catchall_874

    .line 231
    :try_start_807
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_861

    :cond_80d
    const/4 v11, 0x1

    .line 232
    invoke-interface {v9, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v0
    :try_end_812
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_807 .. :try_end_812} :catch_86e
    .catchall {:try_start_807 .. :try_end_812} :catchall_896

    .line 233
    :try_start_812
    invoke-static {}, Lcom/google/android/gms/internal/measurement/zzfr;->zzc()Lcom/google/android/gms/internal/measurement/zzfq;

    move-result-object v13

    invoke-static {v13, v0}, Lcom/google/android/gms/measurement/internal/zzqa;->zzp(Lcom/google/android/gms/internal/measurement/zzng;[B)Lcom/google/android/gms/internal/measurement/zzng;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/measurement/zzfq;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/measurement/zzlz;->zzba()Lcom/google/android/gms/internal/measurement/zzmd;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/measurement/zzfr;
    :try_end_822
    .catch Ljava/io/IOException; {:try_start_812 .. :try_end_822} :catch_83f
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_812 .. :try_end_822} :catch_86e
    .catchall {:try_start_812 .. :try_end_822} :catchall_896

    const/4 v13, 0x0

    .line 236
    :try_start_823
    invoke-interface {v9, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    .line 237
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v8, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/List;

    if-nez v15, :cond_83b

    new-instance v15, Ljava/util/ArrayList;

    .line 238
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 239
    invoke-interface {v8, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    :cond_83b
    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_854

    :catch_83f
    move-exception v0

    const/4 v13, 0x0

    .line 306
    iget-object v14, v6, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 234
    invoke-virtual {v14}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v14

    .line 235
    invoke-virtual {v14}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v14

    const-string v15, "Failed to merge filter"

    invoke-static {v7}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v14, v15, v11, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 241
    :goto_854
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0
    :try_end_858
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_823 .. :try_end_858} :catch_86c
    .catchall {:try_start_823 .. :try_end_858} :catchall_896

    if-nez v0, :cond_80d

    if-eqz v9, :cond_85f

    .line 242
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    :cond_85f
    move-object v0, v8

    goto :goto_892

    :cond_861
    const/4 v13, 0x0

    .line 243
    :try_start_862
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_866
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_862 .. :try_end_866} :catch_86c
    .catchall {:try_start_862 .. :try_end_866} :catchall_896

    if-eqz v9, :cond_892

    .line 242
    :goto_868
    invoke-interface {v9}, Landroid/database/Cursor;->close()V

    goto :goto_892

    :catch_86c
    move-exception v0

    goto :goto_87a

    :catch_86e
    move-exception v0

    const/4 v13, 0x0

    goto :goto_87a

    :catch_871
    move-exception v0

    move v13, v11

    goto :goto_879

    :catchall_874
    move-exception v0

    const/4 v5, 0x0

    goto :goto_898

    :catch_877
    move-exception v0

    const/4 v13, 0x0

    :goto_879
    const/4 v9, 0x0

    .line 305
    :goto_87a
    :try_start_87a
    iget-object v6, v6, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 244
    invoke-virtual {v6}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v6

    .line 245
    invoke-virtual {v6}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v6

    invoke-static {v7}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 246
    invoke-virtual {v6, v12, v7, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 247
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0
    :try_end_88f
    .catchall {:try_start_87a .. :try_end_88f} :catchall_896

    if-eqz v9, :cond_892

    goto :goto_868

    .line 248
    :cond_892
    :goto_892
    invoke-interface {v2, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_89f

    :catchall_896
    move-exception v0

    move-object v5, v9

    :goto_898
    if-eqz v5, :cond_89d

    .line 242
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 306
    :cond_89d
    throw v0

    :cond_89e
    const/4 v13, 0x0

    .line 249
    :goto_89f
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_8a7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7b0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-object v7, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzb:Ljava/util/Set;

    .line 250
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8d2

    iget-object v0, v10, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 277
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 278
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zzj()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    invoke-virtual {v0, v1, v8}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_7b0

    .line 251
    :cond_8d2
    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 252
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x1

    :goto_8dd
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9af

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/gms/internal/measurement/zzfr;

    iget-object v9, v10, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 253
    invoke-virtual {v9}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v11

    .line 254
    invoke-virtual {v11}, Lcom/google/android/gms/measurement/internal/zzhe;->zzr()Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x2

    invoke-static {v11, v14}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v11

    if-eqz v11, :cond_943

    .line 255
    invoke-virtual {v9}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v11

    .line 256
    invoke-virtual {v11}, Lcom/google/android/gms/measurement/internal/zzhe;->zzj()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v11

    .line 257
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 258
    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzfr;->zzj()Z

    move-result v17

    if-eqz v17, :cond_917

    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzfr;->zza()I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    move-object/from16 v13, v17

    goto :goto_918

    :cond_917
    const/4 v13, 0x0

    .line 259
    :goto_918
    invoke-virtual {v9}, Lcom/google/android/gms/measurement/internal/zzio;->zzj()Lcom/google/android/gms/measurement/internal/zzgx;

    move-result-object v14

    move-object/from16 p1, v0

    .line 260
    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzfr;->zze()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/google/android/gms/measurement/internal/zzgx;->zzf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v14, "Evaluating filter. audience, filter, property"

    .line 261
    invoke-virtual {v11, v14, v15, v13, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzd(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 262
    invoke-virtual {v9}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 263
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zzj()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    iget-object v11, v10, Lcom/google/android/gms/measurement/internal/zzoz;->zzg:Lcom/google/android/gms/measurement/internal/zzpv;

    .line 264
    invoke-virtual {v11}, Lcom/google/android/gms/measurement/internal/zzpv;->zzA()Lcom/google/android/gms/measurement/internal/zzqa;

    move-result-object v11

    .line 265
    invoke-virtual {v11, v8}, Lcom/google/android/gms/measurement/internal/zzqa;->zzs(Lcom/google/android/gms/internal/measurement/zzfr;)Ljava/lang/String;

    move-result-object v11

    const-string v13, "Filter definition"

    invoke-virtual {v0, v13, v11}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_945

    :cond_943
    move-object/from16 p1, v0

    .line 266
    :goto_945
    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzfr;->zzj()Z

    move-result v0

    if-eqz v0, :cond_987

    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzfr;->zza()I

    move-result v0

    const/16 v11, 0x100

    if-le v0, v11, :cond_954

    goto :goto_987

    .line 276
    :cond_954
    new-instance v0, Lcom/google/android/gms/measurement/internal/zzac;

    iget-object v9, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    invoke-direct {v0, v10, v9, v6, v8}, Lcom/google/android/gms/measurement/internal/zzac;-><init>(Lcom/google/android/gms/measurement/internal/zzae;Ljava/lang/String;ILcom/google/android/gms/internal/measurement/zzfr;)V

    iget-object v9, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzd:Ljava/lang/Long;

    iget-object v11, v10, Lcom/google/android/gms/measurement/internal/zzae;->zze:Ljava/lang/Long;

    .line 267
    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzfr;->zza()I

    move-result v8

    invoke-direct {v10, v6, v8}, Lcom/google/android/gms/measurement/internal/zzae;->zzf(II)Z

    move-result v8

    .line 268
    invoke-virtual {v0, v9, v11, v4, v8}, Lcom/google/android/gms/measurement/internal/zzac;->zzd(Ljava/lang/Long;Ljava/lang/Long;Lcom/google/android/gms/internal/measurement/zzio;Z)Z

    move-result v8

    if-eqz v8, :cond_97d

    .line 269
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-direct {v10, v9}, Lcom/google/android/gms/measurement/internal/zzae;->zzd(Ljava/lang/Integer;)Lcom/google/android/gms/measurement/internal/zzy;

    move-result-object v9

    .line 270
    invoke-virtual {v9, v0}, Lcom/google/android/gms/measurement/internal/zzy;->zzc(Lcom/google/android/gms/measurement/internal/zzab;)V

    move-object/from16 v0, p1

    const/4 v13, 0x0

    goto/16 :goto_8dd

    :cond_97d
    iget-object v0, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzb:Ljava/util/Set;

    .line 275
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9b1

    .line 271
    :cond_987
    :goto_987
    invoke-virtual {v9}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 272
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zzk()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    iget-object v7, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    invoke-static {v7}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 273
    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzfr;->zzj()Z

    move-result v9

    if-eqz v9, :cond_9a4

    invoke-virtual {v8}, Lcom/google/android/gms/internal/measurement/zzfr;->zza()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    goto :goto_9a5

    :cond_9a4
    const/4 v8, 0x0

    :goto_9a5
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "Invalid property filter ID. appId, id"

    .line 274
    invoke-virtual {v0, v9, v7, v8}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_9b3

    :cond_9af
    move-object/from16 p1, v0

    :goto_9b1
    if-nez v8, :cond_9bc

    :goto_9b3
    iget-object v0, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzb:Ljava/util/Set;

    .line 276
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_9bc
    move-object/from16 v0, p1

    const/4 v13, 0x0

    goto/16 :goto_8a7

    .line 218
    :cond_9c1
    :goto_9c1
    new-instance v1, Ljava/util/ArrayList;

    .line 279
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzc:Ljava/util/Map;

    .line 280
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    iget-object v2, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzb:Ljava/util/Set;

    .line 281
    invoke-interface {v0, v2}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 282
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9d5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a6e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v3, v10, Lcom/google/android/gms/measurement/internal/zzae;->zzc:Ljava/util/Map;

    .line 283
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/measurement/internal/zzy;

    .line 284
    invoke-static {v3}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    invoke-virtual {v3, v0}, Lcom/google/android/gms/measurement/internal/zzy;->zza(I)Lcom/google/android/gms/internal/measurement/zzhi;

    move-result-object v0

    .line 286
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v3, v10, Lcom/google/android/gms/measurement/internal/zzoz;->zzg:Lcom/google/android/gms/measurement/internal/zzpv;

    .line 287
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzpv;->zzj()Lcom/google/android/gms/measurement/internal/zzaw;

    move-result-object v3

    iget-object v5, v10, Lcom/google/android/gms/measurement/internal/zzae;->zza:Ljava/lang/String;

    .line 288
    invoke-virtual {v0}, Lcom/google/android/gms/internal/measurement/zzhi;->zzd()Lcom/google/android/gms/internal/measurement/zzic;

    move-result-object v0

    .line 289
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzpg;->zzav()V

    .line 290
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzjq;->zzg()V

    .line 291
    invoke-static {v5}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotEmpty(Ljava/lang/String;)Ljava/lang/String;

    .line 292
    invoke-static {v0}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    invoke-virtual {v0}, Lcom/google/android/gms/internal/measurement/zzko;->zzcd()[B

    move-result-object v0

    new-instance v6, Landroid/content/ContentValues;

    .line 294
    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    const-string v7, "app_id"

    .line 295
    invoke-virtual {v6, v7, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v7, v28

    .line 296
    invoke-virtual {v6, v7, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    move-object/from16 v4, v25

    .line 297
    invoke-virtual {v6, v4, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 298
    :try_start_a2b
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzaw;->zzj()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v8, "audience_filter_values"
    :try_end_a31
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_a2b .. :try_end_a31} :catch_a53

    const/4 v9, 0x5

    const/4 v11, 0x0

    .line 299
    :try_start_a33
    invoke-virtual {v0, v8, v11, v6, v9}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide v8

    const-wide/16 v12, -0x1

    cmp-long v0, v8, v12

    if-nez v0, :cond_a68

    iget-object v0, v3, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 300
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v0

    .line 301
    invoke-virtual {v0}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v0

    const-string v6, "Failed to insert filter results (got -1). appId"

    invoke-static {v5}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 302
    invoke-virtual {v0, v6, v8}, Lcom/google/android/gms/measurement/internal/zzhc;->zzb(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_a50
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_a33 .. :try_end_a50} :catch_a51

    goto :goto_a68

    :catch_a51
    move-exception v0

    goto :goto_a55

    :catch_a53
    move-exception v0

    const/4 v11, 0x0

    .line 75
    :goto_a55
    iget-object v3, v3, Lcom/google/android/gms/measurement/internal/zzjq;->zzu:Lcom/google/android/gms/measurement/internal/zzio;

    .line 303
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzio;->zzaW()Lcom/google/android/gms/measurement/internal/zzhe;

    move-result-object v3

    .line 304
    invoke-virtual {v3}, Lcom/google/android/gms/measurement/internal/zzhe;->zze()Lcom/google/android/gms/measurement/internal/zzhc;

    move-result-object v3

    invoke-static {v5}, Lcom/google/android/gms/measurement/internal/zzhe;->zzn(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Error storing filter results. appId"

    .line 305
    invoke-virtual {v3, v6, v5, v0}, Lcom/google/android/gms/measurement/internal/zzhc;->zzc(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_a68
    :goto_a68
    move-object/from16 v25, v4

    move-object/from16 v28, v7

    goto/16 :goto_9d5

    :cond_a6e
    return-object v1

    .line 242
    :cond_a6f
    new-instance v0, Ljava/util/ArrayList;

    .line 307
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :catchall_a75
    move-exception v0

    move-object v5, v4

    :goto_a77
    if-eqz v5, :cond_a7c

    .line 69
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 75
    :cond_a7c
    throw v0
.end method

.method protected final zzb()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

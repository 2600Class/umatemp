###### Class com.google.android.gms.internal.nearby.zzhw (com.google.android.gms.internal.nearby.zzhw)
.class public final Lcom/google/android/gms/internal/nearby/zzhw;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-nearby@@18.0.0"


# static fields
.field public static final zza:Landroid/net/Uri;

.field public static final zzb:Landroid/net/Uri;

.field public static final zzc:Ljava/util/regex/Pattern;

.field public static final zzd:Ljava/util/regex/Pattern;

.field static zze:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final zzf:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final zzg:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field static final zzh:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field static final zzi:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final zzj:[Ljava/lang/String;

.field private static final zzk:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static zzl:Ljava/lang/Object;

.field private static zzm:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "content://com.google.android.gsf.gservices"

    .line 1
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zza:Landroid/net/Uri;

    const-string v0, "content://com.google.android.gsf.gservices/prefix"

    .line 2
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzb:Landroid/net/Uri;

    const-string v0, "^(1|true|t|on|yes|y)$"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzc:Ljava/util/regex/Pattern;

    const-string v0, "^(0|false|f|off|no|n)$"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzd:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 3
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzk:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/HashMap;

    .line 4
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzf:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    .line 5
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzg:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzh:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    .line 7
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzi:Ljava/util/HashMap;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzj:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static zza(Landroid/content/ContentResolver;Ljava/lang/String;Z)Z
    .registers 20

    const-class v1, Lcom/google/android/gms/internal/nearby/zzhw;

    monitor-enter v1

    .line 1
    :try_start_3
    invoke-static/range {p0 .. p0}, Lcom/google/android/gms/internal/nearby/zzhw;->zzc(Landroid/content/ContentResolver;)V

    sget-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzl:Ljava/lang/Object;

    .line 2
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_ee

    sget-object v1, Lcom/google/android/gms/internal/nearby/zzhw;->zzf:Ljava/util/HashMap;

    const/4 v2, 0x1

    .line 4
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-class v4, Lcom/google/android/gms/internal/nearby/zzhw;

    const-string v5, "gms:nearby:requires_gms_check"

    monitor-enter v4

    .line 5
    :try_start_15
    invoke-virtual {v1, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_25

    .line 6
    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_23

    move-object v5, v3

    .line 7
    :cond_23
    monitor-exit v4

    goto :goto_27

    .line 8
    :cond_25
    monitor-exit v4
    :try_end_26
    .catchall {:try_start_15 .. :try_end_26} :catchall_eb

    move-object v5, v7

    .line 4
    :goto_27
    check-cast v5, Ljava/lang/Boolean;

    if-eqz v5, :cond_30

    .line 9
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_30
    const-class v6, Lcom/google/android/gms/internal/nearby/zzhw;

    const-string v4, "gms:nearby:requires_gms_check"

    monitor-enter v6

    .line 10
    :try_start_35
    invoke-static/range {p0 .. p0}, Lcom/google/android/gms/internal/nearby/zzhw;->zzc(Landroid/content/ContentResolver;)V

    sget-object v8, Lcom/google/android/gms/internal/nearby/zzhw;->zzl:Ljava/lang/Object;

    sget-object v9, Lcom/google/android/gms/internal/nearby/zzhw;->zze:Ljava/util/HashMap;

    .line 11
    invoke-virtual {v9, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_51

    sget-object v8, Lcom/google/android/gms/internal/nearby/zzhw;->zze:Ljava/util/HashMap;

    .line 12
    invoke-virtual {v8, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-nez v4, :cond_4e

    goto :goto_4f

    :cond_4e
    move-object v7, v4

    .line 13
    :goto_4f
    monitor-exit v6

    goto :goto_8a

    .line 39
    :cond_51
    sget-object v9, Lcom/google/android/gms/internal/nearby/zzhw;->zzj:[Ljava/lang/String;

    .line 14
    array-length v9, v9

    .line 27
    monitor-exit v6
    :try_end_55
    .catchall {:try_start_35 .. :try_end_55} :catchall_e8

    sget-object v12, Lcom/google/android/gms/internal/nearby/zzhw;->zza:Landroid/net/Uri;

    new-array v15, v2, [Ljava/lang/String;

    aput-object v4, v15, v10

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v13, 0x0

    move-object/from16 v11, p0

    .line 28
    invoke-virtual/range {v11 .. v16}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    if-nez v6, :cond_68

    goto :goto_8a

    .line 29
    :cond_68
    :try_start_68
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v9

    if-nez v9, :cond_75

    .line 30
    invoke-static {v8, v4, v7}, Lcom/google/android/gms/internal/nearby/zzhw;->zzd(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_71
    .catchall {:try_start_68 .. :try_end_71} :catchall_e3

    .line 31
    :goto_71
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    goto :goto_8a

    .line 32
    :cond_75
    :try_start_75
    invoke-interface {v6, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_82

    .line 33
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_82

    move-object v9, v7

    .line 34
    :cond_82
    invoke-static {v8, v4, v9}, Lcom/google/android/gms/internal/nearby/zzhw;->zzd(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_85
    .catchall {:try_start_75 .. :try_end_85} :catchall_e3

    if-nez v9, :cond_88

    goto :goto_71

    :cond_88
    move-object v7, v9

    goto :goto_71

    :goto_8a
    if-eqz v7, :cond_cc

    .line 13
    const-string v4, ""

    .line 35
    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_95

    goto :goto_cc

    .line 42
    :cond_95
    sget-object v4, Lcom/google/android/gms/internal/nearby/zzhw;->zzc:Ljava/util/regex/Pattern;

    .line 36
    invoke-virtual {v4, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_a2

    goto :goto_cd

    :cond_a2
    sget-object v3, Lcom/google/android/gms/internal/nearby/zzhw;->zzd:Ljava/util/regex/Pattern;

    .line 37
    invoke-virtual {v3, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_b4

    .line 38
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    move v2, v10

    goto :goto_cd

    :cond_b4
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "attempt to read gservices key gms:nearby:requires_gms_check (value \""

    .line 39
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\") as boolean"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Gservices"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_cc
    :goto_cc
    move-object v3, v5

    .line 35
    :goto_cd
    const-class v4, Lcom/google/android/gms/internal/nearby/zzhw;

    const-string v5, "gms:nearby:requires_gms_check"

    monitor-enter v4

    :try_start_d2
    sget-object v6, Lcom/google/android/gms/internal/nearby/zzhw;->zzl:Ljava/lang/Object;

    if-ne v0, v6, :cond_de

    .line 40
    invoke-virtual {v1, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zze:Ljava/util/HashMap;

    .line 41
    invoke-virtual {v0, v5}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    :cond_de
    monitor-exit v4

    return v2

    :catchall_e0
    move-exception v0

    monitor-exit v4
    :try_end_e2
    .catchall {:try_start_d2 .. :try_end_e2} :catchall_e0

    throw v0

    :catchall_e3
    move-exception v0

    .line 31
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    throw v0

    :catchall_e8
    move-exception v0

    .line 27
    :try_start_e9
    monitor-exit v6
    :try_end_ea
    .catchall {:try_start_e9 .. :try_end_ea} :catchall_e8

    throw v0

    :catchall_eb
    move-exception v0

    .line 8
    :try_start_ec
    monitor-exit v4
    :try_end_ed
    .catchall {:try_start_ec .. :try_end_ed} :catchall_eb

    throw v0

    :catchall_ee
    move-exception v0

    .line 3
    :try_start_ef
    monitor-exit v1
    :try_end_f0
    .catchall {:try_start_ef .. :try_end_f0} :catchall_ee

    throw v0
.end method

.method static synthetic zzb()Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    sget-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzk:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method private static zzc(Landroid/content/ContentResolver;)V
    .registers 4

    sget-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zze:Ljava/util/HashMap;

    const/4 v1, 0x0

    if-nez v0, :cond_27

    sget-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzk:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    new-instance v0, Ljava/util/HashMap;

    .line 2
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zze:Ljava/util/HashMap;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zzl:Ljava/lang/Object;

    sput-boolean v1, Lcom/google/android/gms/internal/nearby/zzhw;->zzm:Z

    sget-object v0, Lcom/google/android/gms/internal/nearby/zzhw;->zza:Landroid/net/Uri;

    new-instance v1, Lcom/google/android/gms/internal/nearby/zzhv;

    const/4 v2, 0x0

    .line 3
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/nearby/zzhv;-><init>(Landroid/os/Handler;)V

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v2, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void

    :cond_27
    sget-object p0, Lcom/google/android/gms/internal/nearby/zzhw;->zzk:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4
    invoke-virtual {p0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result p0

    if-eqz p0, :cond_51

    sget-object p0, Lcom/google/android/gms/internal/nearby/zzhw;->zze:Ljava/util/HashMap;

    .line 5
    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    sget-object p0, Lcom/google/android/gms/internal/nearby/zzhw;->zzf:Ljava/util/HashMap;

    .line 6
    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    sget-object p0, Lcom/google/android/gms/internal/nearby/zzhw;->zzg:Ljava/util/HashMap;

    .line 7
    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    sget-object p0, Lcom/google/android/gms/internal/nearby/zzhw;->zzh:Ljava/util/HashMap;

    .line 8
    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    sget-object p0, Lcom/google/android/gms/internal/nearby/zzhw;->zzi:Ljava/util/HashMap;

    .line 9
    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    new-instance p0, Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sput-object p0, Lcom/google/android/gms/internal/nearby/zzhw;->zzl:Ljava/lang/Object;

    sput-boolean v1, Lcom/google/android/gms/internal/nearby/zzhw;->zzm:Z

    :cond_51
    return-void
.end method

.method private static zzd(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-class p1, Lcom/google/android/gms/internal/nearby/zzhw;

    const-string v0, "gms:nearby:requires_gms_check"

    monitor-enter p1

    :try_start_5
    sget-object v1, Lcom/google/android/gms/internal/nearby/zzhw;->zzl:Ljava/lang/Object;

    if-ne p0, v1, :cond_e

    sget-object p0, Lcom/google/android/gms/internal/nearby/zzhw;->zze:Ljava/util/HashMap;

    .line 1
    invoke-virtual {p0, v0, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    :cond_e
    monitor-exit p1

    return-void

    :catchall_10
    move-exception p0

    monitor-exit p1
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_10

    throw p0
.end method

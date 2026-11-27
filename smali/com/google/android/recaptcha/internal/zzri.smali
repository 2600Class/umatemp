###### Class com.google.android.recaptcha.internal.zzri (com.google.android.recaptcha.internal.zzri)
.class public final Lcom/google/android/recaptcha/internal/zzri;
.super Lcom/google/android/recaptcha/internal/zznd;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"

# interfaces
.implements Lcom/google/android/recaptcha/internal/zzoj;


# static fields
.field private static final zzb:Lcom/google/android/recaptcha/internal/zzri;

.field private static volatile zzd:Lcom/google/android/recaptcha/internal/zzoq;


# instance fields
.field private zze:I

.field private zzf:I

.field private zzg:Ljava/lang/Object;

.field private zzh:Lcom/google/android/recaptcha/internal/zzrl;

.field private zzi:I

.field private zzj:Lcom/google/android/recaptcha/internal/zzqq;

.field private zzk:Lcom/google/android/recaptcha/internal/zzqz;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/google/android/recaptcha/internal/zzri;

    invoke-direct {v0}, Lcom/google/android/recaptcha/internal/zzri;-><init>()V

    sput-object v0, Lcom/google/android/recaptcha/internal/zzri;->zzb:Lcom/google/android/recaptcha/internal/zzri;

    const-class v1, Lcom/google/android/recaptcha/internal/zzri;

    invoke-static {v1, v0}, Lcom/google/android/recaptcha/internal/zznd;->zzI(Ljava/lang/Class;Lcom/google/android/recaptcha/internal/zznd;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/recaptcha/internal/zznd;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/recaptcha/internal/zzri;->zzf:I

    return-void
.end method

.method static bridge synthetic zzf()Lcom/google/android/recaptcha/internal/zzri;
    .registers 1

    sget-object v0, Lcom/google/android/recaptcha/internal/zzri;->zzb:Lcom/google/android/recaptcha/internal/zzri;

    return-object v0
.end method


# virtual methods
.method protected final zzh(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    add-int/lit8 p1, p1, -0x1

    if-eqz p1, :cond_59

    const/4 p2, 0x2

    if-eq p1, p2, :cond_3e

    const/4 p2, 0x3

    if-eq p1, p2, :cond_38

    const/4 p2, 0x4

    const/4 p3, 0x0

    if-eq p1, p2, :cond_32

    const/4 p2, 0x5

    if-eq p1, p2, :cond_2f

    const/4 p2, 0x6

    if-eq p1, p2, :cond_15

    return-object p3

    .line 2
    :cond_15
    sget-object p1, Lcom/google/android/recaptcha/internal/zzri;->zzd:Lcom/google/android/recaptcha/internal/zzoq;

    if-nez p1, :cond_2e

    const-class p2, Lcom/google/android/recaptcha/internal/zzri;

    monitor-enter p2

    :try_start_1c
    sget-object p1, Lcom/google/android/recaptcha/internal/zzri;->zzd:Lcom/google/android/recaptcha/internal/zzoq;

    if-nez p1, :cond_29

    new-instance p1, Lcom/google/android/recaptcha/internal/zzmy;

    sget-object p3, Lcom/google/android/recaptcha/internal/zzri;->zzb:Lcom/google/android/recaptcha/internal/zzri;

    invoke-direct {p1, p3}, Lcom/google/android/recaptcha/internal/zzmy;-><init>(Lcom/google/android/recaptcha/internal/zznd;)V

    sput-object p1, Lcom/google/android/recaptcha/internal/zzri;->zzd:Lcom/google/android/recaptcha/internal/zzoq;

    .line 3
    :cond_29
    monitor-exit p2

    goto :goto_2e

    :catchall_2b
    move-exception p1

    monitor-exit p2
    :try_end_2d
    .catchall {:try_start_1c .. :try_end_2d} :catchall_2b

    throw p1

    :cond_2e
    :goto_2e
    return-object p1

    .line 4
    :cond_2f
    sget-object p1, Lcom/google/android/recaptcha/internal/zzri;->zzb:Lcom/google/android/recaptcha/internal/zzri;

    return-object p1

    :cond_32
    new-instance p1, Lcom/google/android/recaptcha/internal/zzrg;

    .line 5
    invoke-direct {p1, p3}, Lcom/google/android/recaptcha/internal/zzrg;-><init>(Lcom/google/android/recaptcha/internal/zzrh;)V

    return-object p1

    :cond_38
    new-instance p1, Lcom/google/android/recaptcha/internal/zzri;

    invoke-direct {p1}, Lcom/google/android/recaptcha/internal/zzri;-><init>()V

    return-object p1

    .line 1
    :cond_3e
    const-string v0, "zzg"

    const-string v1, "zzf"

    const-string v2, "zze"

    const-string v3, "zzh"

    const-string v4, "zzi"

    const-string v5, "zzj"

    const-string v6, "zzk"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/recaptcha/internal/zzri;->zzb:Lcom/google/android/recaptcha/internal/zzri;

    const-string p3, "\u0000,\u0001\u0001\u0001,,\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u000c\u0003\u1009\u0001\u0004?\u0000\u0005?\u0000\u0006?\u0000\u0007?\u0000\u0008?\u0000\t?\u0000\n?\u0000\u000b?\u0000\u000c?\u0000\r?\u0000\u000e?\u0000\u000f?\u0000\u0010?\u0000\u0011?\u0000\u0012?\u0000\u0013?\u0000\u0014?\u0000\u0015?\u0000\u0016?\u0000\u0017?\u0000\u0018?\u0000\u0019\u1009\u0002\u001a?\u0000\u001b?\u0000\u001c?\u0000\u001d?\u0000\u001e?\u0000\u001f?\u0000 ?\u0000!?\u0000\"?\u0000#?\u0000$?\u0000%?\u0000&?\u0000\'?\u0000(?\u0000)?\u0000*?\u0000+?\u0000,?\u0000"

    .line 4
    invoke-static {p2, p3, p1}, Lcom/google/android/recaptcha/internal/zzri;->zzF(Lcom/google/android/recaptcha/internal/zzoi;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_59
    const/4 p1, 0x1

    .line 1
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method

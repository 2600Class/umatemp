###### Class com.google.android.recaptcha.internal.zzrr (com.google.android.recaptcha.internal.zzrr)
.class public final Lcom/google/android/recaptcha/internal/zzrr;
.super Lcom/google/android/recaptcha/internal/zznd;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"

# interfaces
.implements Lcom/google/android/recaptcha/internal/zzoj;


# static fields
.field private static final zzb:Lcom/google/android/recaptcha/internal/zzrr;

.field private static volatile zzd:Lcom/google/android/recaptcha/internal/zzoq;


# instance fields
.field private zze:I

.field private zzf:I

.field private zzg:I

.field private zzh:Ljava/lang/String;

.field private zzi:Ljava/lang/String;

.field private zzj:Lcom/google/android/recaptcha/internal/zzml;

.field private zzk:Lcom/google/android/recaptcha/internal/zzpj;

.field private zzl:I

.field private zzm:Lcom/google/android/recaptcha/internal/zzqz;

.field private zzn:Lcom/google/android/recaptcha/internal/zznk;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/google/android/recaptcha/internal/zzrr;

    invoke-direct {v0}, Lcom/google/android/recaptcha/internal/zzrr;-><init>()V

    sput-object v0, Lcom/google/android/recaptcha/internal/zzrr;->zzb:Lcom/google/android/recaptcha/internal/zzrr;

    const-class v1, Lcom/google/android/recaptcha/internal/zzrr;

    .line 2
    invoke-static {v1, v0}, Lcom/google/android/recaptcha/internal/zznd;->zzI(Ljava/lang/Class;Lcom/google/android/recaptcha/internal/zznd;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/recaptcha/internal/zznd;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/recaptcha/internal/zzrr;->zzh:Ljava/lang/String;

    iput-object v0, p0, Lcom/google/android/recaptcha/internal/zzrr;->zzi:Ljava/lang/String;

    .line 2
    invoke-static {}, Lcom/google/android/recaptcha/internal/zzrr;->zzB()Lcom/google/android/recaptcha/internal/zznk;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/recaptcha/internal/zzrr;->zzn:Lcom/google/android/recaptcha/internal/zznk;

    return-void
.end method

.method static bridge synthetic zzf()Lcom/google/android/recaptcha/internal/zzrr;
    .registers 1

    sget-object v0, Lcom/google/android/recaptcha/internal/zzrr;->zzb:Lcom/google/android/recaptcha/internal/zzrr;

    return-object v0
.end method

.method public static zzg()Lcom/google/android/recaptcha/internal/zzrr;
    .registers 1

    sget-object v0, Lcom/google/android/recaptcha/internal/zzrr;->zzb:Lcom/google/android/recaptcha/internal/zzrr;

    return-object v0
.end method

.method public static zzi([B)Lcom/google/android/recaptcha/internal/zzrr;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/recaptcha/internal/zznn;
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/recaptcha/internal/zzrr;->zzb:Lcom/google/android/recaptcha/internal/zzrr;

    invoke-static {v0, p0}, Lcom/google/android/recaptcha/internal/zznd;->zzx(Lcom/google/android/recaptcha/internal/zznd;[B)Lcom/google/android/recaptcha/internal/zznd;

    move-result-object p0

    check-cast p0, Lcom/google/android/recaptcha/internal/zzrr;

    return-object p0
.end method


# virtual methods
.method protected final zzh(ILjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    add-int/lit8 p1, p1, -0x1

    if-eqz p1, :cond_61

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
    sget-object p1, Lcom/google/android/recaptcha/internal/zzrr;->zzd:Lcom/google/android/recaptcha/internal/zzoq;

    if-nez p1, :cond_2e

    const-class p2, Lcom/google/android/recaptcha/internal/zzrr;

    monitor-enter p2

    :try_start_1c
    sget-object p1, Lcom/google/android/recaptcha/internal/zzrr;->zzd:Lcom/google/android/recaptcha/internal/zzoq;

    if-nez p1, :cond_29

    new-instance p1, Lcom/google/android/recaptcha/internal/zzmy;

    sget-object p3, Lcom/google/android/recaptcha/internal/zzrr;->zzb:Lcom/google/android/recaptcha/internal/zzrr;

    invoke-direct {p1, p3}, Lcom/google/android/recaptcha/internal/zzmy;-><init>(Lcom/google/android/recaptcha/internal/zznd;)V

    sput-object p1, Lcom/google/android/recaptcha/internal/zzrr;->zzd:Lcom/google/android/recaptcha/internal/zzoq;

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
    sget-object p1, Lcom/google/android/recaptcha/internal/zzrr;->zzb:Lcom/google/android/recaptcha/internal/zzrr;

    return-object p1

    :cond_32
    new-instance p1, Lcom/google/android/recaptcha/internal/zzrp;

    .line 5
    invoke-direct {p1, p3}, Lcom/google/android/recaptcha/internal/zzrp;-><init>(Lcom/google/android/recaptcha/internal/zzrq;)V

    return-object p1

    :cond_38
    new-instance p1, Lcom/google/android/recaptcha/internal/zzrr;

    .line 6
    invoke-direct {p1}, Lcom/google/android/recaptcha/internal/zzrr;-><init>()V

    return-object p1

    .line 1
    :cond_3e
    const-string v0, "zze"

    const-string v1, "zzf"

    const-string v2, "zzj"

    const-string v3, "zzk"

    const-string v4, "zzl"

    const-string v5, "zzn"

    const-class v6, Lcom/google/android/recaptcha/internal/zzri;

    const-string v7, "zzg"

    const-string v8, "zzh"

    const-string v9, "zzi"

    const-string v10, "zzm"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/recaptcha/internal/zzrr;->zzb:Lcom/google/android/recaptcha/internal/zzrr;

    const-string p3, "\u0000\t\u0000\u0001\u0001\u000b\t\u0000\u0001\u0000\u0001\u0004\u0003\u1009\u0000\u0004\u1009\u0001\u0005\u000c\u0007\u001b\u0008\u000c\t\u0208\n\u0208\u000b\u1009\u0002"

    .line 4
    invoke-static {p2, p3, p1}, Lcom/google/android/recaptcha/internal/zzrr;->zzF(Lcom/google/android/recaptcha/internal/zzoi;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_61
    const/4 p1, 0x1

    .line 1
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method

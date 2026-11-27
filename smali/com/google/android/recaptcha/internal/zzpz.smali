###### Class com.google.android.recaptcha.internal.zzpz (com.google.android.recaptcha.internal.zzpz)
.class public final Lcom/google/android/recaptcha/internal/zzpz;
.super Ljava/lang/Object;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    invoke-static {}, Lcom/google/android/recaptcha/internal/zzml;->zzi()Lcom/google/android/recaptcha/internal/zzmj;

    move-result-object v0

    const-wide v1, -0x4979cb9e00L

    invoke-virtual {v0, v1, v2}, Lcom/google/android/recaptcha/internal/zzmj;->zzf(J)Lcom/google/android/recaptcha/internal/zzmj;

    const v1, -0x3b9ac9ff

    invoke-virtual {v0, v1}, Lcom/google/android/recaptcha/internal/zzmj;->zze(I)Lcom/google/android/recaptcha/internal/zzmj;

    invoke-virtual {v0}, Lcom/google/android/recaptcha/internal/zzmx;->zzi()Lcom/google/android/recaptcha/internal/zznd;

    move-result-object v0

    check-cast v0, Lcom/google/android/recaptcha/internal/zzml;

    .line 2
    invoke-static {}, Lcom/google/android/recaptcha/internal/zzml;->zzi()Lcom/google/android/recaptcha/internal/zzmj;

    move-result-object v0

    const-wide v1, 0x4979cb9e00L

    invoke-virtual {v0, v1, v2}, Lcom/google/android/recaptcha/internal/zzmj;->zzf(J)Lcom/google/android/recaptcha/internal/zzmj;

    const v1, 0x3b9ac9ff

    invoke-virtual {v0, v1}, Lcom/google/android/recaptcha/internal/zzmj;->zze(I)Lcom/google/android/recaptcha/internal/zzmj;

    invoke-virtual {v0}, Lcom/google/android/recaptcha/internal/zzmx;->zzi()Lcom/google/android/recaptcha/internal/zznd;

    move-result-object v0

    check-cast v0, Lcom/google/android/recaptcha/internal/zzml;

    .line 3
    invoke-static {}, Lcom/google/android/recaptcha/internal/zzml;->zzi()Lcom/google/android/recaptcha/internal/zzmj;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/google/android/recaptcha/internal/zzmj;->zzf(J)Lcom/google/android/recaptcha/internal/zzmj;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/recaptcha/internal/zzmj;->zze(I)Lcom/google/android/recaptcha/internal/zzmj;

    invoke-virtual {v0}, Lcom/google/android/recaptcha/internal/zzmx;->zzi()Lcom/google/android/recaptcha/internal/zznd;

    move-result-object v0

    check-cast v0, Lcom/google/android/recaptcha/internal/zzml;

    return-void
.end method

.method public static zza(J)Lcom/google/android/recaptcha/internal/zzml;
    .registers 11

    const-wide/32 v0, 0x3b9aca00

    .line 1
    rem-long v2, p0, v0

    long-to-int v2, v2

    div-long/2addr p0, v0

    const v0, 0x3b9aca00

    const v1, -0x3b9aca00

    if-le v2, v1, :cond_11

    if-lt v2, v0, :cond_19

    :cond_11
    div-int v3, v2, v0

    int-to-long v3, v3

    invoke-static {p0, p1, v3, v4}, Lcom/google/android/recaptcha/internal/zzkk;->zza(JJ)J

    move-result-wide p0

    rem-int/2addr v2, v0

    :cond_19
    const-wide/16 v3, 0x0

    cmp-long v5, p0, v3

    if-lez v5, :cond_25

    if-gez v2, :cond_25

    add-int/2addr v2, v0

    const-wide/16 v5, -0x1

    add-long/2addr p0, v5

    :cond_25
    cmp-long v5, p0, v3

    if-gez v5, :cond_2f

    if-lez v2, :cond_2f

    add-int/2addr v2, v1

    const-wide/16 v5, 0x1

    add-long/2addr p0, v5

    .line 2
    :cond_2f
    invoke-static {}, Lcom/google/android/recaptcha/internal/zzml;->zzi()Lcom/google/android/recaptcha/internal/zzmj;

    move-result-object v1

    invoke-virtual {v1, p0, p1}, Lcom/google/android/recaptcha/internal/zzmj;->zzf(J)Lcom/google/android/recaptcha/internal/zzmj;

    invoke-virtual {v1, v2}, Lcom/google/android/recaptcha/internal/zzmj;->zze(I)Lcom/google/android/recaptcha/internal/zzmj;

    invoke-virtual {v1}, Lcom/google/android/recaptcha/internal/zzmx;->zzi()Lcom/google/android/recaptcha/internal/zznd;

    move-result-object p0

    check-cast p0, Lcom/google/android/recaptcha/internal/zzml;

    .line 3
    invoke-virtual {p0}, Lcom/google/android/recaptcha/internal/zzml;->zzg()J

    move-result-wide v1

    .line 4
    invoke-virtual {p0}, Lcom/google/android/recaptcha/internal/zzml;->zzf()I

    move-result p1

    const-wide v5, -0x4979cb9e00L

    cmp-long v5, v1, v5

    if-ltz v5, :cond_6e

    const-wide v5, 0x4979cb9e00L

    cmp-long v5, v1, v5

    if-gtz v5, :cond_6e

    int-to-long v5, p1

    const-wide/32 v7, -0x3b9ac9ff

    cmp-long v5, v5, v7

    if-ltz v5, :cond_6e

    if-ge p1, v0, :cond_6e

    cmp-long v0, v1, v3

    if-ltz v0, :cond_69

    if-gez p1, :cond_6d

    :cond_69
    if-gtz v0, :cond_6e

    if-gtz p1, :cond_6e

    :cond_6d
    return-object p0

    :cond_6e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 5
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Duration is not valid. See proto definition for valid values. Seconds (%s) must be in range [-315,576,000,000, +315,576,000,000]. Nanos (%s) must be in range [-999,999,999, +999,999,999]. Nanos must have the same sign as seconds"

    .line 6
    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

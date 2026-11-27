###### Class com.google.android.gms.internal.drive.zzjq (com.google.android.gms.internal.drive.zzjq)
.class final Lcom/google/android/gms/internal/drive/zzjq;
.super Lcom/google/android/gms/internal/drive/zzjo;


# instance fields
.field private final buffer:[B

.field private limit:I

.field private pos:I

.field private final zzoc:Z

.field private zzod:I

.field private zzoe:I

.field private zzof:I


# direct methods
.method private constructor <init>([BIIZ)V
    .registers 6

    const/4 v0, 0x0

    .line 1
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/drive/zzjo;-><init>(Lcom/google/android/gms/internal/drive/zzjp;)V

    const v0, 0x7fffffff

    .line 2
    iput v0, p0, Lcom/google/android/gms/internal/drive/zzjq;->zzof:I

    .line 3
    iput-object p1, p0, Lcom/google/android/gms/internal/drive/zzjq;->buffer:[B

    add-int/2addr p3, p2

    .line 4
    iput p3, p0, Lcom/google/android/gms/internal/drive/zzjq;->limit:I

    .line 5
    iput p2, p0, Lcom/google/android/gms/internal/drive/zzjq;->pos:I

    .line 6
    iput p2, p0, Lcom/google/android/gms/internal/drive/zzjq;->zzoe:I

    .line 7
    iput-boolean p4, p0, Lcom/google/android/gms/internal/drive/zzjq;->zzoc:Z

    return-void
.end method

.method synthetic constructor <init>([BIIZLcom/google/android/gms/internal/drive/zzjp;)V
    .registers 6

    .line 25
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/google/android/gms/internal/drive/zzjq;-><init>([BIIZ)V

    return-void
.end method


# virtual methods
.method public final zzbz()I
    .registers 3

    .line 24
    iget v0, p0, Lcom/google/android/gms/internal/drive/zzjq;->pos:I

    iget v1, p0, Lcom/google/android/gms/internal/drive/zzjq;->zzoe:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final zzv(I)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/drive/zzkq;
        }
    .end annotation

    if-ltz p1, :cond_2a

    .line 11
    invoke-virtual {p0}, Lcom/google/android/gms/internal/drive/zzjo;->zzbz()I

    move-result v0

    add-int/2addr p1, v0

    .line 12
    iget v0, p0, Lcom/google/android/gms/internal/drive/zzjq;->zzof:I

    if-gt p1, v0, :cond_25

    .line 15
    iput p1, p0, Lcom/google/android/gms/internal/drive/zzjq;->zzof:I

    .line 17
    iget v1, p0, Lcom/google/android/gms/internal/drive/zzjq;->limit:I

    iget v2, p0, Lcom/google/android/gms/internal/drive/zzjq;->zzod:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/google/android/gms/internal/drive/zzjq;->limit:I

    .line 18
    iget v2, p0, Lcom/google/android/gms/internal/drive/zzjq;->zzoe:I

    sub-int v2, v1, v2

    if-le v2, p1, :cond_21

    sub-int/2addr v2, p1

    .line 20
    iput v2, p0, Lcom/google/android/gms/internal/drive/zzjq;->zzod:I

    sub-int/2addr v1, v2

    .line 21
    iput v1, p0, Lcom/google/android/gms/internal/drive/zzjq;->limit:I

    goto :goto_24

    :cond_21
    const/4 p1, 0x0

    .line 22
    iput p1, p0, Lcom/google/android/gms/internal/drive/zzjq;->zzod:I

    :goto_24
    return v0

    .line 14
    :cond_25
    invoke-static {}, Lcom/google/android/gms/internal/drive/zzkq;->zzdi()Lcom/google/android/gms/internal/drive/zzkq;

    move-result-object p1

    throw p1

    .line 10
    :cond_2a
    invoke-static {}, Lcom/google/android/gms/internal/drive/zzkq;->zzdj()Lcom/google/android/gms/internal/drive/zzkq;

    move-result-object p1

    throw p1
.end method

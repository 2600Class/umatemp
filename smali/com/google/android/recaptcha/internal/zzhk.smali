###### Class com.google.android.recaptcha.internal.zzhk (com.google.android.recaptcha.internal.zzhk)
.class public final Lcom/google/android/recaptcha/internal/zzhk;
.super Ljava/lang/Object;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"

# interfaces
.implements Lcom/google/android/recaptcha/internal/zzgx;


# static fields
.field public static final zza:Lcom/google/android/recaptcha/internal/zzhk;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/recaptcha/internal/zzhk;

    invoke-direct {v0}, Lcom/google/android/recaptcha/internal/zzhk;-><init>()V

    sput-object v0, Lcom/google/android/recaptcha/internal/zzhk;->zza:Lcom/google/android/recaptcha/internal/zzhk;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final varargs zza(ILcom/google/android/recaptcha/internal/zzgd;[Lcom/google/android/recaptcha/internal/zzue;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/recaptcha/internal/zzce;
        }
    .end annotation

    .line 1
    invoke-virtual {p2}, Lcom/google/android/recaptcha/internal/zzgd;->zze()V

    return-void
.end method

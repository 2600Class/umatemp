###### Class com.google.android.recaptcha.internal.zzao (com.google.android.recaptcha.internal.zzao)
.class public final Lcom/google/android/recaptcha/internal/zzao;
.super Ljava/lang/Object;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"


# static fields
.field public static final zza:Lcom/google/android/recaptcha/internal/zzao;

.field public static final zzb:Lcom/google/android/recaptcha/internal/zzao;

.field public static final zzc:Lcom/google/android/recaptcha/internal/zzao;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/recaptcha/internal/zzao;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/recaptcha/internal/zzao;-><init>(I)V

    sput-object v0, Lcom/google/android/recaptcha/internal/zzao;->zza:Lcom/google/android/recaptcha/internal/zzao;

    new-instance v0, Lcom/google/android/recaptcha/internal/zzao;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/google/android/recaptcha/internal/zzao;-><init>(I)V

    sput-object v0, Lcom/google/android/recaptcha/internal/zzao;->zzb:Lcom/google/android/recaptcha/internal/zzao;

    new-instance v0, Lcom/google/android/recaptcha/internal/zzao;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/google/android/recaptcha/internal/zzao;-><init>(I)V

    sput-object v0, Lcom/google/android/recaptcha/internal/zzao;->zzc:Lcom/google/android/recaptcha/internal/zzao;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

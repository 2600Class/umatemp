###### Class com.google.android.recaptcha.internal.zzlp (com.google.android.recaptcha.internal.zzlp)
.class final Lcom/google/android/recaptcha/internal/zzlp;
.super Ljava/lang/Object;
.source "com.google.android.recaptcha:recaptcha@@18.6.1"

# interfaces
.implements Lcom/google/android/recaptcha/internal/zznh;


# static fields
.field static final zza:Lcom/google/android/recaptcha/internal/zznh;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/recaptcha/internal/zzlp;

    invoke-direct {v0}, Lcom/google/android/recaptcha/internal/zzlp;-><init>()V

    sput-object v0, Lcom/google/android/recaptcha/internal/zzlp;->zza:Lcom/google/android/recaptcha/internal/zznh;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza(I)Z
    .registers 4

    .line 1
    sget-object v0, Lcom/google/android/recaptcha/internal/zzlq;->zza:Lcom/google/android/recaptcha/internal/zzlq;

    const/4 v0, 0x1

    if-eqz p1, :cond_3c

    if-eq p1, v0, :cond_39

    const/4 v1, 0x2

    if-eq p1, v1, :cond_36

    const/16 v1, 0x384

    if-eq p1, v1, :cond_33

    const v1, 0x7fffffff

    if-eq p1, v1, :cond_30

    packed-switch p1, :pswitch_data_44

    packed-switch p1, :pswitch_data_50

    const/4 p1, 0x0

    goto :goto_3e

    :pswitch_1b
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zzk:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :pswitch_1e
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zzj:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :pswitch_21
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zzi:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :pswitch_24
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zzf:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :pswitch_27
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zze:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :pswitch_2a
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zzd:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :pswitch_2d
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zzc:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :cond_30
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zzl:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :cond_33
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zzb:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :cond_36
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zzh:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :cond_39
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zzg:Lcom/google/android/recaptcha/internal/zzlq;

    goto :goto_3e

    :cond_3c
    sget-object p1, Lcom/google/android/recaptcha/internal/zzlq;->zza:Lcom/google/android/recaptcha/internal/zzlq;

    :goto_3e
    if-eqz p1, :cond_41

    return v0

    :cond_41
    const/4 p1, 0x0

    return p1

    nop

    :pswitch_data_44
    .packed-switch 0x3e6
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
    .end packed-switch

    :pswitch_data_50
    .packed-switch 0x1869d
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
    .end packed-switch
.end method

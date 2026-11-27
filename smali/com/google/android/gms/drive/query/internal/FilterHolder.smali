###### Class com.google.android.gms.drive.query.internal.FilterHolder (com.google.android.gms.drive.query.internal.FilterHolder)
.class public Lcom/google/android/gms/drive/query/internal/FilterHolder;
.super Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;

# interfaces
.implements Lcom/google/android/gms/common/internal/ReflectedParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/drive/query/internal/FilterHolder;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final zzbc:Lcom/google/android/gms/drive/query/Filter;

.field private final zzmd:Lcom/google/android/gms/drive/query/internal/zzb;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/drive/query/internal/zzb<",
            "*>;"
        }
    .end annotation
.end field

.field private final zzme:Lcom/google/android/gms/drive/query/internal/zzd;

.field private final zzmf:Lcom/google/android/gms/drive/query/internal/zzr;

.field private final zzmg:Lcom/google/android/gms/drive/query/internal/zzv;

.field private final zzmh:Lcom/google/android/gms/drive/query/internal/zzp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/drive/query/internal/zzp<",
            "*>;"
        }
    .end annotation
.end field

.field private final zzmi:Lcom/google/android/gms/drive/query/internal/zzt;

.field private final zzmj:Lcom/google/android/gms/drive/query/internal/zzn;

.field private final zzmk:Lcom/google/android/gms/drive/query/internal/zzl;

.field private final zzml:Lcom/google/android/gms/drive/query/internal/zzz;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 60
    new-instance v0, Lcom/google/android/gms/drive/query/internal/zzh;

    invoke-direct {v0}, Lcom/google/android/gms/drive/query/internal/zzh;-><init>()V

    sput-object v0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/drive/query/Filter;)V
    .registers 12

    .line 30
    invoke-direct {p0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    .line 31
    const-string v0, "Null filter."

    invoke-static {p1, v0}, Lcom/google/android/gms/common/internal/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    instance-of v0, p1, Lcom/google/android/gms/drive/query/internal/zzb;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/drive/query/internal/zzb;

    goto :goto_12

    :cond_11
    move-object v0, v1

    :goto_12
    iput-object v0, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmd:Lcom/google/android/gms/drive/query/internal/zzb;

    .line 33
    instance-of v2, p1, Lcom/google/android/gms/drive/query/internal/zzd;

    if-eqz v2, :cond_1c

    move-object v2, p1

    check-cast v2, Lcom/google/android/gms/drive/query/internal/zzd;

    goto :goto_1d

    :cond_1c
    move-object v2, v1

    :goto_1d
    iput-object v2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzme:Lcom/google/android/gms/drive/query/internal/zzd;

    .line 34
    instance-of v3, p1, Lcom/google/android/gms/drive/query/internal/zzr;

    if-eqz v3, :cond_27

    move-object v3, p1

    check-cast v3, Lcom/google/android/gms/drive/query/internal/zzr;

    goto :goto_28

    :cond_27
    move-object v3, v1

    :goto_28
    iput-object v3, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmf:Lcom/google/android/gms/drive/query/internal/zzr;

    .line 35
    instance-of v4, p1, Lcom/google/android/gms/drive/query/internal/zzv;

    if-eqz v4, :cond_32

    move-object v4, p1

    check-cast v4, Lcom/google/android/gms/drive/query/internal/zzv;

    goto :goto_33

    :cond_32
    move-object v4, v1

    :goto_33
    iput-object v4, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmg:Lcom/google/android/gms/drive/query/internal/zzv;

    .line 36
    instance-of v5, p1, Lcom/google/android/gms/drive/query/internal/zzp;

    if-eqz v5, :cond_3d

    move-object v5, p1

    check-cast v5, Lcom/google/android/gms/drive/query/internal/zzp;

    goto :goto_3e

    :cond_3d
    move-object v5, v1

    :goto_3e
    iput-object v5, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmh:Lcom/google/android/gms/drive/query/internal/zzp;

    .line 37
    instance-of v6, p1, Lcom/google/android/gms/drive/query/internal/zzt;

    if-eqz v6, :cond_48

    move-object v6, p1

    check-cast v6, Lcom/google/android/gms/drive/query/internal/zzt;

    goto :goto_49

    :cond_48
    move-object v6, v1

    :goto_49
    iput-object v6, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmi:Lcom/google/android/gms/drive/query/internal/zzt;

    .line 38
    instance-of v7, p1, Lcom/google/android/gms/drive/query/internal/zzn;

    if-eqz v7, :cond_53

    move-object v7, p1

    check-cast v7, Lcom/google/android/gms/drive/query/internal/zzn;

    goto :goto_54

    :cond_53
    move-object v7, v1

    :goto_54
    iput-object v7, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmj:Lcom/google/android/gms/drive/query/internal/zzn;

    .line 40
    instance-of v8, p1, Lcom/google/android/gms/drive/query/internal/zzl;

    if-eqz v8, :cond_5e

    move-object v8, p1

    check-cast v8, Lcom/google/android/gms/drive/query/internal/zzl;

    goto :goto_5f

    :cond_5e
    move-object v8, v1

    :goto_5f
    iput-object v8, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmk:Lcom/google/android/gms/drive/query/internal/zzl;

    .line 41
    instance-of v9, p1, Lcom/google/android/gms/drive/query/internal/zzz;

    if-eqz v9, :cond_68

    move-object v1, p1

    check-cast v1, Lcom/google/android/gms/drive/query/internal/zzz;

    :cond_68
    iput-object v1, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzml:Lcom/google/android/gms/drive/query/internal/zzz;

    if-nez v0, :cond_85

    if-nez v2, :cond_85

    if-nez v3, :cond_85

    if-nez v4, :cond_85

    if-nez v5, :cond_85

    if-nez v6, :cond_85

    if-nez v7, :cond_85

    if-nez v8, :cond_85

    if-eqz v1, :cond_7d

    goto :goto_85

    .line 43
    :cond_7d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid filter type."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 44
    :cond_85
    :goto_85
    iput-object p1, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-void
.end method

.method constructor <init>(Lcom/google/android/gms/drive/query/internal/zzb;Lcom/google/android/gms/drive/query/internal/zzd;Lcom/google/android/gms/drive/query/internal/zzr;Lcom/google/android/gms/drive/query/internal/zzv;Lcom/google/android/gms/drive/query/internal/zzp;Lcom/google/android/gms/drive/query/internal/zzt;Lcom/google/android/gms/drive/query/internal/zzn;Lcom/google/android/gms/drive/query/internal/zzl;Lcom/google/android/gms/drive/query/internal/zzz;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/drive/query/internal/zzb<",
            "*>;",
            "Lcom/google/android/gms/drive/query/internal/zzd;",
            "Lcom/google/android/gms/drive/query/internal/zzr;",
            "Lcom/google/android/gms/drive/query/internal/zzv;",
            "Lcom/google/android/gms/drive/query/internal/zzp<",
            "*>;",
            "Lcom/google/android/gms/drive/query/internal/zzt;",
            "Lcom/google/android/gms/drive/query/internal/zzn<",
            "*>;",
            "Lcom/google/android/gms/drive/query/internal/zzl;",
            "Lcom/google/android/gms/drive/query/internal/zzz;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/common/internal/safeparcel/AbstractSafeParcelable;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmd:Lcom/google/android/gms/drive/query/internal/zzb;

    .line 3
    iput-object p2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzme:Lcom/google/android/gms/drive/query/internal/zzd;

    .line 4
    iput-object p3, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmf:Lcom/google/android/gms/drive/query/internal/zzr;

    .line 5
    iput-object p4, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmg:Lcom/google/android/gms/drive/query/internal/zzv;

    .line 6
    iput-object p5, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmh:Lcom/google/android/gms/drive/query/internal/zzp;

    .line 7
    iput-object p6, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmi:Lcom/google/android/gms/drive/query/internal/zzt;

    .line 8
    iput-object p7, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmj:Lcom/google/android/gms/drive/query/internal/zzn;

    .line 9
    iput-object p8, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmk:Lcom/google/android/gms/drive/query/internal/zzl;

    .line 10
    iput-object p9, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzml:Lcom/google/android/gms/drive/query/internal/zzz;

    if-eqz p1, :cond_1a

    .line 12
    iput-object p1, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_1a
    if-eqz p2, :cond_1f

    .line 14
    iput-object p2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_1f
    if-eqz p3, :cond_24

    .line 16
    iput-object p3, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_24
    if-eqz p4, :cond_29

    .line 18
    iput-object p4, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_29
    if-eqz p5, :cond_2e

    .line 20
    iput-object p5, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_2e
    if-eqz p6, :cond_33

    .line 22
    iput-object p6, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_33
    if-eqz p7, :cond_38

    .line 24
    iput-object p7, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_38
    if-eqz p8, :cond_3d

    .line 26
    iput-object p8, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-void

    :cond_3d
    if-eqz p9, :cond_42

    .line 28
    iput-object p9, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-void

    .line 29
    :cond_42
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "At least one filter must be set."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final getFilter()Lcom/google/android/gms/drive/query/Filter;
    .registers 2

    .line 46
    iget-object v0, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzbc:Lcom/google/android/gms/drive/query/Filter;

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 7

    .line 48
    invoke-static {p1}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->beginObjectHeader(Landroid/os/Parcel;)I

    move-result v0

    .line 49
    iget-object v1, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmd:Lcom/google/android/gms/drive/query/internal/zzb;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {p1, v2, v1, p2, v3}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->writeParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    const/4 v1, 0x2

    .line 50
    iget-object v2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzme:Lcom/google/android/gms/drive/query/internal/zzd;

    invoke-static {p1, v1, v2, p2, v3}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->writeParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    const/4 v1, 0x3

    .line 51
    iget-object v2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmf:Lcom/google/android/gms/drive/query/internal/zzr;

    invoke-static {p1, v1, v2, p2, v3}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->writeParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    const/4 v1, 0x4

    .line 52
    iget-object v2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmg:Lcom/google/android/gms/drive/query/internal/zzv;

    invoke-static {p1, v1, v2, p2, v3}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->writeParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    const/4 v1, 0x5

    .line 53
    iget-object v2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmh:Lcom/google/android/gms/drive/query/internal/zzp;

    invoke-static {p1, v1, v2, p2, v3}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->writeParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    const/4 v1, 0x6

    .line 54
    iget-object v2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmi:Lcom/google/android/gms/drive/query/internal/zzt;

    invoke-static {p1, v1, v2, p2, v3}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->writeParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    const/4 v1, 0x7

    .line 55
    iget-object v2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmj:Lcom/google/android/gms/drive/query/internal/zzn;

    invoke-static {p1, v1, v2, p2, v3}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->writeParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    const/16 v1, 0x8

    .line 56
    iget-object v2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzmk:Lcom/google/android/gms/drive/query/internal/zzl;

    invoke-static {p1, v1, v2, p2, v3}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->writeParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    const/16 v1, 0x9

    .line 57
    iget-object v2, p0, Lcom/google/android/gms/drive/query/internal/FilterHolder;->zzml:Lcom/google/android/gms/drive/query/internal/zzz;

    invoke-static {p1, v1, v2, p2, v3}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->writeParcelable(Landroid/os/Parcel;ILandroid/os/Parcelable;IZ)V

    .line 58
    invoke-static {p1, v0}, Lcom/google/android/gms/common/internal/safeparcel/SafeParcelWriter;->finishObjectHeader(Landroid/os/Parcel;I)V

    return-void
.end method

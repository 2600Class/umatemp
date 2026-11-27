###### Class com.google.android.gms.internal.common.zzao (com.google.android.gms.internal.common.zzao)
.class public abstract Lcom/google/android/gms/internal/common/zzao;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-basement@@18.6.0"

# interfaces
.implements Ljava/util/Iterator;


# direct methods
.method protected constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final remove()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

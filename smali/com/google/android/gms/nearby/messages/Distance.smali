###### Class com.google.android.gms.nearby.messages.Distance (com.google.android.gms.nearby.messages.Distance)
.class public interface abstract Lcom/google/android/gms/nearby/messages/Distance;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-nearby@@18.0.0"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/gms/nearby/messages/Distance$Accuracy;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/google/android/gms/nearby/messages/Distance;",
        ">;"
    }
.end annotation


# static fields
.field public static final UNKNOWN:Lcom/google/android/gms/nearby/messages/Distance;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 1
    new-instance v0, Lcom/google/android/gms/nearby/messages/internal/zze;

    const/4 v1, 0x1

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    invoke-direct {v0, v1, v2, v3}, Lcom/google/android/gms/nearby/messages/internal/zze;-><init>(ID)V

    sput-object v0, Lcom/google/android/gms/nearby/messages/Distance;->UNKNOWN:Lcom/google/android/gms/nearby/messages/Distance;

    return-void
.end method


# virtual methods
.method public abstract compareTo(Lcom/google/android/gms/nearby/messages/Distance;)I
.end method

.method public abstract getAccuracy()I
.end method

.method public abstract getMeters()D
.end method

###### Class com.google.android.gms.nearby.messages.Distance.Accuracy (com.google.android.gms.nearby.messages.Distance$Accuracy)
.class public interface abstract annotation Lcom/google/android/gms/nearby/messages/Distance$Accuracy;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-nearby@@18.0.0"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/gms/nearby/messages/Distance;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Accuracy"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final LOW:I = 0x1

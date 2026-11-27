###### Class jp.cygames.omotenashi.push.LocalNotificationPriority (jp.cygames.omotenashi.push.LocalNotificationPriority)
.class public Ljp/cygames/omotenashi/push/LocalNotificationPriority;
.super Ljava/lang/Object;
.source "LocalNotificationPriority.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/push/LocalNotificationPriority$Priority;
    }
.end annotation


# static fields
.field public static final PRIORITY_HIGH:Ljp/cygames/omotenashi/push/LocalNotificationPriority;

.field public static final PRIORITY_NORMAL:Ljp/cygames/omotenashi/push/LocalNotificationPriority;

.field public static final PRIORITY_VALUE_HIGH:I = 0x1

.field public static final PRIORITY_VALUE_NORMAL:I = 0x2


# instance fields
.field private final mPriority:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 23
    new-instance v0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;-><init>(I)V

    sput-object v0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->PRIORITY_HIGH:Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    .line 24
    new-instance v0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;-><init>(I)V

    sput-object v0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->PRIORITY_NORMAL:Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    return-void
.end method

.method private constructor <init>(I)V
    .registers 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput p1, p0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->mPriority:I

    return-void
.end method

.method public static PRIORITY_FROM_VALUE(I)Ljp/cygames/omotenashi/push/LocalNotificationPriority;
    .registers 2

    .line 28
    new-instance v0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    invoke-direct {v0, p0}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-eqz p1, :cond_18

    .line 41
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_d

    goto :goto_18

    .line 44
    :cond_d
    check-cast p1, Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    if-ne p0, p1, :cond_13

    const/4 p1, 0x1

    return p1

    .line 48
    :cond_13
    invoke-virtual {p0, p1}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->equals(Ljp/cygames/omotenashi/push/LocalNotificationPriority;)Z

    move-result p1

    return p1

    :cond_18
    :goto_18
    const/4 p1, 0x0

    return p1
.end method

.method public equals(Ljp/cygames/omotenashi/push/LocalNotificationPriority;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 55
    :cond_4
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->getPriorityValue()I

    move-result v1

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->getPriorityValue()I

    move-result p1

    if-ne v1, p1, :cond_f

    const/4 v0, 0x1

    :cond_f
    return v0
.end method

.method public getPriorityValue()I
    .registers 2

    .line 36
    iget v0, p0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->mPriority:I

    return v0
.end method

.method public hashCode()I
    .registers 2

    .line 60
    iget v0, p0, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->mPriority:I

    return v0
.end method

###### Class jp.cygames.omotenashi.push.LocalNotificationPriority.Priority (jp.cygames.omotenashi.push.LocalNotificationPriority$Priority)
.class public interface abstract annotation Ljp/cygames/omotenashi/push/LocalNotificationPriority$Priority;
.super Ljava/lang/Object;
.source "LocalNotificationPriority.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/LocalNotificationPriority;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "Priority"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation

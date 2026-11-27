###### Class jp.cygames.omotenashi.core.NotificationStatus (jp.cygames.omotenashi.core.NotificationStatus)
.class public final enum Ljp/cygames/omotenashi/core/NotificationStatus;
.super Ljava/lang/Enum;
.source "NotificationStatus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljp/cygames/omotenashi/core/NotificationStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ljp/cygames/omotenashi/core/NotificationStatus;

.field public static final enum AUTHORIZED:Ljp/cygames/omotenashi/core/NotificationStatus;

.field public static final enum DENIED:Ljp/cygames/omotenashi/core/NotificationStatus;

.field public static final enum UNKNOWN:Ljp/cygames/omotenashi/core/NotificationStatus;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 16
    new-instance v0, Ljp/cygames/omotenashi/core/NotificationStatus;

    const/4 v1, -0x2

    const-string v2, "UNKNOWN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Ljp/cygames/omotenashi/core/NotificationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/cygames/omotenashi/core/NotificationStatus;->UNKNOWN:Ljp/cygames/omotenashi/core/NotificationStatus;

    .line 17
    new-instance v1, Ljp/cygames/omotenashi/core/NotificationStatus;

    const-string v2, "DENIED"

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v3}, Ljp/cygames/omotenashi/core/NotificationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v1, Ljp/cygames/omotenashi/core/NotificationStatus;->DENIED:Ljp/cygames/omotenashi/core/NotificationStatus;

    .line 18
    new-instance v2, Ljp/cygames/omotenashi/core/NotificationStatus;

    const/4 v3, 0x2

    const/16 v4, 0x8

    const-string v5, "AUTHORIZED"

    invoke-direct {v2, v5, v3, v4}, Ljp/cygames/omotenashi/core/NotificationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v2, Ljp/cygames/omotenashi/core/NotificationStatus;->AUTHORIZED:Ljp/cygames/omotenashi/core/NotificationStatus;

    .line 15
    filled-new-array {v0, v1, v2}, [Ljp/cygames/omotenashi/core/NotificationStatus;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/core/NotificationStatus;->$VALUES:[Ljp/cygames/omotenashi/core/NotificationStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 23
    iput p3, p0, Ljp/cygames/omotenashi/core/NotificationStatus;->value:I

    return-void
.end method

.method public static getCurrentStatus(Landroid/content/Context;)Ljp/cygames/omotenashi/core/NotificationStatus;
    .registers 2

    .line 40
    invoke-static {p0}, Ljp/cygames/omotenashi/core/NotificationStatus;->getCurrentStatusByAndroidX(Landroid/content/Context;)Ljp/cygames/omotenashi/core/NotificationStatus;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 47
    :cond_7
    const-string v0, "use NotificationManager"

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 48
    invoke-static {p0}, Ljp/cygames/omotenashi/core/NotificationStatus;->getCurrentStatusWithoutAndroidX(Landroid/content/Context;)Ljp/cygames/omotenashi/core/NotificationStatus;

    move-result-object p0

    if-nez p0, :cond_14

    .line 49
    sget-object p0, Ljp/cygames/omotenashi/core/NotificationStatus;->UNKNOWN:Ljp/cygames/omotenashi/core/NotificationStatus;

    :cond_14
    return-object p0
.end method

.method private static getCurrentStatusByAndroidX(Landroid/content/Context;)Ljp/cygames/omotenashi/core/NotificationStatus;
    .registers 7

    const/4 v0, 0x0

    .line 62
    :try_start_1
    const-string v1, "androidx.core.app.NotificationManagerCompat"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 63
    const-string v2, "from"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 64
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 65
    const-string v2, "areNotificationsEnabled"

    new-array v3, v5, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 66
    new-array v2, v5, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2e

    return-object v0

    .line 70
    :cond_2e
    const-string v1, "use AndroidX NotificationManagerCompat"

    invoke-static {v1}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 71
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_43

    .line 72
    const-string p0, "Notification Authorized"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 73
    sget-object p0, Ljp/cygames/omotenashi/core/NotificationStatus;->AUTHORIZED:Ljp/cygames/omotenashi/core/NotificationStatus;

    return-object p0

    .line 75
    :cond_43
    const-string p0, "Notification Denied"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 76
    sget-object p0, Ljp/cygames/omotenashi/core/NotificationStatus;->DENIED:Ljp/cygames/omotenashi/core/NotificationStatus;
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4a} :catch_4b

    return-object p0

    .line 79
    :catch_4b
    const-string p0, "can not use NotificationManagerCompat"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-object v0
.end method

.method private static getCurrentStatusWithoutAndroidX(Landroid/content/Context;)Ljp/cygames/omotenashi/core/NotificationStatus;
    .registers 2

    .line 97
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 98
    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0

    if-eqz p0, :cond_16

    .line 99
    const-string p0, "Notification Authorized"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 100
    sget-object p0, Ljp/cygames/omotenashi/core/NotificationStatus;->AUTHORIZED:Ljp/cygames/omotenashi/core/NotificationStatus;

    return-object p0

    .line 102
    :cond_16
    const-string p0, "Notification Denied"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 103
    sget-object p0, Ljp/cygames/omotenashi/core/NotificationStatus;->DENIED:Ljp/cygames/omotenashi/core/NotificationStatus;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/cygames/omotenashi/core/NotificationStatus;
    .registers 2

    .line 15
    const-class v0, Ljp/cygames/omotenashi/core/NotificationStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/cygames/omotenashi/core/NotificationStatus;

    return-object p0
.end method

.method public static values()[Ljp/cygames/omotenashi/core/NotificationStatus;
    .registers 1

    .line 15
    sget-object v0, Ljp/cygames/omotenashi/core/NotificationStatus;->$VALUES:[Ljp/cygames/omotenashi/core/NotificationStatus;

    invoke-virtual {v0}, [Ljp/cygames/omotenashi/core/NotificationStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/cygames/omotenashi/core/NotificationStatus;

    return-object v0
.end method


# virtual methods
.method public getRawValue()I
    .registers 2

    .line 27
    iget v0, p0, Ljp/cygames/omotenashi/core/NotificationStatus;->value:I

    return v0
.end method

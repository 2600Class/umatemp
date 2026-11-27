###### Class jp.co.qtop.unity.fcm.NotificationStatus (jp.co.qtop.unity.fcm.NotificationStatus)
.class public final enum Ljp/co/qtop/unity/fcm/NotificationStatus;
.super Ljava/lang/Enum;
.source "NotificationStatus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljp/co/qtop/unity/fcm/NotificationStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ljp/co/qtop/unity/fcm/NotificationStatus;

.field public static final enum AUTHORIZED:Ljp/co/qtop/unity/fcm/NotificationStatus;

.field public static final enum DENIED:Ljp/co/qtop/unity/fcm/NotificationStatus;

.field public static final enum UNKNOWN:Ljp/co/qtop/unity/fcm/NotificationStatus;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Ljp/co/qtop/unity/fcm/NotificationStatus;
    .registers 3

    .line 10
    sget-object v0, Ljp/co/qtop/unity/fcm/NotificationStatus;->UNKNOWN:Ljp/co/qtop/unity/fcm/NotificationStatus;

    sget-object v1, Ljp/co/qtop/unity/fcm/NotificationStatus;->DENIED:Ljp/co/qtop/unity/fcm/NotificationStatus;

    sget-object v2, Ljp/co/qtop/unity/fcm/NotificationStatus;->AUTHORIZED:Ljp/co/qtop/unity/fcm/NotificationStatus;

    filled-new-array {v0, v1, v2}, [Ljp/co/qtop/unity/fcm/NotificationStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 11
    new-instance v0, Ljp/co/qtop/unity/fcm/NotificationStatus;

    const/4 v1, -0x2

    const-string v2, "UNKNOWN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Ljp/co/qtop/unity/fcm/NotificationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/qtop/unity/fcm/NotificationStatus;->UNKNOWN:Ljp/co/qtop/unity/fcm/NotificationStatus;

    .line 12
    new-instance v0, Ljp/co/qtop/unity/fcm/NotificationStatus;

    const-string v1, "DENIED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v3}, Ljp/co/qtop/unity/fcm/NotificationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/qtop/unity/fcm/NotificationStatus;->DENIED:Ljp/co/qtop/unity/fcm/NotificationStatus;

    .line 13
    new-instance v0, Ljp/co/qtop/unity/fcm/NotificationStatus;

    const/4 v1, 0x2

    const/16 v2, 0x8

    const-string v3, "AUTHORIZED"

    invoke-direct {v0, v3, v1, v2}, Ljp/co/qtop/unity/fcm/NotificationStatus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/qtop/unity/fcm/NotificationStatus;->AUTHORIZED:Ljp/co/qtop/unity/fcm/NotificationStatus;

    .line 10
    invoke-static {}, Ljp/co/qtop/unity/fcm/NotificationStatus;->$values()[Ljp/co/qtop/unity/fcm/NotificationStatus;

    move-result-object v0

    sput-object v0, Ljp/co/qtop/unity/fcm/NotificationStatus;->$VALUES:[Ljp/co/qtop/unity/fcm/NotificationStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 18
    iput p3, p0, Ljp/co/qtop/unity/fcm/NotificationStatus;->value:I

    return-void
.end method

.method public static getCurrentStatus(Landroid/content/Context;)Ljp/co/qtop/unity/fcm/NotificationStatus;
    .registers 2

    .line 27
    invoke-static {p0}, Ljp/co/qtop/unity/fcm/NotificationStatus;->getCurrentStatusByAndroidX(Landroid/content/Context;)Ljp/co/qtop/unity/fcm/NotificationStatus;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 31
    :cond_7
    const-string v0, "use NotificationManager"

    invoke-static {v0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 32
    invoke-static {p0}, Ljp/co/qtop/unity/fcm/NotificationStatus;->getCurrentStatusWithoutAndroidX(Landroid/content/Context;)Ljp/co/qtop/unity/fcm/NotificationStatus;

    move-result-object p0

    if-nez p0, :cond_14

    .line 33
    sget-object p0, Ljp/co/qtop/unity/fcm/NotificationStatus;->UNKNOWN:Ljp/co/qtop/unity/fcm/NotificationStatus;

    :cond_14
    return-object p0
.end method

.method private static getCurrentStatusByAndroidX(Landroid/content/Context;)Ljp/co/qtop/unity/fcm/NotificationStatus;
    .registers 7

    const/4 v0, 0x0

    .line 40
    :try_start_1
    const-string v1, "androidx.core.app.NotificationManagerCompat"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 41
    const-string v2, "from"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 42
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v0, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 43
    const-string v2, "areNotificationsEnabled"

    new-array v3, v5, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 44
    new-array v2, v5, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_2e

    return-object v0

    .line 48
    :cond_2e
    const-string v1, "use AndroidX NotificationManagerCompat"

    invoke-static {v1}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 49
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_43

    .line 50
    const-string p0, "Notification Authorized"

    invoke-static {p0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 51
    sget-object p0, Ljp/co/qtop/unity/fcm/NotificationStatus;->AUTHORIZED:Ljp/co/qtop/unity/fcm/NotificationStatus;

    return-object p0

    .line 53
    :cond_43
    const-string p0, "Notification Denied"

    invoke-static {p0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 54
    sget-object p0, Ljp/co/qtop/unity/fcm/NotificationStatus;->DENIED:Ljp/co/qtop/unity/fcm/NotificationStatus;
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4a} :catch_4b

    return-object p0

    .line 58
    :catch_4b
    const-string p0, "can not use NotificationManagerCompat"

    invoke-static {p0}, Ljp/co/qtop/unity/fcm/Log;->e(Ljava/lang/Object;)V

    return-object v0
.end method

.method private static getCurrentStatusWithoutAndroidX(Landroid/content/Context;)Ljp/co/qtop/unity/fcm/NotificationStatus;
    .registers 2

    .line 69
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 70
    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0

    if-eqz p0, :cond_16

    .line 71
    const-string p0, "Notification Authorized"

    invoke-static {p0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 72
    sget-object p0, Ljp/co/qtop/unity/fcm/NotificationStatus;->AUTHORIZED:Ljp/co/qtop/unity/fcm/NotificationStatus;

    return-object p0

    .line 74
    :cond_16
    const-string p0, "Notification Denied"

    invoke-static {p0}, Ljp/co/qtop/unity/fcm/Log;->d(Ljava/lang/Object;)V

    .line 75
    sget-object p0, Ljp/co/qtop/unity/fcm/NotificationStatus;->DENIED:Ljp/co/qtop/unity/fcm/NotificationStatus;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/qtop/unity/fcm/NotificationStatus;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 10
    const-class v0, Ljp/co/qtop/unity/fcm/NotificationStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/co/qtop/unity/fcm/NotificationStatus;

    return-object p0
.end method

.method public static values()[Ljp/co/qtop/unity/fcm/NotificationStatus;
    .registers 1

    .line 10
    sget-object v0, Ljp/co/qtop/unity/fcm/NotificationStatus;->$VALUES:[Ljp/co/qtop/unity/fcm/NotificationStatus;

    invoke-virtual {v0}, [Ljp/co/qtop/unity/fcm/NotificationStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/co/qtop/unity/fcm/NotificationStatus;

    return-object v0
.end method


# virtual methods
.method public getRawValue()I
    .registers 2

    .line 22
    iget v0, p0, Ljp/co/qtop/unity/fcm/NotificationStatus;->value:I

    return v0
.end method

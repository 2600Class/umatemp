###### Class jp.cygames.omotenashi.push.NotificationType (jp.cygames.omotenashi.push.NotificationType)
.class Ljp/cygames/omotenashi/push/NotificationType;
.super Ljava/lang/Object;
.source "NotificationType.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/push/NotificationType$Type;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getNotificationTypeFromAction(Ljava/lang/String;)Ljp/cygames/omotenashi/push/NotificationType$Type;
    .registers 2

    if-nez p0, :cond_5

    .line 33
    sget-object p0, Ljp/cygames/omotenashi/push/NotificationType$Type;->Unknown:Ljp/cygames/omotenashi/push/NotificationType$Type;

    return-object p0

    .line 36
    :cond_5
    const-string v0, "jp.co.cygames.sdk.launch_from_remote_notification"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 37
    sget-object p0, Ljp/cygames/omotenashi/push/NotificationType$Type;->Remote:Ljp/cygames/omotenashi/push/NotificationType$Type;

    return-object p0

    .line 40
    :cond_10
    const-string v0, "jp.co.cygames.sdk.launch_from_local_notification"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    .line 41
    sget-object p0, Ljp/cygames/omotenashi/push/NotificationType$Type;->Local:Ljp/cygames/omotenashi/push/NotificationType$Type;

    return-object p0

    .line 43
    :cond_1b
    sget-object p0, Ljp/cygames/omotenashi/push/NotificationType$Type;->Unknown:Ljp/cygames/omotenashi/push/NotificationType$Type;

    return-object p0
.end method

###### Class jp.cygames.omotenashi.push.NotificationType.Type (jp.cygames.omotenashi.push.NotificationType$Type)
.class final enum Ljp/cygames/omotenashi/push/NotificationType$Type;
.super Ljava/lang/Enum;
.source "NotificationType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/NotificationType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljp/cygames/omotenashi/push/NotificationType$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ljp/cygames/omotenashi/push/NotificationType$Type;

.field public static final enum Local:Ljp/cygames/omotenashi/push/NotificationType$Type;

.field public static final enum Remote:Ljp/cygames/omotenashi/push/NotificationType$Type;

.field public static final enum Unknown:Ljp/cygames/omotenashi/push/NotificationType$Type;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 20
    new-instance v0, Ljp/cygames/omotenashi/push/NotificationType$Type;

    const-string v1, "Local"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljp/cygames/omotenashi/push/NotificationType$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/cygames/omotenashi/push/NotificationType$Type;->Local:Ljp/cygames/omotenashi/push/NotificationType$Type;

    .line 21
    new-instance v1, Ljp/cygames/omotenashi/push/NotificationType$Type;

    const-string v2, "Remote"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Ljp/cygames/omotenashi/push/NotificationType$Type;-><init>(Ljava/lang/String;I)V

    sput-object v1, Ljp/cygames/omotenashi/push/NotificationType$Type;->Remote:Ljp/cygames/omotenashi/push/NotificationType$Type;

    .line 22
    new-instance v2, Ljp/cygames/omotenashi/push/NotificationType$Type;

    const-string v3, "Unknown"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Ljp/cygames/omotenashi/push/NotificationType$Type;-><init>(Ljava/lang/String;I)V

    sput-object v2, Ljp/cygames/omotenashi/push/NotificationType$Type;->Unknown:Ljp/cygames/omotenashi/push/NotificationType$Type;

    .line 19
    filled-new-array {v0, v1, v2}, [Ljp/cygames/omotenashi/push/NotificationType$Type;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/push/NotificationType$Type;->$VALUES:[Ljp/cygames/omotenashi/push/NotificationType$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/cygames/omotenashi/push/NotificationType$Type;
    .registers 2

    .line 19
    const-class v0, Ljp/cygames/omotenashi/push/NotificationType$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/cygames/omotenashi/push/NotificationType$Type;

    return-object p0
.end method

.method public static values()[Ljp/cygames/omotenashi/push/NotificationType$Type;
    .registers 1

    .line 19
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationType$Type;->$VALUES:[Ljp/cygames/omotenashi/push/NotificationType$Type;

    invoke-virtual {v0}, [Ljp/cygames/omotenashi/push/NotificationType$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/cygames/omotenashi/push/NotificationType$Type;

    return-object v0
.end method

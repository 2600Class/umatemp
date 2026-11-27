###### Class jp.cygames.omotenashi.push.NotificationAction (jp.cygames.omotenashi.push.NotificationAction)
.class Ljp/cygames/omotenashi/push/NotificationAction;
.super Ljava/lang/Object;
.source "NotificationAction.java"


# static fields
.field static final LAUNCH_FROM_LOCAL_NOTIFICATION:Ljava/lang/String; = "jp.co.cygames.sdk.launch_from_local_notification"

.field static final LAUNCH_FROM_REMOTE_NOTIFICATION:Ljava/lang/String; = "jp.co.cygames.sdk.launch_from_remote_notification"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLocalNotificationActionWithLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 34
    const-string v0, "jp.co.cygames.sdk.launch_from_local_notification"

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%s_%s"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getLocalNotificationLabelFromAction(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 45
    const-string v0, "jp.co.cygames.sdk.launch_from_local_notification"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 48
    const-string v0, "jp.co.cygames.sdk.launch_from_local_notification_"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 46
    :cond_11
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

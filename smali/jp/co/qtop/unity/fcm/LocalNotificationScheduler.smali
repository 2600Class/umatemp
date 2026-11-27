###### Class jp.co.qtop.unity.fcm.LocalNotificationScheduler (jp.co.qtop.unity.fcm.LocalNotificationScheduler)
.class Ljp/co/qtop/unity/fcm/LocalNotificationScheduler;
.super Ljava/lang/Object;
.source "LocalNotificationScheduler.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static cancelAllNotification(Landroid/app/Activity;)V
    .registers 4

    .line 120
    invoke-static {p0}, Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;->getAllKeys(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    if-nez v0, :cond_c

    .line 122
    const-string p0, "Local Notification is not registered."

    invoke-static {p0}, Ljp/co/qtop/unity/fcm/Log;->i(Ljava/lang/Object;)V

    return-void

    .line 125
    :cond_c
    const-string v1, "alarm"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    .line 126
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 127
    invoke-static {v1, p0, v2}, Ljp/co/qtop/unity/fcm/LocalNotificationScheduler;->cancelNotification(Landroid/app/AlarmManager;Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_18

    :cond_28
    return-void
.end method

.method static cancelNotification(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 4

    .line 106
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 107
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1b

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 111
    :cond_1b
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 112
    invoke-static {v0, p0, p1}, Ljp/co/qtop/unity/fcm/LocalNotificationScheduler;->cancelNotification(Landroid/app/AlarmManager;Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private static cancelNotification(Landroid/app/AlarmManager;Landroid/app/Activity;Ljava/lang/String;)V
    .registers 7

    .line 79
    invoke-static {p1, p2}, Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;->get(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_20

    .line 81
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Label "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " is not registerd."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljp/co/qtop/unity/fcm/Log;->i(Ljava/lang/Object;)V

    return-void

    .line 84
    :cond_20
    new-instance v1, Landroid/content/Intent;

    const-class v2, Ljp/co/qtop/unity/fcm/LocalNotificationReceiver;

    invoke-direct {v1, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 85
    invoke-virtual {v1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x20000000

    .line 86
    invoke-static {v2}, Ljp/co/qtop/unity/fcm/LocalNotificationScheduler;->getIntentFlags(I)I

    move-result v2

    .line 87
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0, v1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    if-eqz v0, :cond_40

    .line 94
    invoke-virtual {p0, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 95
    invoke-virtual {v0}, Landroid/app/PendingIntent;->cancel()V

    .line 97
    :cond_40
    invoke-static {p1, p2}, Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;->remove(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static getIntentFlags(I)I
    .registers 3

    .line 66
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_9

    const/high16 v0, 0x4000000

    or-int/2addr p0, v0

    :cond_9
    return p0
.end method

.method static scheduleLocalNotification(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;IILjava/lang/String;)V
    .registers 12

    .line 30
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Ljp/co/qtop/unity/fcm/LocalNotificationReceiver;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    .line 32
    invoke-virtual {v0, p5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 33
    const-string v1, "title"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 34
    const-string p1, "message"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 35
    const-string p1, "priority"

    invoke-virtual {v0, p1, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 36
    const-string p1, "notificationId"

    invoke-virtual {v0, p1, p7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 37
    const-string p1, "imagePath"

    invoke-virtual {v0, p1, p8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 39
    invoke-static {p1}, Ljp/co/qtop/unity/fcm/LocalNotificationScheduler;->getIntentFlags(I)I

    move-result p1

    .line 40
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p7, v0, p1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 42
    const-string p2, "alarm"

    invoke-virtual {p0, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/AlarmManager;

    .line 46
    sget p6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p8, 0x1f

    if-le p6, p8, :cond_5d

    .line 47
    invoke-virtual {p2}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result p6

    goto :goto_5e

    :cond_5d
    const/4 p6, 0x1

    :goto_5e
    if-eqz p6, :cond_6e

    .line 53
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p6

    .line 54
    invoke-virtual {p6, p3, p4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 p6, 0x0

    .line 55
    invoke-virtual {p2, p6, p3, p4, p1}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 61
    invoke-static {p0, p5, p7}, Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;->put(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_6e
    return-void
.end method

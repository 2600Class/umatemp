###### Class jp.cygames.omotenashi.push.PushPreference (jp.cygames.omotenashi.push.PushPreference)
.class Ljp/cygames/omotenashi/push/PushPreference;
.super Ljava/lang/Object;
.source "PushPreference.java"


# static fields
.field private static final KEY_LAST_CAN_EXACT_ALARM:Ljava/lang/String; = "OMOTENASHI_LAST_CAN_EXACT_ALARM"

.field private static final KEY_NOTIFICATIONS_ENABLED:Ljava/lang/String; = "notificationsEnabled"

.field private static final PREFERENCES_NAME_FELLO:Ljava/lang/String; = "com_unicon_ltd_konect_sdk_push"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static deleteLastCanExactAlarm(Landroid/content/Context;)V
    .registers 3

    .line 53
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushPreference;->getAppSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "OMOTENASHI_LAST_CAN_EXACT_ALARM"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static getAppSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static getFelloSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 98
    const-string v0, "com_unicon_ltd_konect_sdk_push"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static getLastCanExactAlarm(Landroid/content/Context;)Z
    .registers 3

    .line 39
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushPreference;->getAppSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "OMOTENASHI_LAST_CAN_EXACT_ALARM"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isNeedToReScheduleLocalNotification(Landroid/content/Context;)Z
    .registers 4

    .line 25
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-ge v0, v1, :cond_8

    return v2

    .line 29
    :cond_8
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushPreference;->getLastCanExactAlarm(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_15

    invoke-static {p0}, Ljp/cygames/omotenashi/push/Push;->canScheduleExactAlarms(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_15

    const/4 v2, 0x1

    :cond_15
    return v2
.end method

.method public static isNotificationsEnabled(Landroid/content/Context;)Z
    .registers 3

    .line 87
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushPreference;->getFelloSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "notificationsEnabled"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static setLastCanExactAlarm(Landroid/content/Context;)V
    .registers 3

    .line 46
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushPreference;->getAppSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "OMOTENASHI_LAST_CAN_EXACT_ALARM"

    invoke-static {p0}, Ljp/cygames/omotenashi/push/Push;->canScheduleExactAlarms(Landroid/content/Context;)Z

    move-result p0

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setNotificationsEnabled(Landroid/content/Context;Z)V
    .registers 3

    .line 78
    invoke-static {p0}, Ljp/cygames/omotenashi/push/PushPreference;->getFelloSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "notificationsEnabled"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.ConfigModel (jp.cygames.omotenashi.push.ConfigModel)
.class Ljp/cygames/omotenashi/push/ConfigModel;
.super Ljava/lang/Object;
.source "ConfigModel.java"


# static fields
.field private static final KEY_LAUNCH_ACTIVITY:Ljava/lang/String; = "OMOTENASHI_PUSH_LAUNCH_ACTIVITY"

.field private static final KEY_NOTIFICATION_CHANNEL_NAME:Ljava/lang/String; = "OMOTENASHI_PUSH_NOTIFICATION_CHANNEL_NAME"

.field private static final KEY_NOTIFICATION_ENABLE_LIGHTS:Ljava/lang/String; = "OMOTENASHI_PUSH_NOTIFICATION_ENABLE_LIGHTS"

.field private static final KEY_NOTIFICATION_ENABLE_SOUND:Ljava/lang/String; = "OMOTENASHI_PUSH_NOTIFICATION_ENABLE_SOUND"

.field private static final KEY_NOTIFICATION_ENABLE_VIBRATE:Ljava/lang/String; = "OMOTENASHI_PUSH_NOTIFICATION_ENABLE_VIBRATE"

.field private static final KEY_NOTIFICATION_LARGE_ICON:Ljava/lang/String; = "OMOTENASHI_PUSH_NOTIFICATION_LARGEICON"

.field private static final KEY_NOTIFICATION_SMALL_ICON:Ljava/lang/String; = "OMOTENASHI_PUSH_NOTIFICATION_SMALLICON"

.field private static final NOTIFICATION_CHANNEL_DEFAULT_NAME:Ljava/lang/String; = "Default"


# instance fields
.field private final mLaunchActivity:Ljava/lang/String;

.field private final mNotificationChannelName:Ljava/lang/String;

.field private final mNotificationEnableLights:Z

.field private final mNotificationEnableSound:Z

.field private final mNotificationEnableVibrate:Z

.field private final mNotificationLargeIcon:I

.field private final mNotificationSmallIcon:I

.field private final mNotificationTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 59
    invoke-direct {p0, p1, v0}, Ljp/cygames/omotenashi/push/ConfigModel;->getApplicationInfo(Landroid/content/Context;Landroid/content/pm/PackageManager;)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 62
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationTitle:Ljava/lang/String;

    .line 63
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v0, v2}, Ljp/cygames/omotenashi/push/ConfigModel;->getLaunchActivityName(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mLaunchActivity:Ljava/lang/String;

    .line 64
    invoke-direct {p0, v1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationSmallIcon(Landroid/content/pm/ApplicationInfo;)I

    move-result v0

    iput v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationSmallIcon:I

    .line 65
    invoke-direct {p0, v1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationLargeIcon(Landroid/content/pm/ApplicationInfo;)I

    move-result v0

    iput v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationLargeIcon:I

    .line 66
    invoke-direct {p0, v1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationEnableSound(Landroid/content/pm/ApplicationInfo;)Z

    move-result v0

    iput-boolean v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationEnableSound:Z

    .line 67
    invoke-direct {p0, v1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationEnableVibrate(Landroid/content/pm/ApplicationInfo;)Z

    move-result v0

    iput-boolean v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationEnableVibrate:Z

    .line 68
    invoke-direct {p0, v1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationEnableLights(Landroid/content/pm/ApplicationInfo;)Z

    move-result v0

    iput-boolean v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationEnableLights:Z

    .line 69
    invoke-static {p1, v1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationChannelNameFromManifest(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationChannelName:Ljava/lang/String;

    return-void
.end method

.method private getApplicationInfo(Landroid/content/Context;Landroid/content/pm/PackageManager;)Landroid/content/pm/ApplicationInfo;
    .registers 5

    .line 90
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {p2, v0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1
    :try_end_a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_a} :catch_1e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    return-object p1

    :catch_b
    move-exception p1

    .line 96
    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    .line 97
    new-instance p1, Ljava/lang/IllegalStateException;

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "PackageManager is dead"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 93
    :catch_1e
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Package (%s) not found."

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private getLaunchActivityName(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 104
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v0, "OMOTENASHI_PUSH_LAUNCH_ACTIVITY"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b

    return-object p1

    .line 109
    :cond_b
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 110
    const-string v0, "android.intent.category.LAUNCHER"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x0

    .line 111
    invoke-virtual {p2, p1, v0}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    .line 112
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_20
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/pm/ResolveInfo;

    .line 113
    iget-object p2, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 114
    iget-object v0, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 115
    iget-object p1, p2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    return-object p1

    .line 118
    :cond_39
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Launch activity is not defined."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static getNotificationChannelNameFromManifest(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;
    .registers 3

    .line 75
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v0, "OMOTENASHI_PUSH_NOTIFICATION_CHANNEL_NAME"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 76
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1b

    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 78
    :cond_1b
    instance-of p0, p1, Ljava/lang/String;

    if-eqz p0, :cond_2b

    .line 79
    check-cast p1, Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "set Notification channel : %s"

    invoke-static {v0, p0}, Ljp/cygames/omotenashi/core/OmoteLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1

    .line 82
    :cond_2b
    const-string p0, "Notification channel name does not defined in resources. Using \'Default\'"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    .line 83
    const-string p0, "Default"

    return-object p0
.end method

.method private getNotificationEnableLights(Landroid/content/pm/ApplicationInfo;)Z
    .registers 4

    .line 147
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v0, "OMOTENASHI_PUSH_NOTIFICATION_ENABLE_LIGHTS"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private getNotificationEnableSound(Landroid/content/pm/ApplicationInfo;)Z
    .registers 4

    .line 139
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v0, "OMOTENASHI_PUSH_NOTIFICATION_ENABLE_SOUND"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private getNotificationEnableVibrate(Landroid/content/pm/ApplicationInfo;)Z
    .registers 4

    .line 143
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v0, "OMOTENASHI_PUSH_NOTIFICATION_ENABLE_VIBRATE"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private getNotificationLargeIcon(Landroid/content/pm/ApplicationInfo;)I
    .registers 5

    .line 133
    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v1, "OMOTENASHI_PUSH_NOTIFICATION_LARGEICON"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_e

    .line 135
    :cond_c
    iget v0, p1, Landroid/content/pm/ApplicationInfo;->icon:I

    :goto_e
    return v0
.end method

.method private getNotificationSmallIcon(Landroid/content/pm/ApplicationInfo;)I
    .registers 4

    .line 124
    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v1, "OMOTENASHI_PUSH_NOTIFICATION_SMALLICON"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 125
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 127
    :cond_11
    new-instance p1, Ljp/cygames/omotenashi/core/InvalidSettingException;

    const-string v0, "is not properly defined in AndroidManifest.xml"

    invoke-direct {p1, v1, v0}, Ljp/cygames/omotenashi/core/InvalidSettingException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method getDefaultNotificationOptions()I
    .registers 3

    .line 174
    iget-boolean v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationEnableSound:Z

    if-nez v0, :cond_6

    const/4 v0, 0x6

    goto :goto_7

    :cond_6
    const/4 v0, 0x7

    .line 177
    :goto_7
    iget-boolean v1, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationEnableVibrate:Z

    if-nez v1, :cond_d

    and-int/lit8 v0, v0, -0x3

    .line 180
    :cond_d
    iget-boolean v1, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationEnableLights:Z

    if-nez v1, :cond_13

    and-int/lit8 v0, v0, -0x5

    :cond_13
    return v0
.end method

.method getLaunchActivityName()Ljava/lang/String;
    .registers 2

    .line 153
    iget-object v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mLaunchActivity:Ljava/lang/String;

    return-object v0
.end method

.method getNotificationChannelName()Ljava/lang/String;
    .registers 2

    .line 188
    iget-object v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationChannelName:Ljava/lang/String;

    return-object v0
.end method

.method getNotificationLargeIcon()I
    .registers 2

    .line 168
    iget v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationLargeIcon:I

    return v0
.end method

.method getNotificationSmallIcon()I
    .registers 2

    .line 163
    iget v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationSmallIcon:I

    return v0
.end method

.method getNotificationTitle()Ljava/lang/String;
    .registers 2

    .line 158
    iget-object v0, p0, Ljp/cygames/omotenashi/push/ConfigModel;->mNotificationTitle:Ljava/lang/String;

    return-object v0
.end method

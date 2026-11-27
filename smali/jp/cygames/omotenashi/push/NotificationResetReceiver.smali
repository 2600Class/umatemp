###### Class jp.cygames.omotenashi.push.NotificationResetReceiver (jp.cygames.omotenashi.push.NotificationResetReceiver)
.class public Ljp/cygames/omotenashi/push/NotificationResetReceiver;
.super Landroid/content/BroadcastReceiver;
.source "NotificationResetReceiver.java"


# static fields
.field public static final REREGISTER_NOTIFICATION_INTENT:Ljava/lang/String; = "jp.co.cygames.omotenashi.ResetNotification"

.field private static final _actionsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final _packageActionsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 7

    const/4 v0, 0x5

    .line 25
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.intent.action.BOOT_COMPLETED"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "android.intent.action.TIME_SET"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "android.intent.action.DATE_CHANGED"

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const/4 v1, 0x4

    const-string v6, "jp.co.cygames.omotenashi.ResetNotification"

    aput-object v6, v0, v1

    .line 26
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 25
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/push/NotificationResetReceiver;->_actionsList:Ljava/util/List;

    .line 36
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    aput-object v1, v0, v2

    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    aput-object v1, v0, v3

    const-string v1, "android.intent.action.MY_PACKAGE_REPLACED"

    aput-object v1, v0, v4

    .line 37
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 36
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/push/NotificationResetReceiver;->_packageActionsList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private doesActionNeedToReRegister(Ljava/lang/String;Landroid/content/Context;Landroid/content/Intent;)Z
    .registers 9

    .line 57
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x1

    if-lt v0, v1, :cond_15

    const-string v0, "android.app.action.SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED"

    .line 58
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 60
    const-string p1, "ACTION_SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    return v2

    .line 63
    :cond_15
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationResetReceiver;->_actionsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 64
    :cond_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 65
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 66
    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    return v2

    .line 71
    :cond_2e
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationResetReceiver;->_packageActionsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 72
    :cond_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_5f

    .line 73
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 74
    invoke-static {v1, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 75
    const-string v1, "android.intent.extra.UID"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 76
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_54

    return v3

    .line 79
    :cond_54
    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_34

    return v2

    :cond_5f
    return v3
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    .line 45
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 46
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 47
    const-string p1, "Received broadcast: Empty"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    return-void

    .line 50
    :cond_10
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received broadcast:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 51
    invoke-direct {p0, v0, p1, p2}, Ljp/cygames/omotenashi/push/NotificationResetReceiver;->doesActionNeedToReRegister(Ljava/lang/String;Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p2

    if-eqz p2, :cond_2b

    .line 52
    invoke-static {p1}, Ljp/cygames/omotenashi/push/PushInternal;->rescheduleLocalNotification(Landroid/content/Context;)V

    :cond_2b
    return-void
.end method

###### Class jp.co.qtop.unity.fcm.Log (jp.co.qtop.unity.fcm.Log)
.class Ljp/co/qtop/unity/fcm/Log;
.super Ljava/lang/Object;
.source "Log.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "NotificationPlugin"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/Object;)V
    .registers 2

    .line 11
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    if-eqz v0, :cond_d

    .line 12
    const-string v0, "NotificationPlugin"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method public static d(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .registers 3

    .line 15
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    if-eqz v0, :cond_d

    .line 16
    const-string v0, "NotificationPlugin"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_d
    return-void
.end method

.method public static e(Ljava/lang/Object;)V
    .registers 2

    .line 43
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    if-eqz v0, :cond_d

    .line 44
    const-string v0, "NotificationPlugin"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method public static e(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .registers 3

    .line 47
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    if-eqz v0, :cond_d

    .line 48
    const-string v0, "NotificationPlugin"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_d
    return-void
.end method

.method public static i(Ljava/lang/Object;)V
    .registers 2

    .line 27
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    if-eqz v0, :cond_d

    .line 28
    const-string v0, "NotificationPlugin"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method public static i(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .registers 3

    .line 31
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    if-eqz v0, :cond_d

    .line 32
    const-string v0, "NotificationPlugin"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_d
    return-void
.end method

.method public static v(Ljava/lang/Object;)V
    .registers 2

    .line 19
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    if-eqz v0, :cond_d

    .line 20
    const-string v0, "NotificationPlugin"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method public static v(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .registers 3

    .line 23
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    if-eqz v0, :cond_d

    .line 24
    const-string v0, "NotificationPlugin"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_d
    return-void
.end method

.method public static w(Ljava/lang/Object;)V
    .registers 2

    .line 35
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    if-eqz v0, :cond_d

    .line 36
    const-string v0, "NotificationPlugin"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d
    return-void
.end method

.method public static w(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .registers 3

    .line 39
    sget-boolean v0, Ljp/co/qtop/unity/fcm/Config;->enableLog:Z

    if-eqz v0, :cond_d

    .line 40
    const-string v0, "NotificationPlugin"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_d
    return-void
.end method

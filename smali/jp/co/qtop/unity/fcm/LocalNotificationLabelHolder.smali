###### Class jp.co.qtop.unity.fcm.LocalNotificationLabelHolder (jp.co.qtop.unity.fcm.LocalNotificationLabelHolder)
.class Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;
.super Ljava/lang/Object;
.source "LocalNotificationLabelHolder.java"


# static fields
.field private static final PREFNAME:Ljava/lang/String; = "jp.co.qtop.unity.fcm.LocalNotificationLabelHolder"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static get(Landroid/content/Context;Ljava/lang/String;)I
    .registers 3

    .line 38
    invoke-static {p0}, Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, -0x1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static getAllKeys(Landroid/content/Context;)Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 68
    invoke-static {p0}, Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 69
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    .line 70
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_13

    .line 71
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    return-object p0

    :cond_13
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 17
    const-string v0, "jp.co.qtop.unity.fcm.LocalNotificationLabelHolder"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static put(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 3

    .line 27
    invoke-static {p0}, Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 28
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static remove(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    .line 48
    :cond_3
    invoke-static {p0}, Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;->getSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-static {p0, p1}, Ljp/co/qtop/unity/fcm/LocalNotificationLabelHolder;->remove(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method

.method private static remove(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 3

    .line 57
    invoke-interface {p0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 58
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_11
    return-void
.end method

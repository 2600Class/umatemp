###### Class jp.cygames.omotenashi.core.Config (jp.cygames.omotenashi.core.Config)
.class Ljp/cygames/omotenashi/core/Config;
.super Ljava/lang/Object;
.source "Config.java"


# static fields
.field private static final KEY_APP_ID:Ljava/lang/String; = "OMOTENASHI_SDK_APP_ID"

.field private static final KEY_APP_OPTIONS:Ljava/lang/String; = "OMOTENASHI_SDK_APP_OPTIONS"

.field private static final KEY_APP_SALT:Ljava/lang/String; = "OMOTENASHI_SDK_APP_SALT"

.field private static final KEY_DEV_SERVER_URL:Ljava/lang/String; = "DEV_OMOTENASHI_SDK_SERVER_BASE_URL"

.field private static final PREFIX_APP_ID:Ljava/lang/String; = "appid_"

.field private static final PREFIX_APP_OPTION:Ljava/lang/String; = "opt_"


# instance fields
.field private final mMetaData:Landroid/os/Bundle;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-static {p1}, Ljp/cygames/omotenashi/core/Config;->getAndroidManifestMetaData(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object p1

    iput-object p1, p0, Ljp/cygames/omotenashi/core/Config;->mMetaData:Landroid/os/Bundle;

    return-void
.end method

.method private static getAndroidManifestMetaData(Landroid/content/Context;)Landroid/os/Bundle;
    .registers 3

    .line 38
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 39
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x80

    .line 38
    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 43
    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v0, :cond_15

    .line 46
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    return-object p0

    .line 44
    :cond_15
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "AndroidManifest.xml: <meta-data> is missing in <application>...</application>"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_1d} :catch_2c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1d} :catch_1d

    :catch_1d
    move-exception p0

    .line 53
    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    .line 54
    const-string p0, "Cannot get PackageManager"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    .line 55
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    return-object p0

    .line 49
    :catch_2c
    const-string p0, "Cannot get ApplicationInfo"

    invoke-static {p0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    .line 50
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    return-object p0
.end method

.method private getMetaDataValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 85
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Config;->mMetaData:Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method getAppId()Ljava/lang/String;
    .registers 5

    .line 62
    const-string v0, "OMOTENASHI_SDK_APP_ID"

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Ljp/cygames/omotenashi/core/Config;->getMetaDataValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 63
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_17

    .line 64
    const-string v3, "%s is not defined in AndroidManifest.xml."

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 66
    :cond_17
    const-string v0, "appid_"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getAppOption()Ljava/lang/String;
    .registers 5

    .line 72
    const-string v0, "OMOTENASHI_SDK_APP_OPTIONS"

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Ljp/cygames/omotenashi/core/Config;->getMetaDataValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 73
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_17

    .line 74
    const-string v3, "%s is not defined in AndroidManifest.xml."

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 76
    :cond_17
    const-string v0, "opt_"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getAppSalt()Ljava/lang/String;
    .registers 3

    .line 81
    const-string v0, "OMOTENASHI_SDK_APP_SALT"

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Ljp/cygames/omotenashi/core/Config;->getMetaDataValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServerUrl()Ljava/lang/String;
    .registers 3

    .line 94
    const-string v0, "DEV_OMOTENASHI_SDK_SERVER_BASE_URL"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljp/cygames/omotenashi/core/Config;->getMetaDataValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 95
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_e

    return-object v0

    .line 98
    :cond_e
    const-string v0, "https://api-common01.cygames.jp/api/"

    return-object v0
.end method

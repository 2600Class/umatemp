###### Class jp.cygames.omotenashi.core.PlatformDefaultInfoProvider (jp.cygames.omotenashi.core.PlatformDefaultInfoProvider)
.class public Ljp/cygames/omotenashi/core/PlatformDefaultInfoProvider;
.super Ljava/lang/Object;
.source "PlatformDefaultInfoProvider.java"

# interfaces
.implements Ljp/cygames/omotenashi/core/PlatformInfoProvider;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFcmVersion(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 17
    const-class p1, Lcom/google/firebase/messaging/FirebaseMessaging;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    .line 18
    const-string v0, ""

    if-nez p1, :cond_10

    .line 19
    const-string p1, "ClassLoader not found."

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-object v0

    .line 23
    :cond_10
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    .line 25
    :try_start_15
    const-string v2, "firebase-messaging.properties"

    invoke-virtual {p1, v2}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_1b} :catch_4b

    if-nez p1, :cond_28

    .line 27
    :try_start_1d
    const-string v1, "Property file not found."

    invoke-static {v1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_3f

    if-eqz p1, :cond_27

    .line 31
    :try_start_24
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_27} :catch_4b

    :cond_27
    return-object v0

    .line 30
    :cond_28
    :try_start_28
    invoke-virtual {v1, p1}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_3f

    if-eqz p1, :cond_30

    .line 31
    :try_start_2d
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_30} :catch_4b

    .line 36
    :cond_30
    const-string p1, "version"

    invoke-virtual {v1, p1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3e

    .line 38
    const-string p1, "no version info in Property file"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-object v0

    :cond_3e
    return-object p1

    :catchall_3f
    move-exception v1

    if-eqz p1, :cond_4a

    .line 25
    :try_start_42
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    goto :goto_4a

    :catchall_46
    move-exception p1

    :try_start_47
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4a
    :goto_4a
    throw v1
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_4b} :catch_4b

    :catch_4b
    move-exception p1

    .line 32
    const-string v1, "Property file load exception."

    invoke-static {v1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    .line 33
    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    return-object v0
.end method

###### Class jp.cygames.omotenashi.core.Component (jp.cygames.omotenashi.core.Component)
.class Ljp/cygames/omotenashi/core/Component;
.super Ljava/lang/Object;
.source "Component.java"


# instance fields
.field private mCallbackBlock:Ljp/cygames/omotenashi/core/CallbackBlock;

.field private final mConfig:Ljp/cygames/omotenashi/core/Config;

.field private final mContext:Landroid/content/Context;

.field private final mPlatformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

.field private final mPreference:Ljp/cygames/omotenashi/core/Preference;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljp/cygames/omotenashi/core/PlatformInfoProvider;)V
    .registers 4

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Ljp/cygames/omotenashi/core/Component;->mContext:Landroid/content/Context;

    .line 40
    new-instance v0, Ljp/cygames/omotenashi/core/Config;

    invoke-direct {v0, p1}, Ljp/cygames/omotenashi/core/Config;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/cygames/omotenashi/core/Component;->mConfig:Ljp/cygames/omotenashi/core/Config;

    .line 41
    new-instance v0, Ljp/cygames/omotenashi/core/Preference;

    invoke-direct {v0, p1}, Ljp/cygames/omotenashi/core/Preference;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/cygames/omotenashi/core/Component;->mPreference:Ljp/cygames/omotenashi/core/Preference;

    .line 42
    iput-object p2, p0, Ljp/cygames/omotenashi/core/Component;->mPlatformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    return-void
.end method


# virtual methods
.method public getCallbackBlock()Ljp/cygames/omotenashi/core/CallbackBlock;
    .registers 2

    .line 91
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Component;->mCallbackBlock:Ljp/cygames/omotenashi/core/CallbackBlock;

    return-object v0
.end method

.method public getConfig()Ljp/cygames/omotenashi/core/Config;
    .registers 2

    .line 62
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Component;->mConfig:Ljp/cygames/omotenashi/core/Config;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .registers 2

    .line 52
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Component;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getPersistentId()Ljava/lang/String;
    .registers 7

    .line 96
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Component;->mContext:Landroid/content/Context;

    .line 97
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "android_id"

    .line 96
    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 101
    :try_start_c
    const-string v1, "MD5"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 103
    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 104
    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 106
    array-length v2, v0

    const/4 v3, 0x0

    :goto_23
    if-ge v3, v2, :cond_3d

    aget-byte v4, v0, v3

    .line 107
    const-string v5, "%02x"

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 109
    :cond_3d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_41} :catch_42

    return-object v0

    :catch_42
    move-exception v0

    .line 112
    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    .line 113
    const-string v0, ""

    return-object v0
.end method

.method public getPlatformInfoProvider()Ljp/cygames/omotenashi/core/PlatformInfoProvider;
    .registers 2

    .line 119
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Component;->mPlatformInfoProvider:Ljp/cygames/omotenashi/core/PlatformInfoProvider;

    return-object v0
.end method

.method public getPreference()Ljp/cygames/omotenashi/core/Preference;
    .registers 2

    .line 72
    iget-object v0, p0, Ljp/cygames/omotenashi/core/Component;->mPreference:Ljp/cygames/omotenashi/core/Preference;

    return-object v0
.end method

.method public setCallbackBlock(Ljp/cygames/omotenashi/core/CallbackBlock;)V
    .registers 2

    .line 81
    iput-object p1, p0, Ljp/cygames/omotenashi/core/Component;->mCallbackBlock:Ljp/cygames/omotenashi/core/CallbackBlock;

    return-void
.end method

###### Class com.facebook.unity.UnityReflection (com.facebook.unity.UnityReflection)
.class public Lcom/facebook/unity/UnityReflection;
.super Ljava/lang/Object;
.source "UnityReflection.java"


# static fields
.field private static unityPlayer:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static GetUnityActivity()Landroid/app/Activity;
    .registers 4

    const/4 v0, 0x0

    .line 52
    :try_start_1
    sget-object v1, Lcom/facebook/unity/UnityReflection;->unityPlayer:Ljava/lang/Class;

    if-nez v1, :cond_d

    .line 53
    const-string v1, "com.unity3d.player.UnityPlayer"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lcom/facebook/unity/UnityReflection;->unityPlayer:Ljava/lang/Class;

    .line 56
    :cond_d
    sget-object v1, Lcom/facebook/unity/UnityReflection;->unityPlayer:Ljava/lang/Class;

    const-string v2, "currentActivity"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    if-nez v1, :cond_24

    .line 58
    sget-object v2, Lcom/facebook/unity/FB;->TAG:Ljava/lang/String;

    const-string v3, "Current unity activity is null"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_24} :catch_25

    :cond_24
    return-object v1

    :catch_25
    move-exception v1

    .line 62
    sget-object v2, Lcom/facebook/unity/FB;->TAG:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static SendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 38
    :try_start_0
    sget-object v0, Lcom/facebook/unity/UnityReflection;->unityPlayer:Ljava/lang/Class;

    if-nez v0, :cond_c

    .line 39
    const-string v0, "com.unity3d.player.UnityPlayer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/facebook/unity/UnityReflection;->unityPlayer:Ljava/lang/Class;

    .line 42
    :cond_c
    sget-object v0, Lcom/facebook/unity/UnityReflection;->unityPlayer:Ljava/lang/Class;

    const-string v1, "UnitySendMessage"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x2

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 44
    sget-object v1, Lcom/facebook/unity/UnityReflection;->unityPlayer:Ljava/lang/Class;

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2f} :catch_30

    goto :goto_3a

    :catch_30
    move-exception p0

    .line 46
    const-string p1, "TODO"

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3a
    return-void
.end method

###### Class jp.co.cygames.nativetask.NativePlugin.NativePlugin (jp.co.cygames.nativetask.NativePlugin.NativePlugin)
.class public Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;
.super Ljava/lang/Object;
.source "NativePlugin.java"


# static fields
.field private static mStringBuilder:Ljava/lang/StringBuilder; = null

.field private static st_bAudioFocus:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sput-object v0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->mStringBuilder:Ljava/lang/StringBuilder;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AbandonAudioFocus()V
    .registers 2

    .line 125
    sget-boolean v0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->st_bAudioFocus:Z

    if-eqz v0, :cond_16

    .line 127
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 128
    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 129
    new-instance v1, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$3;

    invoke-direct {v1}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    :cond_16
    const/4 v0, 0x0

    .line 135
    sput-boolean v0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->st_bAudioFocus:Z

    return-void
.end method

.method public static varargs CheckAndRequestPermissions([Ljava/lang/String;)V
    .registers 8

    .line 585
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 588
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 589
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_a
    if-ge v4, v2, :cond_20

    aget-object v5, p0, v4

    .line 590
    invoke-virtual {v0, v5}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_1d

    .line 591
    invoke-virtual {v0, v5}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1d

    .line 592
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1d
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 598
    :cond_20
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_31

    .line 599
    invoke-interface {v1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    check-cast p0, [Ljava/lang/String;

    invoke-virtual {v0, p0, v3}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_31
    return-void
.end method

.method public static varargs CheckSelfPermissions([Ljava/lang/String;)Z
    .registers 6

    .line 632
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 635
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_13

    aget-object v4, p0, v3

    .line 636
    invoke-virtual {v0, v4}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_10

    return v2

    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_13
    const/4 p0, 0x1

    return p0
.end method

.method public static DisableStatusBar()V
    .registers 2

    .line 541
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 542
    new-instance v1, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$5;

    invoke-direct {v1}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$5;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static EnableStatusBar()V
    .registers 2

    .line 498
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 499
    new-instance v1, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4;

    invoke-direct {v1}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static GetAccelerometerRotation()I
    .registers 2

    .line 81
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 85
    :try_start_2
    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "accelerometer_rotation"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c} :catch_d

    return v0

    :catch_d
    const/4 v0, 0x0

    return v0
.end method

.method public static GetBatteryLevel()I
    .registers 3

    .line 213
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 214
    sget-object v1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    .line 215
    const-string v1, "level"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static GetBatteryStatus()I
    .registers 3

    .line 225
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 226
    sget-object v1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    .line 227
    const-string v1, "status"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static GetMacAddress()Ljava/lang/String;
    .registers 5

    .line 165
    invoke-static {}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->getMacAddress()Ljava/util/Map;

    move-result-object v0

    .line 167
    sget-object v1, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->mStringBuilder:Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 168
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 169
    sget-object v2, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->mStringBuilder:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "intf name:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    sget-object v2, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->mStringBuilder:Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, ", mac:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    sget-object v1, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->mStringBuilder:Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_12

    .line 174
    :cond_5a
    sget-object v0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->mStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static GetMacAddressByName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    .line 146
    :try_start_1
    invoke-static {p0}, Ljava/net/NetworkInterface;->getByName(Ljava/lang/String;)Ljava/net/NetworkInterface;

    move-result-object p0

    .line 147
    invoke-virtual {p0}, Ljava/net/NetworkInterface;->getHardwareAddress()[B

    move-result-object p0

    if-eqz p0, :cond_10

    .line 150
    invoke-static {p0}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->getMacString([B)Ljava/lang/String;

    move-result-object p0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_f} :catch_10

    move-object v0, p0

    :catch_10
    :cond_10
    return-object v0
.end method

.method public static GetNetworkType()I
    .registers 2

    .line 263
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-eqz v0, :cond_25

    .line 266
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 269
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 271
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    if-eqz v0, :cond_23

    const/4 v1, 0x1

    if-eq v0, v1, :cond_22

    goto :goto_25

    :cond_22
    return v1

    :cond_23
    const/4 v0, 0x2

    return v0

    :cond_25
    :goto_25
    const/4 v0, 0x0

    return v0
.end method

.method public static GetWifiAntenaLevel()I
    .registers 2

    .line 250
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 251
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 252
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    const/4 v1, 0x5

    .line 253
    invoke-static {v0, v1}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result v0

    return v0
.end method

.method public static IsAirplaneMode()Z
    .registers 3

    const/4 v0, 0x0

    .line 307
    :try_start_1
    sget-object v1, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "airplane_mode_on"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_d} :catch_10

    if-eqz v1, :cond_10

    const/4 v0, 0x1

    :catch_10
    :cond_10
    return v0
.end method

.method public static RequestAudioFocus()V
    .registers 4

    .line 102
    sget-boolean v0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->st_bAudioFocus:Z

    if-nez v0, :cond_1a

    .line 104
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 105
    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 106
    new-instance v1, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$2;

    invoke-direct {v1}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$2;-><init>()V

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    .line 116
    sput-boolean v3, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->st_bAudioFocus:Z

    :cond_1a
    return-void
.end method

.method public static varargs RequestPermissions([Ljava/lang/String;)V
    .registers 3

    .line 575
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method public static SetOnlyStatusBarMode(Z)V
    .registers 1

    .line 488
    invoke-static {}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->EnableStatusBar()V

    return-void
.end method

.method public static SetStringToClipboard(Ljava/lang/String;)V
    .registers 3

    .line 52
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 53
    new-instance v1, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$1;

    invoke-direct {v1, v0, p0}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$1;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static varargs ShouldShowRequestPermissionRationale([Ljava/lang/String;)Z
    .registers 7

    .line 611
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    .line 613
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_1a

    aget-object v4, p0, v3

    .line 614
    invoke-virtual {v0, v4}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_17

    .line 615
    invoke-virtual {v0, v4}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_1a
    return v2
.end method

.method public static ShowToast(Ljava/lang/String;)V
    .registers 3

    .line 556
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 557
    new-instance v1, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$6;

    invoke-direct {v1, p0}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$6;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static getMacAddress()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 180
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    .line 182
    :try_start_6
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v2

    .line 184
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12
    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_36

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/NetworkInterface;

    .line 185
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_12

    .line 187
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getHardwareAddress()[B

    move-result-object v3

    if-eqz v3, :cond_32

    .line 189
    invoke-static {v3}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->getMacString([B)Ljava/lang/String;

    move-result-object v3

    .line 190
    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    .line 192
    :cond_32
    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_35} :catch_37

    goto :goto_12

    :cond_36
    return-object v0

    :catch_37
    return-object v1
.end method

.method private static getMacString([B)Ljava/lang/String;
    .registers 5

    .line 203
    sget-object v0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->mStringBuilder:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 204
    :goto_6
    array-length v0, p0

    if-ge v1, v0, :cond_21

    .line 205
    sget-object v0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->mStringBuilder:Ljava/lang/StringBuilder;

    aget-byte v2, p0, v1

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%02x"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 207
    :cond_21
    sget-object p0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->mStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

###### Class jp.co.cygames.nativetask.NativePlugin.NativePlugin.AnonymousClass1 (jp.co.cygames.nativetask.NativePlugin.NativePlugin$1)
.class final Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$1;
.super Ljava/lang/Object;
.source "NativePlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->SetStringToClipboard(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$copyText:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 53
    iput-object p1, p0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$1;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$1;->val$copyText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 58
    iget-object v0, p0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$1;->val$activity:Landroid/app/Activity;

    const-string v1, "clipboard"

    .line 60
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 61
    const-string v1, "simple text"

    iget-object v2, p0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$1;->val$copyText:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    .line 62
    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    return-void
.end method

###### Class jp.co.cygames.nativetask.NativePlugin.NativePlugin.AnonymousClass2 (jp.co.cygames.nativetask.NativePlugin.NativePlugin$2)
.class final Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$2;
.super Ljava/lang/Object;
.source "NativePlugin.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->RequestAudioFocus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .registers 2

    return-void
.end method

###### Class jp.co.cygames.nativetask.NativePlugin.NativePlugin.AnonymousClass3 (jp.co.cygames.nativetask.NativePlugin.NativePlugin$3)
.class final Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$3;
.super Ljava/lang/Object;
.source "NativePlugin.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->AbandonAudioFocus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .registers 2

    return-void
.end method

###### Class jp.co.cygames.nativetask.NativePlugin.NativePlugin.AnonymousClass4 (jp.co.cygames.nativetask.NativePlugin.NativePlugin$4)
.class final Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4;
.super Ljava/lang/Object;
.source "NativePlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->EnableStatusBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 499
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 507
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1002

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

###### Class jp.co.cygames.nativetask.NativePlugin.NativePlugin.AnonymousClass4.AnonymousClass1 (jp.co.cygames.nativetask.NativePlugin.NativePlugin$4$1)
.class Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1;
.super Ljava/lang/Object;
.source "NativePlugin.java"

# interfaces
.implements Landroid/view/View$OnSystemUiVisibilityChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4;


# direct methods
.method constructor <init>(Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4;)V
    .registers 2

    .line 512
    iput-object p1, p0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1;->this$0:Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSystemUiVisibilityChange(I)V
    .registers 5

    .line 516
    new-instance p1, Ljava/util/Timer;

    invoke-direct {p1}, Ljava/util/Timer;-><init>()V

    .line 517
    new-instance v0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1;

    invoke-direct {v0, p0}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1;-><init>(Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1;)V

    const-wide/16 v1, 0x3e8

    .line 530
    invoke-virtual {p1, v0, v1, v2}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

###### Class jp.co.cygames.nativetask.NativePlugin.NativePlugin.AnonymousClass4.AnonymousClass1.C00321 (jp.co.cygames.nativetask.NativePlugin.NativePlugin$4$1$1)
.class Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1;
.super Ljava/util/TimerTask;
.source "NativePlugin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1;->onSystemUiVisibilityChange(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1;


# direct methods
.method constructor <init>(Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1;)V
    .registers 2

    .line 517
    iput-object p1, p0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1;->this$1:Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 520
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 521
    new-instance v1, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1$1;

    invoke-direct {v1, p0}, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1$1;-><init>(Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class jp.co.cygames.nativetask.NativePlugin.NativePlugin.AnonymousClass4.AnonymousClass1.C00321.RunnableC00331 (jp.co.cygames.nativetask.NativePlugin.NativePlugin$4$1$1$1)
.class Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1$1;
.super Ljava/lang/Object;
.source "NativePlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1;


# direct methods
.method constructor <init>(Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1;)V
    .registers 2

    .line 521
    iput-object p1, p0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1$1;->this$2:Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$4$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 525
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

###### Class jp.co.cygames.nativetask.NativePlugin.NativePlugin.AnonymousClass5 (jp.co.cygames.nativetask.NativePlugin.NativePlugin$5)
.class final Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$5;
.super Ljava/lang/Object;
.source "NativePlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->DisableStatusBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 542
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 546
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 548
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    return-void
.end method

###### Class jp.co.cygames.nativetask.NativePlugin.NativePlugin.AnonymousClass6 (jp.co.cygames.nativetask.NativePlugin.NativePlugin$6)
.class final Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$6;
.super Ljava/lang/Object;
.source "NativePlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/co/cygames/nativetask/NativePlugin/NativePlugin;->ShowToast(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 557
    iput-object p1, p0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$6;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 560
    sget-object v0, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    iget-object v1, p0, Ljp/co/cygames/nativetask/NativePlugin/NativePlugin$6;->val$text:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    const/16 v1, 0x30

    .line 561
    invoke-virtual {v0, v1, v2, v2}, Landroid/widget/Toast;->setGravity(III)V

    .line 562
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

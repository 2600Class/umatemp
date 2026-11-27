###### Class com.crimw.crijavaclasses.CriOutputDeviceObserver (com.crimw.crijavaclasses.CriOutputDeviceObserver)
.class public Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;
.super Ljava/lang/Object;
.source "CriOutputDeviceObserver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;,
        Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;
    }
.end annotation


# static fields
.field private static receiver:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    new-instance v0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;-><init>(Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;->receiver:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;

    return-void
.end method


# virtual methods
.method public CheckOutputDeviceType(Landroid/app/Activity;)I
    .registers 3

    .line 116
    sget-object v0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;->receiver:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;

    invoke-virtual {v0, p1}, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->getOutputDeviceType(Landroid/app/Activity;)I

    move-result p1

    return p1
.end method

.method public IsDeviceConnected()Z
    .registers 2

    .line 112
    sget-object v0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;->receiver:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;

    invoke-virtual {v0}, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->isConnected()Z

    move-result v0

    return v0
.end method

.method public Start(Landroid/app/Activity;)V
    .registers 4

    .line 98
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 99
    const-string v1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 100
    const-string v1, "android.intent.action.HEADSET_PLUG"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 101
    const-string v1, "android.media.ACTION_SCO_AUDIO_STATE_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 102
    const-string v1, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 103
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 104
    sget-object v1, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;->receiver:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;

    invoke-virtual {p1, v1, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public Stop(Landroid/app/Activity;)V
    .registers 3

    .line 108
    sget-object v0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;->receiver:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

###### Class com.crimw.crijavaclasses.CriOutputDeviceObserver.OutputDeviceStateReceiver (com.crimw.crijavaclasses.CriOutputDeviceObserver$OutputDeviceStateReceiver)
.class Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "CriOutputDeviceObserver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OutputDeviceStateReceiver"
.end annotation


# instance fields
.field private device_type:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

.field private gameObjectName:Ljava/lang/String;

.field private is_connected:Z

.field private methodName:Ljava/lang/String;

.field final synthetic this$0:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;


# direct methods
.method public constructor <init>(Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 34
    iput-object p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->this$0:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;

    .line 35
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 p1, 0x0

    .line 29
    iput-boolean p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->is_connected:Z

    .line 30
    sget-object p1, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->BuiltinSpeaker:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    iput-object p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->device_type:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    .line 36
    iput-object p3, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->gameObjectName:Ljava/lang/String;

    .line 37
    iput-object p4, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->methodName:Ljava/lang/String;

    .line 38
    invoke-direct {p0, p2}, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->checkOutputDeviceType(Landroid/app/Activity;)V

    return-void
.end method

.method private checkOutputDeviceType(Landroid/app/Activity;)V
    .registers 4

    .line 76
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    .line 77
    invoke-virtual {p1}, Landroid/media/AudioManager;->isWiredHeadsetOn()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_16

    .line 78
    iput-boolean v1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->is_connected:Z

    .line 79
    sget-object p1, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->WiredDevice:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    iput-object p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->device_type:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    goto :goto_31

    .line 80
    :cond_16
    invoke-virtual {p1}, Landroid/media/AudioManager;->isBluetoothA2dpOn()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 81
    invoke-virtual {p1}, Landroid/media/AudioManager;->isBluetoothScoOn()Z

    move-result p1

    if-eqz p1, :cond_23

    goto :goto_2b

    :cond_23
    const/4 p1, 0x0

    .line 85
    iput-boolean p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->is_connected:Z

    .line 86
    sget-object p1, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->BuiltinSpeaker:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    iput-object p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->device_type:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    goto :goto_31

    .line 82
    :cond_2b
    :goto_2b
    iput-boolean v1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->is_connected:Z

    .line 83
    sget-object p1, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->WirelessDevice:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    iput-object p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->device_type:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    :goto_31
    return-void
.end method


# virtual methods
.method public getOutputDeviceType(Landroid/app/Activity;)I
    .registers 2

    .line 71
    invoke-direct {p0, p1}, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->checkOutputDeviceType(Landroid/app/Activity;)V

    .line 72
    iget-object p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->device_type:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    invoke-virtual {p1}, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->getInt()I

    move-result p1

    return p1
.end method

.method public isConnected()Z
    .registers 2

    .line 67
    iget-boolean v0, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->is_connected:Z

    return v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 43
    const-string p1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_53

    const-string p1, "android.intent.action.HEADSET_PLUG"

    .line 44
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_53

    const-string p1, "android.media.ACTION_SCO_AUDIO_STATE_UPDATED"

    .line 45
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_53

    .line 51
    :cond_25
    const-string p1, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_49

    const-string p1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    .line 52
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_49

    const-string p1, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 53
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5c

    .line 54
    :cond_49
    iget-object p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->gameObjectName:Ljava/lang/String;

    iget-object p2, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->methodName:Ljava/lang/String;

    const-string v0, "b"

    invoke-static {p1, p2, v0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5c

    .line 46
    :cond_53
    :goto_53
    iget-object p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->gameObjectName:Ljava/lang/String;

    iget-object p2, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->methodName:Ljava/lang/String;

    const-string v0, "a"

    invoke-static {p1, p2, v0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5c
    :goto_5c
    return-void
.end method

.method public setConnectedState(Z)V
    .registers 2

    .line 63
    iput-boolean p1, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceStateReceiver;->is_connected:Z

    return-void
.end method

###### Class com.crimw.crijavaclasses.CriOutputDeviceObserver.OutputDeviceType (com.crimw.crijavaclasses.CriOutputDeviceObserver$OutputDeviceType)
.class final enum Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;
.super Ljava/lang/Enum;
.source "CriOutputDeviceObserver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/crimw/crijavaclasses/CriOutputDeviceObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "OutputDeviceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

.field public static final enum BuiltinSpeaker:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

.field public static final enum WiredDevice:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

.field public static final enum WirelessDevice:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;


# instance fields
.field private final id:I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 13
    new-instance v0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    const-string v1, "BuiltinSpeaker"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->BuiltinSpeaker:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    .line 14
    new-instance v1, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    const-string v2, "WiredDevice"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3, v3}, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->WiredDevice:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    .line 15
    new-instance v2, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    const-string v3, "WirelessDevice"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4, v4}, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;-><init>(Ljava/lang/String;II)V

    sput-object v2, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->WirelessDevice:Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    .line 12
    filled-new-array {v0, v1, v2}, [Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    move-result-object v0

    sput-object v0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->$VALUES:[Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 21
    iput p3, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->id:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;
    .registers 2

    .line 12
    const-class v0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    return-object p0
.end method

.method public static values()[Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;
    .registers 1

    .line 12
    sget-object v0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->$VALUES:[Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    invoke-virtual {v0}, [Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;

    return-object v0
.end method


# virtual methods
.method public getInt()I
    .registers 2

    .line 24
    iget v0, p0, Lcom/crimw/crijavaclasses/CriOutputDeviceObserver$OutputDeviceType;->id:I

    return v0
.end method

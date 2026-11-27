###### Class jp.cygames.omotenashi.push.PushRemoteNotifier (jp.cygames.omotenashi.push.PushRemoteNotifier)
.class Ljp/cygames/omotenashi/push/PushRemoteNotifier;
.super Ljava/lang/Object;
.source "PushRemoteNotifier.java"


# instance fields
.field private final _model:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

.field private _notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljp/cygames/omotenashi/push/PushRemoteDataModel;Landroid/content/Intent;)V
    .registers 12

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_model:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    .line 37
    :try_start_5
    new-instance v7, Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, v7

    move-object v1, p1

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Ljp/cygames/omotenashi/push/NotifierUtility;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Landroid/content/Intent;)V

    iput-object v7, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;
    :try_end_1d
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_1d} :catch_1e

    goto :goto_2b

    .line 39
    :catch_1e
    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Notification ID should be an integer: %s"

    invoke-static {p2, p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2b
    return-void
.end method

.method static synthetic access$000(Ljp/cygames/omotenashi/push/PushRemoteNotifier;)Ljp/cygames/omotenashi/push/NotifierUtility;
    .registers 1

    .line 18
    iget-object p0, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    return-object p0
.end method

.method private getCategoryValue(Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 101
    :cond_4
    sget-object v1, Ljp/cygames/omotenashi/push/PushRemoteNotifier$2;->$SwitchMap$jp$cygames$omotenashi$push$PushRemoteDataModel$CategoryType:[I

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_16

    const/4 v1, 0x2

    if-eq p1, v1, :cond_13

    return-object v0

    .line 105
    :cond_13
    const-string p1, "social"

    return-object p1

    .line 103
    :cond_16
    const-string p1, "promo"

    return-object p1
.end method

.method private getPriorityValue(Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;)I
    .registers 5

    .line 122
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x0

    if-ge v0, v1, :cond_1b

    if-eqz p1, :cond_1b

    .line 123
    sget-object v0, Ljp/cygames/omotenashi/push/PushRemoteNotifier$2;->$SwitchMap$jp$cygames$omotenashi$push$PushRemoteDataModel$PriorityType:[I

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1a

    const/4 v0, 0x3

    if-eq p1, v0, :cond_18

    return v2

    :cond_18
    const/4 p1, -0x1

    return p1

    :cond_1a
    return v0

    :cond_1b
    return v2
.end method

.method private notify(Landroid/app/Notification$Builder;Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V
    .registers 8

    .line 173
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->getManager()Landroid/app/NotificationManager;

    move-result-object v0

    if-nez v0, :cond_e

    .line 175
    const-string p1, "notificationManager is null"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void

    .line 178
    :cond_e
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_19

    .line 180
    const-string v1, "default"

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 183
    :cond_19
    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getLargeImageUrl()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_37

    .line 185
    new-instance v1, Ljp/cygames/omotenashi/push/UtilImageLoader;

    new-instance v3, Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;

    invoke-direct {v3, p0, p1, v0}, Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;-><init>(Ljp/cygames/omotenashi/push/PushRemoteNotifier;Landroid/app/Notification$Builder;Landroid/app/NotificationManager;)V

    invoke-direct {v1, v3}, Ljp/cygames/omotenashi/push/UtilImageLoader;-><init>(Ljp/cygames/omotenashi/push/UtilImageLoader$CyPushImageLoaderCallback;)V

    .line 193
    new-array p1, v2, [Ljava/lang/String;

    const/4 v0, 0x0

    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getLargeImageUrl()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v0

    invoke-virtual {v1, p1}, Ljp/cygames/omotenashi/push/UtilImageLoader;->loadAsync([Ljava/lang/String;)V

    goto :goto_53

    .line 198
    :cond_37
    iget-object p2, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {p2, p1}, Ljp/cygames/omotenashi/push/NotifierUtility;->setBigTextStyle(Landroid/app/Notification$Builder;)V

    .line 200
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    .line 201
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 202
    iget-object p2, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {p2}, Ljp/cygames/omotenashi/push/NotifierUtility;->getNotificationId()I

    move-result p2

    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :goto_53
    return-void
.end method

.method private setCategory(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Landroid/app/Notification$Builder;)V
    .registers 3

    .line 146
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getCategory()Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->getCategoryValue(Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_d

    .line 148
    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    :cond_d
    return-void
.end method

.method private setPriority(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Landroid/app/Notification$Builder;)V
    .registers 5

    .line 161
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_11

    .line 162
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->getPriority()Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->getPriorityValue(Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;)I

    move-result p1

    .line 163
    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    :cond_11
    return-void
.end method


# virtual methods
.method public show(Ljp/cygames/omotenashi/push/ConfigModel;)V
    .registers 4

    .line 47
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    if-nez v0, :cond_a

    .line 48
    const-string p1, "_notifierUtility is null"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    return-void

    .line 53
    :cond_a
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->createBuilder()Landroid/app/Notification$Builder;

    move-result-object v0

    .line 56
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationSmallIcon()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 59
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setTicker(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 62
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v1, p1, v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->setLargeIcon(Ljp/cygames/omotenashi/push/ConfigModel;Landroid/app/Notification$Builder;)V

    .line 65
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/ConfigModel;->getNotificationTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 68
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/NotifierUtility;->getMessageText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 71
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_model:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    invoke-direct {p0, v1, v0}, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->setCategory(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Landroid/app/Notification$Builder;)V

    .line 74
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_model:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    invoke-direct {p0, v1, v0}, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->setPriority(Ljp/cygames/omotenashi/push/PushRemoteDataModel;Landroid/app/Notification$Builder;)V

    .line 77
    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {v1, p1, v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->setDefaults(Ljp/cygames/omotenashi/push/ConfigModel;Landroid/app/Notification$Builder;)V

    const/4 p1, 0x1

    .line 80
    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 83
    iget-object p1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_notifierUtility:Ljp/cygames/omotenashi/push/NotifierUtility;

    invoke-virtual {p1, v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->setContentIntent(Landroid/app/Notification$Builder;)V

    .line 86
    iget-object p1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->_model:Ljp/cygames/omotenashi/push/PushRemoteDataModel;

    invoke-direct {p0, v0, p1}, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->notify(Landroid/app/Notification$Builder;Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushRemoteNotifier.AnonymousClass1 (jp.cygames.omotenashi.push.PushRemoteNotifier$1)
.class Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;
.super Ljava/lang/Object;
.source "PushRemoteNotifier.java"

# interfaces
.implements Ljp/cygames/omotenashi/push/UtilImageLoader$CyPushImageLoaderCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/cygames/omotenashi/push/PushRemoteNotifier;->notify(Landroid/app/Notification$Builder;Ljp/cygames/omotenashi/push/PushRemoteDataModel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/cygames/omotenashi/push/PushRemoteNotifier;

.field final synthetic val$builder:Landroid/app/Notification$Builder;

.field final synthetic val$notificationManager:Landroid/app/NotificationManager;


# direct methods
.method constructor <init>(Ljp/cygames/omotenashi/push/PushRemoteNotifier;Landroid/app/Notification$Builder;Landroid/app/NotificationManager;)V
    .registers 4

    .line 185
    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;->this$0:Ljp/cygames/omotenashi/push/PushRemoteNotifier;

    iput-object p2, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;->val$builder:Landroid/app/Notification$Builder;

    iput-object p3, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;->val$notificationManager:Landroid/app/NotificationManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public callback(Landroid/graphics/Bitmap;)V
    .registers 4

    .line 188
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;->this$0:Ljp/cygames/omotenashi/push/PushRemoteNotifier;

    invoke-static {v0}, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->access$000(Ljp/cygames/omotenashi/push/PushRemoteNotifier;)Ljp/cygames/omotenashi/push/NotifierUtility;

    move-result-object v0

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;->val$builder:Landroid/app/Notification$Builder;

    invoke-virtual {v0, v1, p1}, Ljp/cygames/omotenashi/push/NotifierUtility;->setBigPictureStyle(Landroid/app/Notification$Builder;Landroid/graphics/Bitmap;)V

    .line 189
    iget-object p1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;->val$notificationManager:Landroid/app/NotificationManager;

    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;->this$0:Ljp/cygames/omotenashi/push/PushRemoteNotifier;

    invoke-static {v0}, Ljp/cygames/omotenashi/push/PushRemoteNotifier;->access$000(Ljp/cygames/omotenashi/push/PushRemoteNotifier;)Ljp/cygames/omotenashi/push/NotifierUtility;

    move-result-object v0

    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotifierUtility;->getNotificationId()I

    move-result v0

    iget-object v1, p0, Ljp/cygames/omotenashi/push/PushRemoteNotifier$1;->val$builder:Landroid/app/Notification$Builder;

    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.PushRemoteNotifier.AnonymousClass2 (jp.cygames.omotenashi.push.PushRemoteNotifier$2)
.class synthetic Ljp/cygames/omotenashi/push/PushRemoteNotifier$2;
.super Ljava/lang/Object;
.source "PushRemoteNotifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/PushRemoteNotifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$jp$cygames$omotenashi$push$PushRemoteDataModel$CategoryType:[I

.field static final synthetic $SwitchMap$jp$cygames$omotenashi$push$PushRemoteDataModel$PriorityType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 123
    invoke-static {}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->values()[Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ljp/cygames/omotenashi/push/PushRemoteNotifier$2;->$SwitchMap$jp$cygames$omotenashi$push$PushRemoteDataModel$PriorityType:[I

    const/4 v1, 0x1

    :try_start_a
    sget-object v2, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->HIGH:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    invoke-virtual {v2}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_12} :catch_12

    :catch_12
    const/4 v0, 0x2

    :try_start_13
    sget-object v2, Ljp/cygames/omotenashi/push/PushRemoteNotifier$2;->$SwitchMap$jp$cygames$omotenashi$push$PushRemoteDataModel$PriorityType:[I

    sget-object v3, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->DEFAULT:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    invoke-virtual {v3}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v2, Ljp/cygames/omotenashi/push/PushRemoteNotifier$2;->$SwitchMap$jp$cygames$omotenashi$push$PushRemoteDataModel$PriorityType:[I

    sget-object v3, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->LOW:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    invoke-virtual {v3}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->ordinal()I

    move-result v3

    const/4 v4, 0x3

    aput v4, v2, v3
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    .line 101
    :catch_28
    invoke-static {}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->values()[Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Ljp/cygames/omotenashi/push/PushRemoteNotifier$2;->$SwitchMap$jp$cygames$omotenashi$push$PushRemoteDataModel$CategoryType:[I

    :try_start_31
    sget-object v3, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->PROMO:Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    invoke-virtual {v3}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_39} :catch_39

    :catch_39
    :try_start_39
    sget-object v1, Ljp/cygames/omotenashi/push/PushRemoteNotifier$2;->$SwitchMap$jp$cygames$omotenashi$push$PushRemoteDataModel$CategoryType:[I

    sget-object v2, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->SOCIAL:Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    invoke-virtual {v2}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_43
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_43} :catch_43

    :catch_43
    return-void
.end method

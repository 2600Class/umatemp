###### Class jp.cygames.omotenashi.push.PushLocalDataModel (jp.cygames.omotenashi.push.PushLocalDataModel)
.class public Ljp/cygames/omotenashi/push/PushLocalDataModel;
.super Ljava/lang/Object;
.source "PushLocalDataModel.java"


# static fields
.field public static final EXTRA_KEY:Ljava/lang/String; = "envelop"

.field public static final LOCAL_DATA_KEY:Ljava/lang/String; = "LOCAL_DATA_KEY"

.field public static final LOCAL_DATA_KEY_EXTRA:Ljava/lang/String; = "LOCAL_DATA_KEY_EXTRA"

.field public static final LOCAL_DATA_KEY_IMAGE_PATH:Ljava/lang/String; = "LOCAL_DATA_KEY_IMAGE_PATH"

.field public static final LOCAL_DATA_KEY_LABEL:Ljava/lang/String; = "LOCAL_DATA_KEY_LABEL"

.field public static final LOCAL_DATA_KEY_MESSAGE:Ljava/lang/String; = "LOCAL_DATA_KEY_MESSAGE"

.field public static final LOCAL_DATA_KEY_NOTIFICATION_ID:Ljava/lang/String; = "LOCAL_DATA_KEY_NOTIFICATION_ID"

.field public static final LOCAL_DATA_KEY_PRIORITY:Ljava/lang/String; = "LOCAL_DATA_KEY_PRIORITY"

.field public static final LOCAL_DATA_KEY_SCHEDULED_AT:Ljava/lang/String; = "LOCAL_DATA_KEY_SCHEDULED_AT"

.field public static final LOCAL_DATA_KEY_SCHEDULED_ID:Ljava/lang/String; = "LOCAL_DATA_KEY_SCHEDULED_ID"

.field public static final LOCAL_DATA_KEY_TITLE:Ljava/lang/String; = "LOCAL_DATA_KEY_TITLE"

.field public static final LOCAL_DATA_KEY_WHEN:Ljava/lang/String; = "LOCAL_DATA_KEY_WHEN"


# instance fields
.field private final _extra:Ljava/lang/String;

.field private final _imagePath:Ljava/lang/String;

.field private final _jsonData:Lorg/json/JSONObject;

.field private final _labelId:Ljava/lang/String;

.field private final _localNotificationPriority:Ljp/cygames/omotenashi/push/LocalNotificationPriority;

.field private final _messageText:Ljava/lang/String;

.field private final _messageTitle:Ljava/lang/String;

.field private final _notificationId:Ljava/lang/String;

.field private final _scheduledAt:Ljava/util/Calendar;

.field private final _scheduledId:Ljava/lang/String;

.field private final _timeInMillis:J


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;)V
    .registers 5

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_jsonData:Lorg/json/JSONObject;

    .line 102
    const-string v0, "LOCAL_DATA_KEY_LABEL"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_labelId:Ljava/lang/String;

    .line 103
    const-string v0, "LOCAL_DATA_KEY_NOTIFICATION_ID"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_notificationId:Ljava/lang/String;

    .line 104
    const-string v0, "LOCAL_DATA_KEY_SCHEDULED_ID"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_scheduledId:Ljava/lang/String;

    .line 105
    const-string v0, "LOCAL_DATA_KEY_SCHEDULED_AT"

    .line 106
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 105
    invoke-static {v0}, Ljp/cygames/omotenashi/push/UtilDataModelHelper;->getCreatedAtFromString(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_scheduledAt:Ljava/util/Calendar;

    .line 107
    const-string v0, "LOCAL_DATA_KEY_TITLE"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_messageTitle:Ljava/lang/String;

    .line 108
    const-string v0, "LOCAL_DATA_KEY_MESSAGE"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_messageText:Ljava/lang/String;

    .line 109
    const-string v0, "LOCAL_DATA_KEY_IMAGE_PATH"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_imagePath:Ljava/lang/String;

    .line 110
    const-string v0, "LOCAL_DATA_KEY_EXTRA"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_extra:Ljava/lang/String;

    .line 112
    const-string v0, "LOCAL_DATA_KEY_PRIORITY"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->PRIORITY_FROM_VALUE(I)Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_localNotificationPriority:Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    .line 113
    const-string v0, "LOCAL_DATA_KEY_WHEN"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_timeInMillis:J

    return-void
.end method


# virtual methods
.method public getExtraString()Ljava/lang/String;
    .registers 2

    .line 154
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_extra:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .registers 2

    .line 119
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_labelId:Ljava/lang/String;

    return-object v0
.end method

.method public getImagePath()Ljava/lang/String;
    .registers 2

    .line 149
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_imagePath:Ljava/lang/String;

    return-object v0
.end method

.method public getJsonData()Lorg/json/JSONObject;
    .registers 2

    .line 159
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_jsonData:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getLocalNotificationPriority()Ljp/cygames/omotenashi/push/LocalNotificationPriority;
    .registers 2

    .line 164
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_localNotificationPriority:Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    .line 144
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_messageText:Ljava/lang/String;

    return-object v0
.end method

.method public getNotificationId()Ljava/lang/String;
    .registers 2

    .line 124
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_notificationId:Ljava/lang/String;

    return-object v0
.end method

.method public getScheduledAt()Ljava/util/Calendar;
    .registers 2

    .line 134
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_scheduledAt:Ljava/util/Calendar;

    return-object v0
.end method

.method public getScheduledId()Ljava/lang/String;
    .registers 2

    .line 129
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_scheduledId:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeInMillis()J
    .registers 3

    .line 168
    iget-wide v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_timeInMillis:J

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .registers 2

    .line 139
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushLocalDataModel;->_messageTitle:Ljava/lang/String;

    return-object v0
.end method

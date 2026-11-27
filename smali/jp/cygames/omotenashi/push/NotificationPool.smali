###### Class jp.cygames.omotenashi.push.NotificationPool (jp.cygames.omotenashi.push.NotificationPool)
.class public Ljp/cygames/omotenashi/push/NotificationPool;
.super Ljava/lang/Object;
.source "NotificationPool.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;
    }
.end annotation


# instance fields
.field private _context:Landroid/content/Context;

.field private final _defaultExpireDateMilliSecond:J

.field private _helper:Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    invoke-direct {v0, p1}, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_helper:Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    .line 65
    iput-object p1, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_context:Landroid/content/Context;

    .line 66
    invoke-direct {p0}, Ljp/cygames/omotenashi/push/NotificationPool;->getMaxCalendarMilliseconds()J

    move-result-wide v0

    iput-wide v0, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_defaultExpireDateMilliSecond:J

    return-void
.end method

.method static synthetic access$000(Ljp/cygames/omotenashi/push/NotificationPool;)Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;
    .registers 1

    .line 23
    iget-object p0, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_helper:Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    return-object p0
.end method

.method static synthetic access$100(Ljp/cygames/omotenashi/push/NotificationPool;Landroid/database/Cursor;)Ljp/cygames/omotenashi/push/PushLocalDataModel;
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Ljp/cygames/omotenashi/push/NotificationPool;->getPushLocalDataModelFromCursor(Landroid/database/Cursor;)Ljp/cygames/omotenashi/push/PushLocalDataModel;

    move-result-object p0

    return-object p0
.end method

.method private addPushLocalDataModelToDB(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
    .registers 6

    .line 270
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 271
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_LABEL:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_SCHEDULED_AT:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getScheduledAt()Ljava/util/Calendar;

    move-result-object v2

    invoke-static {v2}, Ljp/cygames/omotenashi/push/UtilDataModelHelper;->getFormattedDate(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_SCHEDULED_ID:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getScheduledId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_TITLE:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_MESSAGE:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_NOTIFICATION_ID:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getNotificationId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_IMAGE_PATH:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getImagePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_EXTRA:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getExtraString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_PRIORITY:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getLocalNotificationPriority()Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    move-result-object v2

    invoke-virtual {v2}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->getPriorityValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 281
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_WHEN:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getTimeInMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 282
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_EXPIRE:Ljava/lang/String;

    iget-wide v2, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_defaultExpireDateMilliSecond:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 283
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_JSON:Ljava/lang/String;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getJsonData()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    iget-object p1, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_helper:Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    .line 286
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->TABLE_NAME:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    return-void
.end method

.method private getMaxCalendarMilliseconds()J
    .registers 8

    .line 243
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 245
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/4 v3, 0x5

    const/4 v4, 0x1

    .line 246
    invoke-virtual {v0, v3, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v5, 0xa

    .line 247
    invoke-virtual {v0, v5, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v6, 0xd

    .line 248
    invoke-virtual {v0, v6, v2}, Ljava/util/Calendar;->set(II)V

    .line 250
    invoke-virtual {v0, v4}, Ljava/util/Calendar;->getMaximum(I)I

    move-result v2

    .line 251
    invoke-virtual {v0, v4, v2}, Ljava/util/Calendar;->set(II)V

    .line 252
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result v2

    .line 253
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 254
    invoke-virtual {v0, v3}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result v1

    .line 255
    invoke-virtual {v0, v3, v1}, Ljava/util/Calendar;->set(II)V

    .line 256
    invoke-virtual {v0, v5}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result v1

    .line 257
    invoke-virtual {v0, v5, v1}, Ljava/util/Calendar;->set(II)V

    .line 258
    invoke-virtual {v0, v6}, Ljava/util/Calendar;->getActualMaximum(I)I

    move-result v1

    .line 259
    invoke-virtual {v0, v6, v1}, Ljava/util/Calendar;->set(II)V

    .line 261
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private getPushLocalDataModelFromCursor(Landroid/database/Cursor;)Ljp/cygames/omotenashi/push/PushLocalDataModel;
    .registers 13

    .line 212
    :try_start_0
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_TITLE:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 213
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_MESSAGE:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 214
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_WHEN:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 215
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 216
    invoke-virtual {v4, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 217
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_EXPIRE:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    .line 218
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    .line 219
    invoke-virtual {v5, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 220
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_LABEL:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 221
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_PRIORITY:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 222
    invoke-static {v0}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->PRIORITY_FROM_VALUE(I)Ljp/cygames/omotenashi/push/LocalNotificationPriority;

    move-result-object v6

    .line 223
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_NOTIFICATION_ID:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    .line 224
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_IMAGE_PATH:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 225
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_EXTRA:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 226
    sget-object v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_SCHEDULED_ID:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    move-object v1, p0

    .line 227
    invoke-direct/range {v1 .. v10}, Ljp/cygames/omotenashi/push/NotificationPool;->getPushLocalDataModelFromData(Ljava/lang/String;Ljava/lang/String;Ljava/util/Calendar;Ljava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushLocalDataModel;

    move-result-object p1
    :try_end_7b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_7b} :catch_7c

    return-object p1

    :catch_7c
    move-exception p1

    .line 229
    const-string v0, "cursor may be broken"

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    .line 230
    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->printStackTrace(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private getPushLocalDataModelFromData(Ljava/lang/String;Ljava/lang/String;Ljava/util/Calendar;Ljava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushLocalDataModel;
    .registers 12

    .line 182
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 184
    :try_start_5
    const-string v1, "LOCAL_DATA_KEY_LABEL"

    invoke-virtual {v0, v1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 185
    const-string p4, "LOCAL_DATA_KEY_SCHEDULED_AT"

    invoke-static {p3}, Ljp/cygames/omotenashi/push/UtilDataModelHelper;->getFormattedDate(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 186
    const-string p4, "LOCAL_DATA_KEY_SCHEDULED_ID"

    invoke-virtual {v0, p4, p9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 187
    const-string p4, "LOCAL_DATA_KEY_TITLE"

    invoke-virtual {v0, p4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 188
    const-string p1, "LOCAL_DATA_KEY_MESSAGE"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    const-string p1, "LOCAL_DATA_KEY_NOTIFICATION_ID"

    invoke-virtual {v0, p1, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 190
    const-string p1, "LOCAL_DATA_KEY_IMAGE_PATH"

    invoke-virtual {v0, p1, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 191
    const-string p1, "LOCAL_DATA_KEY_EXTRA"

    invoke-virtual {v0, p1, p8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 193
    const-string p1, "LOCAL_DATA_KEY_PRIORITY"

    invoke-virtual {p5}, Ljp/cygames/omotenashi/push/LocalNotificationPriority;->getPriorityValue()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 194
    const-string p1, "LOCAL_DATA_KEY_WHEN"

    invoke-virtual {p3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p2

    invoke-virtual {v0, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 196
    new-instance p1, Ljp/cygames/omotenashi/push/PushLocalDataModel;

    invoke-direct {p1, v0}, Ljp/cygames/omotenashi/push/PushLocalDataModel;-><init>(Lorg/json/JSONObject;)V
    :try_end_48
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_48} :catch_49

    return-object p1

    .line 198
    :catch_49
    const-string p1, "Invalid Parameter"

    invoke-static {p1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private isExistSameScheduleIdInDB(Ljava/lang/String;)Z
    .registers 13

    .line 296
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_helper:Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 297
    :try_start_6
    sget-object v2, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->TABLE_NAME:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_LABEL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " = ?"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x1

    new-array v5, v9, [Ljava/lang/String;

    const/4 v10, 0x0

    aput-object p1, v5, v10

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_2c
    .catchall {:try_start_6 .. :try_end_2c} :catchall_8e

    .line 303
    :try_start_2c
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v1
    :try_end_30
    .catchall {:try_start_2c .. :try_end_30} :catchall_82

    if-gtz v1, :cond_3d

    if-eqz p1, :cond_37

    .line 321
    :try_start_34
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_8e

    :cond_37
    if-eqz v0, :cond_3c

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_3c
    return v10

    .line 306
    :cond_3d
    :try_start_3d
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-nez v1, :cond_53

    .line 307
    const-string v1, "failed cursor.moveToFirst()."

    invoke-static {v1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V
    :try_end_48
    .catchall {:try_start_3d .. :try_end_48} :catchall_82

    if-eqz p1, :cond_4d

    .line 321
    :try_start_4a
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_8e

    :cond_4d
    if-eqz v0, :cond_52

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_52
    return v10

    .line 310
    :cond_53
    :try_start_53
    invoke-direct {p0, p1}, Ljp/cygames/omotenashi/push/NotificationPool;->getPushLocalDataModelFromCursor(Landroid/database/Cursor;)Ljp/cygames/omotenashi/push/PushLocalDataModel;

    move-result-object v1

    if-nez v1, :cond_6c

    .line 315
    const-string v1, "db may be broken."

    invoke-static {v1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    .line 316
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/NotificationPool;->recreateDB()V
    :try_end_61
    .catchall {:try_start_53 .. :try_end_61} :catchall_82

    if-eqz p1, :cond_66

    .line 321
    :try_start_63
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_8e

    :cond_66
    if-eqz v0, :cond_6b

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_6b
    return v10

    .line 319
    :cond_6c
    :try_start_6c
    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getJsonData()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V
    :try_end_77
    .catchall {:try_start_6c .. :try_end_77} :catchall_82

    if-eqz p1, :cond_7c

    .line 321
    :try_start_79
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_7c
    .catchall {:try_start_79 .. :try_end_7c} :catchall_8e

    :cond_7c
    if-eqz v0, :cond_81

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_81
    return v9

    :catchall_82
    move-exception v1

    if-eqz p1, :cond_8d

    .line 296
    :try_start_85
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    goto :goto_8d

    :catchall_89
    move-exception p1

    :try_start_8a
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8d
    :goto_8d
    throw v1
    :try_end_8e
    .catchall {:try_start_8a .. :try_end_8e} :catchall_8e

    :catchall_8e
    move-exception p1

    if-eqz v0, :cond_99

    :try_start_91
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_95

    goto :goto_99

    :catchall_95
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_99
    :goto_99
    throw p1
.end method

.method private removePassedNotificationFromDB()V
    .registers 15

    .line 385
    const-string v0, " : "

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 386
    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    .line 388
    iget-object v3, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_helper:Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    invoke-virtual {v3}, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    .line 389
    :try_start_10
    sget-object v5, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->TABLE_NAME:Ljava/lang/String;

    const/4 v4, 0x3

    new-array v6, v4, [Ljava/lang/String;

    sget-object v4, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_DB_ID:Ljava/lang/String;

    const/4 v12, 0x0

    aput-object v4, v6, v12

    sget-object v4, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_WHEN:Ljava/lang/String;

    const/4 v13, 0x1

    aput-object v4, v6, v13

    sget-object v4, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_MESSAGE:Ljava/lang/String;

    const/4 v7, 0x2

    aput-object v4, v6, v7

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_WHEN:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " < ?"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v13, [Ljava/lang/String;

    .line 392
    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v8, v12

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v9, 0x0

    move-object v4, v3

    .line 389
    invoke-virtual/range {v4 .. v11}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_49
    .catchall {:try_start_10 .. :try_end_49} :catchall_e8

    .line 395
    :try_start_49
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2
    :try_end_4d
    .catchall {:try_start_49 .. :try_end_4d} :catchall_dc

    if-nez v2, :cond_5a

    if-eqz v1, :cond_54

    .line 413
    :try_start_51
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_54
    .catchall {:try_start_51 .. :try_end_54} :catchall_e8

    :cond_54
    if-eqz v3, :cond_59

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_59
    return-void

    .line 400
    :cond_5a
    :try_start_5a
    sget-object v2, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_DB_ID:Ljava/lang/String;

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 401
    sget-object v2, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_WHEN:Ljava/lang/String;

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 402
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 403
    invoke-virtual {v2, v6, v7}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 404
    sget-object v6, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_MESSAGE:Ljava/lang/String;

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 405
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "remove passed push data : id : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v2}, Ljp/cygames/omotenashi/push/UtilDataModelHelper;->getFormattedDate(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 406
    sget-object v2, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->TABLE_NAME:Ljava/lang/String;

    const-string v6, "id = ?"

    new-array v7, v13, [Ljava/lang/String;

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v7, v12

    invoke-virtual {v3, v2, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_b8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5a .. :try_end_b8} :catch_c9
    .catchall {:try_start_5a .. :try_end_b8} :catchall_dc

    .line 412
    :try_start_b8
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2
    :try_end_bc
    .catchall {:try_start_b8 .. :try_end_bc} :catchall_dc

    if-nez v2, :cond_5a

    if-eqz v1, :cond_c3

    .line 413
    :try_start_c0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_e8

    :cond_c3
    if-eqz v3, :cond_c8

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_c8
    return-void

    .line 408
    :catch_c9
    :try_start_c9
    const-string v0, "fatal error in database"

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    .line 409
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/NotificationPool;->recreateDB()V
    :try_end_d1
    .catchall {:try_start_c9 .. :try_end_d1} :catchall_dc

    if-eqz v1, :cond_d6

    .line 413
    :try_start_d3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_d6
    .catchall {:try_start_d3 .. :try_end_d6} :catchall_e8

    :cond_d6
    if-eqz v3, :cond_db

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_db
    return-void

    :catchall_dc
    move-exception v0

    if-eqz v1, :cond_e7

    .line 388
    :try_start_df
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_e2
    .catchall {:try_start_df .. :try_end_e2} :catchall_e3

    goto :goto_e7

    :catchall_e3
    move-exception v1

    :try_start_e4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e7
    :goto_e7
    throw v0
    :try_end_e8
    .catchall {:try_start_e4 .. :try_end_e8} :catchall_e8

    :catchall_e8
    move-exception v0

    if-eqz v3, :cond_f3

    :try_start_eb
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_ee
    .catchall {:try_start_eb .. :try_end_ee} :catchall_ef

    goto :goto_f3

    :catchall_ef
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f3
    :goto_f3
    throw v0
.end method


# virtual methods
.method public add(Ljava/lang/String;Ljava/lang/String;Ljava/util/Calendar;Ljava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushLocalDataModel;
    .registers 21

    move-object v10, p0

    move-object/from16 v11, p4

    .line 100
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    .line 101
    invoke-direct/range {v0 .. v9}, Ljp/cygames/omotenashi/push/NotificationPool;->getPushLocalDataModelFromData(Ljava/lang/String;Ljava/lang/String;Ljava/util/Calendar;Ljava/lang/String;Ljp/cygames/omotenashi/push/LocalNotificationPriority;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushLocalDataModel;

    move-result-object v0

    if-nez v0, :cond_21

    const/4 v0, 0x0

    return-object v0

    .line 119
    :cond_21
    invoke-direct {p0, v11}, Ljp/cygames/omotenashi/push/NotificationPool;->isExistSameScheduleIdInDB(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 120
    invoke-virtual {p0, v11}, Ljp/cygames/omotenashi/push/NotificationPool;->removeNotificationFromDB(Ljava/lang/String;)V

    .line 124
    :cond_2a
    invoke-direct {p0, v0}, Ljp/cygames/omotenashi/push/NotificationPool;->addPushLocalDataModelToDB(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V

    .line 125
    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getJsonData()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 126
    invoke-direct {p0}, Ljp/cygames/omotenashi/push/NotificationPool;->removePassedNotificationFromDB()V

    return-object v0
.end method

.method getAllDBDescription()Ljava/lang/String;
    .registers 5

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 141
    new-instance v1, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;

    invoke-direct {v1, p0}, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;-><init>(Ljp/cygames/omotenashi/push/NotificationPool;)V

    .line 142
    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_35

    .line 143
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljp/cygames/omotenashi/push/PushLocalDataModel;

    if-nez v2, :cond_19

    goto :goto_35

    .line 148
    :cond_19
    :try_start_19
    invoke-virtual {v2}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getJsonData()Lorg/json/JSONObject;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_25
    .catch Lorg/json/JSONException; {:try_start_19 .. :try_end_25} :catch_26

    goto :goto_2b

    .line 150
    :catch_26
    const-string v2, "JSON ERROR"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    :goto_2b
    const-string v2, "line.separator"

    invoke-static {v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a

    .line 154
    :cond_35
    :goto_35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getNotificationObjectListIterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljp/cygames/omotenashi/push/PushLocalDataModel;",
            ">;"
        }
    .end annotation

    .line 422
    new-instance v0, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;

    invoke-direct {v0, p0}, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;-><init>(Ljp/cygames/omotenashi/push/NotificationPool;)V

    return-object v0
.end method

.method printAllDB()V
    .registers 2

    .line 134
    const-string v0, "Print All Notification DB"

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    .line 135
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/NotificationPool;->getAllDBDescription()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljp/cygames/omotenashi/core/OmoteLog;->d(Ljava/lang/String;)V

    return-void
.end method

.method recreateDB()V
    .registers 3

    .line 73
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_context:Landroid/content/Context;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_helper:Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    invoke-virtual {v1}, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->getDatabaseName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z

    .line 74
    new-instance v0, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_context:Landroid/content/Context;

    invoke-direct {v0, v1}, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_helper:Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    return-void
.end method

.method removeAllNotification()V
    .registers 4

    .line 366
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_helper:Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->TABLE_NAME:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method removeNotificationFromDB(Ljava/lang/String;)V
    .registers 13

    .line 339
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotificationPool;->_helper:Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    invoke-virtual {v0}, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 340
    :try_start_6
    sget-object v2, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->TABLE_NAME:Ljava/lang/String;

    const/4 v1, 0x2

    new-array v3, v1, [Ljava/lang/String;

    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_DB_ID:Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v1, v3, v9

    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_LABEL:Ljava/lang/String;

    const/4 v10, 0x1

    aput-object v1, v3, v10

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_LABEL:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " = ?"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v10, [Ljava/lang/String;

    aput-object p1, v5, v9

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_36
    .catchall {:try_start_6 .. :try_end_36} :catchall_90

    .line 346
    :try_start_36
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_84

    if-nez v1, :cond_47

    if-eqz p1, :cond_41

    .line 359
    :try_start_3e
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_90

    :cond_41
    if-eqz v0, :cond_46

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_46
    return-void

    .line 351
    :cond_47
    :try_start_47
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->KEY_DB_ID:Ljava/lang/String;

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    .line 352
    sget-object v3, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->TABLE_NAME:Ljava/lang/String;

    const-string v4, "id = ?"

    new-array v5, v10, [Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v9

    invoke-virtual {v0, v3, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_60
    .catch Ljava/lang/IllegalArgumentException; {:try_start_47 .. :try_end_60} :catch_71
    .catchall {:try_start_47 .. :try_end_60} :catchall_84

    .line 358
    :try_start_60
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1
    :try_end_64
    .catchall {:try_start_60 .. :try_end_64} :catchall_84

    if-nez v1, :cond_47

    if-eqz p1, :cond_6b

    .line 359
    :try_start_68
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_90

    :cond_6b
    if-eqz v0, :cond_70

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_70
    return-void

    .line 354
    :catch_71
    :try_start_71
    const-string v1, "fatal error in database"

    invoke-static {v1}, Ljp/cygames/omotenashi/core/OmoteLog;->e(Ljava/lang/String;)V

    .line 355
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/NotificationPool;->recreateDB()V
    :try_end_79
    .catchall {:try_start_71 .. :try_end_79} :catchall_84

    if-eqz p1, :cond_7e

    .line 359
    :try_start_7b
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_90

    :cond_7e
    if-eqz v0, :cond_83

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    :cond_83
    return-void

    :catchall_84
    move-exception v1

    if-eqz p1, :cond_8f

    .line 339
    :try_start_87
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_8a
    .catchall {:try_start_87 .. :try_end_8a} :catchall_8b

    goto :goto_8f

    :catchall_8b
    move-exception p1

    :try_start_8c
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8f
    :goto_8f
    throw v1
    :try_end_90
    .catchall {:try_start_8c .. :try_end_90} :catchall_90

    :catchall_90
    move-exception p1

    if-eqz v0, :cond_9b

    :try_start_93
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_96
    .catchall {:try_start_93 .. :try_end_96} :catchall_97

    goto :goto_9b

    :catchall_97
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9b
    :goto_9b
    throw p1
.end method

.method removePassedAndSameNotificationFromDB(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
    .registers 2

    .line 375
    invoke-direct {p0}, Ljp/cygames/omotenashi/push/NotificationPool;->removePassedNotificationFromDB()V

    if-eqz p1, :cond_c

    .line 377
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljp/cygames/omotenashi/push/NotificationPool;->removeNotificationFromDB(Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method removeSameNotification(Ljp/cygames/omotenashi/push/PushLocalDataModel;)V
    .registers 2

    .line 330
    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/PushLocalDataModel;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljp/cygames/omotenashi/push/NotificationPool;->removeNotificationFromDB(Ljava/lang/String;)V

    return-void
.end method

###### Class jp.cygames.omotenashi.push.NotificationPool.NotificationPoolIterator (jp.cygames.omotenashi.push.NotificationPool$NotificationPoolIterator)
.class Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;
.super Ljava/lang/Object;
.source "NotificationPool.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/NotificationPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NotificationPoolIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljp/cygames/omotenashi/push/PushLocalDataModel;",
        ">;"
    }
.end annotation


# instance fields
.field private _cursor:Landroid/database/Cursor;

.field final synthetic this$0:Ljp/cygames/omotenashi/push/NotificationPool;


# direct methods
.method constructor <init>(Ljp/cygames/omotenashi/push/NotificationPool;)V
    .registers 11

    .line 40
    iput-object p1, p0, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;->this$0:Ljp/cygames/omotenashi/push/NotificationPool;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-static {p1}, Ljp/cygames/omotenashi/push/NotificationPool;->access$000(Ljp/cygames/omotenashi/push/NotificationPool;)Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;

    move-result-object p1

    invoke-virtual {p1}, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 42
    sget-object v1, Ljp/cygames/omotenashi/push/NotificationPoolOpenHelper;->TABLE_NAME:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v8}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    iput-object p1, p0, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;->_cursor:Landroid/database/Cursor;

    .line 47
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    .line 52
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;->_cursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    iget-object v1, p0, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;->_cursor:Landroid/database/Cursor;

    invoke-interface {v1}, Landroid/database/Cursor;->getPosition()I

    move-result v1

    if-le v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    .line 35
    invoke-virtual {p0}, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;->next()Ljp/cygames/omotenashi/push/PushLocalDataModel;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljp/cygames/omotenashi/push/PushLocalDataModel;
    .registers 3

    .line 57
    iget-object v0, p0, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;->this$0:Ljp/cygames/omotenashi/push/NotificationPool;

    iget-object v1, p0, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;->_cursor:Landroid/database/Cursor;

    invoke-static {v0, v1}, Ljp/cygames/omotenashi/push/NotificationPool;->access$100(Ljp/cygames/omotenashi/push/NotificationPool;Landroid/database/Cursor;)Ljp/cygames/omotenashi/push/PushLocalDataModel;

    move-result-object v0

    .line 58
    iget-object v1, p0, Ljp/cygames/omotenashi/push/NotificationPool$NotificationPoolIterator;->_cursor:Landroid/database/Cursor;

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    return-object v0
.end method

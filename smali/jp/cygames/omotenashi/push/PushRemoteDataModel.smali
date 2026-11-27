###### Class jp.cygames.omotenashi.push.PushRemoteDataModel (jp.cygames.omotenashi.push.PushRemoteDataModel)
.class public Ljp/cygames/omotenashi/push/PushRemoteDataModel;
.super Ljava/lang/Object;
.source "PushRemoteDataModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;,
        Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;
    }
.end annotation


# static fields
.field private static final CATEGORY_KEY_PROMO:Ljava/lang/String; = "promo"

.field private static final CATEGORY_KEY_SOCIAL:Ljava/lang/String; = "social"

.field public static final EXTRA_KEY:Ljava/lang/String; = "extra"

.field private static final PRIORITY_KEY_DEFAULT:Ljava/lang/String; = "default"

.field private static final PRIORITY_KEY_HIGH:Ljava/lang/String; = "high"

.field private static final PRIORITY_KEY_LOW:Ljava/lang/String; = "low"

.field private static final REMOTE_DATA_KEY_EXTRA:Ljava/lang/String; = "extra"

.field private static final REMOTE_DATA_KEY_MESSAGE:Ljava/lang/String; = "message"

.field private static final REMOTE_DATA_KEY_MESSAGE_CREATED_AT:Ljava/lang/String; = "created_at"

.field private static final REMOTE_DATA_KEY_MESSAGE_ID:Ljava/lang/String; = "id"

.field private static final REMOTE_DATA_KEY_MESSAGE_MESSAGE:Ljava/lang/String; = "message"

.field private static final REMOTE_DATA_KEY_MESSAGE_NOTIFICATION_ID:Ljava/lang/String; = "notification_id"

.field private static final REMOTE_DATA_KEY_V2:Ljava/lang/String; = "v2"

.field private static final REMOTE_DATA_KEY_V2_CATEGORY:Ljava/lang/String; = "category"

.field private static final REMOTE_DATA_KEY_V2_LARGE_IMAGE_URL:Ljava/lang/String; = "large_image_url"

.field private static final REMOTE_DATA_KEY_V2_PRIORITY:Ljava/lang/String; = "priority"


# instance fields
.field private final _category:Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

.field private final _created_at:Ljava/util/Calendar;

.field private final _extra:Lorg/json/JSONObject;

.field private final _jsonData:Lorg/json/JSONObject;

.field private final _largeImageUrl:Ljava/lang/String;

.field private final _message:Ljava/lang/String;

.field private final _messageId:Ljava/lang/String;

.field private final _notificationId:Ljava/lang/String;

.field private final _priority:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;,
            Ljava/text/ParseException;
        }
    .end annotation

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_jsonData:Lorg/json/JSONObject;

    .line 174
    const-string v0, "message"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x0

    .line 175
    const-string v3, ""

    if-nez v1, :cond_19

    .line 176
    iput-object v3, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_messageId:Ljava/lang/String;

    .line 177
    iput-object v3, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_notificationId:Ljava/lang/String;

    .line 178
    iput-object v3, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_message:Ljava/lang/String;

    .line 179
    iput-object v2, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_created_at:Ljava/util/Calendar;

    goto :goto_3d

    .line 181
    :cond_19
    const-string v4, "id"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_messageId:Ljava/lang/String;

    .line 182
    const-string v4, "notification_id"

    const-string v5, "0"

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_notificationId:Ljava/lang/String;

    .line 183
    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_message:Ljava/lang/String;

    .line 184
    const-string v0, "created_at"

    .line 185
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 184
    invoke-static {v0}, Ljp/cygames/omotenashi/push/UtilDataModelHelper;->getCreatedAtFromString(Ljava/lang/String;)Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_created_at:Ljava/util/Calendar;

    .line 189
    :goto_3d
    const-string v0, "v2"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_4c

    .line 191
    iput-object v2, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_priority:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    .line 192
    iput-object v2, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_category:Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    .line 193
    iput-object v2, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_largeImageUrl:Ljava/lang/String;

    goto :goto_6c

    .line 195
    :cond_4c
    const-string v1, "priority"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->parse(Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    move-result-object v1

    iput-object v1, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_priority:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    .line 196
    const-string v1, "category"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->parse(Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    move-result-object v1

    iput-object v1, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_category:Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    .line 197
    const-string v1, "large_image_url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_largeImageUrl:Ljava/lang/String;

    .line 200
    :goto_6c
    const-string v0, "extra"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_extra:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public getCategory()Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;
    .registers 2

    .line 231
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_category:Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    return-object v0
.end method

.method public getCreatedAt()Ljava/util/Calendar;
    .registers 2

    .line 221
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_created_at:Ljava/util/Calendar;

    return-object v0
.end method

.method public getExtra()Lorg/json/JSONObject;
    .registers 2

    .line 241
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_extra:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getJsonData()Lorg/json/JSONObject;
    .registers 2

    .line 246
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_jsonData:Lorg/json/JSONObject;

    return-object v0
.end method

.method public getLargeImageUrl()Ljava/lang/String;
    .registers 2

    .line 236
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_largeImageUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    .line 216
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_message:Ljava/lang/String;

    return-object v0
.end method

.method public getMessageId()Ljava/lang/String;
    .registers 2

    .line 206
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_messageId:Ljava/lang/String;

    return-object v0
.end method

.method public getNotificationId()Ljava/lang/String;
    .registers 2

    .line 211
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_notificationId:Ljava/lang/String;

    return-object v0
.end method

.method public getPriority()Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;
    .registers 2

    .line 226
    iget-object v0, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel;->_priority:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    return-object v0
.end method

###### Class jp.cygames.omotenashi.push.PushRemoteDataModel.CategoryType (jp.cygames.omotenashi.push.PushRemoteDataModel$CategoryType)
.class public final enum Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;
.super Ljava/lang/Enum;
.source "PushRemoteDataModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/PushRemoteDataModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CategoryType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

.field public static final enum PROMO:Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

.field public static final enum SOCIAL:Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;


# instance fields
.field private final mName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 65
    new-instance v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    const/4 v1, 0x0

    const-string v2, "promo"

    const-string v3, "PROMO"

    invoke-direct {v0, v3, v1, v2}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->PROMO:Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    .line 66
    new-instance v1, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    const/4 v2, 0x1

    const-string v3, "social"

    const-string v4, "SOCIAL"

    invoke-direct {v1, v4, v2, v3}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->SOCIAL:Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    .line 64
    filled-new-array {v0, v1}, [Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->$VALUES:[Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 71
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 72
    iput-object p3, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->mName:Ljava/lang/String;

    return-void
.end method

.method public static parse(Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 87
    :cond_4
    invoke-static {}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->values()[Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_1a

    aget-object v4, v1, v3

    .line 88
    iget-object v5, v4, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->mName:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    return-object v4

    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_1a
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;
    .registers 2

    .line 64
    const-class v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    return-object p0
.end method

.method public static values()[Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;
    .registers 1

    .line 64
    sget-object v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->$VALUES:[Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    invoke-virtual {v0}, [Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/cygames/omotenashi/push/PushRemoteDataModel$CategoryType;

    return-object v0
.end method

###### Class jp.cygames.omotenashi.push.PushRemoteDataModel.PriorityType (jp.cygames.omotenashi.push.PushRemoteDataModel$PriorityType)
.class public final enum Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;
.super Ljava/lang/Enum;
.source "PushRemoteDataModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/cygames/omotenashi/push/PushRemoteDataModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PriorityType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

.field public static final enum DEFAULT:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

.field public static final enum HIGH:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

.field public static final enum LOW:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;


# instance fields
.field private final mName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 32
    new-instance v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    const/4 v1, 0x0

    const-string v2, "low"

    const-string v3, "LOW"

    invoke-direct {v0, v3, v1, v2}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->LOW:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    .line 33
    new-instance v1, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    const/4 v2, 0x1

    const-string v3, "default"

    const-string v4, "DEFAULT"

    invoke-direct {v1, v4, v2, v3}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->DEFAULT:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    .line 34
    new-instance v2, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    const/4 v3, 0x2

    const-string v4, "high"

    const-string v5, "HIGH"

    invoke-direct {v2, v5, v3, v4}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->HIGH:Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    .line 30
    filled-new-array {v0, v1, v2}, [Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    move-result-object v0

    sput-object v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->$VALUES:[Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 39
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 40
    iput-object p3, p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->mName:Ljava/lang/String;

    return-void
.end method

.method public static parse(Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 55
    :cond_4
    invoke-static {}, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->values()[Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_1a

    aget-object v4, v1, v3

    .line 56
    iget-object v5, v4, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->mName:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    return-object v4

    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_1a
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;
    .registers 2

    .line 30
    const-class v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    return-object p0
.end method

.method public static values()[Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;
    .registers 1

    .line 30
    sget-object v0, Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->$VALUES:[Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    invoke-virtual {v0}, [Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/cygames/omotenashi/push/PushRemoteDataModel$PriorityType;

    return-object v0
.end method

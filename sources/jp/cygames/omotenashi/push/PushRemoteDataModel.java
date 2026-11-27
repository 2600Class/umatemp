package jp.cygames.omotenashi.push;

import com.facebook.appevents.AppEventsConstants;
import java.text.ParseException;
import java.util.Calendar;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes5.dex */
public class PushRemoteDataModel {
    private static final String CATEGORY_KEY_PROMO = "promo";
    private static final String CATEGORY_KEY_SOCIAL = "social";
    public static final String EXTRA_KEY = "extra";
    private static final String PRIORITY_KEY_DEFAULT = "default";
    private static final String PRIORITY_KEY_HIGH = "high";
    private static final String PRIORITY_KEY_LOW = "low";
    private static final String REMOTE_DATA_KEY_EXTRA = "extra";
    private static final String REMOTE_DATA_KEY_MESSAGE = "message";
    private static final String REMOTE_DATA_KEY_MESSAGE_CREATED_AT = "created_at";
    private static final String REMOTE_DATA_KEY_MESSAGE_ID = "id";
    private static final String REMOTE_DATA_KEY_MESSAGE_MESSAGE = "message";
    private static final String REMOTE_DATA_KEY_MESSAGE_NOTIFICATION_ID = "notification_id";
    private static final String REMOTE_DATA_KEY_V2 = "v2";
    private static final String REMOTE_DATA_KEY_V2_CATEGORY = "category";
    private static final String REMOTE_DATA_KEY_V2_LARGE_IMAGE_URL = "large_image_url";
    private static final String REMOTE_DATA_KEY_V2_PRIORITY = "priority";
    private final CategoryType _category;
    private final Calendar _created_at;
    private final JSONObject _extra;
    private final JSONObject _jsonData;
    private final String _largeImageUrl;
    private final String _message;
    private final String _messageId;
    private final String _notificationId;
    private final PriorityType _priority;

    public enum PriorityType {
        LOW("low"),
        DEFAULT(PushRemoteDataModel.PRIORITY_KEY_DEFAULT),
        HIGH("high");

        private final String mName;

        PriorityType(String str) {
            this.mName = str;
        }

        public static PriorityType parse(String str) {
            if (str == null) {
                return null;
            }
            for (PriorityType priorityType : values()) {
                if (priorityType.mName.equals(str)) {
                    return priorityType;
                }
            }
            return null;
        }
    }

    public enum CategoryType {
        PROMO("promo"),
        SOCIAL("social");

        private final String mName;

        CategoryType(String str) {
            this.mName = str;
        }

        public static CategoryType parse(String str) {
            if (str == null) {
                return null;
            }
            for (CategoryType categoryType : values()) {
                if (categoryType.mName.equals(str)) {
                    return categoryType;
                }
            }
            return null;
        }
    }

    public PushRemoteDataModel(JSONObject jSONObject) throws JSONException, ParseException {
        this._jsonData = jSONObject;
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("message");
        if (jSONObjectOptJSONObject != null) {
            this._messageId = jSONObjectOptJSONObject.optString("id", "");
            this._notificationId = jSONObjectOptJSONObject.optString(REMOTE_DATA_KEY_MESSAGE_NOTIFICATION_ID, AppEventsConstants.EVENT_PARAM_VALUE_NO);
            this._message = jSONObjectOptJSONObject.optString("message", "");
            this._created_at = UtilDataModelHelper.getCreatedAtFromString(jSONObjectOptJSONObject.optString(REMOTE_DATA_KEY_MESSAGE_CREATED_AT));
        } else {
            this._messageId = "";
            this._notificationId = "";
            this._message = "";
            this._created_at = null;
        }
        JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject(REMOTE_DATA_KEY_V2);
        if (jSONObjectOptJSONObject2 == null) {
            this._priority = null;
            this._category = null;
            this._largeImageUrl = null;
        } else {
            this._priority = PriorityType.parse(jSONObjectOptJSONObject2.optString(REMOTE_DATA_KEY_V2_PRIORITY));
            this._category = CategoryType.parse(jSONObjectOptJSONObject2.optString(REMOTE_DATA_KEY_V2_CATEGORY));
            this._largeImageUrl = jSONObjectOptJSONObject2.optString(REMOTE_DATA_KEY_V2_LARGE_IMAGE_URL);
        }
        this._extra = jSONObject.optJSONObject("extra");
    }

    public String getMessageId() {
        return this._messageId;
    }

    public String getNotificationId() {
        return this._notificationId;
    }

    public String getMessage() {
        return this._message;
    }

    public Calendar getCreatedAt() {
        return this._created_at;
    }

    public PriorityType getPriority() {
        return this._priority;
    }

    public CategoryType getCategory() {
        return this._category;
    }

    public String getLargeImageUrl() {
        return this._largeImageUrl;
    }

    public JSONObject getExtra() {
        return this._extra;
    }

    public JSONObject getJsonData() {
        return this._jsonData;
    }
}

package jp.cygames.omotenashi.core;

import org.json.JSONObject;

/* JADX INFO: loaded from: classes5.dex */
public class RequestResponse {
    private final JSONObject body;
    private final String endpoint;
    private final JSONObject headers;
    private final boolean isSuccess;
    private final RequestType requestType;
    private final String response;
    private final int statusCode;

    public enum RequestType {
        SESSION,
        LAUNCH_FROM_PUSH,
        DEVICE_TOKEN_RECEIVED,
        IS_ENABLED_PUSH,
        UNREGISTER,
        UNDEFINED;

        /* JADX INFO: Access modifiers changed from: private */
        public static RequestType fromApiRequestType(ApiRequestType apiRequestType) {
            int i = AnonymousClass1.$SwitchMap$jp$cygames$omotenashi$core$ApiRequestType[apiRequestType.ordinal()];
            if (i == 1) {
                return SESSION;
            }
            if (i == 2) {
                return LAUNCH_FROM_PUSH;
            }
            if (i == 3) {
                return DEVICE_TOKEN_RECEIVED;
            }
            if (i == 4) {
                return IS_ENABLED_PUSH;
            }
            if (i == 5) {
                return UNREGISTER;
            }
            return UNDEFINED;
        }
    }

    /* JADX INFO: renamed from: jp.cygames.omotenashi.core.RequestResponse$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$jp$cygames$omotenashi$core$ApiRequestType;

        static {
            int[] iArr = new int[ApiRequestType.values().length];
            $SwitchMap$jp$cygames$omotenashi$core$ApiRequestType = iArr;
            try {
                iArr[ApiRequestType.SESSION.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$jp$cygames$omotenashi$core$ApiRequestType[ApiRequestType.LAUNCH_FROM_NOTIFICATION.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$jp$cygames$omotenashi$core$ApiRequestType[ApiRequestType.REGISTER_TOKEN.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$jp$cygames$omotenashi$core$ApiRequestType[ApiRequestType.SEND_ENABLE_PUSH.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$jp$cygames$omotenashi$core$ApiRequestType[ApiRequestType.UNREGISTER.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    RequestResponse(ApiResponse apiResponse) {
        this.headers = new JSONObject(apiResponse.getRequestHeaders());
        this.body = new JSONObject(apiResponse.getRequestBody());
        this.endpoint = apiResponse.getRequestPath();
        this.response = apiResponse.getResponseBody();
        this.statusCode = apiResponse.getStatusCode();
        this.requestType = RequestType.fromApiRequestType(apiResponse.getRequestType());
        this.isSuccess = apiResponse.isSuccess();
    }

    public JSONObject getHeader() {
        return this.headers;
    }

    public JSONObject getBody() {
        return this.body;
    }

    public String getEndpoint() {
        return this.endpoint;
    }

    public String getResponse() {
        String str = this.response;
        return str == null ? "" : str;
    }

    public int getResponseCode() {
        return this.statusCode;
    }

    public RequestType getRequestType() {
        return this.requestType;
    }

    public boolean getIsSuceess() {
        return this.isSuccess;
    }
}

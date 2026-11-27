package jp.cygames.omotenashi.core;

import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes5.dex */
class ApiResponse {
    private final Exception error;
    private final ApiRequest request;
    private final String responseBody;
    private final int retryCount;
    private final int statusCode;

    ApiResponse(ApiRequest apiRequest, int i, int i2, String str, Exception exc) {
        this.request = apiRequest;
        this.retryCount = i;
        this.statusCode = i2;
        this.responseBody = str;
        this.error = exc;
    }

    Map<String, String> getRequestHeaders() {
        return this.request.getHeaders(this.retryCount);
    }

    Map<String, String> getRequestBody() {
        String[] strArrSplit = stringFromBytes(this.request.getBody()).split("&");
        HashMap map = new HashMap(strArrSplit.length);
        for (String str : strArrSplit) {
            String[] strArrSplit2 = str.split("=");
            if (strArrSplit2.length >= 2) {
                map.put(strArrSplit2[0], strArrSplit2[1]);
            }
        }
        return map;
    }

    public int getStatusCode() {
        return this.statusCode;
    }

    public String getResponseBody() {
        return this.responseBody;
    }

    public Exception getError() {
        return this.error;
    }

    public String getRequestPath() {
        return this.request.getUri().getPath();
    }

    public ApiRequestType getRequestType() {
        return this.request.getType();
    }

    public boolean isSuccess() {
        int i;
        return this.error == null && (i = this.statusCode) >= 200 && i < 300;
    }

    public boolean shouldRetry() {
        return this.error != null || this.statusCode >= 500;
    }

    private String stringFromBytes(byte[] bArr) {
        return new String(bArr, StandardCharsets.UTF_8);
    }
}

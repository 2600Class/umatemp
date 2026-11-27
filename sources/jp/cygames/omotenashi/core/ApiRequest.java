package jp.cygames.omotenashi.core;

import android.net.Uri;
import java.util.Map;

/* JADX INFO: loaded from: classes5.dex */
interface ApiRequest {
    byte[] getBody();

    ApiRequestCallback getCallback();

    Map<String, String> getHeaders(int i);

    ApiRequestType getType();

    Uri getUri();

    boolean shouldSkip(ApiContext apiContext);

    ApiContext updateContext(ApiContext.Editor editor);
}

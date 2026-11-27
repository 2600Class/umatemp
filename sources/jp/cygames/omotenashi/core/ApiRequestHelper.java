package jp.cygames.omotenashi.core;

import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import androidx.browser.trusted.sharing.ShareTarget;
import com.facebook.appevents.AppEventsConstants;
import com.facebook.share.internal.ShareConstants;
import java.io.UnsupportedEncodingException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes5.dex */
final class ApiRequestHelper {
    private static final String BODY_ENCODING_CHARSET = "UTF-8";
    private static final String DATE_FORMAT = "yyyy-MM-dd HH:mm:ss";

    private ApiRequestHelper() {
    }

    static Uri getUri(String str, String str2) {
        return getUri(str, str2, null);
    }

    static Uri getUri(String str, String str2, Map<String, String> map) {
        Uri.Builder builderAppendEncodedPath = Uri.parse(str).buildUpon().appendEncodedPath(str2);
        if (map != null && map.size() > 0) {
            for (Map.Entry<String, String> entry : map.entrySet()) {
                builderAppendEncodedPath.appendQueryParameter(entry.getKey(), entry.getValue());
            }
        }
        return builderAppendEncodedPath.build();
    }

    public static Map<String, String> createV1Headers(Context context, Config config, boolean z, Date date, String str, String str2, String str3, int i, PlatformInfoProvider platformInfoProvider) {
        HashMap map = new HashMap();
        map.put("App-viewer-id", str);
        return createCommonHeaders(context, config, z, date, i, str2, str3, map, platformInfoProvider);
    }

    public static Map<String, String> createV2Headers(Context context, Config config, boolean z, Date date, String str, String str2, String str3, String str4, int i, PlatformInfoProvider platformInfoProvider) {
        HashMap map = new HashMap();
        map.put("User-id", str);
        map.put("Device-id", str2);
        return createCommonHeaders(context, config, z, date, i, str3, str4, map, platformInfoProvider);
    }

    public static byte[] createBody(Map<String, String> map, boolean z) {
        HashMap map2 = new HashMap();
        map2.put("ID", "e9ddb9e3dbe41bda26f02bd294927078");
        if (z) {
            map2.put("IS_SANDBOX", String.valueOf(1));
        }
        map2.putAll(map);
        StringBuilder sb = new StringBuilder();
        for (Map.Entry entry : map2.entrySet()) {
            try {
                String strEncode = URLEncoder.encode((String) entry.getKey(), "UTF-8");
                String strEncode2 = URLEncoder.encode((String) entry.getValue(), "UTF-8");
                if (sb.length() > 0) {
                    sb.append("&");
                }
                sb.append(strEncode);
                sb.append("=");
                sb.append(strEncode2);
            } catch (UnsupportedEncodingException unused) {
                OmoteLog.e("Unsupported Encoding: %s", "UTF-8");
            }
        }
        return sb.toString().getBytes(StandardCharsets.UTF_8);
    }

    public static byte[] createMeasurementEventBody(int i, String str, String str2, String str3, String str4, String str5, double d, int i2, String str6, boolean z) {
        HashMap map = new HashMap();
        map.put("EVENT_ID", String.valueOf(i));
        map.put(ShareConstants.ACTION, str);
        if (str2 == null) {
            str2 = "";
        }
        map.put("LABEL", str2);
        map.put("ORDER_ID", str3);
        map.put("SKU", str4);
        map.put("ITEM_NAME", str5);
        map.put("PRICE", String.valueOf(d));
        map.put("QUANTITY", String.valueOf(i2));
        if (str6 == null) {
            str6 = "JPY";
        }
        map.put("CURRENCY", str6);
        return createBody(map, z);
    }

    private static Map<String, String> createCommonHeaders(Context context, Config config, boolean z, Date date, int i, String str, String str2, Map<String, String> map, PlatformInfoProvider platformInfoProvider) {
        HashMap map2 = new HashMap();
        map2.put("Content-type", ShareTarget.ENCODING_TYPE_URL_ENCODED);
        map2.put("Os", "Android");
        map2.put("Sdk-version", Omotenashi.getSdkVersion());
        map2.put("Os-version", String.valueOf(Build.VERSION.SDK_INT));
        map2.put("App-version", getAppVersion(context));
        map2.put("Fcm-version", platformInfoProvider.getFcmVersion(context));
        map2.put("Device-model", TextUtils.isEmpty(Build.MODEL) ? "" : Build.MODEL);
        map2.put("Carrier", getCarrier(context));
        map2.put("Install-id", "AA0000000000");
        map2.put("App-id", config.getAppId());
        map2.put("App-salt", config.getAppSalt());
        map2.put("Environment-mode", config.getAppOption());
        map2.put("Is-sandbox", getSandboxValue(z));
        map2.put("Retry-count", String.valueOf(i));
        map2.put("Event-date", formatEventDate(date));
        map2.put("Unique-id", str);
        map2.put("Persistent-id", str2);
        map2.putAll(map);
        return map2;
    }

    private static String getAppVersion(Context context) {
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 1).versionName;
        } catch (Exception e) {
            OmoteLog.printStackTrace(e);
            return "";
        }
    }

    private static String getSandboxValue(boolean z) {
        return z ? AppEventsConstants.EVENT_PARAM_VALUE_YES : AppEventsConstants.EVENT_PARAM_VALUE_NO;
    }

    private static String getCarrier(Context context) {
        return ((TelephonyManager) context.getSystemService("phone")).getNetworkOperatorName();
    }

    private static String formatEventDate(Date date) {
        return new SimpleDateFormat(DATE_FORMAT, Locale.US).format(date);
    }
}

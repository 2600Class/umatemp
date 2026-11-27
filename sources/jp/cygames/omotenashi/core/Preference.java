package jp.cygames.omotenashi.core;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.UUID;

/* JADX INFO: loaded from: classes5.dex */
public class Preference {
    private static final String APP_PERSISTENT_NAME = "omo";
    private static final String KEY_APP_VIEWER_ID = "OMOTENASHI_APP_VIEWER_ID";
    private static final String KEY_REQUEST_ENABLED = "OMOTENASHI_API_REQUEST_ENABLED";
    private static final String KEY_UUID = "OMOTENASHI_UUID";
    private final Context mContext;
    private boolean mIsSandbox;

    Preference(Context context) {
        this.mContext = context;
    }

    public void setSandbox(boolean z) {
        this.mIsSandbox = z;
    }

    public boolean isSandbox() {
        return this.mIsSandbox;
    }

    public String getOmotenashiId() {
        String string = getPersistentSharedPreferences().getString(KEY_UUID, null);
        if (string != null) {
            return string;
        }
        String string2 = UUID.randomUUID().toString();
        getPersistentSharedPreferences().edit().putString(KEY_UUID, string2).apply();
        return string2;
    }

    public boolean isRequestEnabled() {
        return getAppSharedPreferences().getBoolean(KEY_REQUEST_ENABLED, true);
    }

    public void setRequestEnabled(boolean z) {
        getAppSharedPreferences().edit().putBoolean(KEY_REQUEST_ENABLED, z).apply();
        OmoteLog.i("Omotenashi 通信の設定を %s に切り替えました。", z ? "ON" : "OFF");
    }

    private SharedPreferences getAppSharedPreferences() {
        Context context = this.mContext;
        return context.getSharedPreferences(context.getPackageName(), 0);
    }

    private SharedPreferences getPersistentSharedPreferences() {
        return this.mContext.getSharedPreferences(APP_PERSISTENT_NAME, 0);
    }
}

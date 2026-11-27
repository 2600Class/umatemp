package jp.cygames.omotenashi.core;

import android.content.Context;
import android.provider.Settings;
import com.adjust.sdk.Constants;
import java.security.MessageDigest;

/* JADX INFO: loaded from: classes5.dex */
class Component {
    private CallbackBlock mCallbackBlock;
    private final Config mConfig;
    private final Context mContext;
    private final PlatformInfoProvider mPlatformInfoProvider;
    private final Preference mPreference;

    public Component(Context context, PlatformInfoProvider platformInfoProvider) {
        this.mContext = context;
        this.mConfig = new Config(context);
        this.mPreference = new Preference(context);
        this.mPlatformInfoProvider = platformInfoProvider;
    }

    public Context getContext() {
        return this.mContext;
    }

    public Config getConfig() {
        return this.mConfig;
    }

    public Preference getPreference() {
        return this.mPreference;
    }

    public void setCallbackBlock(CallbackBlock callbackBlock) {
        this.mCallbackBlock = callbackBlock;
    }

    public CallbackBlock getCallbackBlock() {
        return this.mCallbackBlock;
    }

    public String getPersistentId() {
        try {
            byte[] bArrDigest = MessageDigest.getInstance("MD5").digest(Settings.Secure.getString(this.mContext.getContentResolver(), "android_id").getBytes(Constants.ENCODING));
            StringBuilder sb = new StringBuilder();
            for (byte b : bArrDigest) {
                sb.append(String.format("%02x", Integer.valueOf(b & 255)));
            }
            return sb.toString();
        } catch (Exception e) {
            OmoteLog.printStackTrace(e);
            return "";
        }
    }

    public PlatformInfoProvider getPlatformInfoProvider() {
        return this.mPlatformInfoProvider;
    }
}

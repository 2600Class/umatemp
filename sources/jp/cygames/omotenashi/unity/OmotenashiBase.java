package jp.cygames.omotenashi.unity;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import com.unity3d.player.UnityPlayer;
import jp.cygames.omotenashi.core.OmoteLog;
import jp.cygames.omotenashi.core.Omotenashi;
import jp.cygames.omotenashi.core.OmotenashiPrivate;
import jp.cygames.omotenashi.core.PlatformDefaultInfoProvider;
import jp.cygames.omotenashi.core.UnregisterApiListener;

/* JADX INFO: loaded from: classes5.dex */
public class OmotenashiBase {
    private static final String SEND_GAME_OBJECT = "OmotePlugin";
    private Omotenashi omotenashi;

    public synchronized void initialize() {
        final Context applicationContext = UnityPlayer.currentActivity.getApplicationContext();
        if (this.omotenashi != null) {
            return;
        }
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m557lambda$initialize$0$jpcygamesomotenashiunityOmotenashiBase(applicationContext);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$initialize$0$jp-cygames-omotenashi-unity-OmotenashiBase, reason: not valid java name */
    /* synthetic */ void m557lambda$initialize$0$jpcygamesomotenashiunityOmotenashiBase(Context context) {
        Omotenashi omotenashi = new Omotenashi(context, new PlatformDefaultInfoProvider());
        this.omotenashi = omotenashi;
        omotenashi.setCallbackBlock(new OmotenashiCallback());
    }

    public void tearDown() {
        this.omotenashi = null;
    }

    public void sendConversion(final String str) {
        if (str == null) {
            return;
        }
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m558lambda$sendConversion$1$jpcygamesomotenashiunityOmotenashiBase(str);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$sendConversion$1$jp-cygames-omotenashi-unity-OmotenashiBase, reason: not valid java name */
    /* synthetic */ void m558lambda$sendConversion$1$jpcygamesomotenashiunityOmotenashiBase(String str) {
        Omotenashi omotenashi = this.omotenashi;
        if (omotenashi == null) {
            OmoteLog.w("OmotenashiCore is not initialized.");
        } else {
            omotenashi.sendConversion(str);
        }
    }

    public void sendSession(final String str, final String str2) {
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m559lambda$sendSession$2$jpcygamesomotenashiunityOmotenashiBase(str, str2);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$sendSession$2$jp-cygames-omotenashi-unity-OmotenashiBase, reason: not valid java name */
    /* synthetic */ void m559lambda$sendSession$2$jpcygamesomotenashiunityOmotenashiBase(String str, String str2) {
        Omotenashi omotenashi = this.omotenashi;
        if (omotenashi == null) {
            OmoteLog.w("OmotenashiCore is not initialized.");
        } else {
            omotenashi.sendSession(str, str2);
        }
    }

    public void setRequestEnabled(boolean z) {
        Omotenashi omotenashi = this.omotenashi;
        if (omotenashi == null) {
            OmoteLog.w("OmotenashiCore is not initialized.");
        } else {
            omotenashi.setRequestEnabled(z);
        }
    }

    public boolean isRequestEnabled() {
        Omotenashi omotenashi = this.omotenashi;
        if (omotenashi == null) {
            OmoteLog.w("OmotenashiCore is not initialized.");
            return false;
        }
        return omotenashi.isRequestEnabled();
    }

    public void setDebugLogEnabled(boolean z) {
        if (this.omotenashi == null) {
            OmoteLog.w("OmotenashiCore is not initialized.");
        } else {
            Omotenashi.setDebugLogEnabled(z);
        }
    }

    public String getServerUrl() {
        Omotenashi omotenashi = this.omotenashi;
        if (omotenashi == null) {
            OmoteLog.w("OmotenashiCore is not initialized.");
            return "";
        }
        return omotenashi.getServerUrl();
    }

    public String getSdkVersion() {
        return Omotenashi.getSdkVersion();
    }

    public void unregister(boolean z) {
        Omotenashi omotenashi = this.omotenashi;
        if (omotenashi == null) {
            OmoteLog.w("OmotenashiCore is not initialized.");
            UnityPlayer.UnitySendMessage(SEND_GAME_OBJECT, "CallbackUnregister", "Fail");
        } else {
            omotenashi.unregister(z, new UnregisterApiListener() { // from class: jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda1
                @Override // jp.cygames.omotenashi.core.UnregisterApiListener
                public final void onUnregistered(boolean z2) {
                    UnityPlayer.UnitySendMessage(OmotenashiBase.SEND_GAME_OBJECT, "CallbackUnregister", z2 ? "Success" : "Fail");
                }
            });
        }
    }

    public int getDebugRequestTimeoutMsec() {
        return OmotenashiPrivate.getDebugRequestTimeoutMsec();
    }

    public void setDebugRequestTimeoutMsec(int i) {
        OmotenashiPrivate.setDebugRequestTimeoutMsec(i);
    }

    public void setSandbox(final boolean z) {
        UnityPlayer.currentActivity.runOnUiThread(new Runnable() { // from class: jp.cygames.omotenashi.unity.OmotenashiBase$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m560lambda$setSandbox$4$jpcygamesomotenashiunityOmotenashiBase(z);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$setSandbox$4$jp-cygames-omotenashi-unity-OmotenashiBase, reason: not valid java name */
    /* synthetic */ void m560lambda$setSandbox$4$jpcygamesomotenashiunityOmotenashiBase(boolean z) {
        Omotenashi omotenashi = this.omotenashi;
        if (omotenashi == null) {
            OmoteLog.w("OmotenashiCore is not initialized.");
        } else {
            omotenashi.setSandbox(z);
        }
    }

    public String getFcmVersion() {
        Omotenashi omotenashi = this.omotenashi;
        if (omotenashi == null) {
            OmoteLog.w("OmotenashiCore is not initialized.");
            return "";
        }
        return omotenashi.getFcmVersion();
    }

    Omotenashi getCore() {
        return this.omotenashi;
    }
}

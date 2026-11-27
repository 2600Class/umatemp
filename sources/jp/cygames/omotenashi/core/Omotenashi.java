package jp.cygames.omotenashi.core;

import android.content.Context;
import android.text.TextUtils;
import java.util.Date;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes5.dex */
public final class Omotenashi {
    private final Component component;

    public Omotenashi(Context context, PlatformInfoProvider platformInfoProvider) {
        OmoteLog.i("Omotenashi SDK version: %s", "4.32.0");
        this.component = new Component(context, platformInfoProvider);
    }

    public void sendConversion(String str) {
        if (!this.component.getPreference().isRequestEnabled()) {
            OmoteLog.i("API 通信モードが停止されているため、インストール計測を行いません。");
        } else {
            ApiClient.getInstance().notifyConversion(this.component.getContext(), str);
        }
    }

    public void sendSession(String str, String str2) {
        if (!this.component.getPreference().isRequestEnabled()) {
            OmoteLog.i("API 通信モードが停止されているため、インストール計測を行いません。");
        } else {
            ApiClient.getInstance().send(new SessionApiRequest(this.component.getContext(), this.component.getConfig(), this.component.getPreference().isSandbox(), new Date(), str, str2, this.component.getPreference().getOmotenashiId(), this.component.getPersistentId(), NotificationStatus.getCurrentStatus(this.component.getContext()), new Omotenashi$$ExternalSyntheticLambda1(this), this.component.getPlatformInfoProvider()));
        }
    }

    public void sendLaunchFromNotification(String str, String str2, JSONObject jSONObject) {
        ApiClient.getInstance().enqueueWaitConversion(this.component.getContext(), "LaunchFromNotification", EventApiPendingRequest.createLaunchFromNotificationApiPendingRequest(this.component.getConfig(), this.component.getPreference().isSandbox(), new Date(), this.component.getPreference().getOmotenashiId(), this.component.getPersistentId(), str, str2, jSONObject == null ? "" : jSONObject.toString(), new Omotenashi$$ExternalSyntheticLambda1(this), this.component.getPlatformInfoProvider()));
    }

    public void sendUidAndToken(String str, String str2, final EventApiListener eventApiListener) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            OmoteLog.e("国もしくはトークンが空です。キャンセルしました。");
        } else {
            ApiClient.getInstance().enqueueWaitConversion(this.component.getContext(), "RegisterToken", EventApiPendingRequest.createRegisterTokenApiPendingRequest(this.component.getConfig(), this.component.getPreference().isSandbox(), new Date(), this.component.getPreference().getOmotenashiId(), this.component.getPersistentId(), str, str2, new ApiRequestCallback() { // from class: jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda2
                @Override // jp.cygames.omotenashi.core.ApiRequestCallback
                public final void onResponse(ApiResponse apiResponse) {
                    this.f$0.m539lambda$sendUidAndToken$0$jpcygamesomotenashicoreOmotenashi(eventApiListener, apiResponse);
                }
            }, this.component.getPlatformInfoProvider()));
        }
    }

    /* JADX INFO: renamed from: lambda$sendUidAndToken$0$jp-cygames-omotenashi-core-Omotenashi, reason: not valid java name */
    /* synthetic */ void m539lambda$sendUidAndToken$0$jpcygamesomotenashicoreOmotenashi(EventApiListener eventApiListener, ApiResponse apiResponse) {
        onRequestResponse(apiResponse);
        if (eventApiListener != null) {
            eventApiListener.onRequestResult(apiResponse.isSuccess());
        }
    }

    public void sendIsEnablePush(boolean z, final EventApiListener eventApiListener) {
        ApiClient.getInstance().enqueueWaitConversion(this.component.getContext(), "IsEnablePush", EventApiPendingRequest.createSetEnableApiPendingRequest(this.component.getConfig(), this.component.getPreference().isSandbox(), new Date(), this.component.getPreference().getOmotenashiId(), this.component.getPersistentId(), z, new ApiRequestCallback() { // from class: jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda0
            @Override // jp.cygames.omotenashi.core.ApiRequestCallback
            public final void onResponse(ApiResponse apiResponse) {
                this.f$0.m538lambda$sendIsEnablePush$1$jpcygamesomotenashicoreOmotenashi(eventApiListener, apiResponse);
            }
        }, this.component.getPlatformInfoProvider()));
    }

    /* JADX INFO: renamed from: lambda$sendIsEnablePush$1$jp-cygames-omotenashi-core-Omotenashi, reason: not valid java name */
    /* synthetic */ void m538lambda$sendIsEnablePush$1$jpcygamesomotenashicoreOmotenashi(EventApiListener eventApiListener, ApiResponse apiResponse) {
        onRequestResponse(apiResponse);
        if (eventApiListener != null) {
            eventApiListener.onRequestResult(apiResponse.isSuccess());
        }
    }

    public void setRequestEnabled(boolean z) {
        this.component.getPreference().setRequestEnabled(z);
    }

    public boolean isRequestEnabled() {
        return this.component.getPreference().isRequestEnabled();
    }

    public static void setDebugLogEnabled(boolean z) {
        OmoteLog.setDebugLogEnabled(z);
    }

    public static String getAppViewerId() {
        String appViewerId = ApiClient.getInstance().getAppViewerId();
        return appViewerId == null ? "" : appViewerId;
    }

    public void unregister(boolean z, final UnregisterApiListener unregisterApiListener) {
        String appViewerId = ApiClient.getInstance().getAppViewerId();
        if (z || appViewerId == null || appViewerId.isEmpty()) {
            ApiClient.getInstance().notifyUninstall();
            if (unregisterApiListener != null) {
                unregisterApiListener.onUnregistered(true);
                return;
            }
            return;
        }
        ApiClient.getInstance().send(new UnregisterApiRequest(this.component.getContext(), this.component.getConfig(), this.component.getPreference().isSandbox(), new Date(), appViewerId, this.component.getPreference().getOmotenashiId(), this.component.getPersistentId(), new ApiRequestCallback() { // from class: jp.cygames.omotenashi.core.Omotenashi$$ExternalSyntheticLambda3
            @Override // jp.cygames.omotenashi.core.ApiRequestCallback
            public final void onResponse(ApiResponse apiResponse) {
                this.f$0.m540lambda$unregister$2$jpcygamesomotenashicoreOmotenashi(unregisterApiListener, apiResponse);
            }
        }, this.component.getPlatformInfoProvider()));
    }

    /* JADX INFO: renamed from: lambda$unregister$2$jp-cygames-omotenashi-core-Omotenashi, reason: not valid java name */
    /* synthetic */ void m540lambda$unregister$2$jpcygamesomotenashicoreOmotenashi(UnregisterApiListener unregisterApiListener, ApiResponse apiResponse) {
        if (apiResponse.isSuccess()) {
            ApiClient.getInstance().notifyUninstall();
        }
        if (unregisterApiListener != null) {
            unregisterApiListener.onUnregistered(apiResponse.isSuccess());
        }
        onRequestResponse(apiResponse);
    }

    public String getServerUrl() {
        return this.component.getConfig().getServerUrl();
    }

    public static String getSdkVersion() {
        return "4.32.0";
    }

    public void setCallbackBlock(CallbackBlock callbackBlock) {
        this.component.setCallbackBlock(callbackBlock);
    }

    public boolean isSandbox() {
        return this.component.getPreference().isSandbox();
    }

    public void setSandbox(boolean z) {
        this.component.getPreference().setSandbox(z);
    }

    public String getFcmVersion() {
        return this.component.getPlatformInfoProvider().getFcmVersion(this.component.getContext());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onRequestResponse(ApiResponse apiResponse) {
        RequestResponse requestResponse = new RequestResponse(apiResponse);
        CallbackBlock callbackBlock = this.component.getCallbackBlock();
        if (callbackBlock != null) {
            callbackBlock.onRequestResult(requestResponse);
        }
    }
}

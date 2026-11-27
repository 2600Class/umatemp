package jp.cygames.omotenashi.push;

import org.json.JSONObject;

/* JADX INFO: loaded from: classes5.dex */
public interface PushCallback {
    void onLaunchFromLocalNotification(PushLocalDataModel pushLocalDataModel);

    void onLaunchFromRemotePushNotification(PushRemoteDataModel pushRemoteDataModel, JSONObject jSONObject);

    void onLocalNotificationReceivedInBackground(PushLocalDataModel pushLocalDataModel);

    void onLocalNotificationReceivedInForeground(PushLocalDataModel pushLocalDataModel);

    void onNotificationCountryChanged(Result result);

    void onNotificationEnableChanged(Result result);

    void onRegistrationTokenReceived(String str);

    void onRemoteNotificationReceivedInBackground(PushRemoteDataModel pushRemoteDataModel);

    void onRemoteNotificationReceivedInForeground(PushRemoteDataModel pushRemoteDataModel);

    public enum Result {
        RESULT_SUCCESS(1),
        RESULT_FAILURE(0);

        private final int mResult;

        Result(int i) {
            this.mResult = i;
        }

        public int getResultValue() {
            return this.mResult;
        }

        public static Result getResult(boolean z) {
            return z ? RESULT_SUCCESS : RESULT_FAILURE;
        }
    }
}

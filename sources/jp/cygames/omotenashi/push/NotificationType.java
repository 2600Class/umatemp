package jp.cygames.omotenashi.push;

/* JADX INFO: loaded from: classes5.dex */
class NotificationType {

    enum Type {
        Local,
        Remote,
        Unknown
    }

    private NotificationType() {
    }

    public static Type getNotificationTypeFromAction(String str) {
        if (str == null) {
            return Type.Unknown;
        }
        if (str.equals("jp.co.cygames.sdk.launch_from_remote_notification")) {
            return Type.Remote;
        }
        if (str.startsWith("jp.co.cygames.sdk.launch_from_local_notification")) {
            return Type.Local;
        }
        return Type.Unknown;
    }
}

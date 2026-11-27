package jp.cygames.omotenashi.core;

/* JADX INFO: loaded from: classes5.dex */
enum ApiRequestType {
    SESSION(true, true),
    REGISTER_TOKEN(false, true),
    LAUNCH_FROM_NOTIFICATION(true, true),
    SEND_ENABLE_PUSH(false, false),
    UNREGISTER(false, false);

    private final boolean allowInitialDelay;
    private final boolean shouldRetry;

    ApiRequestType(boolean z, boolean z2) {
        this.shouldRetry = z;
        this.allowInitialDelay = z2;
    }

    public boolean shouldRetry() {
        return this.shouldRetry;
    }

    public boolean allowInitialDelay() {
        return this.allowInitialDelay;
    }
}

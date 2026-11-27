package jp.co.cygames.iabplugin;

import kotlin.Metadata;

/* JADX INFO: compiled from: PurchaseCallback.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0002\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\b\u0010\u0006\u001a\u00020\u0003H&J\u0018\u0010\u0007\u001a\u00020\u00032\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H&¨\u0006\u000b"}, d2 = {"Ljp/co/cygames/iabplugin/PurchaseCallback;", "", "onSuccess", "", "json", "", "onCancel", "onError", "errorCode", "", "errorMessage", "iabplugin_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public interface PurchaseCallback {
    void onCancel();

    void onError(int errorCode, String errorMessage);

    void onSuccess(String json);
}

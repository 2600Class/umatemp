package jp.cygames.omotenashi.core;

/* JADX INFO: compiled from: D8$$SyntheticClass */
/* JADX INFO: loaded from: classes5.dex */
public final /* synthetic */ class Omotenashi$$ExternalSyntheticLambda1 implements ApiRequestCallback {
    public final /* synthetic */ Omotenashi f$0;

    public /* synthetic */ Omotenashi$$ExternalSyntheticLambda1(Omotenashi omotenashi) {
        this.f$0 = omotenashi;
    }

    @Override // jp.cygames.omotenashi.core.ApiRequestCallback
    public final void onResponse(ApiResponse apiResponse) {
        this.f$0.onRequestResponse(apiResponse);
    }
}

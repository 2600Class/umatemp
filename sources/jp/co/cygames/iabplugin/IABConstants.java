package jp.co.cygames.iabplugin;

import kotlin.Metadata;

/* JADX INFO: compiled from: IABConstants.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0005\bÆ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u0014\u0010\u0004\u001a\u00020\u0005X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0014\u0010\b\u001a\u00020\u0005X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\u0007¨\u0006\n"}, d2 = {"Ljp/co/cygames/iabplugin/IABConstants;", "", "<init>", "()V", "BILLING_NOT_RUNNING_ERROR", "", "getBILLING_NOT_RUNNING_ERROR", "()Ljava/lang/String;", "NOT_QUERY_INVENTORY_ERROR", "getNOT_QUERY_INVENTORY_ERROR", "iabplugin_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class IABConstants {
    public static final IABConstants INSTANCE = new IABConstants();
    private static final String BILLING_NOT_RUNNING_ERROR = "The billing service is not running or billing is not supported. Aborting.";
    private static final String NOT_QUERY_INVENTORY_ERROR = "You must query inventory before this step";

    private IABConstants() {
    }

    public final String getBILLING_NOT_RUNNING_ERROR() {
        return BILLING_NOT_RUNNING_ERROR;
    }

    public final String getNOT_QUERY_INVENTORY_ERROR() {
        return NOT_QUERY_INVENTORY_ERROR;
    }
}

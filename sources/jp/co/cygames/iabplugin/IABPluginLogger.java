package jp.co.cygames.iabplugin;

import android.util.Log;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import net.codestage.actk.androidnative.BuildConfig;

/* JADX INFO: compiled from: IABPluginLogger.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0007\u0018\u0000 \r2\u00020\u0001:\u0001\rB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\u0007J\u0016\u0010\t\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0007J\u0016\u0010\n\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u0007J\u0016\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u0007J\u0016\u0010\f\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\f\u001a\u00020\u0007¨\u0006\u000e"}, d2 = {"Ljp/co/cygames/iabplugin/IABPluginLogger;", "", "<init>", "()V", "infomation", "", "tag", "", "info", "warn", "verbose", BuildConfig.BUILD_TYPE, "error", "Companion", "iabplugin_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class IABPluginLogger {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static boolean isDebug;

    public final void infomation(String tag, String info) {
        Intrinsics.checkNotNullParameter(tag, "tag");
        Intrinsics.checkNotNullParameter(info, "info");
        if (isDebug) {
            Log.i(tag, info);
        }
    }

    public final void warn(String tag, String warn) {
        Intrinsics.checkNotNullParameter(tag, "tag");
        Intrinsics.checkNotNullParameter(warn, "warn");
        if (isDebug) {
            Log.w(tag, warn);
        }
    }

    public final void verbose(String tag, String verbose) {
        Intrinsics.checkNotNullParameter(tag, "tag");
        Intrinsics.checkNotNullParameter(verbose, "verbose");
        if (isDebug) {
            Log.v(tag, verbose);
        }
    }

    public final void debug(String tag, String debug) {
        Intrinsics.checkNotNullParameter(tag, "tag");
        Intrinsics.checkNotNullParameter(debug, "debug");
        if (isDebug) {
            Log.d(tag, debug);
        }
    }

    public final void error(String tag, String error) {
        Intrinsics.checkNotNullParameter(tag, "tag");
        Intrinsics.checkNotNullParameter(error, "error");
        if (isDebug) {
            Log.e(tag, error);
        }
    }

    /* JADX INFO: compiled from: IABPluginLogger.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0004\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\t"}, d2 = {"Ljp/co/cygames/iabplugin/IABPluginLogger$Companion;", "", "<init>", "()V", "isDebug", "", "()Z", "setDebug", "(Z)V", "iabplugin_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final boolean isDebug() {
            return IABPluginLogger.isDebug;
        }

        public final void setDebug(boolean z) {
            IABPluginLogger.isDebug = z;
        }
    }
}

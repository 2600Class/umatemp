package jp.cygames.omotenashi.core;

import android.util.Log;

/* JADX INFO: loaded from: classes5.dex */
public class OmoteLog {
    private static final String TAG = "Omotenashi";
    private static boolean sDebugLogEnabled = false;

    static void setDebugLogEnabled(boolean z) {
        sDebugLogEnabled = z;
    }

    public static void v(String str, Object... objArr) {
        if (sDebugLogEnabled) {
            Log.v(TAG, String.format(str, objArr));
        }
    }

    public static void v(String str) {
        if (sDebugLogEnabled) {
            Log.v(TAG, str);
        }
    }

    public static void d(String str, Object... objArr) {
        if (sDebugLogEnabled) {
            Log.d(TAG, String.format(str, objArr));
        }
    }

    public static void d(String str) {
        if (sDebugLogEnabled) {
            Log.d(TAG, str);
        }
    }

    public static void i(String str, Object... objArr) {
        if (sDebugLogEnabled) {
            Log.i(TAG, String.format(str, objArr));
        }
    }

    public static void i(String str) {
        if (sDebugLogEnabled) {
            Log.i(TAG, str);
        }
    }

    public static void w(String str, Object... objArr) {
        if (sDebugLogEnabled) {
            Log.w(TAG, String.format(str, objArr));
        }
    }

    public static void w(String str) {
        if (sDebugLogEnabled) {
            Log.w(TAG, str);
        }
    }

    public static void e(String str, Object... objArr) {
        if (sDebugLogEnabled) {
            Log.e(TAG, String.format(str, objArr));
        }
    }

    public static void e(String str) {
        if (sDebugLogEnabled) {
            Log.e(TAG, str);
        }
    }

    public static void printStackTrace(Throwable th) {
        if (sDebugLogEnabled) {
            e(Log.getStackTraceString(th));
        }
    }
}

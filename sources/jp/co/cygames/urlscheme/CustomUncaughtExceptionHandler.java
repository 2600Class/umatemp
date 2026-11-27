package jp.co.cygames.urlscheme;

import android.content.Context;
import java.io.PrintWriter;
import java.io.StringWriter;

/* JADX INFO: loaded from: classes5.dex */
public class CustomUncaughtExceptionHandler implements Thread.UncaughtExceptionHandler {
    private Context mContext;
    private Thread.UncaughtExceptionHandler mDefaultUncaughtExceptionHandler;

    public CustomUncaughtExceptionHandler(Context context) {
        this.mContext = context;
        context.getSharedPreferences(context.getPackageName(), 0).edit();
        this.mDefaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
    }

    @Override // java.lang.Thread.UncaughtExceptionHandler
    public void uncaughtException(Thread thread, Throwable th) {
        StringWriter stringWriter = new StringWriter();
        th.printStackTrace(new PrintWriter(stringWriter));
        String string = stringWriter.toString();
        Context context = this.mContext;
        context.getSharedPreferences(context.getPackageName(), 0).edit().putString("exStackTrace", string).commit();
        this.mDefaultUncaughtExceptionHandler.uncaughtException(thread, th);
    }
}

package jp.co.cygames.urlscheme;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import jp.co.cygames.umamusume_activity.UmamusumeActivity;

/* JADX INFO: loaded from: classes5.dex */
public class IntentReceiveActivity extends Activity {
    private static Handler mMoveActivityHandler = new Handler() { // from class: jp.co.cygames.urlscheme.IntentReceiveActivity.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            if (IntentReceiveActivity.mThisActivity != null) {
                IntentReceiveActivity.mThisActivity.startActivity(new Intent(IntentReceiveActivity.mThisActivity.getApplication(), (Class<?>) UmamusumeActivity.class));
                IntentReceiveActivity.mThisActivity.finish();
                Activity unused = IntentReceiveActivity.mThisActivity = null;
            }
        }
    };
    private static Activity mThisActivity = null;
    private static String packagename = "";

    @Override // android.app.Activity
    public void onBackPressed() {
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Thread.setDefaultUncaughtExceptionHandler(new CustomUncaughtExceptionHandler(getApplicationContext()));
        Context applicationContext = getApplicationContext();
        SharedPreferences.Editor editorEdit = applicationContext.getSharedPreferences(applicationContext.getPackageName(), 0).edit();
        Uri data = getIntent().getData();
        editorEdit.putString("androidUrlSchemeScheme", data.getScheme());
        editorEdit.putString("androidUrlSchemeHost", data.getHost());
        editorEdit.putString("androidUrlSchemeFull", data.toString());
        editorEdit.commit();
        mThisActivity = this;
        packagename = applicationContext.getPackageName();
        mMoveActivityHandler.sendEmptyMessageDelayed(0, 10L);
    }

    public String getPreferenceString(Context context, String str) {
        return context.getSharedPreferences(packagename, 0).getString(str, "");
    }

    public void deletePreferenceString(Context context, String str) {
        context.getSharedPreferences(packagename, 0).edit().remove(str).commit();
    }
}

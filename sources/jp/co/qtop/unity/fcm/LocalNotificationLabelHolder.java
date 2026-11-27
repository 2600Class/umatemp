package jp.co.qtop.unity.fcm;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes5.dex */
class LocalNotificationLabelHolder {
    private static final String PREFNAME = "jp.co.qtop.unity.fcm.LocalNotificationLabelHolder";

    LocalNotificationLabelHolder() {
    }

    private static SharedPreferences getSharedPreferences(Context context) {
        return context.getSharedPreferences(PREFNAME, 0);
    }

    static void put(Context context, String str, int i) {
        getSharedPreferences(context).edit().putInt(str, i).apply();
    }

    static int get(Context context, String str) {
        return getSharedPreferences(context).getInt(str, -1);
    }

    static void remove(Context context, String str) {
        if (str == null) {
            return;
        }
        remove(getSharedPreferences(context), str);
    }

    private static void remove(SharedPreferences sharedPreferences, String str) {
        if (sharedPreferences.contains(str)) {
            sharedPreferences.edit().remove(str).apply();
        }
    }

    static Set<String> getAllKeys(Context context) {
        Map<String, ?> all = getSharedPreferences(context).getAll();
        if (all.size() > 0) {
            return all.keySet();
        }
        return null;
    }
}

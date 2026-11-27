package jp.cygames.omotenashi.push;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import java.util.Calendar;
import java.util.Iterator;
import java.util.UUID;
import jp.cygames.omotenashi.core.OmoteLog;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes5.dex */
public class NotificationPool {
    private Context _context;
    private final long _defaultExpireDateMilliSecond = getMaxCalendarMilliseconds();
    private NotificationPoolOpenHelper _helper;

    private class NotificationPoolIterator implements Iterator<PushLocalDataModel> {
        private Cursor _cursor;

        NotificationPoolIterator() {
            Cursor cursorQuery = NotificationPool.this._helper.getReadableDatabase().query(NotificationPoolOpenHelper.TABLE_NAME, null, null, null, null, null, null, null);
            this._cursor = cursorQuery;
            cursorQuery.moveToFirst();
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this._cursor.getCount() > this._cursor.getPosition();
        }

        @Override // java.util.Iterator
        public PushLocalDataModel next() {
            PushLocalDataModel pushLocalDataModelFromCursor = NotificationPool.this.getPushLocalDataModelFromCursor(this._cursor);
            this._cursor.moveToNext();
            return pushLocalDataModelFromCursor;
        }
    }

    NotificationPool(Context context) {
        this._helper = new NotificationPoolOpenHelper(context);
        this._context = context;
    }

    void recreateDB() {
        this._context.deleteDatabase(this._helper.getDatabaseName());
        this._helper = new NotificationPoolOpenHelper(this._context);
    }

    public PushLocalDataModel add(String str, String str2, Calendar calendar, String str3, LocalNotificationPriority localNotificationPriority, int i, String str4, String str5) {
        PushLocalDataModel pushLocalDataModelFromData = getPushLocalDataModelFromData(str, str2, calendar, str3, localNotificationPriority, i, str4, str5, UUID.randomUUID().toString());
        if (pushLocalDataModelFromData == null) {
            return null;
        }
        if (isExistSameScheduleIdInDB(str3)) {
            removeNotificationFromDB(str3);
        }
        addPushLocalDataModelToDB(pushLocalDataModelFromData);
        OmoteLog.d(pushLocalDataModelFromData.getJsonData().toString());
        removePassedNotificationFromDB();
        return pushLocalDataModelFromData;
    }

    void printAllDB() {
        OmoteLog.d("Print All Notification DB");
        OmoteLog.d(getAllDBDescription());
    }

    String getAllDBDescription() {
        PushLocalDataModel next;
        StringBuilder sb = new StringBuilder();
        NotificationPoolIterator notificationPoolIterator = new NotificationPoolIterator();
        while (notificationPoolIterator.hasNext() && (next = notificationPoolIterator.next()) != null) {
            try {
                sb.append(next.getJsonData().toString(2));
            } catch (JSONException unused) {
                sb.append("JSON ERROR");
            }
            sb.append(System.getProperty("line.separator"));
        }
        return sb.toString();
    }

    private PushLocalDataModel getPushLocalDataModelFromData(String str, String str2, Calendar calendar, String str3, LocalNotificationPriority localNotificationPriority, int i, String str4, String str5, String str6) {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put(PushLocalDataModel.LOCAL_DATA_KEY_LABEL, str3);
            jSONObject.put(PushLocalDataModel.LOCAL_DATA_KEY_SCHEDULED_AT, UtilDataModelHelper.getFormattedDate(calendar));
            jSONObject.put(PushLocalDataModel.LOCAL_DATA_KEY_SCHEDULED_ID, str6);
            jSONObject.put(PushLocalDataModel.LOCAL_DATA_KEY_TITLE, str);
            jSONObject.put(PushLocalDataModel.LOCAL_DATA_KEY_MESSAGE, str2);
            jSONObject.put(PushLocalDataModel.LOCAL_DATA_KEY_NOTIFICATION_ID, i);
            jSONObject.put(PushLocalDataModel.LOCAL_DATA_KEY_IMAGE_PATH, str4);
            jSONObject.put(PushLocalDataModel.LOCAL_DATA_KEY_EXTRA, str5);
            jSONObject.put(PushLocalDataModel.LOCAL_DATA_KEY_PRIORITY, localNotificationPriority.getPriorityValue());
            jSONObject.put(PushLocalDataModel.LOCAL_DATA_KEY_WHEN, calendar.getTimeInMillis());
            return new PushLocalDataModel(jSONObject);
        } catch (JSONException unused) {
            OmoteLog.e("Invalid Parameter");
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public PushLocalDataModel getPushLocalDataModelFromCursor(Cursor cursor) {
        try {
            String string = cursor.getString(cursor.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_TITLE));
            String string2 = cursor.getString(cursor.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_MESSAGE));
            long j = cursor.getLong(cursor.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_WHEN));
            Calendar calendar = Calendar.getInstance();
            calendar.setTimeInMillis(j);
            Calendar.getInstance().setTimeInMillis(cursor.getLong(cursor.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_EXPIRE)));
            return getPushLocalDataModelFromData(string, string2, calendar, cursor.getString(cursor.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_LABEL)), LocalNotificationPriority.PRIORITY_FROM_VALUE(cursor.getInt(cursor.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_PRIORITY))), cursor.getInt(cursor.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_NOTIFICATION_ID)), cursor.getString(cursor.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_IMAGE_PATH)), cursor.getString(cursor.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_EXTRA)), cursor.getString(cursor.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_SCHEDULED_ID)));
        } catch (IllegalArgumentException e) {
            OmoteLog.e("cursor may be broken");
            OmoteLog.printStackTrace(e);
            return null;
        }
    }

    private long getMaxCalendarMilliseconds() {
        Calendar calendar = Calendar.getInstance();
        calendar.set(2, 0);
        calendar.set(5, 1);
        calendar.set(10, 0);
        calendar.set(13, 0);
        calendar.set(1, calendar.getMaximum(1));
        calendar.set(2, calendar.getActualMaximum(2));
        calendar.set(5, calendar.getActualMaximum(5));
        calendar.set(10, calendar.getActualMaximum(10));
        calendar.set(13, calendar.getActualMaximum(13));
        return calendar.getTimeInMillis();
    }

    private void addPushLocalDataModelToDB(PushLocalDataModel pushLocalDataModel) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(NotificationPoolOpenHelper.KEY_LABEL, pushLocalDataModel.getId());
        contentValues.put(NotificationPoolOpenHelper.KEY_SCHEDULED_AT, UtilDataModelHelper.getFormattedDate(pushLocalDataModel.getScheduledAt()));
        contentValues.put(NotificationPoolOpenHelper.KEY_SCHEDULED_ID, pushLocalDataModel.getScheduledId());
        contentValues.put(NotificationPoolOpenHelper.KEY_TITLE, pushLocalDataModel.getTitle());
        contentValues.put(NotificationPoolOpenHelper.KEY_MESSAGE, pushLocalDataModel.getMessage());
        contentValues.put(NotificationPoolOpenHelper.KEY_NOTIFICATION_ID, pushLocalDataModel.getNotificationId());
        contentValues.put(NotificationPoolOpenHelper.KEY_IMAGE_PATH, pushLocalDataModel.getImagePath());
        contentValues.put(NotificationPoolOpenHelper.KEY_EXTRA, pushLocalDataModel.getExtraString());
        contentValues.put(NotificationPoolOpenHelper.KEY_PRIORITY, Integer.valueOf(pushLocalDataModel.getLocalNotificationPriority().getPriorityValue()));
        contentValues.put(NotificationPoolOpenHelper.KEY_WHEN, Long.valueOf(pushLocalDataModel.getTimeInMillis()));
        contentValues.put(NotificationPoolOpenHelper.KEY_EXPIRE, Long.valueOf(this._defaultExpireDateMilliSecond));
        contentValues.put(NotificationPoolOpenHelper.KEY_JSON, pushLocalDataModel.getJsonData().toString());
        this._helper.getWritableDatabase().insert(NotificationPoolOpenHelper.TABLE_NAME, null, contentValues);
    }

    private boolean isExistSameScheduleIdInDB(String str) {
        SQLiteDatabase readableDatabase = this._helper.getReadableDatabase();
        try {
            Cursor cursorQuery = readableDatabase.query(NotificationPoolOpenHelper.TABLE_NAME, null, NotificationPoolOpenHelper.KEY_LABEL + " = ?", new String[]{str}, null, null, null);
            try {
                if (cursorQuery.getCount() <= 0) {
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    if (readableDatabase != null) {
                        readableDatabase.close();
                    }
                    return false;
                }
                if (!cursorQuery.moveToFirst()) {
                    OmoteLog.e("failed cursor.moveToFirst().");
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    if (readableDatabase != null) {
                        readableDatabase.close();
                    }
                    return false;
                }
                PushLocalDataModel pushLocalDataModelFromCursor = getPushLocalDataModelFromCursor(cursorQuery);
                if (pushLocalDataModelFromCursor != null) {
                    OmoteLog.d(pushLocalDataModelFromCursor.getJsonData().toString());
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    if (readableDatabase != null) {
                        readableDatabase.close();
                    }
                    return true;
                }
                OmoteLog.e("db may be broken.");
                recreateDB();
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
                if (readableDatabase != null) {
                    readableDatabase.close();
                }
                return false;
            } catch (Throwable th) {
                if (cursorQuery != null) {
                    try {
                        cursorQuery.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (readableDatabase != null) {
                try {
                    readableDatabase.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    void removeSameNotification(PushLocalDataModel pushLocalDataModel) {
        removeNotificationFromDB(pushLocalDataModel.getId());
    }

    /* JADX WARN: Code duplicated, block: B:42:0x0093 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    void removeNotificationFromDB(String str) {
        SQLiteDatabase readableDatabase = this._helper.getReadableDatabase();
        try {
            Cursor cursorQuery = readableDatabase.query(NotificationPoolOpenHelper.TABLE_NAME, new String[]{NotificationPoolOpenHelper.KEY_DB_ID, NotificationPoolOpenHelper.KEY_LABEL}, NotificationPoolOpenHelper.KEY_LABEL + " = ?", new String[]{str}, null, null, null);
            try {
                if (!cursorQuery.moveToFirst()) {
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    if (readableDatabase != null) {
                        readableDatabase.close();
                        return;
                    }
                    return;
                }
                do {
                    try {
                        readableDatabase.delete(NotificationPoolOpenHelper.TABLE_NAME, "id = ?", new String[]{String.valueOf(cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_DB_ID)))});
                    } catch (IllegalArgumentException unused) {
                        OmoteLog.e("fatal error in database");
                        recreateDB();
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        if (readableDatabase != null) {
                            readableDatabase.close();
                            return;
                        }
                        return;
                    }
                } while (cursorQuery.moveToNext());
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
                if (readableDatabase != null) {
                    readableDatabase.close();
                    return;
                }
                return;
            } catch (Throwable th) {
                if (cursorQuery != null) {
                    try {
                        cursorQuery.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (readableDatabase != null) {
                try {
                    readableDatabase.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
        if (readableDatabase != null) {
            readableDatabase.close();
        }
        throw th3;
    }

    void removeAllNotification() {
        this._helper.getWritableDatabase().delete(NotificationPoolOpenHelper.TABLE_NAME, null, null);
    }

    void removePassedAndSameNotificationFromDB(PushLocalDataModel pushLocalDataModel) {
        removePassedNotificationFromDB();
        if (pushLocalDataModel != null) {
            removeNotificationFromDB(pushLocalDataModel.getId());
        }
    }

    /* JADX WARN: Code duplicated, block: B:44:0x00eb A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private void removePassedNotificationFromDB() {
        long timeInMillis = Calendar.getInstance().getTimeInMillis();
        SQLiteDatabase writableDatabase = this._helper.getWritableDatabase();
        try {
            Cursor cursorQuery = writableDatabase.query(NotificationPoolOpenHelper.TABLE_NAME, new String[]{NotificationPoolOpenHelper.KEY_DB_ID, NotificationPoolOpenHelper.KEY_WHEN, NotificationPoolOpenHelper.KEY_MESSAGE}, NotificationPoolOpenHelper.KEY_WHEN + " < ?", new String[]{Long.toString(timeInMillis)}, null, null, null);
            try {
                if (!cursorQuery.moveToFirst()) {
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    if (writableDatabase != null) {
                        writableDatabase.close();
                        return;
                    }
                    return;
                }
                do {
                    try {
                        long j = cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_DB_ID));
                        long j2 = cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_WHEN));
                        Calendar calendar = Calendar.getInstance();
                        calendar.setTimeInMillis(j2);
                        OmoteLog.d("remove passed push data : id : " + j + " : " + UtilDataModelHelper.getFormattedDate(calendar) + " : " + cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(NotificationPoolOpenHelper.KEY_MESSAGE)));
                        writableDatabase.delete(NotificationPoolOpenHelper.TABLE_NAME, "id = ?", new String[]{String.valueOf(j)});
                    } catch (IllegalArgumentException unused) {
                        OmoteLog.e("fatal error in database");
                        recreateDB();
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                        if (writableDatabase != null) {
                            writableDatabase.close();
                            return;
                        }
                        return;
                    }
                } while (cursorQuery.moveToNext());
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
                if (writableDatabase != null) {
                    writableDatabase.close();
                    return;
                }
                return;
            } catch (Throwable th) {
                if (cursorQuery != null) {
                    try {
                        cursorQuery.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (writableDatabase != null) {
                try {
                    writableDatabase.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
        if (writableDatabase != null) {
            writableDatabase.close();
        }
        throw th3;
    }

    Iterator<PushLocalDataModel> getNotificationObjectListIterator() {
        return new NotificationPoolIterator();
    }
}

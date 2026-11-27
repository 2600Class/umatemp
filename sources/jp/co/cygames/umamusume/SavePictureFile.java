package jp.co.cygames.umamusume;

import android.app.Activity;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes5.dex */
public class SavePictureFile {
    public static String SaveFile(Activity activity, String str, String str2, String str3, InputStream inputStream) {
        String str4;
        FileOutputStream fileOutputStream;
        Uri uriInsert;
        ContentValues contentValues = new ContentValues();
        String str5 = str2 + "." + str3;
        String str6 = "image/" + str3;
        ContentResolver contentResolver = activity.getContentResolver();
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                contentValues.put("relative_path", str);
                contentValues.put("_display_name", str5);
                contentValues.put("mime_type", str6);
                contentValues.put("is_pending", (Integer) 1);
                uriInsert = contentResolver.insert(MediaStore.Images.Media.getContentUri("external_primary"), contentValues);
                fileOutputStream = new FileOutputStream(contentResolver.openFileDescriptor(uriInsert, "w").getFileDescriptor());
                str4 = "";
            } else {
                String str7 = Environment.getExternalStorageDirectory().toString() + "/" + str;
                File file = new File(str7);
                if (!file.exists()) {
                    file.mkdirs();
                }
                str4 = str7 + "/" + str5;
                fileOutputStream = new FileOutputStream(str4);
                uriInsert = null;
            }
            BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStream);
            byte[] bArr = new byte[1024];
            while (true) {
                int i = bufferedInputStream.read(bArr);
                if (i == -1) {
                    break;
                }
                fileOutputStream.write(bArr, 0, i);
            }
            fileOutputStream.flush();
            fileOutputStream.close();
            inputStream.close();
            if (Build.VERSION.SDK_INT >= 29) {
                contentValues.clear();
                contentValues.put("is_pending", (Integer) 0);
                contentResolver.update(uriInsert, contentValues, null, null);
                return null;
            }
            contentValues.put("_display_name", str5);
            contentValues.put("mime_type", str6);
            contentValues.put("_data", str4);
            contentResolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, contentValues);
            return null;
        } catch (IOException e) {
            return e.getMessage();
        }
    }

    public static String SaveFile(Activity activity, String str, String str2, String str3, byte[] bArr) {
        return SaveFile(activity, str, str2, str3, new ByteArrayInputStream(bArr));
    }
}

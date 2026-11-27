package jp.co.cygames.signatureplugin;

import android.content.Context;
import android.content.pm.Signature;

/* JADX INFO: loaded from: classes5.dex */
public class SignaturePlugin {
    public static String GetSignature(Context context) {
        try {
            Signature[] signatureArr = context.getPackageManager().getPackageInfo(context.getPackageName(), 64).signatures;
            if (signatureArr.length > 0) {
                return signatureArr[0].toCharsString();
            }
            return "";
        } catch (Exception e) {
            e.printStackTrace();
            return "";
        }
    }
}

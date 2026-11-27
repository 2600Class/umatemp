package jp.cygames.omotenashi.core;

import java.util.Locale;

/* JADX INFO: loaded from: classes5.dex */
public class InvalidSettingException extends RuntimeException {
    public InvalidSettingException(String str, String str2) {
        super(String.format(Locale.US, "[%s] %s", str, str2));
    }
}

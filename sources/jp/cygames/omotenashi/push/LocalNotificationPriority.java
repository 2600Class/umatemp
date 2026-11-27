package jp.cygames.omotenashi.push;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* JADX INFO: loaded from: classes5.dex */
public class LocalNotificationPriority {
    public static final LocalNotificationPriority PRIORITY_HIGH = new LocalNotificationPriority(1);
    public static final LocalNotificationPriority PRIORITY_NORMAL = new LocalNotificationPriority(2);
    public static final int PRIORITY_VALUE_HIGH = 1;
    public static final int PRIORITY_VALUE_NORMAL = 2;
    private final int mPriority;

    @Retention(RetentionPolicy.SOURCE)
    public @interface Priority {
    }

    public static LocalNotificationPriority PRIORITY_FROM_VALUE(int i) {
        return new LocalNotificationPriority(i);
    }

    private LocalNotificationPriority(int i) {
        this.mPriority = i;
    }

    public int getPriorityValue() {
        return this.mPriority;
    }

    public boolean equals(Object obj) {
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        LocalNotificationPriority localNotificationPriority = (LocalNotificationPriority) obj;
        if (this == localNotificationPriority) {
            return true;
        }
        return equals(localNotificationPriority);
    }

    public boolean equals(LocalNotificationPriority localNotificationPriority) {
        return localNotificationPriority != null && getPriorityValue() == localNotificationPriority.getPriorityValue();
    }

    public int hashCode() {
        return this.mPriority;
    }
}

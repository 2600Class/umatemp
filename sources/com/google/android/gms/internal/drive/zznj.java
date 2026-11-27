package com.google.android.gms.internal.drive;

/* JADX INFO: loaded from: classes4.dex */
final class zznj extends IllegalArgumentException {
    zznj(int i, int i2) {
        super(new StringBuilder(54).append("Unpaired surrogate at index ").append(i).append(" of ").append(i2).toString());
    }
}

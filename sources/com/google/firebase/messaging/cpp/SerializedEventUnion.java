package com.google.firebase.messaging.cpp;

/* JADX INFO: loaded from: classes5.dex */
public final class SerializedEventUnion {
    public static final byte NONE = 0;
    public static final byte SerializedMessage = 0;
    public static final byte SerializedTokenReceived = 0;
    public static final String[] names = {"NONE", "SerializedMessage", "SerializedTokenReceived"};

    private SerializedEventUnion() {
    }

    public static String name(int i) {
        return names[i];
    }
}

package jp.cygames.omotenashi.core;

import android.net.Uri;
import androidx.browser.trusted.sharing.ShareTarget;
import java.io.BufferedReader;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes5.dex */
class ApiExecutor {
    private static final int TIMEOUT_CONNECTION_MILLISECONDS = 5000;
    private static final int TIMEOUT_READ_MILLISECONDS = 30000;
    private final ScheduledExecutorService executorService = Executors.newSingleThreadScheduledExecutor();

    interface ResultCallback {
        public static final int STATUS_CODE_NETWORK_ERROR = 0;

        void onFinish(int i, String str, Exception exc);
    }

    ApiExecutor() {
    }

    static class Task {
        private final byte[] body;
        private final ResultCallback callback;
        private final Map<String, String> headers;
        private final Uri uri;

        Task(Map<String, String> map, Uri uri, byte[] bArr, ResultCallback resultCallback) {
            this.headers = map;
            this.uri = uri;
            this.body = bArr;
            this.callback = resultCallback;
        }
    }

    void schedule(int i, final Task task) {
        this.executorService.schedule(new Runnable() { // from class: jp.cygames.omotenashi.core.ApiExecutor$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.m536lambda$schedule$0$jpcygamesomotenashicoreApiExecutor(task);
            }
        }, i, TimeUnit.SECONDS);
    }

    /* JADX INFO: renamed from: lambda$schedule$0$jp-cygames-omotenashi-core-ApiExecutor, reason: not valid java name */
    /* synthetic */ void m536lambda$schedule$0$jpcygamesomotenashicoreApiExecutor(Task task) throws Throwable {
        send(task.headers, task.uri, task.body, task.callback);
    }

    /* JADX WARN: Code duplicated, block: B:35:0x005c  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0 */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r0v2 */
    void send(Map<String, String> map, Uri uri, byte[] bArr, ResultCallback resultCallback) throws Throwable {
        HttpURLConnection httpURLConnectionPrepareConnection;
        ?? r0 = 0;
        try {
            try {
                httpURLConnectionPrepareConnection = prepareConnection(new URL(uri.toString()), map);
                try {
                    httpURLConnectionPrepareConnection.connect();
                    DataOutputStream dataOutputStream = new DataOutputStream(httpURLConnectionPrepareConnection.getOutputStream());
                    try {
                        dataOutputStream.write(bArr);
                        dataOutputStream.close();
                        int responseCode = httpURLConnectionPrepareConnection.getResponseCode();
                        String responseBody = readResponseBody(httpURLConnectionPrepareConnection);
                        if (responseCode / 100 == 2) {
                            resultCallback.onFinish(responseCode, responseBody, null);
                        } else {
                            String errorBody = readErrorBody(httpURLConnectionPrepareConnection);
                            if (responseBody == null) {
                                responseBody = errorBody;
                            }
                            resultCallback.onFinish(responseCode, responseBody, null);
                        }
                        if (httpURLConnectionPrepareConnection == null) {
                            return;
                        }
                    } catch (Throwable th) {
                        try {
                            dataOutputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                } catch (Exception e) {
                    e = e;
                    resultCallback.onFinish(0, null, e);
                    if (httpURLConnectionPrepareConnection == null) {
                        return;
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                r0 = map;
                if (r0 != 0) {
                    r0.disconnect();
                }
                throw th;
            }
        } catch (Exception e2) {
            e = e2;
            httpURLConnectionPrepareConnection = null;
        } catch (Throwable th4) {
            th = th4;
            if (r0 != 0) {
                r0.disconnect();
            }
            throw th;
        }
        httpURLConnectionPrepareConnection.disconnect();
    }

    private static String readResponseBody(HttpURLConnection httpURLConnection) {
        try {
            InputStream inputStream = httpURLConnection.getInputStream();
            try {
                String stream = readStream(inputStream);
                if (inputStream != null) {
                    inputStream.close();
                }
                return stream;
            } catch (Throwable th) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException unused) {
            return null;
        }
    }

    private static String readErrorBody(HttpURLConnection httpURLConnection) {
        try {
            InputStream errorStream = httpURLConnection.getErrorStream();
            try {
                String stream = readStream(errorStream);
                if (errorStream != null) {
                    errorStream.close();
                }
                return stream;
            } catch (Throwable th) {
                if (errorStream != null) {
                    try {
                        errorStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (IOException unused) {
            return null;
        }
    }

    private static String readStream(InputStream inputStream) throws IOException {
        StringBuilder sb = new StringBuilder();
        InputStreamReader inputStreamReaderCreateInputStreamReader = createInputStreamReader(inputStream);
        if (inputStreamReaderCreateInputStreamReader == null) {
            return "";
        }
        BufferedReader bufferedReader = new BufferedReader(inputStreamReaderCreateInputStreamReader);
        while (true) {
            String line = bufferedReader.readLine();
            if (line != null) {
                sb.append(line);
            } else {
                return sb.toString();
            }
        }
    }

    private static InputStreamReader createInputStreamReader(InputStream inputStream) {
        return new InputStreamReader(inputStream, StandardCharsets.UTF_8);
    }

    private static HttpURLConnection prepareConnection(URL url, Map<String, String> map) throws IOException {
        HttpURLConnection httpURLConnection = (HttpURLConnection) url.openConnection();
        httpURLConnection.setRequestMethod(ShareTarget.METHOD_POST);
        httpURLConnection.setDoInput(true);
        httpURLConnection.setDoOutput(true);
        httpURLConnection.setConnectTimeout(TIMEOUT_CONNECTION_MILLISECONDS);
        httpURLConnection.setReadTimeout(30000);
        for (Map.Entry<String, String> entry : map.entrySet()) {
            httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
        }
        return httpURLConnection;
    }
}

package jp.cygames.omotenashi.push;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.FutureTask;
import jp.cygames.omotenashi.core.OmoteLog;

/* JADX INFO: loaded from: classes5.dex */
class UtilImageLoader {
    final CyPushImageLoaderCallback _callback;
    private final ExecutorService executorService = Executors.newSingleThreadExecutor();

    public interface CyPushImageLoaderCallback {
        void callback(Bitmap bitmap);
    }

    public UtilImageLoader(CyPushImageLoaderCallback cyPushImageLoaderCallback) {
        this._callback = cyPushImageLoaderCallback;
    }

    private static class LoadCallable implements Callable<Bitmap> {
        String imageUrl;

        LoadCallable(String... strArr) {
            this.imageUrl = strArr[0];
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.concurrent.Callable
        public Bitmap call() {
            return UtilImageLoader.getBitmapFromURL(this.imageUrl);
        }
    }

    /* JADX INFO: renamed from: jp.cygames.omotenashi.push.UtilImageLoader$1, reason: invalid class name */
    class AnonymousClass1 extends FutureTask<Bitmap> {
        AnonymousClass1(Callable callable) {
            super(callable);
        }

        @Override // java.util.concurrent.FutureTask
        public void done() {
            if (UtilImageLoader.this._callback != null) {
                try {
                    final Bitmap bitmap = get();
                    new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: jp.cygames.omotenashi.push.UtilImageLoader$1$$ExternalSyntheticLambda0
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m556lambda$done$0$jpcygamesomotenashipushUtilImageLoader$1(bitmap);
                        }
                    });
                } catch (InterruptedException e) {
                    e.printStackTrace();
                } catch (ExecutionException e2) {
                    e2.printStackTrace();
                }
            }
        }

        /* JADX INFO: renamed from: lambda$done$0$jp-cygames-omotenashi-push-UtilImageLoader$1, reason: not valid java name */
        /* synthetic */ void m556lambda$done$0$jpcygamesomotenashipushUtilImageLoader$1(Bitmap bitmap) {
            UtilImageLoader.this._callback.callback(bitmap);
        }
    }

    public void loadAsync(String... strArr) {
        this.executorService.execute(new AnonymousClass1(new LoadCallable(strArr)));
        this.executorService.shutdown();
    }

    public static Bitmap getBitmapFromURL(String str) {
        try {
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setDoInput(true);
            httpURLConnection.connect();
            return BitmapFactory.decodeStream(httpURLConnection.getInputStream());
        } catch (IOException unused) {
            OmoteLog.w("Invalid image URL: %s", str);
            return null;
        }
    }
}

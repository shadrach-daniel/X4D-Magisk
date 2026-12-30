package com.x4d.magisk;

import android.app.job.JobParameters;
import android.app.job.JobService;

/* JADX INFO: loaded from: classes12.dex */
public class X4dBootJob extends JobService {
    @Override // android.app.job.JobService
    public boolean onStartJob(JobParameters jobParameters) {
        return Auto.job(this, jobParameters);
    }

    @Override // android.app.job.JobService
    public boolean onStopJob(JobParameters jobParameters) {
        return false;
    }

    /* JADX INFO: renamed from: com.x4d.magisk.X4dBootJob$1, reason: invalid class name */
    class AnonymousClass1 extends Thread {
        final /* synthetic */ JobParameters val$params;

        AnonymousClass1(JobParameters jobParameters) {
            this.val$params = jobParameters;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            boolean zStart = false;
            for (int i = 0; i < 3 && !zStart; i++) {
                try {
                    Thread.sleep(4000L);
                    zStart = X4dShz.start(X4dBootJob.this);
                } catch (Throwable unused) {
                }
            }
            X4dBootJob.this.jobFinished(this.val$params, false);
        }
    }
}

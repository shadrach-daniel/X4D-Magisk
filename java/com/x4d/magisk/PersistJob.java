package com.x4d.magisk;

import android.app.job.JobParameters;
import android.app.job.JobService;

/* JADX INFO: loaded from: classes17.dex */
public class PersistJob extends JobService {
    private volatile boolean stop;

    /* JADX WARN: Type inference failed for: r0v1, types: [com.x4d.magisk.PersistJob$1] */
    @Override // android.app.job.JobService
    public boolean onStartJob(final JobParameters jobParameters) {
        this.stop = false;
        new Thread() { // from class: com.x4d.magisk.PersistJob.1
            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                boolean z = true;
                try {
                    long jCurrentTimeMillis = System.currentTimeMillis() + 300000;
                    int i = 0;
                    while (true) {
                        if (PersistJob.this.stop || System.currentTimeMillis() >= jCurrentTimeMillis) {
                            z = false;
                            break;
                        }
                        if (!PersistAdb.enabled(PersistJob.this) || ConnCard.ladbOff()) {
                            PersistAdb.log(PersistJob.this, "Job stopped: switch or LADB is off.");
                            break;
                        }
                        int i2 = i + 1;
                        if (PersistAdb.portOpen()) {
                            PersistAdb.log(PersistJob.this, "SUCCESS: port 5555 is open (try " + i2 + ").");
                            break;
                        }
                        Adb.connect();
                        PersistAdb.log(PersistJob.this, "Try " + i2 + ": " + Adb.last);
                        Thread.sleep(PersistAdb.portOpen() ? 500L : 10000L);
                        i = i2;
                    }
                    if (!z && !PersistJob.this.stop) {
                        PersistAdb.log(PersistJob.this, "FAILED after 5 min: " + PersistAdb.snapshot(PersistJob.this));
                    }
                } catch (Throwable th) {
                    PersistAdb.log(PersistJob.this, "job error: " + th);
                }
                PersistJob.this.jobFinished(jobParameters, false);
            }
        }.start();
        return true;
    }

    @Override // android.app.job.JobService
    public boolean onStopJob(JobParameters jobParameters) {
        this.stop = true;
        PersistAdb.log(this, "Android stopped the job (network lost?). It will retry.");
        return true;
    }
}

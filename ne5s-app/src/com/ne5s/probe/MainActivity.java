package com.ne5s.probe;

import android.app.Activity;
import android.os.Bundle;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;

public class MainActivity extends Activity {
    private TextView tv;
    private final StringBuilder log = new StringBuilder();

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(30, 60, 30, 30);
        Button btn = new Button(this);
        btn.setText("1. 检测能力");
        tv = new TextView(this);
        tv.setTextSize(11);
        tv.setTypeface(android.graphics.Typeface.MONOSPACE);
        ScrollView sv = new ScrollView(this);
        sv.addView(tv);
        Button btn2 = new Button(this);
        btn2.setText("2. 执行 perfips");
        btn.setOnClickListener(v -> new Thread(this::probe).start());
        btn2.setOnClickListener(v -> new Thread(this::runPerf).start());
        root.addView(btn);
        root.addView(btn2);
        root.addView(sv, new LinearLayout.LayoutParams(-1, -1));
        setContentView(root);
    }

    private void append(final String s) {
        runOnUiThread(() -> {
            log.append(s).append('\n');
            tv.setText(log.toString());
        });
    }

    private void probe() {
        log.setLength(0);
        append("pkg=" + getPackageName() + " uid=" + android.os.Process.myUid());
        append("filesDir=" + getFilesDir().getAbsolutePath());
        append("sla read: " + readable("/proc/sla/wlan_stats"));
        append("kallsyms read: " + readable("/proc/kallsyms"));
        append("kptr_restrict=" + readFirst("/proc/sys/kernel/kptr_restrict"));
        append("perf_event_paranoid=" + readFirst("/proc/sys/kernel/perf_event_paranoid"));
        append("getenforce=" + execCapture(new String[]{"/system/bin/getenforce"}, 5));
    }

    private void runPerf() {
        try {
            File f = new File(getFilesDir(), "perfips");
            try (InputStream in = getAssets().open("perfips");
                 OutputStream out = new FileOutputStream(f)) {
                byte[] buf = new byte[65536];
                int n;
                while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            }
            f.setExecutable(true, false);
            append("extracted " + f.length() + " canExec=" + f.canExecute());
            Process p = new ProcessBuilder(f.getAbsolutePath(), "3", "0")
                    .redirectErrorStream(true).start();
            BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream()));
            String line;
            int cnt = 0;
            while ((line = r.readLine()) != null && cnt++ < 10) append("out: " + line);
            append("rc=" + p.waitFor());
        } catch (Throwable t) {
            append("ERR " + t);
        }
    }

    private String readable(String path) {
        try (InputStream in = new java.io.FileInputStream(path)) {
            byte[] b = new byte[8];
            int n = in.read(b);
            return "OK n=" + n + " " + new String(b, 0, Math.max(n, 0));
        } catch (Throwable t) {
            return "ERR " + t.getClass().getSimpleName() + ": " + t.getMessage();
        }
    }

    private String readFirst(String path) {
        try {
            BufferedReader r = new BufferedReader(new java.io.FileReader(path));
            String s = r.readLine();
            r.close();
            return s;
        } catch (Throwable t) {
            return "ERR " + t;
        }
    }

    private String execCapture(String[] cmd, int maxLines) {
        try {
            Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
            BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream()));
            StringBuilder sb = new StringBuilder();
            String line;
            int cnt = 0;
            while ((line = r.readLine()) != null && cnt++ < maxLines) sb.append(line).append(' ');
            sb.append("rc=").append(p.waitFor());
            return sb.toString();
        } catch (Throwable t) {
            return "ERR " + t;
        }
    }
}

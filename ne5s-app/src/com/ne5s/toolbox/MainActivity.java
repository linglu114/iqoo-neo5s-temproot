package com.ne5s.toolbox;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import rikka.shizuku.Shizuku;

public class MainActivity extends Activity {
    private TextView logView;
    private ScrollView scrollView;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private static final int REQ = 1001;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(24, 24, 24, 24);

        Button btn1 = new Button(this);
        btn1.setText("1. 检查 Shizuku（server uid/SELinux）");
        btn1.setAllCaps(false);

        Button btn2 = new Button(this);
        btn2.setText("2. 执行 id（自检）");
        btn2.setAllCaps(false);

        Button btn3 = new Button(this);
        btn3.setText("3. 段 A：打靶 + KSU + lspd（不重启）");
        btn3.setAllCaps(false);

        Button btn4 = new Button(this);
        btn4.setText("4. 段 B：重启 zygote（App 会退出）");
        btn4.setAllCaps(false);

        Button btn5 = new Button(this);
        btn5.setText("5. 段 C：自检（Vector 是否注入）");
        btn5.setAllCaps(false);

        Button btnClear = new Button(this);
        btnClear.setText("6. 清空日志");
        btnClear.setAllCaps(false);

        logView = new TextView(this);
        logView.setTextSize(11);
        logView.setTextIsSelectable(true);

        final ScrollView sv = new ScrollView(this);
        scrollView = sv;
        sv.addView(logView);

        root.addView(btn1);
        root.addView(btn2);
        root.addView(btn3);
        root.addView(btn4);
        root.addView(btn5);
        root.addView(btnClear);
        root.addView(sv, new LinearLayout.LayoutParams(-1, -1));
        setContentView(root);

        try {
            java.io.File f = new java.io.File(getExternalFilesDir(null), "pipeline.log");
            if (f.exists() && f.length() > 0) {
                java.io.RandomAccessFile raf = new java.io.RandomAccessFile(f, "r");
                long start = Math.max(0, raf.length() - 16000);
                raf.seek(start);
                byte[] buf = new byte[(int) (raf.length() - start)];
                raf.readFully(buf);
                raf.close();
                logView.setText("[上次运行日志]\n" + new String(buf, "UTF-8"));
            }
        } catch (Throwable ignored) {}

        Shizuku.addRequestPermissionResultListener((requestCode, grantResult) -> {
            append("[perm] code=" + requestCode + " grant=" + grantResult);
            if (grantResult == PackageManager.PERMISSION_GRANTED) check();
        });
        Shizuku.addBinderReceivedListenerSticky(() -> append("[binder] received, version=" + tryVersion()));
        Shizuku.addBinderDeadListener(() -> append("[binder] dead（server 被软重启杀掉，需重新启动 Shizuku）"));

        btn1.setOnClickListener(v -> { scrollToBottom(150); check(); });
        btn2.setOnClickListener(v -> {
            scrollToBottom(150);
            new Thread(() -> append(ShizukuExec.run("id; getenforce; uname -s"))).start();
        });
        btn3.setOnClickListener(v -> {
            scrollToBottom(150);
            if (!ShizukuExec.ready()) { append("[pipe] Shizuku 未连接"); return; }
            btn3.setEnabled(false);
            new Pipeline(this, this::append).runAAsync();
        });
        btn4.setOnClickListener(v -> {
            scrollToBottom(150);
            if (!ShizukuExec.ready()) { append("[pipe] Shizuku 未连接"); return; }
            new AlertDialog.Builder(this)
                    .setTitle("段 B：重启 zygote64？")
                    .setMessage("所有应用（含本 App）会瞬间退出并重建，约 20-40 秒，属正常。\n\n前置：段 A 已跑完，且 post_prod2.out 里有 READY_FOR_B=1。")
                    .setPositiveButton("执行", (d, w) -> {
                        btn4.setEnabled(false);
                        new Pipeline(this, this::append).runBAsync();
                    })
                    .setNegativeButton("取消", null)
                    .show();
        });
        btn5.setOnClickListener(v -> {
            scrollToBottom(150);
            if (!ShizukuExec.ready()) { append("[pipe] Shizuku 未连接"); return; }
            btn5.setEnabled(false);
            new Pipeline(this, this::append).runCAsync();
        });
        btnClear.setOnClickListener(v -> {
            logView.setText("");
            scrollToBottom(150);
            try {
                java.io.File f = new java.io.File(getExternalFilesDir(null), "pipeline.log");
                if (f.exists()) f.delete();
            } catch (Throwable ignored) {}
            if (ShizukuExec.ready()) {
                new Thread(() -> ShizukuExec.run("rm -f /data/local/tmp/*.out /data/local/tmp/pipeline.log 2>/dev/null")).start();
            }
            append("[log] 日志已清空");
        });
    }

    private void check() {
        new Thread(() -> {
            boolean alive;
            try { alive = Shizuku.pingBinder(); } catch (Throwable t) { alive = false; }
            append("[perm] binder=" + alive);
            if (!alive) {
                append("[perm] Shizuku server 未运行：打开 Shizuku 管理器点「启动」（root 模式更稳）");
                return;
            }
            append("[perm] version=" + tryVersion() + " clientUid=" + safeClientUid());
            if (Shizuku.checkSelfPermission() != PackageManager.PERMISSION_GRANTED) {
                append("[perm] requesting...");
                Shizuku.requestPermission(REQ);
                return;
            }
            append("[perm] already granted");
            append("[svc] serverUid=" + ShizukuExec.serverUid() + " selinux=" + ShizukuExec.selinux());
            append("[svc] probe=" + ShizukuExec.run("echo __ok__; id -u"));
        }).start();
    }

    private String safeClientUid() {
        try { return String.valueOf(Shizuku.getUid()); } catch (Throwable t) { return "err"; }
    }

    private String tryVersion() {
        try { return String.valueOf(Shizuku.getVersion()); } catch (Throwable t) { return "err:" + t; }
    }

    private void append(String s) {
        ui.post(() -> {
            logView.append(s + "\n");
            scrollToBottom(0);
            scrollToBottom(120);
        });
    }

    /** 点击按钮后焦点会跳到 TextView 导致 ScrollView 回到顶部，这里强制回到底部 */
    private void scrollToBottom(int delayMs) {
        if (scrollView == null) return;
        if (delayMs <= 0) {
            scrollView.post(() -> scrollView.fullScroll(View.FOCUS_DOWN));
        } else {
            scrollView.postDelayed(() -> scrollView.fullScroll(View.FOCUS_DOWN), delayMs);
        }
    }
}

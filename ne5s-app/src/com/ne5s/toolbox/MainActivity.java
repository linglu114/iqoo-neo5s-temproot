package com.ne5s.toolbox;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.RandomAccessFile;

import rikka.shizuku.Shizuku;

public class MainActivity extends Activity {
    private TextView logView;
    private TextView statusView;
    private ScrollView scrollView;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private static final int REQ = 1001;

    /** 三个内置 APK：assets 名 -> 导出后的文件名 / 包名 */
    private static final String[][] APKS = {
            {"shizuku.apk",        "shizuku-13.5.4.apk", "moe.shizuku.privileged.api"},
            {"ksu-manager.apk",    "KernelSU-Next.apk",  "com.rifsxd.ksunext"},
            {"vector-manager.apk", "Vector-manager.apk", "org.matrix.vector.manager"},
    };
    private static final String[] APK_LABEL = {
            "Shizuku 13.5.4（必需，必须先装）",
            "KernelSU-Next 管理器（看 KSU 状态/模块）",
            "Vector 管理器（看 Xposed 是否激活）",
    };

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(20, 20, 20, 20);

        statusView = new TextView(this);
        statusView.setTextSize(11);
        statusView.setPadding(8, 8, 8, 8);
        statusView.setText("状态读取中…");
        statusView.setOnClickListener(v -> refreshStatus());

        Button b1 = btn("1. 安装三件套（Shizuku / KSU / Vector）");
        Button b2 = btn("2. 检查 Shizuku");
        Button b3 = btn("3. 环境自检");
        Button b4 = btn("4. 段 A：打靶 → KSU → 模块 → 注入（App 会退出）");
        Button b5 = btn("5. 段 B：自检（Vector 是否注入）");
        Button b6 = btn("6. 清空日志");

        logView = new TextView(this);
        logView.setTextSize(11);
        logView.setTextIsSelectable(true);

        scrollView = new ScrollView(this);
        scrollView.addView(logView);

        root.addView(statusView);
        root.addView(b1);
        root.addView(b2);
        root.addView(b3);
        root.addView(b4);
        root.addView(b5);
        root.addView(b6);
        root.addView(scrollView, new LinearLayout.LayoutParams(-1, -1));
        setContentView(root);

        restoreLog();

        Shizuku.addRequestPermissionResultListener((requestCode, grantResult) -> {
            append("[perm] code=" + requestCode + " grant=" + grantResult);
            if (grantResult == PackageManager.PERMISSION_GRANTED) check();
        });
        Shizuku.addBinderReceivedListenerSticky(() -> {
            append("[binder] received, version=" + tryVersion());
            refreshStatus();
        });
        Shizuku.addBinderDeadListener(() -> {
            append("[binder] dead（server 被软重启杀掉，需回 Shizuku 管理器点「启动」）");
            refreshStatus();
        });

        b1.setOnClickListener(v -> { scrollToBottom(150); pickApk(); });
        b2.setOnClickListener(v -> { scrollToBottom(150); check(); refreshStatus(); });
        b3.setOnClickListener(v -> { scrollToBottom(150); selfCheck(); });
        b4.setOnClickListener(v -> {
            scrollToBottom(150);
            if (!ShizukuExec.ready()) { append("[pipe] Shizuku 未连接：先点 2"); return; }
            b4.setEnabled(false);
            new Pipeline(this, this::append).runAAsync();
        });
        b5.setOnClickListener(v -> {
            scrollToBottom(150);
            b5.setEnabled(false);
            new Pipeline(this, this::append).runBAsync();
        });
        b6.setOnClickListener(v -> {
            logView.setText("");
            scrollToBottom(150);
            try { new File(getExternalFilesDir(null), "pipeline.log").delete(); } catch (Throwable ignored) {}
            if (ShizukuExec.ready()) {
                new Thread(() -> ShizukuExec.run("rm -f /data/local/tmp/*.out /data/local/tmp/pipeline.log 2>/dev/null")).start();
            }
            append("[log] 日志已清空");
        });

        refreshStatus();
    }

    private Button btn(String text) {
        Button b = new Button(this);
        b.setText(text);
        b.setAllCaps(false);
        return b;
    }

    // ================= 状态栏 =================
    private void refreshStatus() {
        boolean binder;
        try { binder = Shizuku.pingBinder(); } catch (Throwable t) { binder = false; }
        boolean granted = false;
        if (binder) {
            try { granted = Shizuku.checkSelfPermission() == PackageManager.PERMISSION_GRANTED; } catch (Throwable ignored) {}
        }
        final boolean g = granted;
        String line1 = "Shizuku: " + (binder ? (g ? "已连接" : "未授权") : "未运行");
        if (!g) {
            statusView.setText(line1 + "\nKSU / 模块 / Vector: 需要先连上 Shizuku\n（点状态栏可刷新）");
            return;
        }
        statusView.setText(line1 + "\nKSU / 模块 / Vector: 读取中…");
        final boolean bnd = binder;
        new Thread(() -> {
            String s = ShizukuExec.run(
                    "echo ksu=$(grep -c kernelsu /proc/modules 2>/dev/null)" +
                    "; echo mods=$(ls /data/adb/modules 2>/dev/null | tr '\\n' ',')" +
                    "; SS=$(pidof system_server); echo ss_so=$(grep -c zygisk_vector/zygisk /proc/$SS/maps 2>/dev/null)");
            String ksu = pick(s, "ksu=");
            String mods = pick(s, "mods=");
            String ssSo = pick(s, "ss_so=");
            int nMod = 0;
            if (mods != null) for (String m : mods.split(",")) if (!m.isEmpty()) nMod++;
            String vec = "未注入";
            try { if (ssSo != null && Integer.parseInt(ssSo.trim()) >= 3) vec = "已注入"; } catch (Throwable ignored) {}
            String txt = (bnd ? "Shizuku: 已连接" : "Shizuku: 未运行")
                    + "\nKSU: " + ("0".equals(ksu == null ? "" : ksu.trim()) ? "未加载" : "已加载")
                    + "\n模块: " + (nMod >= 3 ? "已装 (" + nMod + " 个)" : nMod == 0 ? "未装" : "部分 (" + nMod + " 个)")
                    + "\nVector: " + vec + (ssSo == null ? "" : " (ss_so=" + ssSo.trim() + ")")
                    + "\n（点状态栏刷新）";
            ui.post(() -> statusView.setText(txt));
        }, "ne5s-status").start();
    }

    private static String pick(String s, String key) {
        if (s == null) return null;
        int i = s.indexOf(key);
        if (i < 0) return null;
        int j = i + key.length();
        int k = s.indexOf('\n', j);
        if (k < 0) k = s.length();
        return s.substring(j, k).trim();
    }

    // ================= 安装三件套 =================
    private void pickApk() {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < APKS.length; i++) {
            String v = installedVersion(APKS[i][2]);
            sb.append(APK_LABEL[i]).append(v == null ? "\n   [未安装]" : "\n   已装 v" + v).append("\n\n");
        }
        new AlertDialog.Builder(this)
                .setTitle("选择要安装的 APK")
                .setMessage(sb.toString().trim())
                .setItems(APK_LABEL, (d, which) -> installApk(which))
                .setNegativeButton("取消", null)
                .show();
    }

    private void installApk(int idx) {
        new Thread(() -> {
            try {
                String[] a = APKS[idx];
                File dir = new File(getExternalFilesDir(null), "apk");
                if (!dir.exists() && !dir.mkdirs()) throw new Exception("mkdir failed");
                File dst = new File(dir, a[1]);
                append("[install] 导出 " + a[0] + " -> " + dst.getName() + " (" + (dst.length() / 1024 / 1024) + " MB)");
                try (InputStream in = getAssets().open(a[0]);
                     FileOutputStream fo = new FileOutputStream(dst)) {
                    byte[] buf = new byte[65536];
                    int r;
                    while ((r = in.read(buf)) > 0) fo.write(buf, 0, r);
                }
                append("[install] 导出完成 " + dst.length() + " B，调系统安装器…");
                ui.post(() -> launchInstaller(dst));
            } catch (Throwable t) {
                append("[install] 失败: " + t);
            }
        }, "ne5s-install").start();
    }

    private void launchInstaller(File apk) {
        try {
            Uri uri = ApkProvider.uriFor(apk);
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setDataAndType(uri, "application/vnd.android.package-archive");
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(i);
            append("[install] 已拉起安装器：屏幕点「继续安装」");
        } catch (Throwable t) {
            append("[install] 拉起安装器失败: " + t);
        }
    }

    private String installedVersion(String pkg) {
        try {
            PackageInfo pi = getPackageManager().getPackageInfo(pkg, 0);
            return pi.versionName + " (" + pi.getLongVersionCode() + ")";
        } catch (Throwable t) {
            return null;
        }
    }

    // ================= 检查 / 自检 =================
    private void check() {
        new Thread(() -> {
            boolean alive;
            try { alive = Shizuku.pingBinder(); } catch (Throwable t) { alive = false; }
            append("[perm] binder=" + alive);
            if (!alive) {
                append("[perm] Shizuku server 未运行：打开 Shizuku 管理器点「启动」");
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
        }, "ne5s-check").start();
    }

    private void selfCheck() {
        if (!ShizukuExec.ready()) { append("[self] Shizuku 未连接：先点 2"); return; }
        new Thread(() -> {
            append("=== 环境自检 ===");
            append(ShizukuExec.run("id; getenforce; uname -s; echo ksu=$(grep -c kernelsu /proc/modules)"));
            append(ShizukuExec.run("echo ss=$(pidof system_server) zy=$(pidof zygote64) lspd=$(pidof lspd)"));
            append(ShizukuExec.run("SS=$(pidof system_server); [ -n \"$SS\" ] && echo ss_so=$(grep -c zygisk_vector/zygisk /proc/$SS/maps) ss_libz=$(grep -c libzygisk /proc/$SS/maps)"));
            append(ShizukuExec.run("ls /data/adb/modules 2>/dev/null"));
            refreshStatus();
        }, "ne5s-self").start();
    }

    // ================= 日志 =================
    private void restoreLog() {
        try {
            File f = new File(getExternalFilesDir(null), "pipeline.log");
            if (f.exists() && f.length() > 0) {
                RandomAccessFile raf = new RandomAccessFile(f, "r");
                long start = Math.max(0, raf.length() - 16000);
                raf.seek(start);
                byte[] buf = new byte[(int) (raf.length() - start)];
                raf.readFully(buf);
                raf.close();
                logView.setText("[上次运行日志]\n" + new String(buf, "UTF-8"));
            }
        } catch (Throwable ignored) {}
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

    /** 点击按钮后焦点会跳到 TextView 导致 ScrollView 回顶部，这里强制回到底部 */
    private void scrollToBottom(int delayMs) {
        if (scrollView == null) return;
        if (delayMs <= 0) {
            scrollView.post(() -> scrollView.fullScroll(View.FOCUS_DOWN));
        } else {
            scrollView.postDelayed(() -> scrollView.fullScroll(View.FOCUS_DOWN), delayMs);
        }
    }
}

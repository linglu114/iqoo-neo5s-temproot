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
    private TextView tipView;
    private ScrollView scrollView;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private static final int REQ = 1001;

    private Button b1, b2, b3, b4, b5, b6, b7, b8, b9;

    private Pipeline pipe;

    /** 三个内置 APK：assets 名 -> 导出后的文件名 / 包名 */
    private static final String[][] APKS = {
            {"shizuku.apk",        "shizuku-13.5.4.apk", "moe.shizuku.privileged.api"},
            {"ksu-manager.apk",    "KernelSU-Next.apk",  "com.rifsxd.ksunext"},
            {"vector-manager.apk", "Vector-manager.apk", "org.matrix.vector.manager"},
    };
    private static final String[] APK_NAME = {"Shizuku 13.5.4", "KSU 管理器", "Vector 管理器"};

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        pipe = new Pipeline(this, this::append);

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(20, 20, 20, 20);

        statusView = new TextView(this);
        statusView.setTextSize(11);
        statusView.setPadding(8, 8, 8, 8);
        statusView.setText("状态读取中…（点这里刷新）");
        statusView.setOnClickListener(v -> refreshStatus());

        // 常驻提示：段 A 的注入阶段一定会重启一次 zygote（实测一次），用户第一次看到屏幕闪/App 消失
        // 很容易误以为崩溃，所以把这句话放在最显眼的位置，并写进段 A 的确认框与日志。
        tipView = new TextView(this);
        tipView.setTextSize(10);
        tipView.setPadding(8, 4, 8, 4);
        tipView.setText("提示：段 A 走到注入阶段会让 zygote 重启一次（屏幕闪一下、本 App 自动退出）。" +
                "这是正常流程、不是崩溃，也不会重启整台手机。等 2-3 分钟后重开本 App 点「7. 段 B」。");

        b1 = btn("");
        b2 = btn("");
        b3 = btn("");
        b4 = btn("4. 检查 Shizuku（授权 + shell 域）");
        b5 = btn("5. 环境自检");
        b6 = btn("6. 段 A：打靶 → KSU → 模块 → 注入（注入时重启 zygote 一次）");
        b7 = btn("7. 段 B：自检（Vector 是否注入）");
        b8 = btn("8. 崩溃后修复（注入时同样重启 zygote 一次）");
        b9 = btn("9. 清空日志");

        logView = new TextView(this);
        logView.setTextSize(11);
        logView.setTextIsSelectable(true);

        scrollView = new ScrollView(this);
        scrollView.addView(logView);

        root.addView(statusView);
        root.addView(tipView);
        for (Button b : new Button[]{b1, b2, b3, b4, b5, b6, b7, b8, b9}) root.addView(b);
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

        b1.setOnClickListener(v -> { scrollToBottom(150); installApk(0); });
        b2.setOnClickListener(v -> { scrollToBottom(150); installApk(1); });
        b3.setOnClickListener(v -> { scrollToBottom(150); installApk(2); });
        b4.setOnClickListener(v -> { scrollToBottom(150); check(); });
        b5.setOnClickListener(v -> { scrollToBottom(150); selfCheck(); });

        b6.setOnClickListener(v -> {
            scrollToBottom(150);
            if (!ShizukuExec.ready()) { append("[pipe] Shizuku 未连接：先点 4"); return; }
            confirm("段 A：打靶 → KSU → 模块 → 注入",
                    "会做：打一枪 GhostLock 拿 root → 加载 KSU → 装 3 个模块（幂等）→ 起 zygiskd → 起 lspd → kill zygote64。\n\n" +
                    "⚠ 开始前会先校验机型/固件/内核/Android 版本（V2154A/PD2154 · PD2154_A_9.9.2 · 5.4.281-qgki-g00caa393cdd5 · SDK 34）；对不上会直接中止，不会打靶。\n\n" +
                    "⚠ 一次开机只能打一枪。如果本 boot 已经打过（KSU 已在 /proc/modules 里），请改用「8. 崩溃后修复」。\n\n" +
                    "⚠ 走到注入阶段会让 zygote 重启一次：屏幕闪一下、本 App 自动退出。\n" +
                    "这是正常流程，不是崩溃；整台手机不会重启（boot_id 不变）。\n\n" +
                    "等 2-3 分钟后重开本 App 点「7. 段 B」看结果。",
                    () -> { b6.setEnabled(false); pipe.runAAsync(); });
        });

        b7.setOnClickListener(v -> {
            scrollToBottom(150);
            b7.setEnabled(false);
            pipe.runBAsync();
        });

        b8.setOnClickListener(v -> {
            scrollToBottom(150);
            if (!ShizukuExec.ready()) { append("[pipe] Shizuku 未连接：先点 4"); return; }
            confirm("崩溃后修复（不重新打靶）",
                    "适用：手机界面突然重启/卡一下（system_server 或 zygote 软重启），KSU 还在但 Vector 失效。\n\n" +
                    "会做：清掉死掉的 zn-daemon / lspd → 重新起 daemon → 等 nsdaemon → 起 lspd → kill zygote64。\n" +
                    "前提：本 boot 已经打过靶（KSU 已加载）+ 模块已装（段 A 装过）。\n\n" +
                    "⚠ 同样会重启 zygote 一次：屏幕闪一下、本 App 退出，属正常。\n" +
                    "等 1-2 分钟后重开点「7. 段 B」。",
                    () -> { b8.setEnabled(false); pipe.runRecoverAsync(); });
        });

        b9.setOnClickListener(v -> {
            logView.setText("");
            scrollToBottom(150);
            try { new File(getExternalFilesDir(null), "pipeline.log").delete(); } catch (Throwable ignored) {}
            if (ShizukuExec.ready()) {
                new Thread(() -> ShizukuExec.run("rm -f /data/local/tmp/*.out /data/local/tmp/pipeline.log 2>/dev/null")).start();
            }
            append("[log] 日志已清空");
        });

        refreshInstallLabels();
        refreshStatus();
    }

    @Override
    protected void onResume() {
        super.onResume();
        refreshInstallLabels();
    }

    private Button btn(String text) {
        Button b = new Button(this);
        b.setText(text);
        b.setAllCaps(false);
        return b;
    }

    private void confirm(String title, String msg, Runnable ok) {
        new AlertDialog.Builder(this)
                .setTitle(title)
                .setMessage(msg)
                .setPositiveButton("执行", (d, w) -> ok.run())
                .setNegativeButton("取消", null)
                .show();
    }

    // ================= 安装 =================
    private void refreshInstallLabels() {
        b1.setText("1. 安装 " + APK_NAME[0] + suffix(0));
        b2.setText("2. 安装 " + APK_NAME[1] + suffix(1));
        b3.setText("3. 安装 " + APK_NAME[2] + suffix(2));
    }

    private String suffix(int i) {
        String v = installedVersion(APKS[i][2]);
        return v == null ? "（未装，点我）" : "（已装 " + shortVer(v) + "，点我重装）";
    }

    private static String shortVer(String v) {
        int sp = v.indexOf(' ');
        return sp > 0 ? v.substring(0, sp) : v;
    }

    /**
     * 注意：Android 11+ 有包可见性限制，getPackageInfo 对未在 <queries> 里声明的包会抛
     * NameNotFoundException。三个包名都已在 AndroidManifest.xml 的 <queries> 里声明。
     */
    private String installedVersion(String pkg) {
        try {
            PackageInfo pi = getPackageManager().getPackageInfo(pkg, 0);
            return pi.versionName + " (" + pi.getLongVersionCode() + ")";
        } catch (Throwable t) {
            return null;
        }
    }

    private void installApk(int idx) {
        final String[] a = APKS[idx];
        new Thread(() -> {
            try {
                File dir = new File(getExternalFilesDir(null), "apk");
                if (!dir.exists() && !dir.mkdirs()) throw new Exception("mkdir failed");
                File dst = new File(dir, a[1]);
                append("[install] 导出 " + a[0] + " -> " + dst.getName());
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
            append("[install] 已拉起安装器 → 屏幕点「继续安装」");
        } catch (Throwable t) {
            append("[install] 拉起安装器失败: " + t);
        }
    }

    // ================= 状态栏 =================
    private void refreshStatus() {
        boolean binder;
        try { binder = Shizuku.pingBinder(); } catch (Throwable t) { binder = false; }
        boolean granted = false;
        if (binder) {
            try { granted = Shizuku.checkSelfPermission() == PackageManager.PERMISSION_GRANTED; } catch (Throwable ignored) {}
        }
        if (!binder) {
            statusView.setText("Shizuku: 未运行\n→ 打开 Shizuku 管理器点「启动」\n→ 回来点这里刷新");
            return;
        }
        if (!granted) {
            statusView.setText("Shizuku: 已运行但未授权\n→ 点「4. 检查 Shizuku」授权");
            return;
        }
        statusView.setText("Shizuku: 已连接（读状态中…）");
        new Thread(() -> {
            String raw = pipe.probe();
            String txt = render(raw);
            ui.post(() -> statusView.setText(txt));
        }, "ne5s-status").start();
    }

    private String render(String raw) {
        String who   = pick(raw, "who=");
        String ksu   = pick(raw, "ksu=");
        String mods  = pick(raw, "mods=");
        String ssSo  = pick(raw, "ss_so=");
        String ssLib = pick(raw, "ss_libz=");
        String lspd  = pick(raw, "lspd=");
        String zn    = pick(raw, "zn=");
        String nsd   = pick(raw, "nsdaemon=");

        int nMod = 0;
        StringBuilder modNames = new StringBuilder();
        if (mods != null && !mods.isEmpty()) {
            for (String m : mods.split(",")) {
                m = m.trim();
                if (m.isEmpty()) continue;
                nMod++;
                if (modNames.length() > 0) modNames.append(',');
                modNames.append(m);
            }
        }
        boolean ksuOn = ksu != null && !ksu.isEmpty() && !"0".equals(ksu.trim());
        int so = -1;
        try { so = Integer.parseInt((ssSo == null ? "" : ssSo).trim()); } catch (Throwable ignored) {}
        boolean vec = so >= 3;
        boolean hasRoot = "0".equals(who == null ? "" : who.trim());

        StringBuilder sb = new StringBuilder();
        sb.append("Shizuku: 已连接");
        sb.append(hasRoot ? "  |  root: ✅" : (ksuOn ? "  |  root: ❌(su 不可用)" : "  |  root: ❌(未打靶)"));
        sb.append("\nKSU: ").append(ksuOn ? "已加载" : (hasRoot ? "未加载" : "未加载（先点 6 段 A）"));
        sb.append("\n模块: ").append(nMod == 0 ? "未装" : (nMod + " 个 (" + modNames + ")"));
        String soTxt = so < 0 ? "?" : String.valueOf(so);
        sb.append("\nVector: ").append(vec ? "已注入" : "未注入").append(" (ss_so=").append(soTxt).append(")");
        sb.append("\n进程: lspd=").append(empty(lspd) ? "✗" : lspd)
          .append(" zn=").append(empty(zn) ? "0" : zn)
          .append(" nsd=").append(empty(nsd) ? "0" : nsd);
        sb.append("\n（点这里刷新）");
        return sb.toString();
    }

    private static boolean empty(String s) { return s == null || s.trim().isEmpty(); }

    /** 取 key= 后到行尾的值；行内没有内容时返回空串（不是 null） */
    private static String pick(String s, String key) {
        if (s == null) return null;
        int i = s.indexOf(key);
        if (i < 0) return null;
        int j = i + key.length();
        int k = s.indexOf('\n', j);
        if (k < 0) k = s.length();
        return s.substring(j, k).trim();
    }

    // ================= 检查 / 自检 =================
    private void check() {
        new Thread(() -> {
            boolean alive;
            try { alive = Shizuku.pingBinder(); } catch (Throwable t) { alive = false; }
            append("[perm] binder=" + alive);
            if (!alive) {
                append("[perm] Shizuku server 未运行：打开 Shizuku 管理器点「启动」");
                ui.post(this::refreshStatus);
                return;
            }
            append("[perm] version=" + tryVersion() + " clientUid=" + safeClientUid());
            if (Shizuku.checkSelfPermission() != PackageManager.PERMISSION_GRANTED) {
                append("[perm] requesting...");
                ui.post(() -> Shizuku.requestPermission(REQ));
                return;
            }
            append("[perm] already granted");
            append("[svc] serverUid=" + ShizukuExec.serverUid() + " selinux=" + ShizukuExec.selinux());
            append("[svc] probe=" + ShizukuExec.run("echo __ok__; id -u"));
            // shell 域能否 su：这是「崩溃后修复」「状态探测」能工作的前提
            append("[svc] su 测试: " + ShizukuExec.run("su -c 'id -u' 2>&1 || echo NO_SU"));
            ui.post(this::refreshStatus);
        }, "ne5s-check").start();
    }

    private void selfCheck() {
        if (!ShizukuExec.ready()) { append("[self] Shizuku 未连接：先点 4"); return; }
        new Thread(() -> {
            append("=== 环境自检 ===");
            append(ShizukuExec.run("id; getenforce; uname -s; echo ksu=$(grep -c kernelsu /proc/modules)"));
            append(ShizukuExec.run("echo ss=$(pidof system_server) zy=$(pidof zygote64) lspd=$(pidof lspd)"));
            append(ShizukuExec.run("su -c 'sh /data/local/tmp/probe.sh' 2>&1 || echo '[no su]'"));
            ui.post(this::refreshStatus);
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

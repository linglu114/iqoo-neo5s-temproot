package com.ne5s.toolbox;

import android.app.Activity;
import android.os.Build;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * 两段式流水线（kill zygote 唯一注入窗口，所以必须拆开）：
 *   段 A  runAAsync —— 打靶 + KSU + fixuts + zygiskd + 起 injector + kill zygote64。
 *                       App 会随 zygote 一起被杀，所以段 A 的收尾（起 lspd、等 ss 二次重启、
 *                       自检）交给 injector.sh —— 它 setsid 脱离 App 独立跑，用 root 把结果写到
 *                       files/inject_result.txt（同时写 /data/local/tmp/inject_result.txt）。
 *   段 B  runBAsync —— 只读 inject_result.txt 做判定，不需要 Shizuku、不需要 App 拿 root。
 *
 * 为什么段 B 不自己跑命令：kill zygote 会连带杀掉 shizuku_server，App 已无 shell/root 通道；
 * 而 App 域连 /system/bin/su 都看不到（su 只在 shell 域的 mount namespace 里）。
 */
public class Pipeline {
    public interface Sink { void log(String s); }

    // 需要投放 /data/local/tmp 的设备端资产（打靶链 + 首次部署要用的模块包）
    private static final String[] NAMES = {
            "perfips", "pr", "absmod", "kernelsu_prod.ko", "fixuts_dev.ko",
            "post.sh", "injector.sh", "vector_daemon_nomount.sh", "chk3.sh", "probe.sh", "recover.sh", "ctrl.txt",
            "ksud", "meta-overlayfs.zip", "zygisknext.zip", "v21.zip",
            // 下面三个只用于「安装三件套」按钮，不投放进 /data/local/tmp
            "shizuku.apk", "ksu-manager.apk", "vector-manager.apk"
    };
    private static final String CP_LIST =
            "perfips pr absmod kernelsu_prod.ko fixuts_dev.ko post.sh injector.sh vector_daemon_nomount.sh chk3.sh probe.sh recover.sh ctrl.txt " +
            "ksud meta-overlayfs.zip zygisknext.zip v21.zip";
    private static final String CHMOD_LIST =
            "/data/local/tmp/perfips /data/local/tmp/pr /data/local/tmp/absmod " +
            "/data/local/tmp/post.sh /data/local/tmp/injector.sh /data/local/tmp/vector_daemon_nomount.sh /data/local/tmp/chk3.sh " +
            "/data/local/tmp/probe.sh /data/local/tmp/recover.sh /data/local/tmp/ksud";

    private static final long TEXT = 0xffffffc010080000L;
    private static final long ETEXT = 0xffffffc0115a0000L;
    private static final long STEP = 0x200000L;

    private final Activity act;
    private final Sink sink;
    private final File extDir;
    private volatile boolean aborted = false;

    public Pipeline(Activity a, Sink sink) {
        this.act = a; this.sink = sink;
        this.extDir = new File(a.getExternalFilesDir(null), "bin");
    }

    public void abort() { aborted = true; }

    // ================= 段 A =================
    public void runAAsync() {
        new Thread(this::runA, "ne5s-stageA").start();
    }

    private void runA() {
        long t0 = System.currentTimeMillis();
        try {
            try { new File(act.getExternalFilesDir(null), "pipeline.log").delete(); } catch (Throwable ignored) {}
            log("=== 段 A 开始（打靶 → KSU → 模块 → zygiskd → lspd → 注入）===");
            log("    流程内会让 zygote 重启一次（注入的唯一窗口）：屏幕闪一下、本 App 退出，属正常。");

            // ★ 2026-12-04：段 A 之前先核对系统信息。ctrl.txt 里的符号地址与打靶几何只对
            //   「V2154A/PD2154 + PD2154_A_9.9.2 + 5.4.281-qgki-g00caa393cdd5」这一套成立，
            //   换机型/固件/内核继续跑不是打不中就是卡死 —— 对不上直接中止，不提供绕过。
            List<String> mismatch = sysCheck();
            if (!mismatch.isEmpty()) {
                log("❌ 系统信息和本工具不匹配，段 A 不继续执行：");
                for (String m : mismatch) log("   - " + m);
                log("   期望：V2154A / PD2154 · PD2154_A_9.9.2 · 5.4.281-qgki-g00caa393cdd5 · Android 14 (SDK 34)");
                log("   实测：" + Build.MODEL + " / " + Build.DEVICE + " · " + Build.DISPLAY
                        + " · " + kernelRelease() + " · Android " + Build.VERSION.RELEASE + " (SDK " + Build.VERSION.SDK_INT + ")");
                log("   本工具只对上表这一套组合验证过，为免卡死已中止；换机请勿继续。");
                log("=== 段 A 结束（系统信息不匹配，未打靶）===");
                return;
            }
            log("[pre] 系统信息校验通过：" + Build.MODEL + " / " + Build.DEVICE + " · " + Build.DISPLAY + " · " + kernelRelease());

            // ★ 2026-12-04：本 boot 已经加载过 kernelsu 就绝不能再打靶 —— 必须排在采样之前。
            //   /proc/modules 是比 last_boot_id 更硬的证据（模块只在 init_module 成功后出现）。
            int ksuLoaded = toInt(sh("grep -c kernelsu /proc/modules"));
            if (ksuLoaded > 0) {
                log("❌ 本 boot 已经打过一枪（/proc/modules 有 kernelsu），拒绝再次打靶。");
                log("   同一 boot 第二次 init_module 会 File exists，且相 0 的 punch 只对首次有效；");
                log("   继续跑不是卡死就是半截状态。请整机重启（关机再开），boot_id 变了再点段 A。");
                log("   若要重建注入而不打靶，请用「8. 崩溃后修复」。");
                log("=== 段 A 结束（本 boot 已加载 KSU，未打靶）===");
                return;
            }

            // 先清掉上一次的自检结果，避免段 B 读到旧数据
            File stale = new File(act.getExternalFilesDir(null), "inject_result.txt");
            if (stale.exists() && !stale.delete()) log("[warn] 旧 inject_result.txt 删不掉");
            prep();

            log("[2/5] perfips 采样（约 1-2 分钟）");
            log(sh("rm -f /data/local/tmp/ips.txt; timeout 180 /data/local/tmp/perfips 15 173 > /data/local/tmp/ips.txt 2>/dev/null; " +
                    "wc -l < /data/local/tmp/ips.txt; head -2 /data/local/tmp/ips.txt"));

            log("[3/5] 抽样并计算 slide");
            String sample = sh("awk 'NR%8==0' /data/local/tmp/ips.txt | head -15000");
            String slide = computeSlide(sample);
            if (slide == null) {
                log("NOSLIDE => 中止（不猜，不写 boot 闸门）");
                return;
            }
            log("SLIDE = +" + slide);

            // ★ 一次开机一枪：同一 boot 内第二次打靶必卡死（相 0 的 punch 只对首次有效）。
            // 用 boot_id 做闸门，宁可拒绝也不要让设备卡死。
            // ★ 2026-12-04 修：sh() 的返回值末尾带 "\n[rc=N]"，直接 trim 后与文件内容永不相等，
            //   这道闸门此前从未真正生效过（2026-12-04 02:17 实测第二个枪打进去了）。必须取首行。
            String bootId = firstLine(sh("cat /proc/sys/kernel/random/boot_id"));
            File bootFile = new File(act.getExternalFilesDir(null), "last_boot_id");
            String lastBoot = "";
            try { lastBoot = readText(bootFile).trim(); } catch (Throwable ignored) {}
            log("[shot] boot_id=" + bootId + " 上次打靶 boot=" + (lastBoot.isEmpty() ? "(无)" : lastBoot));
            if (!bootId.isEmpty() && bootId.equals(lastBoot)) {
                log("❌ 本 boot 已经打过一枪，拒绝再次打靶。");
                log("   同一 boot 第二次打靶必卡死（rtmutex 的 punch 只对首次有效）。");
                log("   请整机重启（关机再开），boot_id 变了再点段 A。");
                return;
            }

            log("[4/5] 打靶（成功后自动进入 post 链，约 2-4 分钟）");
            try {
                try (java.io.FileOutputStream fo = new java.io.FileOutputStream(bootFile)) {
                    fo.write(bootId.getBytes("UTF-8"));
                }
            } catch (Throwable ignored) {}
            // ★ 2026-12-02 改动：pr 改成【后台启动】。
            // 旧版 sh("timeout 900 pr ...") 是同步阻塞（ShizukuExec 里 waitFor），
            // pr 一旦在链内部卡住，App 就永久停在 [4/5]，UI 上看起来就是「卡死」，
            // 而且 109 行往后的 [5/5] 轮询永远跑不到。改成后台 + 主动轮询后：
            //   - App 每 5s 自己查状态，能在 UI 上实时反馈；
            //   - watchdog 每 2s 落一行 tick.log，即使 App 被杀也留证据。
            log("[4/5] 后台启动 pr（不再阻塞等待）");
            try {
                try (java.io.FileOutputStream fo = new java.io.FileOutputStream(bootFile)) {
                    fo.write(bootId.getBytes("UTF-8"));
                }
            } catch (Throwable ignored) {}
            String launch = sh("cd /data/local/tmp && rm -f /data/local/tmp/tick.log /data/local/tmp/post_started" +
                    " && nohup setsid /data/local/tmp/pr " + slide +
                    " hammer hijack shape2 sen victim shell ph2=0 ncopy5 shots=25 maxr=8 nph=7 rounds=200 wcpu=6 mcpu=0 kids post=/data/local/tmp/post.sh" +
                    " >/dev/null 2>&1 </dev/null & echo pr_pid=$!");
            log("      " + launch.trim());
            // watchdog：每 2s 一行，最多 15 分钟。pr=存活 / ksu=模块数 / mark=post.sh 启动标记 / out=post 输出字节
            sh("nohup setsid /system/bin/sh -c 'for i in $(seq 1 450); do echo \"$(date +%T) pr=$(pidof pr) ksu=$(grep -c kernelsu /proc/modules) mark=$(test -f /data/local/tmp/post_started && echo 1 || echo 0) out=$(wc -c < /data/local/tmp/post_prod2.out 2>/dev/null || echo -)\" >> /data/local/tmp/tick.log; sleep 2; done' >/dev/null 2>&1 </dev/null & echo wd=$!");

            log("[5/5] 轮询：pr 是否存活 / KSU 是否加载 / post.sh 是否启动");
            log("      注意：kill zygote 的瞬间本 App 会被系统杀掉，这是设计行为。");
            String lastTail = "";
            int waited = 0;
            while (!aborted && waited < 900) {
                sleep(5000);
                waited += 5;
                String outTail = sh("tail -20 /data/local/tmp/post_prod2.out 2>/dev/null");
                String st = sh("echo __PR__; pidof pr || true; echo __KSU__; grep -c kernelsu /proc/modules; echo __END__");
                String prPid = between(st, "__PR__", "__KSU__").trim();
                int ksu = toInt(between(st, "__KSU__", "__END__").trim());
                if (!outTail.isEmpty() && !outTail.equals(lastTail)) {
                    lastTail = outTail;
                    log("[等待 " + waited + "s]\n" + tail(outTail, 1500));
                } else if (waited % 30 == 0) {
                    log("[等待 " + waited + "s] pr=" + (prPid.isEmpty() ? "已退出" : prPid) + " ksu=" + ksu + " tick=" + tail(sh("tail -3 /data/local/tmp/tick.log 2>/dev/null"), 300));
                }
                if (outTail.contains("POST-A DONE")) {
                    log("[5/5] post.sh 已输出 POST-A DONE（zn-daemon 已 detach 到 init）");
                    log("      由本 App 走 Shizuku(shell 域) 启动 injector —— kill zygote 由 injector 执行");
                    log("      " + sh("nohup setsid sh /data/local/tmp/injector.sh > /data/local/tmp/injector.out 2>&1 </dev/null & echo inj_pid=$!").trim());
                    sleep(3000);
                    log("      injector 进程数=" + sh("ps -A | grep -c '[i]njector.sh'").trim());
                    log("⚠ injector 会立刻 kill zygote64（本流程唯一一次重启），本 App 马上退出，属正常。");
                    log("   重启的是 zygote，不是整台手机（boot_id 不变，KSU 仍在）。约 2 分钟后重开点「7. 段 B」");
                    break;
                }
                if (outTail.contains("killing zygote64")) break; // 兼容旧版 post.sh
                if (prPid.isEmpty() && ksu < 1 && waited >= 60) {
                    log("❌ pr 进程已退出，但 KSU 没有加载（/proc/modules 无 kernelsu）。");
                    log("   ⇒ 打靶链在「拿到 uid=0 → 执行 post.sh」这一步断了。");
                    log("   看 /data/local/tmp/post_started 是否存在，以及 /data/local/tmp/tick.log 的最后一秒。");
                    break;
                }
                if (prPid.isEmpty() && outTail.contains("[DONE]")) {
                    log("⚠ pr 已打印 [DONE] 但 post.sh 没有产出（post_started 不存在或 post_prod2.out 为空）");
                    log("   ⇒ 卡点在 pr 的 post 交接处，已加 marker 供下次两分法定位。");
                    break;
                }
            }
            log("=== 段 A 结束。约 2 分钟后重开 App 点「7. 段 B」读 inject_result.txt 自检 ===");
            log("=== 段 A 用时 " + ((System.currentTimeMillis() - t0) / 1000) + "s ===");
        } catch (Throwable t) {
            log("FATAL " + t);
        }
    }


    // ================= 崩溃后修复（不重新打靶）=================
    /**
     * system_server / zygote 软重启之后，KSU 模块还在内存里（/proc/modules 有 kernelsu），
     * 但 zn-daemon、lspd 都被 processgroup 连带杀掉了，于是 zygote 不再注入、Vector 失效。
     * recover.sh 只重建守护进程 + 重新 kill zygote，不需要也没有资格再打一枪。
     */
    public void runRecoverAsync() {
        new Thread(this::runRecover, "ne5s-recover").start();
    }

    private void runRecover() {
        long t0 = System.currentTimeMillis();
        try {
            try { new File(act.getExternalFilesDir(null), "pipeline.log").delete(); } catch (Throwable ignored) {}
            File stale = new File(act.getExternalFilesDir(null), "inject_result.txt");
            if (stale.exists()) stale.delete();
            log("=== 崩溃后修复（KSU 必须已加载；不重新打靶）===");
            prep();
            // 双保险：外层 su 后台化（sh 立即返回，不必等 kill zygote 把链路打断），
            // 内层 setsid（recover.sh 脱离 su 的会话，zygote 重启时不被 processgroup 连带清掉）。
            String r = sh("su -c 'setsid /system/bin/sh /data/local/tmp/recover.sh' >/dev/null 2>&1 </dev/null & echo started");
            log("[start] " + tail(r, 400));
            String last = "";
            for (int i = 1; i <= 120 && !aborted; i++) {
                String st = sh("tail -40 /data/local/tmp/recover.out 2>/dev/null; echo __END__");
                String body = st.replace("__END__", "").trim();
                if ((i == 1 || i % 5 == 0) && !body.equals(last)) { log("[等待 " + i + "s]\n" + tail(body, 800)); last = body; }
                if (body.contains("killing zygote64") || body.contains("RECOVER ABORT")) break;
                sleep(1000);
            }
            String fin = sh("tail -60 /data/local/tmp/recover.out 2>/dev/null");
            log("---- recover.out ----\n" + tail(fin, 1600));
            if (fin.contains("ABORT no_ksu")) {
                log("❌ 本 boot 还没打靶（KSU 未加载）：请先点「6. 段 A」");
            } else if (fin.contains("ABORT no_modules")) {
                log("❌ 模块目录不全：请先点「6. 段 A」（它会自动装模块）");
            } else if (fin.contains("ABORT no_daemon") || fin.contains("ABORT no_nsdaemon")) {
                log("❌ zn-daemon 没起来：看 recover.out 的 zn_via/zn_ctx 与 /data/local/tmp/zn_r.log；" +
                        "确认 getenforce=Enforcing 且 su 可用后重试");
            } else if (fin.contains("killing zygote64")) {
                log("=== 已发出 kill zygote64（本 App 若退出属正常）。重开后点「7. 段 B」自检 ===");
            } else {
                log("⏳ 还没到 kill zygote 那一步（总耗时约 1-2 分钟）。稍后点「7. 段 B」看结果。");
            }
            log("=== 崩溃后修复用时 " + ((System.currentTimeMillis() - t0) / 1000) + "s ===");
        } catch (Throwable t) {
            log("FATAL " + t);
        }
    }

    // ================= 状态探测（状态栏用）=================
    /**
     * 只读探测，返回 key=value 文本。必须走 root：
     *   /data/adb 是 0700 root，shell 域读不到 modules 目录；
     *   别人的 /proc/<pid>/maps 也要 root 才能读。
     * 没有 root 时自动退化为非 root 版本（解析端要容忍空值）。
     */
    public String probe() {
        try {
            if (!extDir.exists() && !extDir.mkdirs()) return "[probe] mkdir failed";
            File dst = new File(extDir, "probe.sh");
            try (InputStream in = act.getAssets().open("probe.sh");
                 FileOutputStream fo = new FileOutputStream(dst)) {
                byte[] b = new byte[8192];
                int r;
                while ((r = in.read(b)) > 0) fo.write(b, 0, r);
            }
            String ext = dst.getAbsolutePath();
            return sh("cp -f \"" + ext + "\" /data/local/tmp/probe.sh; chmod 755 /data/local/tmp/probe.sh; " +
                    "su -c 'sh /data/local/tmp/probe.sh' 2>/dev/null || sh /data/local/tmp/probe.sh");
        } catch (Throwable t) {
            return "[probe] " + t;
        }
    }

    // ================= 段 B（自检，只读）=================
    public void runBAsync() {
        new Thread(this::runB, "ne5s-stageB").start();
    }

    private void runB() {
        try {
            log("=== 段 B：自检（读 injector 落盘的结果；不需要 Shizuku、不需要 App 拿 root）===");
            // injector 是 setsid 脱离 App 的进程，本身在 shell 域、能用 su。
            // 它在注入流程结束后用 root 跑 chk3.sh，把 key=value 写到 App 的 external files 目录，
            // 段 B 只读这个文件 —— 彻底摆脱「kill zygote 顺带杀掉 shizuku_server」的死结。
            File res = new File(act.getExternalFilesDir(null), "inject_result.txt");
            if (!res.exists()) {
                log("⏳ 结果文件还不存在：files/inject_result.txt");
                log("   injector 在段 A 里 setsid 跑，要等 60s + 注入轮询，通常段 A 结束后 1–2 分钟才写盘。");
                log("   超过 3 分钟仍没有，说明 injector 没跑完（看 injector.out，需 adb/root）。");
                return;
            }
            long age = (System.currentTimeMillis() - res.lastModified()) / 1000;
            String dump = readText(res);
            log("[file] inject_result.txt (" + dump.length() + " B, " + age + "s ago)");
            log(dump);

            int ssSo = num(dump, "ss_so=");
            int ssZ  = num(dump, "ss_libz=");
            int zySo = num(dump, "zy_so=");
            int zyZ  = num(dump, "zy_libz=");
            int lp   = num(dump, "lspd=");
            log("---------------- 判定 ----------------");
            log("ss_so=" + ssSo + " ss_libz=" + ssZ + " | zy_so=" + zySo + " zy_libz=" + zyZ + " | lspd=" + lp);
            log("（判据：ss_so 是 system_server 里 zygisk_vector 模块 so 的段数，>=3 才算注入成功）");
            if (ssSo >= 3) {
                log("✅ 成功：system_server 已加载 zygisk_vector 模块 so（" + ssSo + " 段），Vector 框架生效");
                log("（段 A 里那一次 zygote 重启就是注入窗口，不是崩溃；本 boot 的 KSU 不受影响）");
            } else if (zySo >= 3) {
                log("⚠ zygote 有模块 so（" + zySo + " 段）但 system_server 没有 —— injector 里的 lspd 没能把 ss 顶掉重启。");
                log("   处理：重跑段 A（injector 会再试一轮），成功后 injector.out 会有 INJECT_OK。");
            } else {
                log("❌ zygote 里都没有模块 so —— zygote 没加载 libzygisk。");
                log("   处理：重跑段 A；重点看 post_prod2.out 的 nsdaemon ready 与 zygiskd ready 两行。");
            }
        } catch (Throwable t) {
            log("FATAL " + t);
        }
    }

    // ---------- 系统信息校验（2026-12-04）----------
    // 判据与 PC 端 ne5s.py 保持一致：EXPECT_DEVICE / EXPECT_MODEL / EXPECT_BUILD / EXPECT_KERNEL
    private static final String EXPECT_MODEL = "V2154A";
    private static final String EXPECT_DEVICE = "PD2154";
    private static final String EXPECT_BUILD = "PD2154_A_9.9.2";
    private static final String EXPECT_KERNEL = "5.4.281-qgki-g00caa393cdd5";

    /** sh() 的返回值末尾带 "\n[rc=N]"，做相等比较前必须取第一行。 */
    private static String firstLine(String s) {
        if (s == null) return "";
        int i = s.indexOf('\n');
        return (i < 0 ? s : s.substring(0, i)).trim();
    }

    /** 返回不匹配项；空列表=全部通过。 */
    private static List<String> sysCheck() {
        List<String> bad = new ArrayList<>();
        if (!EXPECT_DEVICE.equals(Build.DEVICE)) {
            bad.add("ro.product.device 应为 " + EXPECT_DEVICE + "，实际 " + Build.DEVICE);
        }
        if (!EXPECT_MODEL.equals(Build.MODEL)) {
            bad.add("ro.product.model 应为 " + EXPECT_MODEL + "，实际 " + Build.MODEL);
        }
        if (!EXPECT_BUILD.equals(Build.DISPLAY)) {
            bad.add("ro.build.display.id 应为 " + EXPECT_BUILD + "，实际 " + Build.DISPLAY);
        }
        String k = kernelRelease();
        if (!EXPECT_KERNEL.equals(k)) {
            bad.add("内核应为 " + EXPECT_KERNEL + "，实际 " + (k.isEmpty() ? "(读不到)" : k));
        }
        if (Build.VERSION.SDK_INT != 34) bad.add("Android SDK 应为 34，实际 " + Build.VERSION.SDK_INT);
        if (!"14".equals(Build.VERSION.RELEASE)) {
            bad.add("Android 版本应为 14，实际 " + Build.VERSION.RELEASE);
        }
        return bad;
    }

    /** 内核 release：优先 os.version，兜底 /system/bin/uname -r。 */
    private static String kernelRelease() {
        String v = System.getProperty("os.version");
        if (v != null && !v.trim().isEmpty()) return v.trim();
        BufferedReader br = null;
        try {
            Process p = new ProcessBuilder("/system/bin/uname", "-r").redirectErrorStream(true).start();
            br = new BufferedReader(new InputStreamReader(p.getInputStream()));
            String line = br.readLine();
            if (line != null) return line.trim();
        } catch (Throwable ignored) {
        } finally {
            if (br != null) try { br.close(); } catch (Throwable ignored) {}
        }
        return "";
    }

    /** 读 UTF-8 文本（injector 落盘的结果文件） */
    private static String readText(File f) throws Exception {
        byte[] buf = new byte[(int) Math.min(f.length() + 16, 1 << 20)];
        int n = 0, r;
        try (java.io.FileInputStream in = new java.io.FileInputStream(f)) {
            while (n < buf.length && (r = in.read(buf, n, buf.length - n)) > 0) n += r;
        }
        return new String(buf, 0, n, "UTF-8");
    }

    private static int num(String s, String key) {
        if (s == null) return -1;
        int i = s.indexOf(key);
        if (i < 0) return -1;
        int j = i + key.length();
        int k = j;
        while (k < s.length() && Character.isDigit(s.charAt(k))) k++;
        if (k == j) return -1;
        try { return Integer.parseInt(s.substring(j, k)); } catch (Throwable t) { return -1; }
    }

    /** 释放资产并投放到 /data/local/tmp */
    private void prep() throws Exception {
        log("[prep] 释放资产 -> " + extDir);
        extract();
        String ext = extDir.getAbsolutePath();
        log(sh("for f in " + CP_LIST + "; do cp -f \"" + ext + "/$f\" /data/local/tmp/$f; done; " +
                "chmod 755 " + CHMOD_LIST + "; " +
                "ls -l /data/local/tmp/perfips /data/local/tmp/pr /data/local/tmp/absmod " +
                "/data/local/tmp/kernelsu_prod.ko /data/local/tmp/post.sh /data/local/tmp/injector.sh /data/local/tmp/chk3.sh 2>&1"));
    }

    // ---------- assets ----------
    private void extract() throws Exception {
        if (!extDir.exists() && !extDir.mkdirs()) throw new Exception("mkdir " + extDir + " failed");
        for (String n : NAMES) {
            File dst = new File(extDir, n);
            // 一律覆盖：AssetInputStream.available() 不可靠，用大小比较判断会出现「APK 更新了但设备上还是旧脚本」
            try (InputStream in = act.getAssets().open(n);
                 FileOutputStream fo = new FileOutputStream(dst)) {
                byte[] b = new byte[65536];
                int r;
                while ((r = in.read(b)) > 0) fo.write(b, 0, r);
            }
            dst.setExecutable(true, false);
            dst.setReadable(true, false);
        }
    }

    // ---------- shell ----------
    private String sh(String cmd) {
        if (!ShizukuExec.ready()) return "[no service] Shizuku binder not ready";
        return ShizukuExec.run(cmd);
    }

    /**
     * 以 root 执行。Shizuku server 是 root 模式（serverUid=0）时 newProcess 本身就是 root，
     * 不需要 su；只有 shell 模式（2000）才走 su -c。不能盲目用 su：
     * KSU 的 sucompat 在 framework 软重启后可能暂时不可用（报 su: inaccessible or not found）。
     */
    private String rootExec(String cmd) {
        int uid = ShizukuExec.serverUid();
        if (uid == 0) return sh(cmd);
        return sh("su -c '" + cmd + "'");
    }

    /**
     * 直接在本进程里 fork su，完全不经过 Shizuku。
     * 依赖 KSU 的 sucompat（/system/bin/su → /data/adb/ksud）：
     *   - 首次会弹 KSU 授权框，用户点「允许」后写入 allowlist，之后不再问；
     *   - App 自己不需要 Shizuku server 活着，这正是 kill zygote 之后唯一还能用的 root 通道。
     */
    private String suDirect(String cmd, int timeoutSec) {
        Process p = null;
        try {
            // 必须用绝对路径：/system/bin/su 这个文件并不存在，
            // KSU 的 sucompat 是在 execve 钩子里把 "/system/bin/su" 改写成 /data/adb/ksud。
            // 若传裸 "su"，libc 会先按 PATH 逐个 stat，找不到就直接 ENOENT，根本进不到 execve 钩子。
            ProcessBuilder pb = new ProcessBuilder("/system/bin/su", "-c", cmd);
            pb.redirectErrorStream(true);
            p = pb.start();
            final Process fp = p;
            final java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
            Thread rd = new Thread(() -> {
                try (InputStream in = fp.getInputStream()) {
                    byte[] b = new byte[8192];
                    int n;
                    while ((n = in.read(b)) > 0) bos.write(b, 0, n);
                } catch (Throwable ignored) {}
            }, "ne5s-su-rd");
            rd.setDaemon(true);
            rd.start();
            boolean done = p.waitFor(timeoutSec, java.util.concurrent.TimeUnit.SECONDS);
            if (!done) { p.destroy(); return "[su] 超时 " + timeoutSec + "s（授权框可能没点）"; }
            rd.join(3000);
            return bos.toString("UTF-8") + "\n[rc=" + p.exitValue() + "]";
        } catch (Throwable t) {
            if (p != null) p.destroy();
            return "[su] 失败: " + t;
        }
    }

    private void log(String s) {
        sink.log(s);
        appendFile(s);
    }

    private void appendFile(String s) {
        try {
            File f = new File(act.getExternalFilesDir(null), "pipeline.log");
            java.io.FileWriter w = new java.io.FileWriter(f, true);
            w.write(s + "\n");
            w.close();
        } catch (Throwable ignored) {}
    }

    private static void sleep(long ms) {
        try { Thread.sleep(ms); } catch (InterruptedException ignored) {}
    }

    private static String tail(String s, int n) {
        if (s == null) return "";
        return s.length() <= n ? s : s.substring(s.length() - n);
    }

    /** 取 marker 与 end 之间的文本，任一侧缺失返回空串。 */
    private static String between(String s, String a, String b) {
        if (s == null) return "";
        int i = s.indexOf(a);
        if (i < 0) return "";
        i += a.length();
        int j = s.indexOf(b, i);
        return j < 0 ? "" : s.substring(i, j);
    }

    /** 宽容解析整数：取第一段连续数字，失败返回 0。 */
    private static int toInt(String s) {
        if (s == null) return 0;
        int i = 0;
        while (i < s.length() && !Character.isDigit(s.charAt(i))) i++;
        int j = i;
        while (j < s.length() && Character.isDigit(s.charAt(j))) j++;
        if (j <= i) return 0;
        try { return Integer.parseInt(s.substring(i, j)); } catch (Throwable t) { return 0; }
    }

    // ---------- slide ----------
    private String computeSlide(String sample) throws Exception {
        List<Long> ips = new ArrayList<>();
        for (String line : sample.split("\n")) {
            line = line.trim();
            if (line.isEmpty()) continue;
            String last = line.substring(line.lastIndexOf(' ') + 1);
            try {
                long v = Long.parseUnsignedLong(last, 16);
                if (v >= 0xffff000000000000L) ips.add(v);
            } catch (Throwable ignored) {}
        }
        if (ips.size() < 50) { log("样本太少 " + ips.size()); return null; }
        long[] a = new long[ips.size()];
        for (int i = 0; i < a.length; i++) a[i] = ips.get(i);
        Arrays.sort(a);

        int bestS = 0, bestE = 0, curS = 0;
        for (int i = 1; i <= a.length; i++) {
            if (i == a.length || a[i] - a[i - 1] > 0x400000L) {
                if (i - curS > bestE - bestS) { bestS = curS; bestE = i; }
                curS = i;
            }
        }
        long bigFirst = a[bestS], bigLast = a[bestE - 1];
        int bigN = bestE - bestS;

        long[][] win = loadWindows();
        long tot = 0;
        for (long[] w : win) tot += w[1];
        log(String.format("样本 %d（主簇 %d, [%x, %x]）；正对照窗口 %d 个合计 %#x 字节",
                a.length, bigN, bigFirst, bigLast, win.length, tot));

        long lo = ((bigLast - ETEXT) / STEP) * STEP - STEP * 6;
        long hi = ((bigFirst - TEXT) / STEP) * STEP + STEP * 6;
        List<long[]> res = new ArrayList<>();
        for (long s = lo; s <= hi; s += STEP) {
            int score = 0;
            for (long[] w : win) {
                long base = w[0] + s;
                score += countIn(a, base, base + w[1]);
            }
            res.add(new long[]{score, s});
        }
        res.sort((x, y) -> Long.compare(y[0], x[0]));
        log("扫了 " + res.size() + " 档 2MB slide; top3:");
        for (int i = 0; i < Math.min(3, res.size()); i++) {
            log(String.format("  slide=+%x 命中=%d", res.get(i)[1], res.get(i)[0]));
        }
        long best = res.get(0)[0];
        if (best < 3) { log("NOSLIDE 正对照太弱（最高 " + best + "）"); return null; }
        if (res.size() > 1 && res.get(1)[0] * 2 >= best) {
            log("NOSLIDE 第二名 " + res.get(1)[0] + " 与第一名 " + best + " 太接近");
            return null;
        }
        return Long.toHexString(res.get(0)[1]);
    }

    private long[][] loadWindows() throws Exception {
        List<long[]> out = new ArrayList<>();
        try (InputStream in = act.getAssets().open("ctrl.txt")) {
            byte[] b = new byte[in.available()];
            int off = 0, r;
            while (off < b.length && (r = in.read(b, off, b.length - off)) > 0) off += r;
            for (String line : new String(b, 0, off).split("\n")) {
                line = line.trim();
                if (line.isEmpty()) continue;
                String[] p = line.split("\\s+");
                out.add(new long[]{Long.parseUnsignedLong(p[0], 16), Long.parseLong(p[1], 16)});
            }
        }
        long[][] arr = new long[out.size()][];
        for (int i = 0; i < arr.length; i++) arr[i] = out.get(i);
        return arr;
    }

    private static int countIn(long[] a, long lo, long hi) {
        int loIdx = lowerBound(a, lo);
        int hiIdx = lowerBound(a, hi);
        return hiIdx - loIdx;
    }

    private static int lowerBound(long[] a, long v) {
        int l = 0, r = a.length;
        while (l < r) {
            int m = (l + r) >>> 1;
            if (a[m] < v) l = m + 1; else r = m;
        }
        return l;
    }
}
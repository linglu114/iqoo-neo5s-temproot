package com.ne5s.toolbox;

import android.os.IBinder;
import android.os.ParcelFileDescriptor;

import java.io.ByteArrayOutputStream;
import java.io.FileInputStream;
import java.io.InputStream;

import moe.shizuku.server.IRemoteProcess;
import moe.shizuku.server.IShizukuService;
import rikka.shizuku.Shizuku;

/**
 * 用 Shizuku server 的 IShizukuService.newProcess 直接执行命令。
 * 完全绕开 UserService（13.5.4 在 framework 重启后 getContentProviderExternal 返回 null，
 * 导致 starter 每次 provider is null 并 System.exit(1)）。
 */
public final class ShizukuExec {
    private ShizukuExec() {}

    public static IShizukuService service() throws Exception {
        IBinder b = Shizuku.getBinder();
        if (b == null) throw new IllegalStateException("Shizuku binder not ready");
        return IShizukuService.Stub.asInterface(b);
    }

    public static boolean ready() {
        try {
            return Shizuku.pingBinder() && Shizuku.getBinder() != null;
        } catch (Throwable t) {
            return false;
        }
    }

    /** server 进程的 uid：2000=shell 模式，0=root 模式 */
    public static int serverUid() {
        try {
            return service().getUid();
        } catch (Throwable t) {
            return -1;
        }
    }

    public static String selinux() {
        try {
            String s = service().getSELinuxContext();
            return s == null ? "?" : s;
        } catch (Throwable t) {
            return "?";
        }
    }

    public static String run(String cmd) {
        try {
            IShizukuService s = service();
            IRemoteProcess p = s.newProcess(new String[]{"/system/bin/sh", "-c", cmd + " 2>&1"}, null, null);
            InputStream in = new FileInputStream(p.getInputStream().getFileDescriptor());
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) bos.write(buf, 0, n);
            try { in.close(); } catch (Throwable ignored) {}
            int rc = p.waitFor();
            try { p.destroy(); } catch (Throwable ignored) {}
            return bos.toString("UTF-8") + "\n[rc=" + rc + "]";
        } catch (Throwable t) {
            return "[exec exception] " + t;
        }
    }

    /** 快速探活：能执行 echo 就算活着 */
    public static boolean alive() {
        String r = run("echo __ok__");
        return r != null && r.contains("__ok__");
    }
}

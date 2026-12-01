package com.ne5s.toolbox;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;

import java.io.File;
import java.io.FileNotFoundException;

/**
 * 把 assets 里的 APK 暴露给系统安装器。
 *
 * 为什么不用 Uri.fromFile：targetSdk >= 24 会抛 FileUriExposedException。
 * 为什么不引入 androidx.core.FileProvider：这个 APK 是手写构建的（javac + d8 + aapt2），
 * 没有 Gradle 依赖管理，多引一个库就多一份 aar 解包的麻烦，所以自己写一个最小的只读 provider。
 */
public class ApkProvider extends ContentProvider {
    public static final String AUTHORITY = "com.ne5s.toolbox.apk";

    public static Uri uriFor(File apk) {
        return Uri.parse("content://" + AUTHORITY + "/" + apk.getName());
    }

    @Override
    public boolean onCreate() {
        return true;
    }

    @Override
    public ParcelFileDescriptor openFile(Uri uri, String mode) throws FileNotFoundException {
        File dir = new File(getContext().getExternalFilesDir(null), "apk");
        File f = new File(dir, uri.getLastPathSegment());
        return ParcelFileDescriptor.open(f, ParcelFileDescriptor.MODE_READ_ONLY);
    }

    @Override public Cursor query(Uri u, String[] p, String s, String[] a, String o) { return null; }
    @Override public String getType(Uri u) { return "application/vnd.android.package-archive"; }
    @Override public Uri insert(Uri u, ContentValues v) { return null; }
    @Override public int delete(Uri u, String s, String[] a) { return 0; }
    @Override public int update(Uri u, ContentValues v, String s, String[] a) { return 0; }
}

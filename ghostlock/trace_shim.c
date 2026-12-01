#include <jni.h>

/* Shim for vivo's DynamicLoadDetectManager which calls Trace.endSection()
   during SystemClassLoader init in app_process (natives not registered). */
JNIEXPORT jlong JNICALL Java_android_os_Trace_nativeGetEnabledTags(JNIEnv *env, jclass clazz) {
    (void)env; (void)clazz;
    return (jlong)-1;
}
JNIEXPORT void JNICALL Java_android_os_Trace_nativeSetEnabledTags(JNIEnv *env, jclass clazz, jlong tags) {
    (void)env; (void)clazz; (void)tags;
}
JNIEXPORT void JNICALL Java_android_os_Trace_nativeTraceBegin(JNIEnv *env, jclass clazz, jlong tag, jstring name) {
    (void)env; (void)clazz; (void)tag; (void)name;
}
JNIEXPORT void JNICALL Java_android_os_Trace_nativeTraceEnd(JNIEnv *env, jclass clazz, jlong tag) {
    (void)env; (void)clazz; (void)tag;
}

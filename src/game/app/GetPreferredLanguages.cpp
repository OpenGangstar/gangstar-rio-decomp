// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

class _jclass;
class _jobject;
class _jstring;
struct _jmethodID;
struct _JNIEnv;

struct JNINativeInterface {
    void *unknown_000[6];
    _jclass *(*FindClass)(_JNIEnv *, const char *);
    void *unknown_01c[26];
    _jmethodID *(*GetMethodID)(_JNIEnv *, _jclass *, const char *, const char *);
    void *unknown_088[79];
    _jmethodID *(*GetStaticMethodID)(_JNIEnv *, _jclass *, const char *, const char *);
    void *unknown_1c8[55];
    const char *(*GetStringUTFChars)(_JNIEnv *, _jstring *, unsigned char *);
    void (*ReleaseStringUTFChars)(_JNIEnv *, _jstring *, const char *);
};

struct _JNIEnv {
    const JNINativeInterface *functions;

    _jclass *FindClass(const char *name) { return functions->FindClass(this, name); }
    _jmethodID *GetMethodID(_jclass *type, const char *name, const char *signature)
    {
        return functions->GetMethodID(this, type, name, signature);
    }
    _jmethodID *GetStaticMethodID(_jclass *type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    _jobject *CallObjectMethod(_jobject *object, _jmethodID *method, ...);
    _jobject *CallStaticObjectMethod(_jclass *type, _jmethodID *method, ...);
    const char *GetStringUTFChars(_jstring *string, unsigned char *isCopy)
    {
        return functions->GetStringUTFChars(this, string, isCopy);
    }
    void ReleaseStringUTFChars(_jstring *string, const char *characters)
    {
        functions->ReleaseStringUTFChars(this, string, characters);
    }
};

struct _JavaVM;

struct JNIInvokeInterface {
    void *unknown_00[4];
    int (*AttachCurrentThread)(_JavaVM *, _JNIEnv **, void *);
};

struct _JavaVM {
    const JNIInvokeInterface *functions;

    int AttachCurrentThread(_JNIEnv **environment, void *arguments)
    {
        return functions->AttachCurrentThread(this, environment, arguments);
    }
};

namespace glf {
struct Console {
    static void Println(const char *format, ...);
};
}

extern _JavaVM *s_javaVm;
extern bool isSKTbuild;
extern bool isGLSbuild;

// Maps the ISO 639-2 language of the device's default locale to the two-letter name the game uses.
String GetPreferredLanguages()
{
    String language("en");
    String country("en");
    _JNIEnv *environment;
    s_javaVm->AttachCurrentThread(&environment, 0);
    glf::Console::Println("env=%d", environment);
    if (environment) {
        _jclass *localeClass = environment->FindClass("java/util/Locale");
        if (localeClass) {
            _jmethodID *getDefault = environment->GetStaticMethodID(localeClass, "getDefault", "()Ljava/util/Locale;");
            if (getDefault) {
                _jmethodID *getLanguage = environment->GetMethodID(localeClass, "getISO3Language", "()Ljava/lang/String;");
                _jmethodID *getCountry = environment->GetMethodID(localeClass, "getISO3Country", "()Ljava/lang/String;");
                unsigned char isCopy;
                if (getLanguage) {
                    _jobject *locale = environment->CallStaticObjectMethod(localeClass, getDefault);
                    if (locale) {
                        _jstring *text = reinterpret_cast<_jstring *>(environment->CallObjectMethod(locale, getLanguage));
                        if (text) {
                            isCopy = 0;
                            const char *characters = environment->GetStringUTFChars(text, &isCopy);
                            language = characters;
                            glf::Console::Println("lang=%s", characters);
                            environment->ReleaseStringUTFChars(text, characters);
                        }
                    }
                }
                if (getCountry) {
                    _jobject *locale = environment->CallStaticObjectMethod(localeClass, getDefault);
                    if (locale) {
                        _jstring *text = reinterpret_cast<_jstring *>(environment->CallObjectMethod(locale, getCountry));
                        if (text) {
                            isCopy = 0;
                            const char *characters = environment->GetStringUTFChars(text, &isCopy);
                            country = characters;
                            // Retail never releases these characters.
                            glf::Console::Println("country=%s", characters);
                        }
                    }
                }
            }
        }
    }
    if (language == "kor" && !isGLSbuild)
        return "ko";
    if (!isSKTbuild) {
        if (language == "fra")
            return "fr";
        if (language == "spa")
            return "sp";
        if (language == "deu")
            return "de";
        if (language == "ita")
            return "it";
        if (language == "jpn")
            return "ja";
        if (language == "cmn")
            return "zh";
        if (language == "zho" && country == "CHN")
            return "zh";
        if (language == "zho" && country == "TWN")
            return "en";
        if (language == "por" && country == "BRA")
            return "po";
        if (language == "rus")
            return "ru";
    }
    return "en";
}

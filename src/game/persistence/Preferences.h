// Declarations shared by the sources that load and save the preferences.
//
// Layouts are partial; members named unknown_* have no evidence for their use.

#ifndef GANGSTAR_RIO_PREFERENCES_H
#define GANGSTAR_RIO_PREFERENCES_H

template <class T> class GameAllocator {};

namespace std {
template <class T> struct char_traits;

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string &operator=(const T *text);
    const T *c_str() const { return data; }

private:
    T *data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};

int AndroidgetLangIngame(int language);
}

class Stream {
public:
    virtual ~Stream() {}
    virtual int Read(void *data, int size);
};

class FileStream : public Stream {
public:
    FileStream(const char *path, int mode);
    virtual ~FileStream();
    bool IsValid() const;
    int Size();
    void Close();

private:
    char unknown_004[1400];
};

class DataStream : public Stream {
public:
    enum endian { NATIVE_ENDIAN };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void *data, int size);

private:
    Stream *stream;
    int unknown_08[2];
};

class Persistence {
public:
    struct Block {
        virtual ~Block() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int id;
        int payloadSize;
    };

    struct BlockInt : public Block {
        virtual ~BlockInt() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        int value;
    };

    struct BlockFloat : public Block {
        virtual ~BlockFloat() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        float value;
    };

    struct BlockBool : public Block {
        virtual ~BlockBool() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        bool value;
    };

    struct BlockBool1 : public Block {
        virtual ~BlockBool1() {}
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        unsigned char value;
    };

    struct BlockString : public Block {
        BlockString();
        virtual ~BlockString();
        virtual void Read(DataStream *stream);
        virtual void Write(DataStream *stream) const;
        virtual int Size() const;

        GameString value;
    };

    Persistence();
    virtual ~Persistence();

    void SetDataStream(DataStream *stream);
    bool WriteBlock(const Block &block);
    bool PeekBlock(Block &block);
    bool ReadBlock(Block &block);

private:
    DataStream *stream;
};

class CHudManager {
public:
    enum SteeringMode { STEERING_MODE_0 };
    enum ThrottleMode { THROTTLE_MODE_0 };

    static CHudManager *getInstance();
    void setSteeringMode(SteeringMode mode);
    void setThrottleMode(ThrottleMode mode);
};

class StringManager {
public:
    int loadPack(unsigned int pack);
    bool switchPack(unsigned int pack);

    unsigned char unknown_00[28];
    int language;  // name from the sibling projects
};

class Application {
public:
    static Application *s_application;
    static bool s_reviewPopup_update;
    static int g_numLaunch;

    enum OrientationSetting { ORIENTATION_DEFAULT = 1, ORIENTATION_LAST = 2 };  // names inferred

    int GetOrientationSetting() const;
    void SetOrientationSetting(OrientationSetting orientation);

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

class SoundManager {
public:
    static SoundManager *getInstance();

    float getSfxOptionVolume() const;
    float getVfxOptionVolume() const;
    float getMusicOptionVolume() const;
    void setSfxOptionVolume(float volume);
    void setVfxOptionVolume(float volume);
    void setMusicOptionVolume(float volume);
    void setSfxVolume(float volume);
    void setVfxVolume(float volume);
    void setMusicVolume(float volume);
    int getPlaylist() const;
    void setPlaylist(int playlist);
    int getPlaylistIndexFromString(const char *name) const;
    void getPlaylistName(int playlist, char *name) const;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[52];
    CHudManager::SteeringMode unknown_34;
    unsigned char unknown_38[4];
    CHudManager::SteeringMode unknown_3c;
    unsigned char unknown_40[4];
    CHudManager::SteeringMode unknown_44;
    unsigned char unknown_48[4];
    CHudManager::ThrottleMode unknown_4c;
    unsigned char unknown_50[4];
    CHudManager::ThrottleMode unknown_54;
    unsigned char unknown_58[4];
    int unknown_5c;  // number of the control scheme
    float unknown_60;
    unsigned char unknown_64[102];
    bool unknown_ca;
    bool unknown_cb;
    bool unknown_cc;
};

class Vehicle {
public:
    static int accelerometerLeanCenter;
};

class Achievement {
public:
    enum { UNLOCKED = 2 };  // name inferred

    unsigned char unknown_00[36];
    unsigned int flags;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    Achievement *getAchievementFromID(int id) const;
    void completeAchievement(int id, bool save);
    bool hasNewCompletedAchievements();
    Achievement *popCompletedAchievement();

    static int s_achievementCount;

private:
    unsigned char unknown_00[4];
};

class StoryManager {
public:
    static StoryManager *getInstance();
    static bool s_reviewPopup;

    unsigned int flags;  // bit 0 is saved
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void showMissionGPS(bool automatic);
    void hideMissionGPS(bool automatic);
};

extern int g_firstUpdateLaunch;
extern int g_minor;
extern int gLang;
extern char g_versionLastPlayed[];

extern "C" int sprintf(char *text, const char *format, ...);

class Preferences : public Persistence {
public:
    Preferences();
    virtual ~Preferences();

    // The numbers of the saved blocks. Retail has no names for them.
    enum { NO_LANGUAGE = 10 };  // gLang without a language from the command line; name inferred

    enum BlockId {
        BLOCK_VERSION = -1,
        BLOCK_LANGUAGE,
        BLOCK_SFX_VOLUME,
        BLOCK_VFX_VOLUME,
        BLOCK_MUSIC_VOLUME,
        BLOCK_ORIENTATION,
        BLOCK_5,
        BLOCK_6,
        BLOCK_7,
        BLOCK_ACHIEVEMENT,
        BLOCK_STORY,
        BLOCK_PLAYLIST,
        BLOCK_11,
        BLOCK_12,
        BLOCK_13,
        BLOCK_LEAN_CENTER,
        BLOCK_15,
        BLOCK_16,
        BLOCK_17,
        BLOCK_FIRST_LAUNCH,
        BLOCK_REVIEW,
        BLOCK_LAUNCH_COUNT,
        BLOCK_END = 0xbad
    };

    static const char *GetDefaultFilename();
    bool SampleAndSave(const char *path);
    bool LoadAndApply(bool loadBasic);
    bool LoadBasicPreferences();
};

#endif

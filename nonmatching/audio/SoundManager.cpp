// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// NONMATCHING: constructor 688 bytes against 692 (register allocation around the play frequencies); destroyVehicleSoundPacks 1144 against 1496 (1500 with _M_dispose inlined, then register allocation and cold block order). playRadio, getVehicleSoundPack and getNPCVehicleSoundPack now match in src/game/audio.
// The other functions here also exist in src/game and match.
// The interface and the radio, priority and accessor functions follow
// gangstar-mv-decomp and gangstar-wch-decomp, src/game/audio/SoundManager.cpp.
// Rio addresses sounds by label through the vox sound pack.
// Class views are partial; unknown slots follow the retail vtables.
extern "C" {
void *memcpy(void *destination, const void *source, unsigned int size);
int memcmp(const void *left, const void *right, unsigned int size);
void *memset(void *destination, int value, unsigned int size);
char *strcpy(char *destination, const char *source);
unsigned int strlen(const char *text);
int strcmp(const char *left, const char *right);
int printf(const char *format, ...);
int puts(const char *text);
long lrand48();
}

#define SOURCE_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/IO/Audio/SoundManager.cpp"

void operator delete(void *memory);
void operator delete[](void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);
void CustomFree(void *memory, int flags);

inline void *operator new(unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

inline void *operator new[](unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

template <class T> inline void SafeDeleteArray(T *&array)
{
    if (array) {
        delete[] array;
        array = 0;
    }
}

namespace __gnu_cxx {
int exchangeAndAdd(volatile int *value, int change); // not named in retail
}

template <class T> class GameAllocator {
public:
    static void deallocate(void *memory) { CustomFree(memory, 0); }
};

namespace std {
template <class T> inline const T &min(const T &a, const T &b) { return b < a ? b : a; }

template <class T> struct char_traits {
    static int compare(const T *left, const T *right, unsigned int count) { return memcmp(left, right, count); }
};

// The reference-counted string, as far as it is used here.
template <class T, class Traits, class Allocator> class basic_string {
public:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];

        static _Rep &_S_empty_rep()
        {
            void *storage = reinterpret_cast<void *>(&_S_empty_rep_storage);
            return *reinterpret_cast<_Rep *>(storage);
        }
        T *characters() { return reinterpret_cast<T *>(this + 1); }
        void _M_dispose(const Allocator &allocator);
    };

    basic_string() : text(_Rep::_S_empty_rep().characters()) {}
    basic_string(const T *source, const Allocator &allocator = Allocator());
    ~basic_string() { _M_rep()->_M_dispose(Allocator()); }
    unsigned int size() const { return _M_rep()->length; }
    int compare(unsigned int position, unsigned int count, const basic_string &other, unsigned int otherPosition,
                unsigned int otherCount) const
    {
        count = limit(position, count);
        otherCount = other.limit(otherPosition, otherCount);
        const unsigned int shared = min(count, otherCount);
        int result = Traits::compare(text + position, other.text + otherPosition, shared);
        if (!result)
            result = (int)(count - otherCount);
        return result;
    }

private:
    _Rep *_M_rep() const { return &reinterpret_cast<_Rep *>(text)[-1]; }
    unsigned int limit(unsigned int position, unsigned int count) const
    {
        const bool isInside = count < size() - position;
        return isInside ? count : size() - position;
    }

    T *text;
};

template <class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), limit(0) {}
    ~vector()
    {
        destroy(first, last);
        if (first)
            Allocator::deallocate(first);
    }
    unsigned int size() const { return last - first; }
    static void destroy(T *element, T *end)
    {
        for (; element != end; ++element)
            element->~T();
    }
    void eraseFrom(T *position)
    {
        destroy(position, last);
        last = position;
    }
    void clear()
    {
        eraseFrom(first);
    }

private:
    T *first;
    T *last;
    T *limit;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

namespace glf {
namespace fs {
bool DoesFileExist(const char *name);
}
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};
}
}

typedef glitch::core::vector3d<float> Vector3;

namespace vox {
enum FormatTypes { FORMAT_0 = 0 };
enum VoxSourceLoadingFlags { LOADING_FLAGS_0 = 0 };
enum Vox3DSoundType { SOUND_3D_RELATIVE = 0, SOUND_3D_POSITIONED = 1, SOUND_3D_CENTERED = 2 };
enum PriorityBankBehavior { PRIORITY_BANK_BEHAVIOR_0 = 0 };
enum EmitterExternState { EMITTER_STATE_0 = 0 };
enum EmitterStatus { EMITTER_PLAYING = 1, EMITTER_PAUSED = 2 };

struct HandleState {
    HandleState() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}

    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class DataHandle : private HandleState {
public:
    DataHandle() {}
    virtual ~DataHandle();
    DataHandle &operator=(const DataHandle &other);
};

class EmitterHandle : private HandleState {
public:
    EmitterHandle() {}
    EmitterHandle(const EmitterHandle &other);
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);
};

typedef void (*EmitterCallback)(EmitterHandle &, void *, EmitterExternState);

class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
    static void DestroyVoxEngine();
    bool IsValid(EmitterHandle &emitter);
    bool IsPlaying(EmitterHandle &emitter);
    int GetStatus(EmitterHandle &emitter);
    void Play(EmitterHandle &emitter, bool loop, float fadeIn);
    void Pause(EmitterHandle &emitter, float fade);
    void Resume(EmitterHandle &emitter, float fade);
    void Stop(EmitterHandle &emitter, float fade);
    void PauseAllEmitters(unsigned int groups, float fade);
    void ResumeAllEmitters(unsigned int groups, float fade);
    void StopAllEmitters(unsigned int groups, float fade);
    void SetGain(EmitterHandle &emitter, float gain, float time);
    float GetGain(EmitterHandle &emitter);
    void SetPitch(EmitterHandle &emitter, float pitch, float time);
    void SetMasterGain(float gain, float time);
    float GetGroupGain(int group);
    void SetGroupGain(unsigned int groups, float gain, float time);
    void SetInteractiveMusicState(EmitterHandle &emitter, const char *state);
    void Set3DListenerPosition(float x, float y, float z);
    void Set3DListenerOrientation(float atX, float atY, float atZ, float upX, float upY, float upZ);
    void Set3DGeneralParameteri(int parameter, int value);
    void Set3DGeneralParameterf(int parameter, float value);
    void Set3DEmitterParameteri(EmitterHandle &emitter, int parameter, int value);
    void Set3DEmitterParameterf(EmitterHandle &emitter, int parameter, float value);
    void Set3DEmitterPosition(EmitterHandle &emitter, float x, float y, float z);
    void Set3DEmitterVelocity(EmitterHandle &emitter, float x, float y, float z);
    void SetDSPEmitterParameter(EmitterHandle &emitter, int parameter, const void *value);
    void SetPriorityBank(int bank, int priority, int voices, PriorityBankBehavior behavior);
    void SetPriorityBankId(DataHandle &data, int bank);
    void SetUid(DataHandle &data, int uid);
    EmitterHandle CreateEmitterAsync(DataHandle &data, int priority, void *user);
    int GetEmitterHandles(DataHandle &data, EmitterHandle *emitters, int count);
    void RegisterForEmitterStateChangeNotification(EmitterHandle &emitter, EmitterCallback callback, void *user);
};

class VoxUtils {
public:
    static DataHandle LoadDataSourceFromFileEx(const char *path, int format, VoxSourceLoadingFlags flags, int group);
};

class FileSystemInterface {
public:
    static FileSystemInterface *GetInstance();

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual bool setArchive(const char *name, bool unknown1, bool unknown2, bool unknown3);
    virtual void unknown_14();
    virtual void setFolder(const char *path);
};

struct EmitterInfoXML {
    EmitterInfoXML()
        : sound(0), unknown_04(0), priority(0), unknown_0c(0), unknown_10(false), type(SOUND_3D_RELATIVE), dsp(0),
          minDistance(1.0f), maxDistance(3.402823466e+38f), rolloff(1.0f), gain(1.0f), minGain(1.0f), maxGain(1.0f),
          hasRandomGain(false), pitch(1.0f), minPitch(1.0f), maxPitch(1.0f), hasRandomPitch(false), unknown_48(0),
          unknown_4c(0)
    {
    }

    int sound;
    int unknown_04;
    int priority;
    int unknown_0c;
    bool unknown_10;
    int type;
    const char *dsp;
    float minDistance;
    float maxDistance;
    float rolloff;
    float gain;
    float minGain;
    float maxGain;
    bool hasRandomGain;
    float pitch;
    float minPitch;
    float maxPitch;
    bool hasRandomPitch;
    int unknown_48;
    int unknown_4c;
};

class VoxSoundPackXML {
public:
    struct Sound {
        unsigned char unknown_00[76];
    };
    struct Bank {
        unsigned char unknown_00[20];
    };

    VoxSoundPackXML() {}
    ~VoxSoundPackXML();
    bool LoadXML(const char *path);
    int GetSoundUid(const char *label) const;
    int GetGroupUid(const char *label) const;
    int GetBankUid(const char *label) const;
    bool GetGroupMask(const char *label, int &mask) const;
    bool GetBankInfo(int bank, int &priority, int &voices, PriorityBankBehavior &behavior) const;
    bool GetEventSoundUid(const char *label, int &uid);
    bool GetEmitterInfo(const char *label, EmitterInfoXML &info) const;
    bool GetEmitterInfo(int uid, EmitterInfoXML &info) const;
    bool GetEmitterInfo(const char *label, int &uid, int &unknown1, int &unknown2, bool &unknown3,
                        Vox3DSoundType &type, const char *&dsp) const;
    bool GetDataSourceInfo(int uid, const char *&path, FormatTypes &format, int &group, int &bank,
                           VoxSourceLoadingFlags &flags) const;
    bool GetDataSourceInfo(const char *label, int &uid, const char *&path, FormatTypes &format, int &group, int &bank,
                           VoxSourceLoadingFlags &flags) const;

    int soundCount() const { return sounds.size(); }
    int bankCount() const { return banks.size(); }

private:
    template <class T> struct Array {
        Array() : first(0), last(0), limit(0) {}
        int size() const { return last - first; }

        T *first;
        T *last;
        T *limit;
    };
    struct TreeNode {
        int color;
        TreeNode *parent;
        TreeNode *left;
        TreeNode *right;
    };
    struct Tree {
        Tree() : header(), count(0)
        {
            header.color = 0;
            header.parent = 0;
            header.left = &header;
            header.right = &header;
        }

        int compare;
        TreeNode header;
        int count;
    };

    Array<Sound> sounds;
    Array<int> unknown_0c;
    Array<Bank> banks;
    Array<int> unknown_24;
    Tree unknown_30;
    Tree unknown_48;
};
}

class TimedScope {
public:
    TimedScope(const char *name, bool enabled);
    ~TimedScope();

private:
    int unknown_00[3];
};

class ITimer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual unsigned int getTime();
};

struct Device {
    unsigned char unknown_00[28];
    ITimer *timer;
};

class Application {
public:
    static Application *GetInstance() { return s_application; }

    static Application *s_application;
    static int g_sleepTimer;

    unsigned char unknown_00[96956];
    Device *device;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordRadioListening(int station, unsigned int seconds);
};

class Radio {
public:
    void setStation(int station);
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[164];
    Radio *radio;
};

class RadioStationController {
public:
    // How often each kind of track is played.
    struct PlayFrequencies {
        int songs;
        int jingles;
        int ads;
    };

    RadioStationController(const char *stations, const char *ads);
    ~RadioStationController();
    const char *getNextTrackId();
    const char *getIconAnimId(int station) const;
    int getStationCount() const { return stationCount; }
    void setStation(int newStation)
    {
        station = newStation;
        if (station < 0)
            station = 0;
        if (stationCount <= station)
            station = stationCount - 1;
    }

    unsigned char unknown_00[56];
    int stationCount;
    unsigned char unknown_3c[12];
    int station;
    bool adSkipped;
};

class Android {
public:
    static bool isUserMusicPlaying();
    static void stopUserMusic();
    static void pauseUserMusic();
};

class Stream {
public:
    virtual void streamKeyFunction();
    virtual ~Stream() {}
    void Close();
};

class BufferStream : public Stream {
public:
    virtual void bufferStreamKeyFunction();
    void Close();
};

class ResStream : public BufferStream {
public:
    ResStream(const char *file, int mode);
    virtual void resStreamKeyFunction();
    virtual ~ResStream();

private:
    char buffer[1024];
    int unknown_404[7];
};

class DataStream : public Stream {
public:
    enum endian {};
    DataStream(Stream &stream, endian order);
    virtual void dataStreamKeyFunction();
    virtual ~DataStream() {}
    int ReadInt();
    void ReadString(String &text);

private:
    Stream *stream;
    int order;
    int unknown_0c;
};

namespace Structs {
// The sounds of a vehicle the player can drive.
struct VehicleSoundPack {
    typedef std::vector<String, GameAllocator<String> > Labels;
    typedef std::vector<int, GameAllocator<int> > Values;

    ~VehicleSoundPack() { finalize(); }
    void finalize()
    {
        labels6c.clear();
        values78.clear();
        values84.clear();
        values90.clear();
        labels38.clear();
        values44.clear();
        values50.clear();
        values5c.clear();
        valuesd0.clear();
        labelsdc.clear();
    }
    void Read(DataStream &stream);

    int unknown_00;
    String unknown_04;
    unsigned char unknown_08[48];
    Labels labels38;
    Values values44;
    Values values50;
    Values values5c;
    int unknown_68;
    Labels labels6c;
    Values values78;
    Values values84;
    Values values90;
    int unknown_9c;
    int vehicle;
    unsigned char unknown_a4[24];
    String unknown_bc;
    int unknown_c0;
    String unknown_c4;
    unsigned char unknown_c8[8];
    Values valuesd0;
    Labels labelsdc;
    unsigned char unknown_e8[4];
    String unknown_ec;
    unsigned char unknown_f0[16];
    String unknown_100;
    unsigned char unknown_104[20];
};
}

// The sounds of a vehicle in the traffic.
struct NPCVehicleSoundPack {
    NPCVehicleSoundPack() : vehicle(0) {}
    void Read(DataStream &stream)
    {
        stream.ReadString(unknown_00);
        vehicle = stream.ReadInt();
        stream.ReadString(unknown_08);
    }

    String unknown_00;
    int vehicle;
    String unknown_08;
};

struct PhonePerf {
    unsigned char unknown_00[272];
    bool usesSoundPack;
};

extern PhonePerf *gPhonePerf;
extern bool gUseZip;
extern bool gUseSounds;
extern bool gMuteSound;
extern bool gIsSuspended;
extern const char *playlists[];
// Not named in retail.
extern __attribute__((visibility("hidden"))) const char *s_soundPackPath;

void soundEndCallback(vox::EmitterHandle &emitter, void *user, vox::EmitterExternState state);

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const;
};

class SoundManager : public IUpdatable {
public:
    enum Flags {
        FLAG_RADIO = 1,
        FLAG_INITIALIZED = 2,
        FLAG_CUTSCENE = 16,
        FLAG_IPOD = 32,
        FLAG_PAUSED = 128,
        FLAG_IPOD_PAUSED = 256
    };
    enum { PLAYLIST_NONE = -2, PLAYLIST_ALL_SONGS = -1, PLAYLIST_COUNT = 4 };
    enum { GROUP_MUSIC, GROUP_SFX, GROUP_VFX };

    explicit SoundManager(vox::VoxEngine &engine);
    virtual ~SoundManager();
    virtual void update(double elapsed);

    static __attribute__((noinline)) SoundManager *getInstance()
    {
        if (!s_soundManager) {
            vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(engine);
        }
        return s_soundManager;
    }

    void clear();
    void init();
    void unInit();
    void toggleSound();
    void playLowFpsMusic(const char *label, bool loop);
    void pauseLowFpsMusic();
    void resumeLowFpsMusic();
    void stopLowFpsMusic();
    bool isLowFpsMusicPlaying();
    void setLowFpsMusicVolume(float volume);
    bool isValid(vox::EmitterHandle &emitter) const;
    bool isValidLabel(const char *label) const;
    vox::DataHandle getDataHandle(const char *label) const;
    vox::EmitterHandle playMusic(const char *label, bool loop, float fadeIn); // not named in retail
    vox::EmitterHandle playEx(const char *label, const Vector3 *position, bool loop, float gain, float fadeIn,
                              bool unknown, float pitch, vox::EmitterCallback callback);
    vox::EmitterHandle getEmitter(const char *label, const Vector3 *position);
    void resetEmitterHandle(vox::EmitterHandle &emitter);
    void pause(vox::EmitterHandle &emitter);
    void pauseAllSounds();
    void resume(vox::EmitterHandle &emitter);
    void resumeAllSounds();
    void stop(vox::EmitterHandle &emitter, float fadeOut);
    void stop(const char *label, float fadeOut);
    void stopAllSounds();
    void stopAllMusic();
    void stopAllSfx();
    void pauseAllSfx();
    void resumeAllSfx();
    void useIPodRadio();
    void useBuiltInRadio();
    bool canUseIPod() const;
    int getPlaylistCount() const;
    int getPlaylist() const;
    void getPlaylistName(int playlist, char *name) const;
    int getPlaylistIndexFromString(const char *name) const;
    void setPlaylist(int newPlaylist);
    void setInteractiveMusicState(vox::EmitterHandle &emitter, const char *state);
    void setListenerPos(const Vector3 &position, const Vector3 &lookAt, const Vector3 &up);
    bool _loadDataSourceFromSoundpack(vox::DataHandle &data, int uid);
    bool _getEmitterFromSoundpack(vox::EmitterHandle &emitter, const char *label, bool &loaded, int &uid,
                                  const Vector3 *position, bool raisePriority);
    void _resetFrequencies();
    bool isSoundPlaying(vox::EmitterHandle &emitter);
    void setVolume(vox::EmitterHandle &emitter, float volume);
    float getVolume(vox::EmitterHandle &emitter);
    float getMusicVolume() const;
    void setMusicVolume(float volume);
    float getSfxVolume() const;
    void setSfxVolume(float volume);
    float getVfxVolume() const;
    void setVfxVolume(float volume);
    float getSfxOptionVolume() const;
    void setSfxOptionVolume(float volume);
    float getVfxOptionVolume() const;
    void setVfxOptionVolume(float volume);
    float getMusicOptionVolume() const;
    void setMusicOptionVolume(float volume);
    void resetVolumeSlidersToOptionDefault();
    static bool isSuspended();
    void setDefaultVolumes();
    void setDefaultVolumesIfNotSet();
    void setPitch(vox::EmitterHandle &emitter, float pitch);
    void setVelocity(vox::EmitterHandle &emitter, const Vector3 &velocity);
    void setSourcePos(vox::EmitterHandle &emitter, const Vector3 &position);
    void beginCutscene();
    void endCutscene();
    static void initVehicleSoundPacks();
    static void destroyVehicleSoundPacks();
    static Structs::VehicleSoundPack *getVehicleSoundPack(int vehicle);
    static NPCVehicleSoundPack *getNPCVehicleSoundPack(int vehicle);
    static bool isSoundPlayingCallback(vox::EmitterHandle &emitter);
    static vox::EmitterHandle playSoundCallback(const char *label, bool loop, float gain, float pitch);
    static void stopSoundCallback(vox::EmitterHandle &emitter);
    static void setVolumeCallback(vox::EmitterHandle &emitter, float volume);
    static void setPitchCallback(vox::EmitterHandle &emitter, float pitch);
    void playPriorityAudio(const char *label, bool loop);
    void playRadio(int station);
    void stopRadio();
    void changeRadioStation(int station, bool playTune);
    const char *getStationIconLabel(int station) const;
    void nextRadioStation();
    void lastRadioStation();
    void recordRadioListeningTime();
    void resetRadioListeningTime();
    void handleIpodChange();
    bool isUserMediaPlaying();
    int iPodGetPlayerState();
    bool IsSoundPaused(vox::EmitterHandle &emitter);
    bool IsSoundPlaying(vox::EmitterHandle &emitter);
    bool isUserMusicPlaying();
    void play(vox::EmitterHandle &emitter, bool loop, float fadeIn);
    void iPodStop();
    void iPodPause();
    void iPodPlay();
    void signalBackFromInterrupt();

    static SoundManager *s_soundManager;
    static int s_soundsPlaying;
    static const char *s_maskNames[];
    static RadioStationController::PlayFrequencies s_playFreqs;
    static int m_timer;
    static bool m_backFromInterrupt;
    static int m_iPodPlayerState;
    static bool m_iPodPlayerChangedState;
    static Structs::VehicleSoundPack **s_vehicleSoundPacks;
    static int s_numVehicleSoundPacks;
    static NPCVehicleSoundPack **s_npcVehicleSoundPacks;
    static int s_numNpcVehicleSoundPacks;

private:
    static float clampVolume(float volume) { return volume > 1.0f ? 1.0f : volume < 0.0f ? 0.0f : volume; }

    vox::VoxSoundPackXML soundPack;
    vox::DataHandle *sounds;
    bool *loadedBanks;
    vox::EmitterHandle lowFpsMusic;
    vox::EmitterHandle radio;
    int currentStation;
    int flags;
    float unknown_c8;
    vox::VoxEngine *engine;
    int playlist;
    int frequencyCount;
    int frequenciesRemaining;
    int *frequencies;
    bool unknown_e0;
    int soundCount;
    int unknown_e8;
    RadioStationController radioStations;
    bool unknown_13c;
    bool isUpdating;
    unsigned int listeningStart;
    float sfxOptionVolume;
    float vfxOptionVolume;
    float musicOptionVolume;
    bool hasSfxOptionVolume;
    bool hasVfxOptionVolume;
    bool hasMusicOptionVolume;
};

SoundManager::SoundManager(vox::VoxEngine &engine)
    : sounds(0), currentStation(0), flags(0), unknown_c8(0.0f), engine(&engine), playlist(PLAYLIST_NONE),
      frequencyCount(s_playFreqs.songs + s_playFreqs.jingles + s_playFreqs.ads), frequenciesRemaining(frequencyCount),
      frequencies(new (SOURCE_FILE, 300, 2) int[frequencyCount]), unknown_e0(false), soundCount(0), unknown_e8(-1),
      radioStations("./RadioStation.gmap", "./RadioAds.array"), unknown_13c(false), isUpdating(false),
      sfxOptionVolume(1.0f), vfxOptionVolume(1.0f), musicOptionVolume(1.0f), hasSfxOptionVolume(false),
      hasVfxOptionVolume(false), hasMusicOptionVolume(false)
{
    m_timer = 0;
    m_backFromInterrupt = false;
    const char *archive = "sounds.pak";
    vox::FileSystemInterface *fileSystem = vox::FileSystemInterface::GetInstance();
    bool exists = glf::fs::DoesFileExist(archive);
    glf::Console::Println("sound pack existance %d %d", gPhonePerf->usesSoundPack, exists);
    if (gPhonePerf->usesSoundPack && glf::fs::DoesFileExist(archive) && gUseZip) {
        bool isSet = fileSystem->setArchive(archive, true, true, true);
        glf::Console::Println("setarchive %d", isSet);
    } else {
        fileSystem->setFolder("./_packRes/");
    }
    initVehicleSoundPacks();
    _resetFrequencies();
    unknown_e8 = 0;
}

SoundManager::~SoundManager()
{
    unInit();
    if (sounds)
        SafeDeleteArray(sounds);
    delete[] frequencies;
    frequencies = 0;
    destroyVehicleSoundPacks();
    vox::VoxEngine::DestroyVoxEngine();
}

void SoundManager::clear()
{
    delete this;
    s_soundManager = 0;
}

void SoundManager::init()
{
    if (flags & FLAG_INITIALIZED)
        return;
    flags |= FLAG_INITIALIZED;
    engine->Set3DGeneralParameteri(2, 4);
    engine->Set3DGeneralParameterf(0, 1.1f);
    if (sounds) {
        puts("*********************************");
        puts("failed to parse the soundpack xml");
        puts("*********************************");
    } else if (soundPack.LoadXML(s_soundPackPath)) {
        int priority;
        int voices;
        vox::PriorityBankBehavior behavior;
        int group;
        int bank;
        vox::FormatTypes format;
        vox::VoxSourceLoadingFlags loadingFlags;
        const char *path;
        int bankCount = soundPack.bankCount();
        for (int i = 1; i < bankCount; ++i) {
            if (soundPack.GetBankInfo(i, priority, voices, behavior))
                engine->SetPriorityBank(i, priority, voices, behavior);
            else
                printf("Could not get info for bank %d\n", i);
        }
        loadedBanks = new (SOURCE_FILE, 426, 2) bool[bankCount];
        for (int i = 0; i < bankCount; ++i)
            loadedBanks[i] = true;
        loadedBanks[soundPack.GetBankUid("VFX_ONE_LINERS")] = false;
        loadedBanks[soundPack.GetBankUid("VFX_DIALOG")] = false;
        soundCount = soundPack.soundCount();
        sounds = new (SOURCE_FILE, 435, 2) vox::DataHandle[soundCount];
        TimedScope scope("CreateDataHandles", true);
        for (int i = 0; i < soundCount; ++i) {
            if (soundPack.GetDataSourceInfo(i, path, format, group, bank, loadingFlags) && loadedBanks[bank]) {
                sounds[i] = vox::VoxUtils::LoadDataSourceFromFileEx(path, format, loadingFlags, group);
                engine->SetPriorityBankId(sounds[i], bank);
                engine->SetUid(sounds[i], i);
            }
        }
    }
    int mask;
    soundPack.GetGroupMask(s_maskNames[GROUP_MUSIC], mask);
}

void SoundManager::unInit()
{
    if (flags & FLAG_INITIALIZED) {
        stopAllSounds();
        flags &= ~FLAG_INITIALIZED;
    }
}

void SoundManager::toggleSound()
{
    if (flags & FLAG_INITIALIZED)
        unInit();
    else
        init();
}

void SoundManager::playLowFpsMusic(const char *label, bool loop)
{
    if (!isSuspended())
        lowFpsMusic = playMusic(label, loop, 0.0f);
}

void SoundManager::pauseLowFpsMusic()
{
    pause(lowFpsMusic);
}

void SoundManager::resumeLowFpsMusic()
{
    resume(lowFpsMusic);
}

void SoundManager::stopLowFpsMusic()
{
    stop(lowFpsMusic, 0.0f);
    resetEmitterHandle(lowFpsMusic);
}

bool SoundManager::isLowFpsMusicPlaying()
{
    return engine->IsPlaying(lowFpsMusic);
}

void SoundManager::setLowFpsMusicVolume(float volume)
{
    setVolume(lowFpsMusic, volume);
}

bool SoundManager::isValid(vox::EmitterHandle &emitter) const
{
    return engine->IsValid(emitter);
}

bool SoundManager::isValidLabel(const char *label) const
{
    return soundPack.GetSoundUid(label) > 0;
}

vox::DataHandle SoundManager::getDataHandle(const char *label) const
{
    vox::DataHandle data;
    int uid;
    int unknown1;
    int unknown2;
    bool unknown3;
    vox::Vox3DSoundType type;
    const char *dsp;
    if (soundPack.GetEmitterInfo(label, uid, unknown1, unknown2, unknown3, type, dsp))
        data = sounds[uid];
    return data;
}

vox::EmitterHandle SoundManager::playEx(const char *label, const Vector3 *position, bool loop, float, float fadeIn,
                                        bool, float, vox::EmitterCallback callback)
{
    vox::EmitterHandle emitter;
    if (!gUseSounds || isSuspended())
        return emitter;
    bool loaded = false;
    int uid = -1;
    if (!_getEmitterFromSoundpack(emitter, label, loaded, uid, position, false))
        return emitter;
    if (callback)
        vox::VoxEngine::GetVoxEngine().RegisterForEmitterStateChangeNotification(emitter, callback, 0);
    vox::VoxEngine::GetVoxEngine().Play(emitter, loop, fadeIn);
    if (loaded && uid != -1)
        sounds[uid] = vox::DataHandle();
    return emitter;
}

vox::EmitterHandle SoundManager::getEmitter(const char *label, const Vector3 *position)
{
    vox::EmitterHandle emitter;
    if (!gUseSounds)
        return emitter;
    bool loaded = false;
    int uid = -1;
    _getEmitterFromSoundpack(emitter, label, loaded, uid, position, false);
    return emitter;
}

void SoundManager::resetEmitterHandle(vox::EmitterHandle &emitter)
{
    emitter = vox::EmitterHandle();
}

void SoundManager::pause(vox::EmitterHandle &emitter)
{
    if (flags & FLAG_INITIALIZED)
        engine->Pause(emitter, 0.0f);
}

void SoundManager::pauseAllSounds()
{
    if (flags & FLAG_INITIALIZED) {
        flags |= FLAG_PAUSED;
        for (int i = GROUP_MUSIC; i <= GROUP_VFX; ++i) {
            int mask;
            soundPack.GetGroupMask(s_maskNames[i], mask);
            engine->PauseAllEmitters(mask, 0.0f);
        }
        if ((flags & (FLAG_RADIO | FLAG_IPOD)) == (FLAG_RADIO | FLAG_IPOD))
            iPodPause();
    }
}

void SoundManager::resume(vox::EmitterHandle &emitter)
{
    if ((flags & FLAG_INITIALIZED) && engine->IsValid(emitter))
        engine->Resume(emitter, 0.0f);
}

void SoundManager::resumeAllSounds()
{
    if (flags & FLAG_INITIALIZED) {
        flags &= ~FLAG_PAUSED;
        for (int i = GROUP_MUSIC; i <= GROUP_VFX; ++i) {
            int mask;
            soundPack.GetGroupMask(s_maskNames[i], mask);
            engine->ResumeAllEmitters(mask, 0.0f);
        }
        if (flags & FLAG_RADIO) {
            if (!(flags & FLAG_IPOD)) {
                if (flags & FLAG_IPOD_PAUSED) {
                    flags &= ~FLAG_RADIO;
                    playRadio(-1);
                }
            } else {
                stop(radio, 0.0f);
                iPodPlay();
            }
        }
        flags &= ~FLAG_IPOD_PAUSED;
    }
}

void SoundManager::stop(vox::EmitterHandle &emitter, float fadeOut)
{
    if ((flags & FLAG_INITIALIZED) && engine->IsValid(emitter))
        engine->Stop(emitter, fadeOut);
}

void SoundManager::stop(const char *label, float fadeOut)
{
    if (!(flags & FLAG_INITIALIZED))
        return;
    int uid;
    int group;
    int bank;
    const char *path;
    vox::FormatTypes format;
    vox::VoxSourceLoadingFlags loadingFlags;
    if (soundPack.GetDataSourceInfo(label, uid, path, format, group, bank, loadingFlags)) {
        int priority = 0;
        int voices = 0;
        vox::PriorityBankBehavior behavior;
        soundPack.GetBankInfo(bank, priority, voices, behavior);
        if (voices != 0) {
            vox::EmitterHandle *emitters = new (SOURCE_FILE, 789, 2) vox::EmitterHandle[voices];
            int count = engine->GetEmitterHandles(sounds[uid], emitters, voices);
            for (int i = 0; i < count; ++i)
                stop(emitters[i], fadeOut);
            delete[] emitters;
        }
    } else {
        printf("SoundManager::stop label %s was not found\n", label);
    }
}

void SoundManager::stopAllSounds()
{
    if (!(flags & FLAG_INITIALIZED))
        return;
    int mask;
    soundPack.GetGroupMask(s_maskNames[GROUP_MUSIC], mask);
    engine->StopAllEmitters(mask, 0.0f);
    soundPack.GetGroupMask(s_maskNames[GROUP_SFX], mask);
    engine->StopAllEmitters(mask, 0.0f);
    soundPack.GetGroupMask(s_maskNames[GROUP_VFX], mask);
    engine->StopAllEmitters(mask, 0.0f);
    flags &= ~(FLAG_PAUSED | FLAG_RADIO);
}

void SoundManager::stopAllMusic()
{
    if (!(flags & FLAG_INITIALIZED))
        return;
    int mask;
    soundPack.GetGroupMask(s_maskNames[GROUP_MUSIC], mask);
    engine->StopAllEmitters(mask, 0.0f);
}

void SoundManager::stopAllSfx()
{
    if (!(flags & FLAG_INITIALIZED))
        return;
    int mask;
    soundPack.GetGroupMask(s_maskNames[GROUP_SFX], mask);
    engine->StopAllEmitters(mask, 0.0f);
}

void SoundManager::pauseAllSfx()
{
    if (!(flags & FLAG_INITIALIZED))
        return;
    int mask;
    soundPack.GetGroupMask(s_maskNames[GROUP_SFX], mask);
    engine->PauseAllEmitters(mask, 0.0f);
}

void SoundManager::resumeAllSfx()
{
    if (!(flags & FLAG_INITIALIZED))
        return;
    int mask;
    soundPack.GetGroupMask(s_maskNames[GROUP_SFX], mask);
    engine->ResumeAllEmitters(mask, 0.0f);
}

void SoundManager::useIPodRadio()
{
    glf::Console::Println("SoundManager::useIPodRadio::Attempt to use iPod on unsupported firmware");
}

void SoundManager::useBuiltInRadio()
{
    flags &= ~FLAG_IPOD;
    playlist = PLAYLIST_NONE;
}

bool SoundManager::canUseIPod() const
{
    return true;
}

int SoundManager::getPlaylistCount() const
{
    return PLAYLIST_COUNT;
}

int SoundManager::getPlaylist() const
{
    return playlist;
}

// name holds up to 128 characters.
void SoundManager::getPlaylistName(int index, char *name) const
{
    if (index < PLAYLIST_ALL_SONGS) {
        strcpy(name, "GANGSTAR_NONE");
    } else if (index == PLAYLIST_ALL_SONGS) {
        strcpy(name, "GANGSTAR_ALL_SONGS");
    } else {
        const char *source = playlists[index];
        if (strlen(source) > 127) {
            memcpy(name, source, 127);
            name[127] = 0;
        } else {
            strcpy(name, source);
        }
    }
}

int SoundManager::getPlaylistIndexFromString(const char *name) const
{
    if (strcmp(name, "GANGSTAR_NONE") == 0)
        return PLAYLIST_NONE;
    if (strcmp(name, "GANGSTAR_ALL_SONGS") == 0)
        return PLAYLIST_ALL_SONGS;
    String wanted(name);
    for (int i = 0; i < PLAYLIST_COUNT; ++i) {
        String candidate(playlists[i]);
        if (wanted.compare(0, 127, candidate, 0, 127) == 0)
            return i;
    }
    return PLAYLIST_NONE;
}

void SoundManager::setPlaylist(int newPlaylist)
{
    if (newPlaylist >= PLAYLIST_ALL_SONGS) {
        playlist = newPlaylist;
        flags |= FLAG_IPOD;
    } else {
        playlist = PLAYLIST_NONE;
        flags &= ~FLAG_IPOD;
    }
}

void SoundManager::setInteractiveMusicState(vox::EmitterHandle &emitter, const char *state)
{
    if ((flags & FLAG_INITIALIZED) && engine->IsValid(emitter))
        engine->SetInteractiveMusicState(emitter, state);
}

void SoundManager::setListenerPos(const Vector3 &position, const Vector3 &lookAt, const Vector3 &up)
{
    engine->Set3DListenerPosition(position.X, position.Y, position.Z);
    engine->Set3DListenerOrientation(lookAt.X, lookAt.Y, lookAt.Z, up.X, up.Y, up.Z);
}

void SoundManager::update(double elapsed)
{
    if (Application::g_sleepTimer)
        return;
    if (gMuteSound)
        engine->SetMasterGain(0.0f, 0.0f);
    if (!(flags & FLAG_INITIALIZED))
        return;
    if (m_iPodPlayerChangedState) {
        handleIpodChange();
        m_iPodPlayerChangedState = false;
    }
    isUpdating = true;
    m_timer += elapsed;
    if (m_timer > (m_backFromInterrupt ? 2000 : 1000)) {
        m_timer = 0;
        if (m_backFromInterrupt)
            m_backFromInterrupt = false;
    }
    if ((flags & FLAG_RADIO) && !(flags & (FLAG_IPOD | FLAG_PAUSED))) {
        if (!engine->IsPlaying(radio)) {
            isUpdating = false;
            radio = playMusic(radioStations.getNextTrackId(), false, 0.0f);
            isUpdating = true;
        } else if (engine->GetStatus(radio) == vox::EMITTER_PAUSED) {
            resume(radio);
        }
    }
    isUpdating = false;
}

bool SoundManager::_loadDataSourceFromSoundpack(vox::DataHandle &data, int uid)
{
    int group;
    int bank;
    const char *path;
    vox::FormatTypes format;
    vox::VoxSourceLoadingFlags loadingFlags;
    if (!soundPack.GetDataSourceInfo(uid, path, format, group, bank, loadingFlags))
        return false;
    data = vox::VoxUtils::LoadDataSourceFromFileEx(path, format, loadingFlags, group);
    engine->SetPriorityBankId(data, bank);
    engine->SetUid(data, uid);
    return true;
}

// Creates the emitter of a label or of one of the sounds of an event, loading
// the sound first if its bank is not kept in memory.
bool SoundManager::_getEmitterFromSoundpack(vox::EmitterHandle &emitter, const char *label, bool &loaded, int &uid,
                                            const Vector3 *position, bool raisePriority)
{
    loaded = false;
    uid = -1;
    vox::EmitterInfoXML info;
    int eventSound;
    bool found;
    if (soundPack.GetEventSoundUid(label, eventSound))
        found = soundPack.GetEmitterInfo(eventSound, info);
    else
        found = soundPack.GetEmitterInfo(label, info);
    if (!found)
        return false;

    int sound = info.sound;
    if (sound != -1) {
        int group;
        int bank;
        vox::FormatTypes format;
        vox::VoxSourceLoadingFlags loadingFlags;
        const char *path;
        if (soundPack.GetDataSourceInfo(sound, path, format, group, bank, loadingFlags) && bank != -1) {
            bool isLoaded = loadedBanks[bank];
            if (!isLoaded) {
                sounds[sound] = vox::VoxUtils::LoadDataSourceFromFileEx(path, format, loadingFlags, group);
                engine->SetPriorityBankId(sounds[sound], bank);
                engine->SetUid(sounds[sound], sound);
                loaded = true;
                uid = sound;
            }
        }
    }

    emitter = engine->CreateEmitterAsync(sounds[info.sound], raisePriority ? info.priority + 1 : info.priority, 0);
    switch (info.type) {
    case vox::SOUND_3D_RELATIVE:
        engine->Set3DEmitterParameteri(emitter, 0, 1);
        engine->Set3DEmitterPosition(emitter, 0.0f, 0.0f, 0.0f);
        break;
    case vox::SOUND_3D_CENTERED:
        engine->Set3DEmitterParameteri(emitter, 0, 1);
        engine->Set3DEmitterPosition(emitter, 0.0f, 0.0f, 0.0f);
    case vox::SOUND_3D_POSITIONED:
        if (position)
            engine->Set3DEmitterPosition(emitter, position->X, position->Y, position->Z);
        else
            engine->Set3DEmitterParameteri(emitter, 0, 1);
        break;
    }
    engine->Set3DEmitterParameterf(emitter, 2, info.minDistance);
    engine->Set3DEmitterParameterf(emitter, 1, info.maxDistance);
    engine->Set3DEmitterParameterf(emitter, 3, info.rolloff);
    engine->SetDSPEmitterParameter(emitter, 0, info.dsp);
    float gain = info.gain;
    float pitch = info.pitch;
    if (info.hasRandomGain) {
        gain *= info.minGain + (lrand48() % 101 / 100.0f) * (info.maxGain - info.minGain);
    }
    if (info.hasRandomPitch) {
        pitch *= info.minPitch + (lrand48() % 101 / 100.0f) * (info.maxPitch - info.minPitch);
    }
    engine->SetGain(emitter, gain, 0.0f);
    engine->SetPitch(emitter, pitch, 0.0f);
    return true;
}

void SoundManager::_resetFrequencies()
{
    int i = 0;
    int end = s_playFreqs.songs;
    for (; i < end; ++i)
        frequencies[i] = 0;
    end += s_playFreqs.jingles;
    for (; i < end; ++i)
        frequencies[i] = 1;
    end += s_playFreqs.ads;
    for (; i < end; ++i)
        frequencies[i] = 2;
    frequenciesRemaining = frequencyCount;
}

bool SoundManager::isSoundPlaying(vox::EmitterHandle &emitter)
{
    if (!(flags & FLAG_INITIALIZED) || !isValid(emitter))
        return false;
    return engine->IsPlaying(emitter);
}

void SoundManager::setVolume(vox::EmitterHandle &emitter, float volume)
{
    if (flags & FLAG_INITIALIZED)
        engine->SetGain(emitter, volume, 0.0f);
}

float SoundManager::getVolume(vox::EmitterHandle &emitter)
{
    if (!(flags & FLAG_INITIALIZED))
        return 0.0f;
    return engine->GetGain(emitter);
}

float SoundManager::getMusicVolume() const
{
    return vox::VoxEngine::GetVoxEngine().GetGroupGain(soundPack.GetGroupUid("m_int"));
}

void SoundManager::setMusicVolume(float volume)
{
    int mask;
    soundPack.GetGroupMask(s_maskNames[GROUP_MUSIC], mask);
    vox::VoxEngine::GetVoxEngine().SetGroupGain(mask, clampVolume(volume), 0.0f);
}

float SoundManager::getSfxVolume() const
{
    return vox::VoxEngine::GetVoxEngine().GetGroupGain(soundPack.GetGroupUid("interface"));
}

float SoundManager::getSfxOptionVolume() const
{
    return sfxOptionVolume;
}

void SoundManager::setSfxOptionVolume(float volume)
{
    sfxOptionVolume = volume;
    hasSfxOptionVolume = true;
}

float SoundManager::getVfxOptionVolume() const
{
    return vfxOptionVolume;
}

void SoundManager::setVfxOptionVolume(float volume)
{
    vfxOptionVolume = volume;
    hasVfxOptionVolume = true;
}

float SoundManager::getMusicOptionVolume() const
{
    return musicOptionVolume;
}

void SoundManager::setMusicOptionVolume(float volume)
{
    musicOptionVolume = volume;
    hasMusicOptionVolume = true;
}

void SoundManager::resetVolumeSlidersToOptionDefault()
{
    setSfxVolume(getSfxOptionVolume());
    setVfxVolume(getVfxOptionVolume());
    setMusicVolume(getMusicOptionVolume());
}

void SoundManager::setSfxVolume(float volume)
{
    int mask;
    soundPack.GetGroupMask(s_maskNames[GROUP_SFX], mask);
    engine->SetGroupGain(mask, clampVolume(volume), 0.0f);
}

float SoundManager::getVfxVolume() const
{
    return vox::VoxEngine::GetVoxEngine().GetGroupGain(soundPack.GetGroupUid("vfx"));
}

void SoundManager::setVfxVolume(float volume)
{
    int mask;
    soundPack.GetGroupMask(s_maskNames[GROUP_VFX], mask);
    vox::VoxEngine::GetVoxEngine().SetGroupGain(mask, clampVolume(volume), 0.0f);
}

bool SoundManager::isSuspended()
{
    return gIsSuspended;
}

void SoundManager::setDefaultVolumes()
{
    setMusicVolume(0.8f);
    setSfxVolume(0.8f);
    setVfxVolume(0.8f);
}

void SoundManager::setDefaultVolumesIfNotSet()
{
    if (!hasSfxOptionVolume)
        setSfxVolume(0.8f);
    if (!hasVfxOptionVolume)
        setVfxVolume(0.8f);
    if (!hasMusicOptionVolume)
        setMusicVolume(0.8f);
}

void SoundManager::setPitch(vox::EmitterHandle &emitter, float pitch)
{
    if (flags & FLAG_INITIALIZED)
        engine->SetPitch(emitter, pitch, 0.0f);
}

void SoundManager::setVelocity(vox::EmitterHandle &emitter, const Vector3 &velocity)
{
    if ((flags & FLAG_INITIALIZED) && engine->IsValid(emitter))
        engine->Set3DEmitterVelocity(emitter, velocity.X, velocity.Y, velocity.Z);
}

void SoundManager::setSourcePos(vox::EmitterHandle &emitter, const Vector3 &position)
{
    if ((flags & FLAG_INITIALIZED) && engine->IsValid(emitter)) {
        engine->Set3DEmitterParameteri(emitter, 0, 0);
        engine->Set3DEmitterPosition(emitter, position.X, position.Y, position.Z);
    }
}

void SoundManager::beginCutscene()
{
    ++s_soundsPlaying;
    if (flags & FLAG_CUTSCENE)
        return;
    flags |= FLAG_CUTSCENE;
    int mask;
    soundPack.GetGroupMask(s_maskNames[GROUP_MUSIC], mask);
    if ((flags & FLAG_RADIO) && (flags & FLAG_IPOD))
        iPodPause();
}

void SoundManager::endCutscene()
{
    if ((flags & FLAG_CUTSCENE) && --s_soundsPlaying == 0) {
        flags &= ~FLAG_CUTSCENE;
        int mask;
        soundPack.GetGroupMask("sfx_restricted", mask);
        if (engine->IsValid(radio)) {
            if (!(flags & FLAG_RADIO))
                engine->Stop(radio, 0.0f);
            else
                engine->SetGain(radio, 1.0f, 0.0f);
        }
        if ((flags & FLAG_RADIO) && (flags & FLAG_IPOD)) {
            iPodPlay();
            flags &= ~FLAG_IPOD_PAUSED;
        }
    }
}

void SoundManager::initVehicleSoundPacks()
{
    if (!s_vehicleSoundPacks) {
        ResStream file("./VehicleSoundPacks.gmap", 1);
        DataStream stream(file, (DataStream::endian)0);
        s_numVehicleSoundPacks = stream.ReadInt();
        s_vehicleSoundPacks = new (SOURCE_FILE, 1811, 2) Structs::VehicleSoundPack *[s_numVehicleSoundPacks];
        for (int i = 0; i < s_numVehicleSoundPacks; ++i) {
            Structs::VehicleSoundPack *pack = new (SOURCE_FILE, 1816, 1) Structs::VehicleSoundPack();
            pack->Read(stream);
            s_vehicleSoundPacks[i] = pack;
        }
        stream.Close();
        file.Close();
    }
    if (!s_npcVehicleSoundPacks) {
        ResStream file("./NPCVehicleSoundPacks.gmap", 1);
        DataStream stream(file, (DataStream::endian)0);
        s_numNpcVehicleSoundPacks = stream.ReadInt();
        s_npcVehicleSoundPacks = new (SOURCE_FILE, 1831, 2) NPCVehicleSoundPack *[s_numNpcVehicleSoundPacks];
        for (int i = 0; i < s_numNpcVehicleSoundPacks; ++i) {
            NPCVehicleSoundPack *pack = new (SOURCE_FILE, 1836, 1) NPCVehicleSoundPack;
            pack->Read(stream);
            s_npcVehicleSoundPacks[i] = pack;
        }
        stream.Close();
        file.Close();
    }
}

void SoundManager::destroyVehicleSoundPacks()
{
    if (s_vehicleSoundPacks) {
        for (int i = 0; i < s_numVehicleSoundPacks; ++i)
            delete s_vehicleSoundPacks[i];
        delete[] s_vehicleSoundPacks;
        s_vehicleSoundPacks = 0;
        s_numVehicleSoundPacks = 0;
    }
    if (s_npcVehicleSoundPacks) {
        for (int i = 0; i < s_numNpcVehicleSoundPacks; ++i) {
            NPCVehicleSoundPack *&pack = s_npcVehicleSoundPacks[i];
            delete pack;
            pack = 0;
        }
        delete[] s_npcVehicleSoundPacks;
        s_npcVehicleSoundPacks = 0;
    }
}

Structs::VehicleSoundPack *SoundManager::getVehicleSoundPack(int vehicle)
{
    for (int i = 0; i < s_numVehicleSoundPacks; ++i) {
        Structs::VehicleSoundPack *pack = s_vehicleSoundPacks[i];
        if (vehicle == pack->vehicle) {
            Structs::VehicleSoundPack *found = pack;
            return found;
        }
    }
    return 0;
}

NPCVehicleSoundPack *SoundManager::getNPCVehicleSoundPack(int vehicle)
{
    for (int i = 0; i < s_numNpcVehicleSoundPacks; ++i) {
        NPCVehicleSoundPack *pack = s_npcVehicleSoundPacks[i];
        if (vehicle == pack->vehicle) {
            NPCVehicleSoundPack *found = pack;
            return found;
        }
    }
    return 0;
}

bool SoundManager::isSoundPlayingCallback(vox::EmitterHandle &emitter)
{
    return getInstance()->isSoundPlaying(emitter);
}

vox::EmitterHandle SoundManager::playSoundCallback(const char *label, bool loop, float gain, float pitch)
{
    if (isSuspended())
        return vox::EmitterHandle();
    return getInstance()->playEx(label, 0, loop, getInstance()->getSfxVolume() * gain, 0.0f, true, pitch, 0);
}

void SoundManager::stopSoundCallback(vox::EmitterHandle &emitter)
{
    if (getInstance()->isValid(emitter))
        getInstance()->stop(emitter, 0.0f);
}

void SoundManager::setVolumeCallback(vox::EmitterHandle &emitter, float volume)
{
    if (getInstance()->isValid(emitter))
        getInstance()->setVolume(emitter, volume);
}

void SoundManager::setPitchCallback(vox::EmitterHandle &emitter, float pitch)
{
    if (getInstance()->isValid(emitter))
        getInstance()->setPitch(emitter, pitch);
}

void SoundManager::playPriorityAudio(const char *label, bool loop)
{
    if (isSuspended())
        return;
    beginCutscene();
    playEx(label, 0, loop, 1.0f, 0.0f, true, 1.0f, soundEndCallback);
}

void SoundManager::playRadio(int station)
{
    if (isSuspended())
        return;
    if (!(flags & FLAG_RADIO) && !(flags & FLAG_CUTSCENE)) {
        if (flags & FLAG_IPOD) {
            iPodPlay();
            flags &= ~FLAG_IPOD_PAUSED;
            flags |= FLAG_RADIO;
        } else {
            resetRadioListeningTime();
            if (station != -1) {
                radioStations.setStation(station);
                CHudManager::getInstance()->radio->setStation(station);
            }
            radio = playMusic(radioStations.getNextTrackId(), false, 0.2f);
            flags |= FLAG_RADIO;
        }
    }
}

void SoundManager::stopRadio()
{
    if (!(flags & FLAG_RADIO))
        return;
    if (flags & FLAG_IPOD) {
        iPodPause();
        flags &= ~FLAG_RADIO;
    } else {
        recordRadioListeningTime();
        stop(radio, 0.2f);
        flags &= ~FLAG_RADIO;
    }
}

void SoundManager::changeRadioStation(int station, bool playTune)
{
    if (flags & FLAG_RADIO) {
        recordRadioListeningTime();
        stop(radio, 0.0f);
        if (playTune)
            radio = playMusic("car_radio_tune", false, 0.2f);
        radioStations.setStation(station);
    } else {
        radioStations.setStation(station);
    }
    CHudManager::getInstance()->radio->setStation(station);
}

const char *SoundManager::getStationIconLabel(int station) const
{
    return radioStations.getIconAnimId(station == -1 ? currentStation : station);
}

void SoundManager::nextRadioStation()
{
    if (!(flags & FLAG_RADIO))
        return;
    int station = currentStation + 1;
    if (station >= radioStations.getStationCount())
        station = 0;
    changeRadioStation(station, true);
}

void SoundManager::lastRadioStation()
{
    if (!(flags & FLAG_RADIO))
        return;
    int station = currentStation - 1;
    if (station < 0)
        station = radioStations.getStationCount() - 1;
    changeRadioStation(station, true);
}

void SoundManager::recordRadioListeningTime()
{
    int station = radioStations.station;
    unsigned int time = Application::GetInstance()->device->timer->getTime();
    AchievementManager::getInstance()->recordRadioListening(station, (time - listeningStart) / 1000);
    listeningStart = time;
}

void SoundManager::resetRadioListeningTime()
{
    listeningStart = Application::GetInstance()->device->timer->getTime();
}

void SoundManager::handleIpodChange()
{
}

bool SoundManager::isUserMediaPlaying()
{
    return (flags & FLAG_IPOD) != 0;
}

int SoundManager::iPodGetPlayerState()
{
    return m_iPodPlayerState;
}

bool SoundManager::IsSoundPaused(vox::EmitterHandle &emitter)
{
    return engine->GetStatus(emitter) == vox::EMITTER_PAUSED;
}

bool SoundManager::IsSoundPlaying(vox::EmitterHandle &emitter)
{
    return engine->GetStatus(emitter) == vox::EMITTER_PLAYING;
}

bool SoundManager::isUserMusicPlaying()
{
    volatile bool isPlaying = false;
    isPlaying = Android::isUserMusicPlaying();
    glf::Console::Println("SoundManager::isUserMusicPlaying? %s", isPlaying ? "true" : "false");
    return isPlaying;
}

void SoundManager::play(vox::EmitterHandle &emitter, bool loop, float fadeIn)
{
    if (!isSuspended())
        vox::VoxEngine::GetVoxEngine().Play(emitter, loop, fadeIn);
}

void SoundManager::iPodStop()
{
    Android::stopUserMusic();
    m_iPodPlayerState = 2;
    m_iPodPlayerChangedState = true;
}

void SoundManager::iPodPause()
{
    Android::pauseUserMusic();
    m_iPodPlayerState = 1;
    flags |= FLAG_IPOD_PAUSED;
    m_iPodPlayerChangedState = true;
}

void SoundManager::iPodPlay()
{
    m_iPodPlayerState = 0;
    m_iPodPlayerChangedState = true;
}

void SoundManager::signalBackFromInterrupt()
{
    m_backFromInterrupt = true;
    m_timer = 0;
}

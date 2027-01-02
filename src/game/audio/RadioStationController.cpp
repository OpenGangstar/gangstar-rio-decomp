// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Adapted from gangstar-mv-decomp src/game/audio/RadioStationController.cpp.
// Rio replaces its counted arrays with vectors and names tracks by string.

namespace glitch {
namespace os {
class Randomizer {
public:
    static int rand();
};
}
}

// Declarations for the parts of the retail STL types used here.
class String {
public:
    const char *c_str() const { return m_data; }

private:
    char *m_data;
};

template <class T>
class Vector {
public:
    unsigned int size() const { return m_end - m_begin; }
    bool empty() const { return size() == 0; }
    T &operator[](unsigned int index) { return m_begin[index]; }
    const T &operator[](unsigned int index) const { return m_begin[index]; }
    // File-local in retail for int.
    void resize(unsigned int count);

private:
    T *m_begin;
    T *m_end;
    T *m_capacity;
};

namespace Structs {
struct RadioStation {
    Vector<String> jingles;
    Vector<String> songs;
    String iconAnim;
    int unknown_1c;
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    bool isUserMediaPlaying();
};

class RadioStationController {
public:
    struct RadioUse {
        Vector<int> songs;
        Vector<int> jingles;
    };

    // How often each kind of track is played.
    struct PlayFrequencies {
        int songs;
        int jingles;
        int ads;
    };

    const char *selectRandomSong(int station);
    const char *selectRandomJingle(int station);
    const char *selectRandomAd();
    const char *getNextTrackId();
    void _resetFrequencies();
    const char *getIconAnimId(int station) const;

private:
    enum { TRACK_SONG, TRACK_JINGLE, TRACK_AD };

    static const PlayFrequencies s_playFreqs;

    int unknown_00;
    Vector<int> m_availableAds;
    Vector<String> m_ads;
    int m_adCount;
    Vector<RadioUse> m_uses;
    Vector<Structs::RadioStation> m_stations;
    int m_stationCount;
    int m_frequencyCount;
    int *m_frequencies;
    int m_frequenciesRemaining;
    int m_station;
    bool m_adSkipped;
};

const char *RadioStationController::selectRandomSong(int station)
{
    Vector<int> &available = m_uses[station].songs;
    if (available.empty()) {
        available.resize(m_stations[station].songs.size());
        for (int i = 0; i < m_stations[station].songs.size(); ++i)
            m_uses[station].songs[i] = i;
    }
    int index = glitch::os::Randomizer::rand() % available.size();
    const char *song = m_stations[station].songs[available[index]].c_str();
    for (int i = index; i < available.size() - 1; ++i)
        available[i] = available[i + 1];
    available.resize(available.size() - 1);
    return song;
}

const char *RadioStationController::selectRandomJingle(int station)
{
    Vector<int> &available = m_uses[station].jingles;
    if (available.empty()) {
        available.resize(m_stations[station].jingles.size());
        for (int i = 0; i < m_stations[station].jingles.size(); ++i)
            m_uses[station].jingles[i] = i;
    }
    int index = glitch::os::Randomizer::rand() % available.size();
    const char *jingle = m_stations[station].jingles[available[index]].c_str();
    for (int i = index; i < available.size() - 1; ++i)
        available[i] = available[i + 1];
    available.resize(available.size() - 1);
    return jingle;
}

const char *RadioStationController::selectRandomAd()
{
    if (m_availableAds.empty()) {
        m_availableAds.resize(m_adCount);
        int i = 0;
        if (m_adCount > 0) {
            do {
                m_availableAds[i] = i;
                ++i;
            } while (i < m_adCount);
        }
    }
    int index = glitch::os::Randomizer::rand() % m_availableAds.size();
    const char *ad = m_ads[m_availableAds[index]].c_str();
    for (int i = index; i < m_availableAds.size() - 1; ++i)
        m_availableAds[i] = m_availableAds[i + 1];
    m_availableAds.resize(m_availableAds.size() - 1);
    return ad;
}

// Draws the next track kind; every other advertisement is replaced by another kind.
const char *RadioStationController::getNextTrackId()
{
    if (m_frequenciesRemaining == 0)
        _resetFrequencies();
    int index = glitch::os::Randomizer::rand() % m_frequenciesRemaining;
    int drawn = m_frequencies[index];
    int kind = drawn;
    if (drawn == TRACK_AD) {
        if (!m_adSkipped) {
            m_adSkipped = true;
        } else {
            if (m_frequenciesRemaining == 1) {
                _resetFrequencies();
                index = glitch::os::Randomizer::rand() % m_frequenciesRemaining;
                kind = m_frequencies[index];
            }
            if (kind == TRACK_AD) {
                ++index;
                if (index >= m_frequenciesRemaining)
                    index = 0;
                kind = m_frequencies[index];
            }
            m_adSkipped = false;
        }
    }
    --m_frequenciesRemaining;
    for (int i = index; i < m_frequenciesRemaining; ++i)
        m_frequencies[i] = m_frequencies[i + 1];
    switch (kind) {
    case TRACK_SONG:
        return selectRandomSong(m_station);
    case TRACK_JINGLE:
        return selectRandomAd();
    default:
        return selectRandomJingle(m_station);
    }
}

void RadioStationController::_resetFrequencies()
{
    int i;
    int end = s_playFreqs.songs;
    for (i = 0; i < end; ++i)
        m_frequencies[i] = TRACK_SONG;
    end += s_playFreqs.jingles;
    for (; i < end; ++i)
        m_frequencies[i] = TRACK_JINGLE;
    end += s_playFreqs.ads;
    for (; i < end; ++i)
        m_frequencies[i] = TRACK_AD;
    m_frequenciesRemaining = m_frequencyCount;
}

const char *RadioStationController::getIconAnimId(int station) const
{
    if (station < 0 || station >= m_stationCount)
        return "";
    if (SoundManager::getInstance()->isUserMediaPlaying())
        return "USER_PLAYLIST";
    return m_stations[station].iconAnim.c_str();
}

const RadioStationController::PlayFrequencies RadioStationController::s_playFreqs = {3, 1, 1};

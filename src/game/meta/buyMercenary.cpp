// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" long lrand48();

// The completion counters are kept multiplied by a random key; see missions/MissionCounters.cpp.
class Mission {
public:
    virtual ~Mission();
    void decode();
    void encode()
    {
        int keys[] = {13, 17, 19, 29, 31, 57, 97};
        key = keys[lrand48() % 7];
        encodedStoryCompleted = storyCompleted * key;
        encodedSideCompleted = sideCompleted * key;
        encodedOtherCompleted = otherCompleted * key;
    }

    int key;
    int encodedStoryCompleted;
    int encodedSideCompleted;
    int encodedOtherCompleted;
    unsigned char unknown_14[24];
    int storyCompleted;
    int unknown_30;
    int sideCompleted;
    int otherCompleted;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int flags; // Name inferred.
    Mission *mission;
};

// Debug command: adds five to the last completion counter, up to 99.
void buyMercenary(bool)
{
    Mission *mission = StoryManager::getInstance()->mission;
    mission->decode();
    mission->otherCompleted += 5;
    if (mission->otherCompleted > 99)
        mission->otherCompleted = 99;
    mission->encode();
}

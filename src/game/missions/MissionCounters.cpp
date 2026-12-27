// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The completion counters of a mission are kept multiplied by a random key, so that a
// memory search does not find them. Mission.cpp expands both functions at its call sites;
// this file holds the copies that other units call.

extern "C" long lrand48();

class Mission {
public:
    virtual ~Mission();
    void decode();
    void encode();

private:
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

void Mission::decode()
{
    int story = encodedStoryCompleted / key;
    int side = encodedSideCompleted / key;
    int other = encodedOtherCompleted / key;
    if (storyCompleted != story)
        storyCompleted = story;
    if (sideCompleted != side)
        sideCompleted = side;
    if (otherCompleted != other)
        otherCompleted = other;
}

void Mission::encode()
{
    int keys[] = {13, 17, 19, 29, 31, 57, 97};
    key = keys[lrand48() % 7];
    encodedStoryCompleted = storyCompleted * key;
    encodedSideCompleted = sideCompleted * key;
    encodedOtherCompleted = otherCompleted * key;
}

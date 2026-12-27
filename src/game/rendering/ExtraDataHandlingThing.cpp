// FLAGS: -O3 -fno-strict-aliasing
void *CustomAlloc(unsigned int size, const char *file, int line, int type);

inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

class ReadStream {
public:
    int unknown_00;
    int version; // name inferred from its copy into each loaded segment
};

class WriteStream {
};

class WriteFileStream : public WriteStream {
};

template<class T> WriteStream &operator<<(WriteStream &stream, const T &value);
template<class T> ReadStream &operator>>(ReadStream &stream, T &value);

class SSegmentExt;

struct SSegmentOwner {
    unsigned char unknown_00[16];
    SSegmentExt *segment;
};

struct SSegmentObject {
    unsigned char unknown_00[44];
    SSegmentOwner *owner;
};

class SSegmentExt {
public:
    SSegmentExt();

    short type;
    short flags;
    unsigned char unknown_04[12];
    bool isDetached() const { return hasFlag(flags, 128); } // name inferred
    static bool hasFlag(int flags, int mask) { return (flags & mask) != 0; }

    int version;
    unsigned int index;
    unsigned char unknown_18[4];
    SSegmentObject *object;
    unsigned char unknown_20[12];
};

class SSegmentExtPtr {
public:
    SSegmentExt *segment;
};

class World {
public:
    void Add(SSegmentExt &segment);
    void Remove(SSegmentExt &segment);

    static World sWorld;

private:
    int unknown_00; // the full size is unknown
};

class ExtraDataHandlingThing {
public:
    static void AddSegmentExt(SSegmentExt &segment);
    static void RemoveSegmentExt(SSegmentExt &segment);
    static void saveExtraData(const SSegmentExt *segment, WriteFileStream &stream);
    static void loadExtraData(SSegmentExtPtr &pointer, ReadStream &stream, unsigned int index);
};

void ExtraDataHandlingThing::AddSegmentExt(SSegmentExt &segment)
{
    if (segment.type != -1)
        World::sWorld.Add(segment);
}

void ExtraDataHandlingThing::RemoveSegmentExt(SSegmentExt &segment)
{
    World::sWorld.Remove(segment);
}

void ExtraDataHandlingThing::saveExtraData(const SSegmentExt *segment, WriteFileStream &stream)
{
    bool present = segment && segment->type != -1;
    stream << present;
    if (present)
        stream << *segment;
}

void ExtraDataHandlingThing::loadExtraData(SSegmentExtPtr &pointer, ReadStream &stream, unsigned int index)
{
    pointer.segment = 0;
    bool present = false;
    stream >> present;
    if (present) {
        SSegmentExt *segment = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Batching/SegmentExt.cpp", 593, 1) SSegmentExt();
        segment->version = stream.version;
        segment->index = index;
        stream >> *segment;
        if (!segment->isDetached() && segment->object && segment->object->owner)
            segment->object->owner->segment = segment;
        pointer.segment = segment;
    }
}

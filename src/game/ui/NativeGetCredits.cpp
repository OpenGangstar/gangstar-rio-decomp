// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
extern "C" {
char *strcpy(char *destination, const char *source);
char *strstr(const char *text, const char *pattern);
int sprintf(char *buffer, const char *format, ...);
}

void androidGetVersion(char *version);

namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

namespace gameswf {

class Player;
class ASValue;

// Partial layout of a 20-byte string that keeps short text inline.
class StringI {
public:
    StringI(const char *text);
    ~StringI()
    {
        if (isOnHeap())
            free_internal(value.heap.text, value.heap.capacity);
    }

private:
    bool isOnHeap() const { return value.local.length == -1; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    } value;
    int hash;
};

class RefCounted {
public:
    void addRef() const;
};

class ASObject : public RefCounted {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);

private:
    unsigned char members[92];
};

class ASArray : public ASObject {
public:
    ASArray(Player *player);
    void push(const ASValue &value);
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(ASObject *object_) : type(OBJECT), flags(0)
    {
        value.object = object_;
        if (value.object != 0)
            value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    ASObject *toObject() const { return type == OBJECT ? value.object : 0; }

private:
    enum Type { UNDEFINED = 0, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        ASObject *object;
        int words[2];
    } value;
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }
    Player *getPlayer() const;

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}

void EraseArray(gameswf::ASArray *array);

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

class Stream {
public:
    Stream();
    virtual ~Stream() {}
    virtual void Close();

    bool is_open;
};

class ResStream : public Stream {
public:
    ResStream(const char *name, int flags);
    virtual ~ResStream();
    bool isAtEnd() const { return position == size; }

private:
    unsigned char unknown_005[0x40b];
    int size;
    int capacity;
    int position;
    int unknown_41c;
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian = 0, BigEndian = 1 };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual void Close();
    signed char ReadByte();

private:
    Stream *stream;
    int unknown_0c;
};

static const int CREDITS_LINES = 610;
static const int VERSION_LINE = 8;

static char gVersionLine[64];

// Returns the lines of the credits to the menu. One line holds the version of the game.
void NativeGetCredits(const gameswf::FunctionCall &call)
{
    gameswf::ASObject *result = call.arg(0).toObject();
    gameswf::ASArray *lines = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASArray(call.getPlayer());
    EraseArray(lines);

    ResStream file("version.txt", 1);
    DataStream data(file, DataStream::LittleEndian);
    if (data.is_open) {
        while (!file.isAtEnd())
            data.ReadByte();
    }

    StringManager *strings = Application::s_application->strings;
    for (int i = 0; i < CREDITS_LINES; ++i) {
        const char *text = strings->getString(i);
        if (i == VERSION_LINE) {
            char format[64];
            strcpy(format, text);
            char *version_field = strstr(format, "%v");
            if (version_field != 0) {
                char version[32];
                androidGetVersion(version);
                version_field[1] = 's';
                sprintf(gVersionLine, format, version);
            }
            text = gVersionLine;
        }
        lines->push(gameswf::ASValue(text));
    }
    result->setMember("credits", gameswf::ASValue(lines));
}

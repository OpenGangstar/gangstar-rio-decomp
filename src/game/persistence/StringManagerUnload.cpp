// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include "StringManagerLibrary.h"

extern "C" char *strcat(char *, const char *);
extern "C" size_t strlen(const char *);
char *strchrs(char *text, const char *characters);
void removeAccent(char *text);

class Stream {
public:
    virtual ~Stream() {}
    virtual void unknown_08();

    bool isOpen;
};

class ResStream : public Stream {
public:
    ResStream(const char *path, int mode);
    virtual ~ResStream();

private:
    char unknown_08[0x418];
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual void unknown_08();
    int Read(void *buffer, int size);

private:
    Stream *stream;
    bool swapBytes;
};

namespace glf {
template <unsigned int Size> int Sprintf_s(char (&buffer)[Size], const char *format, ...);
}

class MenuMgr {
public:
    static char GetAutoLineFeed();
};


// The constructor of libstdc++ 4.4.3, which retail shares at 0x3f5048.
namespace std {
template <class C, class Traits, class Allocator>
basic_string<C, Traits, Allocator>::basic_string(const C *text, const Allocator &allocator)
    : _M_dataplus(_S_construct(text, text ? text + Traits::length(text) : text + size_t(-1), allocator), allocator)
{
}
}

// Retail has shared copies of these members. Together they call char_traits<char>::length so often that GCC expands it
// late, as in retail. Its result then gets a higher number than the position in string::assign, and the two stand in
// retail's order in the comparison.
template GameString::basic_string(const char *, const GameAllocator<char> &);
template int GameString::compare(const char *) const;
template GameString &GameString::operator=(const char *);

int StringManager::loadPackSheet(unsigned int pack, unsigned int sheet)
{
    static const char *const fontOpen = "<font color=\"#FFFF33\">";
    static const char *const fontClose = "</font>";
    static const char *const nbsp = "&nbsp;";
    static const char *const needles = "\\?!;|";

    char path[256];
    glf::Sprintf_s(path, "./%s.%s", sheets[sheet].name.c_str(), packNames[pack].c_str());
    ResStream file(path, 1);
    if (!file.isOpen)
        return 0;

    DataStream stream(file, DataStream::LittleEndian);
    unsigned short length;
    stream.Read(&length, sizeof(length));
    const int count = length;
    Sheet &target = sheets[sheet];
    for (unsigned int i = 0; i < count; ++i) {
        String &string = target.strings[i];
        char source[1024];
        char destination[2048];
        source[0] = 0;
        destination[0] = 0;
        stream.Read(&length, sizeof(length));
        const unsigned int sourceLength = length;
        stream.Read(source, sourceLength);
        source[sourceLength] = 0;
        char *last = source;
        int size = 0;
        char *found = strchrs(last, needles);
        while (found) {
            const int copied = found - last;
            memcpy(&destination[size], last, copied);
            size += copied;
            destination[size] = 0;
            switch (*found) {
            case '\\':
                ++found;
                switch (*found) {
                case '0':
                    memcpy(destination + size, fontOpen, strlen(fontOpen));
                    size += strlen(fontOpen);
                    break;
                case '1':
                    memcpy(destination + size, fontClose, strlen(fontClose));
                    size += strlen(fontClose);
                    break;
                case '\\':
                    destination[size++] = *found;
                    break;
                }
                break;
            case '?':
            case '!':
            case ';':
                int next;
                if (size == 0) {
                    next = 1;
                } else {
                    if (destination[size - 1] == ' ') {
                        memcpy(&destination[size - 1], nbsp, strlen(nbsp));
                        size += strlen(nbsp) - 1;
                    }
                    next = size + 1;
                }
                destination[size] = *found;
                size = next;
                break;
            case '|':
                destination[size++] = MenuMgr::GetAutoLineFeed();
                break;
            }
            last = ++found;
            found = strchrs(last, needles);
        }
        destination[size] = 0;
        strcat(destination + size, last);
        if (pack == 1)
            removeAccent(destination);
        string.text = destination;
    }
    target.isLoaded = true;
    return 1;
}

// Empties the texts of one sheet; the names of its strings stay.
void StringManager::unloadPackSheet(unsigned int pack, unsigned int sheet)
{
    if (isPackSheetLoaded(pack, sheet)) {
        for (unsigned int i = 0; i < sheets[sheet].strings.size(); ++i) {
            if (!sheets[sheet].strings[i].text.empty())
                sheets[sheet].strings[i].text.clear();
        }
        sheets[sheet].isLoaded = false;
    }
}

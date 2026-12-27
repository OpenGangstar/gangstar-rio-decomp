// FLAGS: -fno-strict-aliasing -fsigned-char
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

namespace glf {
int AndroidGetWifiState();
}

namespace gameswf {

struct ASValue {
    // Numbers are stored unaligned at +4.
    ASValue(const double &value) : type(2), flags(0) { memcpy(number, &value, sizeof(number)); }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

    unsigned char type;
    unsigned char flags;
    unsigned int number[2];
};

struct FunctionCall {
    ASValue *result;
};

}

void NativeGetNetWorkStatus(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(static_cast<double>(glf::AndroidGetWifiState()));
}

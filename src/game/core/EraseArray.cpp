// FLAGS: -fno-strict-aliasing
namespace gameswf {

// Allocation hint of the gameswf heap; the enumerator name is inferred.
enum MemHint { MEM_HINT_DEFAULT };

void free_internal(void *pointer, unsigned int size);

class ASValue {
public:
    ASValue() : type(0), flags(0) {}
    ~ASValue() { dropRefs(); }
    void dropRefs();

private:
    unsigned char type;
    unsigned char flags;
    unsigned char value[8] __attribute__((aligned(4)));
};

class ASArray {
public:
    void pop(ASValue *result);
    int size() const { return count; }

private:
    unsigned char unknown_00[84];
    int count;
};

}

void *operator new(unsigned int size, gameswf::MemHint hint);

void EraseArray(gameswf::ASArray *array)
{
    while (array->size() > 0) {
        gameswf::ASValue *value = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASValue;
        array->pop(value);
        value->~ASValue();
        gameswf::free_internal(value, 0);
    }
}

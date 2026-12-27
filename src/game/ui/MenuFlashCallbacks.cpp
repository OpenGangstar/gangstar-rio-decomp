// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }

namespace gameswf {

class Character;
class RenderState;

void free_internal(void *pointer, unsigned int size);

// The parts of gameswf's growable array that this file uses.
template <typename T>
class array {
public:
    array() : buffer(0), count(0), capacity(0), locked(false) {}
    ~array() { clear(); }
    int size() const { return count; }
    T &operator[](int index) { return buffer[index]; }

    void clear()
    {
        resize(0);
        release();
    }

    void resize(int new_count)
    {
        const int old_count = count;
        for (int i = new_count; i < old_count; ++i)
            buffer[i].~T();
        for (int i = old_count; i < new_count; ++i)
            ::new (buffer + i) T(0);
        count = new_count;
    }

private:
    void release()
    {
        if (!locked) {
            const int old_capacity = capacity;
            capacity = 0;
            if (buffer)
                free_internal(buffer, old_capacity * sizeof(T));
            buffer = 0;
        }
    }

    T *buffer;
    int count;
    int capacity;
    bool locked; // The buffer may not be freed or moved while this is set.
};

class CharacterHandle {
public:
    CharacterHandle(Character *character);
    ~CharacterHandle();
    void registerDisplayCallback(void (*callback)(RenderState &state, void *data), void *data);

private:
    unsigned char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
    void findCharacters(array<CharacterHandle> &found, CharacterHandle root, const char *name, int flags);
};

}

void NativeFlushTextCallback(gameswf::RenderState &state, void *data);

class MenuFlash : public gameswf::RenderFX {
public:
    void RegisterFlushTextCallback();
};

// Draws the buffered text whenever a character called "flush_text" is displayed.
void MenuFlash::RegisterFlushTextCallback()
{
    gameswf::array<gameswf::CharacterHandle> characters;
    findCharacters(characters, getRootHandle(), "flush_text", 8);
    for (int i = 0; i < characters.size(); ++i)
        characters[i].registerDisplayCallback(NativeFlushTextCallback, this);
}

// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// Kept apart from InGameMenuLayout.cpp: here ASValue must not hold a character array, because the
// stack protector would then place the argument behind the character handle.

namespace gameswf {
// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ~ASValue() { dropRefs(); }
    void dropRefs();

private:
    enum Type { BOOLEAN = 1 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        void *object;
    } value;
    int unknown_08;
};

// The size and the character buffer follow from the retail stack frame.
class CharacterHandle {
public:
    ~CharacterHandle();
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};
}

class MenuFlash : public gameswf::RenderFX {
};

class InGameMenuLayout {
public:
    void answerConfirmScreen(bool accepted);

private:
    unsigned char unknown_00[4];
    MenuFlash *flash;
};

void InGameMenuLayout::answerConfirmScreen(bool accepted)
{
    gameswf::ASValue argument(accepted);
    flash->getRootHandle().invokeMethod("IGM_force_answer_on_pop_up", &argument, 1);
}

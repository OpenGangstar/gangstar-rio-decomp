// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char

void operator delete(void *memory) throw();

namespace gameswf {

class ASValue {
public:
    ASValue() : type(0), flags(0) {}
    ASValue(const char *text) : type(0), flags(0) { setString(text); }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void setString(const char *text);
    void dropRefs();

private:
    unsigned char type;
    unsigned char flags;
    int unknown_04[2];
};

class CharacterHandle {
public:
    ~CharacterHandle();
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    unsigned char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};

}

typedef gameswf::RenderFX MenuFlash; // Class inferred from the calls made on it.

class MenuMgr {
public:
    static MenuMgr *getInstance();
    MenuFlash *GetShopsFlash();
};

class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash, bool ownsFlash) : flash(flash), ownsFlash(ownsFlash) {}
    virtual ~SpecialFlashLayout()
    {
        if (ownsFlash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

protected:
    MenuFlash *flash;
    bool ownsFlash;
};

class CashShopLayout : public SpecialFlashLayout {
public:
    CashShopLayout();
    virtual ~CashShopLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void NativeBackKeyinBoostShop();
};

CashShopLayout::CashShopLayout()
    : SpecialFlashLayout(MenuMgr::getInstance()->GetShopsFlash(), false)
{
}

CashShopLayout::~CashShopLayout()
{
}

void CashShopLayout::Update(int elapsed)
{
    flash = MenuMgr::getInstance()->GetShopsFlash();
    SpecialFlashLayout::Update(elapsed);
}

void CashShopLayout::Render()
{
    SpecialFlashLayout::Render();
}

void CashShopLayout::NativeBackKeyinBoostShop()
{
    MenuMgr::getInstance()->GetShopsFlash()->getRootHandle().invokeMethod("NativeReleaseRespectShop", 0, 0);
}

// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *memory) throw();

namespace gameswf {

enum ScreenType { SCREEN_0 };
enum ScaleMode { SCALE_1 = 1 };

class RenderFX {
public:
    virtual ~RenderFX();
    virtual void unknown_08();
    virtual void unknown_0c();

    void unloadTextures();
    void setViewport(int x, int y, int width, int height);
    void setBounds(int x, int y, int width, int height, ScaleMode mode);
    void render(ScreenType screen);
};

}

class Application {
public:
    static int GetViewportWidth();
    static int GetViewportHeight();
};

// Base of the menus that show one Flash movie.
class SpecialFlashLayout {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~SpecialFlashLayout()
    {
        if (ownsFlash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

private:
    gameswf::RenderFX *flash;
    bool ownsFlash;
};

// The width to height ratio that the menu movies are drawn for.
struct MenuRatio {
    MenuRatio() : value(4.0f / 3.0f) {}

    float value;
};

void SpecialFlashLayout::Release()
{
    flash->unloadTextures();
    flash->unknown_0c();
    delete flash;
    flash = 0;
}

void SpecialFlashLayout::Render()
{
    const int width = Application::GetViewportWidth();
    const int height = Application::GetViewportHeight();
    flash->setViewport(0, 0, width, height);
    static MenuRatio ratio;
    flash->setBounds(0, 0, width, static_cast<int>(width / ratio.value + 1.0f), gameswf::SCALE_1);
    flash->render(gameswf::SCREEN_0);
}

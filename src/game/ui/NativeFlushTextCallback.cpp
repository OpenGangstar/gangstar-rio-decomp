// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace gameswf {
class RenderState;

class RenderFX {
public:
    void flushBufferedText();
};
}

// Callback before a movie draws something that must cover the text collected so far.
void NativeFlushTextCallback(gameswf::RenderState &, void *renderFx)
{
    static_cast<gameswf::RenderFX *>(renderFx)->flushBufferedText();
}

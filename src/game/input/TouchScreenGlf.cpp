// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *) throw();

// Partial view: the base has more virtual methods than are listed here.
class TouchScreenBase {
public:
    TouchScreenBase();
    virtual ~TouchScreenBase();
    virtual void update(double elapsed);
    virtual bool canUpdate() const;
    virtual float getLeftBound() const = 0;
    virtual float getRightBound() const = 0;
    virtual float getTopBound() const = 0;
    virtual float getBottomBound() const = 0;

    static TouchScreenBase *s_touchScreenBase;

private:
    unsigned char unknown_04[464];
};

class TouchScreenGlf : public TouchScreenBase {
public:
    TouchScreenGlf();
    virtual ~TouchScreenGlf() {}
    virtual float getLeftBound() const { return 0.0f; }
    virtual float getRightBound() const { return 0.0f; }
    virtual float getTopBound() const { return 0.0f; }
    virtual float getBottomBound() const { return 0.0f; }

private:
    int unknown_1d4;
};

TouchScreenGlf::TouchScreenGlf()
{
    s_touchScreenBase = this;
    unknown_1d4 = 0;
}

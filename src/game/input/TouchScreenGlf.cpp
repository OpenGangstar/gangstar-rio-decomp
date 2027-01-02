// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *) throw();

namespace glf {
template <typename T> struct Point;
}

namespace glitch {
namespace core {
template <typename T> class rect;
}
}

template <typename T> class GameAllocator;
namespace std {
template <typename T, typename Allocator> class list;
}

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const;
};

// Names and parameters of the virtual functions come from retail's vtables; their return types are inferred.
class TouchScreenBase : public IUpdatable {
public:
    TouchScreenBase();
    virtual ~TouchScreenBase();
    virtual void update(double elapsed);
    virtual float getLeftBound() const = 0;
    virtual float getRightBound() const = 0;
    virtual float getTopBound() const = 0;
    virtual float getBottomBound() const = 0;
    virtual void touchBegan(const glf::Point<short> &point, long id, int type);
    virtual void touchMoved(const glf::Point<short> &point, long id, int type);
    virtual void touchEnded(const glf::Point<short> &point, long id, int type);
    virtual void touchCancelled(const glf::Point<short> &point, long id, int type);
    virtual bool isRegionPressed(const glitch::core::rect<float> &region) const;
    virtual long getTouchIDInitiatedInRegion(const glitch::core::rect<float> &region) const;
    virtual long getTouchIDInRegion(const glitch::core::rect<float> &region) const;
    virtual glf::Point<short> *getTouchPoint(long id);
    virtual int getTouchType(long id);
    virtual glf::Point<short> *getFirstTouchPoint(long id);
    virtual int getNumPoints(long id) const;
    virtual glf::Point<short> getTouchDisplacement(long id) const;
    virtual int getSwipeDirection(long id) const;
    virtual std::list<long, GameAllocator<long> > getTouchIDList() const;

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

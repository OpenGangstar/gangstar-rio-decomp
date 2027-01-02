// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// GPSManager::drawGPS alone, because its material views differ from those of GPSManager.cpp.
extern "C" float cosf(float x);
extern "C" float sinf(float x);
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);


namespace glitch {

namespace core {

template<class T> class vector2d {
public:
    vector2d() : X(0), Y(0) {}
    vector2d &operator=(const vector2d &other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    T X;
    T Y;
};

template<class T> class dimension2d {
public:
    T Width;
    T Height;
};

template<class T> class vector3d;

template<class T> class rect {
public:
    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

template<class T> class CMatrix4;
extern const CMatrix4<float> IdentityMatrix;

template<class T> class CMatrix4 {
public:
    CMatrix4(const CMatrix4 &other) : definitelyIdentityMatrix(false) { *this = other; }

    T &operator[](unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};

extern const CMatrix4<float> IdentityMatrix;

}

namespace video {

class CMaterial;
class CVertexAttributeMap;

int raiseReferences(const CMaterial *material, int amount); // unnamed in retail; name inferred
inline void intrusive_ptr_add_ref(const CMaterial *material) { raiseReferences(material, 1); }
void intrusive_ptr_release(const CMaterial *material);

}

}

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template<class U> intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

// Called out of line in this file.
template <> const glitch::video::CMaterial *intrusive_ptr<const glitch::video::CMaterial>::operator->() const;

}

namespace glitch {

namespace video {

class IVideoDriver {
public:
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);

    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void setTransform(int state, const core::CMatrix4<float> &matrix);
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual void slot_140();
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual void slot_164();
    virtual void slot_168();
    virtual bool getScissorEnable() const;
    virtual void slot_170();
    virtual const core::rect<int> &getScissor() const;
};

class CMaterialRenderer {
public:
    IVideoDriver *getDriver() const { return driver; }

private:
    int references;
    IVideoDriver *driver;
};

class CMaterial {
public:
    unsigned char getTechnique() const;
    const boost::intrusive_ptr<CMaterialRenderer> &getMaterialRenderer() const { return renderer; }

private:
    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

void setScissor(const boost::intrusive_ptr<CMaterial> &material, const core::rect<int> &area);
void setScissorEnable(const boost::intrusive_ptr<CMaterial> &material, bool enable);

// The two getters and their unused getTechnique() call are inferred from GPSManager::drawGPS.
inline const core::rect<int> &getScissor(const boost::intrusive_ptr<const CMaterial> &material)
{
    material->getTechnique();
    return material->getMaterialRenderer()->getDriver()->getScissor();
}

inline bool getScissorEnable(const boost::intrusive_ptr<const CMaterial> &material)
{
    material->getTechnique();
    return material->getMaterialRenderer()->getDriver()->getScissorEnable();
}

}

}

template<class T> class GameAllocator;

namespace std {

template<class T, class Allocator> class vector {
    T *first;
    T *last;
    T *limit;
};

}

typedef glitch::core::vector3d<float> Vector3;

glitch::video::IVideoDriver *GetVideoDriver();

class Map;

class GPS {
public:
    bool isGPSEnabled() const;
    void drawGPS();
};

class LevelObject {
public:
    unsigned char unknown_00[80];
    int metatype;
};

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    // Both names are inferred from the tests in GPSManager::update.
    bool isCar(int metatype) const { return metatypes[metatype].type == 4; }
    bool isMotorcycle(int metatype) const { return metatypes[metatype].type == 5; }

    static GameObjectManager sGom;

private:
    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
};

class Player {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
    virtual void slot_c0();
    virtual void slot_c4();
    virtual void slot_c8();
    virtual void slot_cc();
    virtual void slot_d0();
    virtual void slot_d4();
    virtual void slot_d8();
    virtual void slot_dc();
    virtual void slot_e0();
    virtual void slot_e4();
    virtual void slot_e8();
    virtual void slot_ec();
    virtual void slot_f0();
    virtual void slot_f4();
    virtual void slot_f8();
    virtual void slot_fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual LevelObject *getVehicle();

    static Player *s_player;
};

class GPSManager {
public:
    void drawGPS();
    bool isGPSEnabled() const { return missionGPS->isGPSEnabled() || manualGPS->isGPSEnabled(); }

private:
    GPS *missionGPS;
    GPS *manualGPS;
    Map *map;
    int unknown_0c;
    glitch::core::vector2d<float> center; // The names of these members are inferred from drawGPS.
    glitch::core::vector2d<float> position;
    glitch::core::vector2d<float> scale;
    float angle;
    bool useScissor;
    glitch::core::rect<int> scissor;
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    std::vector<Vector3, GameAllocator<Vector3> > missionDestinations;
};

// Not matching: 6 words since round 24. The blocks that call drawGPS() of manualGPS and of missionGPS are exchanged at the end
// (retail: manualGPS first). Both have the frequency 396. The registers agree, and no mark is needed any more.
// Round 24, six attempts (w16). What corrected r6 and r7:
// - Both GPS tests are in an inline member. GCC then threads the jumps so that the block that sets up the matrix gets the
//   frequency 2487 instead of 508.
// - The matrix is made by a copy constructor (flag cleared, then an assignment). It is a call while GCC estimates the
//   frequencies, so the drawing part is less likely (1365 instead of 2137). A separate assignment behind the trivial
//   constructor does not do that. The matrix then has the total of 6320, above that of the material.
// - Without "used" on getScissorEnable(), because GCC does not expand a late call with a frequency below 0.1.
// The replay with build/shared/blockheap.py gives retail's order if the release at the end of getScissor() weighs 484 to 694
// instead of 477, for example 535. It has that value if getScissor() is a function of its own during the estimate.
// Tried: static without inline for both getters (same code). Not tried: a late helper that tests useScissor itself and saves the
// scissor; its call has the frequency 0.137, so GCC would expand it, and getScissor() could be a late call in it.
// Round 25, six attempts (w16); still 6 words, the code is unchanged. One unit of difference between the two blocks is enough
// (397 for manualGPS or 395 for missionGPS). Late means an inline member template with an extern template.
// - The first useScissor block in a late helper, test included: the two blocks get retail's order, but the block rises from
//   683 to 833 (an early return in the helper), the material gets the higher total (6560) and 33 words differ. A late converting
//   constructor of intrusive_ptr lowers it to 532; the block then goes out of line (900 bytes).
// - Everything from the first useScissor test to the end in one late helper, with the saved values declared outside and passed by
//   reference: blocks and registers are right, and 12 words are left. They only exchange the slots sp+88 and sp+92 of the two
//   temporary pointers. If the first temporary gets a scope or a small helper of its own, the slots are right and the two
//   blocks are exchanged again (6 words). With the saved values inside, r8 is not used (23 words).
// - Late helpers for the GPS tests, for the test of the vehicle, for one GPS object and for other runs of statements, late getters, a
//   late copy constructor and a late operator[]: no gain.
// Round 33, six attempts (w16); still 6 words, the code is unchanged. All 6 words are the exchange of the two blocks.
// - Correction to round 25: with everything from the first useScissor test in one late helper the blocks are exchanged too. The 12 words
//   are 6 for the slots and 6 for the blocks. A plain member for the first useScissor block inside that helper repairs the slots only.
// - Replay of the heap: the order does not need another weight of the two blocks. One unit in the scissor part is enough: either the first
//   release has 478 or more instead of 477, or the second raise and the second release both have 476.
// - 395 or 397 for one of the two blocks cannot come from rounding, because 29 percent of 1365 is 395.85. A late helper for the second test
//   and the rest keeps 396.
// - A getScissor() that returns through a parameter: same code; late with its own pointer, 900 bytes, because the useScissor block then
//   starts with a call and falls to 29 percent. Late helper for the getScissorEnable() part: its release gets 535, but that is the wrong
//   release.
// - vector2d with its components in an array: same code.
// Round 32, three attempts (w03; 12, 10 and 9 variants); still 6 words, the code is unchanged.
// - Replay: the two useScissor parts only have to differ from each other. The order is right if the raise and the release of the first are
//   both higher than 477 (535 and 581 tried), if only its release is higher (478, 485, 535), or if the raise and the release of the second
//   are both lower (476, 412 and 342). The same change in both parts, or any other block alone, does not exchange the blocks.
// - Other forms of the tests of the vehicle, the kind and the GPS objects (nested, as early returns, in a bool) keep 1365 and all 477.
// - getScissorEnable() with the result through a reference, early: same code. Late, alone or with setScissorEnable(): it stays a call (740
//   to 792 bytes), because the part runs 0.068 times per call and GCC asks for 0.1.
// - The kind and the GPS test in one condition raise that to 0.175, and the late helpers are expanded: 896 bytes, but 18 or 22
//   words, because r6 and r7 are exchanged again. Both drawGPS() blocks then have 1016 and keep the wrong order.
// The notes of the earlier rounds follow; their numbers belong to the earlier form.
// Until round 20: right size, but the registers r6 and r7 were swapped between the address of the matrix and the
// address of the material (12 words). Retail keeps the matrix in r6 and the material in r7.
// The register allocator serves the address with the higher total block frequency first. Here the material has 641 and
// the matrix 313, because jump threading lowers the frequency of the block that sets up the matrix. When a member
// function tests both GPS objects, the values are 839 and 709; the matrix would come first if the branch for
// "useScissor" had the probability 0.29 of a branch that starts with a call, but GCC then does not
// expand getScissor(), as an unlikely call. Tried: helper functions for the matrix, the material and the scissor, a guard object,
// other matrix statement orders, other early returns.
// Round 12, two attempts, no gain. Static getters with a delayed constructor of intrusive_ptr (24 forms) lower the blocks
// for "useScissor" to 29 percent, but GCC then moves them out of line, which retail does not have; above about a third
// they stay in line, and then the material keeps the higher total. Joining the two GPS tests by a predicate, early
// returns or a member for the drawing (33 forms) repairs the frequency of the matrix block (2138 to 2995 instead of
// 508); the totals are then 804 and 639 up to 890 and 811, still in the wrong order.
// Round 15, two attempts, no gain: the tests of the vehicle and of both GPS objects as nested tests, predicates and early
// returns with delayed getters (36 forms); real members of intrusive_ptr with and without marks and -fno-unit-at-a-time
// (32 forms). All forms of 896 bytes keep the exchange of r6 and r7.
// Round 16, three attempts (48 forms each), no gain. A delayed constructor of intrusive_ptr with each choice of delayed
// getters gives 676 to 876 bytes: the calls in the "useScissor" block then have the frequency 0.06, below the limit 0.1
// under which GCC does not expand a call that makes the code grow. With hot-bb-frequency-fraction=2000 GCC expands them,
// but the size is 900 bytes and r6 and r7 stay exchanged. The limits 0, 1 and 2 for jump threading keep the exchange.
// Round 17, one attempt, no gain: extern templates of six members of intrusive_ptr and CMatrix4, alone and in pairs, with
// and without the mark on getScissorEnable() (44 variants). All forms of 896 bytes keep the exchange.
// Round 20, two attempts, no gain; the code is unchanged. Helpers for the two scissor blocks, static or delayed, with
// nested tests or early returns, and three forms of the two GPS tests (50 variants): the material keeps the higher total
// in all that were examined (639 to 887 against 313 to 709). An early return in a void helper has no estimate of its own.
// The matrix through a reference, a pointer, a helper for its set-up or for setTransform() (36 variants): same exchange.
// The order needs about a quarter less weight on the two scissor blocks together.
void GPSManager::drawGPS()
{
    LevelObject *vehicle = Player::s_player->getVehicle();
    if (!vehicle)
        return;
    const int metatype = vehicle->metatype;
    if (!(GameObjectManager::sGom.isCar(metatype) || GameObjectManager::sGom.isMotorcycle(metatype)
          || metatype == 5))
        return;
    if (isGPSEnabled()) {
    glitch::core::CMatrix4<float> matrix(glitch::core::IdentityMatrix);
    const float c = cosf(angle);
    const float s = sinf(angle);
    const float x = center.X;
    const float y = center.Y;
    matrix[0] = scale.X * c;
    matrix[1] = scale.Y * s;
    matrix[4] = -s * scale.X;
    matrix[5] = scale.Y * c;
    matrix[12] = position.X + (x - x * c + s * y) * scale.X;
    matrix[13] = position.Y + (y - s * x - y * c) * scale.Y;

    glitch::video::IVideoDriver *driver = GetVideoDriver();
    driver->setMaterial(material, material.get() ? material.get()->getTechnique() : 0xff, 0);
    driver->setTransform(0, matrix);

    glitch::core::rect<int> oldScissor;
    bool oldScissorEnable;
    if (useScissor) {
        oldScissor = glitch::video::getScissor(material);
        glitch::video::setScissor(material, scissor);
        oldScissorEnable = glitch::video::getScissorEnable(material);
        glitch::video::setScissorEnable(material, true);
    }
    if (manualGPS->isGPSEnabled())
        manualGPS->drawGPS();
    if (missionGPS->isGPSEnabled())
        missionGPS->drawGPS();
    if (useScissor) {
        glitch::video::setScissorEnable(material, oldScissorEnable);
        glitch::video::setScissor(material, oldScissor);
    }
    }
}

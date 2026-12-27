// FLAGS: -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp, src/game/rendering/CGameFactory.cpp. Rio
// has more name prefixes and a factory class of its own.

extern "C" char *strstr(const char *text, const char *pattern);

namespace glitch {
namespace collada {

class CColladaFactory {
public:
    virtual ~CColladaFactory();

private:
    bool unknown_04;
};

}
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    explicit CLightFactory(bool unknown);
    virtual ~CLightFactory();
};

// Its virtual functions are not modelled.
class CLightFactoryVBO : public CLightFactory {
public:
    CLightFactoryVBO() : CLightFactory(false) {}
    virtual ~CLightFactoryVBO();

    static CLightFactoryVBO *getInstance()
    {
        static CLightFactoryVBO sLightFactory;
        return &sLightFactory;
    }
};

glitch::collada::CColladaFactory *GetFactoryFromName(const char *name)
{
    const char *prefixes[] = {
        "car_", "char_", "boat_", "bike_", "heli_", "gun_", "metro_", "atv", "bus", "plane", "tank", "train_",
    };
    for (int i = 0; i < 12; ++i) {
        const char *match = strstr(name, prefixes[i]);
        if (match && (match == name || match[-1] == '/'))
            return CLightFactoryVBO::getInstance();
    }
    return 0;
}

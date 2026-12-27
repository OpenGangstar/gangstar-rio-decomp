// FLAGS: -fno-strict-aliasing
// Texture policies of the customized Glitch engine.

#define FILE_NAME "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/GLitchExtensions/CCustomIrrFactory.cpp"

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace boost {
template <class T> class intrusive_ptr;
}

namespace glitch {
namespace video {

class ITexture;
class CTextureManager;

class CTextureMemoryPoolManager {
public:
    CTextureMemoryPoolManager(unsigned int size, CTextureManager *manager);

private:
    unsigned char unknown_00[200];
};

}
}

class CustomTexturePolicy {
public:
    CustomTexturePolicy(glitch::video::CTextureMemoryPoolManager *pools);
    virtual ~CustomTexturePolicy();

private:
    glitch::video::CTextureMemoryPoolManager *pools;
};

class ITexturePolicySelector {
public:
    virtual ~ITexturePolicySelector() {}
    virtual CustomTexturePolicy *selectPolicy(const boost::intrusive_ptr<glitch::video::ITexture> &texture) = 0;
};

class CustomTexturePolicySelector : public ITexturePolicySelector {
public:
    CustomTexturePolicySelector(glitch::video::CTextureManager *manager);
    virtual ~CustomTexturePolicySelector() { delete policy; }
    virtual CustomTexturePolicy *selectPolicy(const boost::intrusive_ptr<glitch::video::ITexture> &texture);

private:
    CustomTexturePolicy *policy;
};

CustomTexturePolicySelector::CustomTexturePolicySelector(glitch::video::CTextureManager *manager)
{
    policy = new (FILE_NAME, 125, 1) CustomTexturePolicy(
        new (FILE_NAME, 126, 1) glitch::video::CTextureMemoryPoolManager(64 * 1024 * 1024, manager));
}

CustomTexturePolicy *CustomTexturePolicySelector::selectPolicy(const boost::intrusive_ptr<glitch::video::ITexture> &)
{
    return policy;
}

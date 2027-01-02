// FLAGS: -fno-strict-aliasing -fsigned-char
#include "ColladaFactory.h"

class CCustomResFactory : public glitch::collada::CColladaFactory {
public:
    virtual ~CCustomResFactory() {}
    virtual boost::intrusive_ptr<glitch::video::ITexture> createImage(const glitch::collada::CColladaDatabase &database,
                                                                      glitch::video::IVideoDriver *driver,
                                                                      glitch::collada::SImage *image);
};

class CCustomLowResFactory : public CCustomResFactory {
public:
    __attribute__((used)) virtual ~CCustomLowResFactory() {}
    virtual glitch::collada::SBufferConfig getVertexBufferConfig(
        const glitch::collada::CColladaDatabase &database, glitch::collada::SGeometry *geometry);
    virtual glitch::collada::SBufferConfig getIndexBufferConfig(
        const glitch::collada::CColladaDatabase &database, glitch::collada::SGeometry *geometry);
};

glitch::collada::SBufferConfig CCustomLowResFactory::getVertexBufferConfig(
    const glitch::collada::CColladaDatabase &, glitch::collada::SGeometry *)
{
    return glitch::collada::SBufferConfig(0, false, 6);
}

glitch::collada::SBufferConfig CCustomLowResFactory::getIndexBufferConfig(
    const glitch::collada::CColladaDatabase &, glitch::collada::SGeometry *)
{
    return glitch::collada::SBufferConfig(0, false, 6);
}

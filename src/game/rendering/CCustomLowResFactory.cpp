// FLAGS: -fno-strict-aliasing -fsigned-char
namespace glitch {
namespace collada {

class CColladaDatabase;
struct SGeometry;

// Meaning of the fields is not established.
struct SBufferConfig {
    SBufferConfig(int a, bool b, int c) : unknown_00(a), unknown_04(b), unknown_08(c) {}

    int unknown_00;
    bool unknown_04;
    int unknown_08;
};

// The functions between the destructor and the buffer hooks are not declared;
// only the destructor's vtable use matters here.
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

}
}

class CCustomResFactory : public glitch::collada::CColladaFactory {
public:
    virtual ~CCustomResFactory() {}
    virtual void createImage();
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

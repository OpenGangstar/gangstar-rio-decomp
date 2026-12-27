// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "ScriptManager.h"

namespace Data {

class Record { // name inferred
public:
    virtual void finalize() = 0;
    virtual void read(IStreamBase *stream) = 0;
};

class Prop : public Record {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    GameString name; // names inferred
    GameString file;
    GameString attachment;
};

}

namespace glitch {
namespace collada {

class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

}

namespace video {

class IVideoDriver;

}
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }

    CLightFactory(bool unknown);
    ~CLightFactory();
};

glitch::video::IVideoDriver *GetVideoDriver();
boost::intrusive_ptr<glitch::scene::ISceneNode> ConstructScene(const char *filename,
                                                               glitch::collada::CColladaFactory *factory);

// Retail's unit has other users of _M_grab(). The explicit instance delays its expansion until after branch prediction,
// which orders the cold blocks of the string assignments.
template char *std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::_Rep::_M_grab(const GameAllocator<char> &);

void ScriptManager::loadProps()
{
    GetVideoDriver();
    Data::Prop data;
    IStreamBase *stream = FileSystemBase::s_fileSystemBase->open("./Props.pyarray");
    int count;
    readValue(stream, count);
    props = new (SCRIPT_MANAGER_FILE, 943, 2) Prop[count];
    for (int i = 0; i < count; ++i) {
        data.read(stream);
        boost::intrusive_ptr<glitch::scene::ISceneNode> node =
            ConstructScene(data.file.c_str(), CLightFactory::getInstance());
        props[i] = Prop(node, data.name.c_str(), data.attachment.c_str());
    }
    FileSystemBase::s_fileSystemBase->close(stream);
}

// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" char *strstr(const char *text, const char *pattern);

namespace glitch {

class ReferenceCount {
public:
    void grab() const { __sync_add_and_fetch(&value, 1); }

    mutable int value;
};

class IReferenceCounted : public ReferenceCount {
public:
    virtual ~IReferenceCounted();
};

void intrusive_ptr_release(const IReferenceCounted *object);

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer);
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            px->grab();
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *get() const { return px; }
    void swap(intrusive_ptr &other)
    {
        T *old = px;
        px = other.px;
        other.px = old;
    }

private:
    T *px;
};

}

namespace glitch {

namespace video {
class IVideoDriver;
}

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
};
}

namespace collada {

class CResFile : public IReferenceCounted {
};

class CRootSceneNode : public scene::ISceneNode {
};

class CColladaFactory;

class CColladaDatabase {
public:
    CColladaDatabase() : factory(&DefaultFactory), unknown_08(0), unknown_0c(0), unknown_10(0) {}
    CColladaDatabase(const char *file, CColladaFactory *factory = 0);
    CColladaDatabase(const CColladaDatabase &other)
        : file(other.file), factory(other.factory), unknown_08(0), unknown_0c(0), unknown_10(0)
    {
    }
    ~CColladaDatabase();

    CColladaDatabase &operator=(const CColladaDatabase &other)
    {
        CColladaDatabase temporary(other);
        temporary.swap(*this);
        return *this;
    }
    void swap(CColladaDatabase &other)
    {
        file.swap(other.file);
        CColladaFactory *oldFactory = factory;
        factory = other.factory;
        other.factory = oldFactory;
    }
    bool isLoaded() const { return file.get() != 0; }

    boost::intrusive_ptr<CRootSceneNode> constructScene(video::IVideoDriver *driver, unsigned int flags) const;

    static CColladaFactory DefaultFactory;

private:
    boost::intrusive_ptr<CResFile> file;
    CColladaFactory *factory;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
};

}
}

glitch::video::IVideoDriver *GetVideoDriver();

// Loads a scene from a .bdae file. The meaning of the flag is inferred: it adds bit 0 to the options.
boost::intrusive_ptr<glitch::scene::ISceneNode> ConstructScene(const char *file, bool shared,
                                                               glitch::collada::CColladaFactory *factory)
{
    glitch::collada::CColladaDatabase database;
    if (strstr(file, ".bdae")) {
        database = glitch::collada::CColladaDatabase(file, factory);
        if (database.isLoaded()) {
            const unsigned int options = !shared ? 2 : 3;
            return database.constructScene(GetVideoDriver(), options);
        }
    }
    return 0;
}

boost::intrusive_ptr<glitch::scene::ISceneNode> ConstructScene(const char *file, glitch::collada::CColladaFactory *factory)
{
    return ConstructScene(file, true, factory);
}

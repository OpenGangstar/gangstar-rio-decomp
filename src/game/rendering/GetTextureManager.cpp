class CTextureManager;

class IVideoDriver {
public:
    unsigned char unknown_00[200];
    CTextureManager *textureManager;
};

IVideoDriver *GetVideoDriver();

// The return type is inferred from the driver member that is read.
CTextureManager *GetTextureManager()
{
    return GetVideoDriver()->textureManager;
}

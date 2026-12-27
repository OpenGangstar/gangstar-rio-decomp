namespace glitch {
namespace video {
class IVideoDriver;
}

// Only the member that GetVideoDriver reads is known here.
class IDevice {
public:
    unsigned char unknown_00[8];
    video::IVideoDriver* videoDriver;
};
}

glitch::IDevice* GetDevice();

glitch::video::IVideoDriver* GetVideoDriver()
{
    return GetDevice()->videoDriver;
}

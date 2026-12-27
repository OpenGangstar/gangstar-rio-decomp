class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    void *device;
};

void *GetDevice()
{
    return Application::s_application->device;
}

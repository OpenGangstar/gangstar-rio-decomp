typedef unsigned int size_t;
extern "C" int strncmp(const char *left, const char *right, size_t count);

extern "C" const unsigned char *glGetString(unsigned int name);

enum {
    GL_RENDERER = 0x1f01,
    GL_VERSION = 0x1f02
};

const char *GetRendererName()
{
    glGetString(GL_VERSION);
    const char *renderer = reinterpret_cast<const char *>(glGetString(GL_RENDERER));
    if (strncmp("PowerVR MBX", renderer, 11) == 0)
        return "PowerVR MBX";
    return "PowerVR SGX";
}

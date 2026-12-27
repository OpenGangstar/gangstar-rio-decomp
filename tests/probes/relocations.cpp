/*
 * Relocation probe: small public libpng, libjpeg and curl functions that
 * cover each way position-independent code refers to other symbols. Structures
 * keep only what the retail code reads. This file earns no game progress.
 */
extern "C" {

typedef unsigned char png_byte;
typedef unsigned int png_size_t;

struct png_struct {
    png_byte unknown_000[276];
    void (*read_data_fn)(png_struct *, png_byte *, png_size_t);
};

void png_error(png_struct *png_ptr, const char *message) __attribute__((noreturn));

/* PC-relative string. */
const char *png_get_header_ver(const png_struct *)
{
    return "1.5.26";
}

/* Tail call to a defined function. */
const char *png_get_libpng_ver(const png_struct *png_ptr)
{
    return png_get_header_ver(png_ptr);
}

/* Direct call with a string argument. */
void png_read_data(png_struct *png_ptr, png_byte *data, png_size_t length)
{
    if (png_ptr->read_data_fn != 0)
        (*png_ptr->read_data_fn)(png_ptr, data, length);
    else
        png_error(png_ptr, "Call to NULL read function");
}

/* Tail call to an import. */
void *memset(void *destination, int value, unsigned int size);

void jzero_far(void *target, unsigned int bytes)
{
    memset(target, 0, bytes);
}

/* Call to a compiler runtime function. */
long jround_up(long a, long b)
{
    a += b - 1L;
    return a - (a % b);
}

/* File-local zero-initialized variable. */
long time(long *result);
unsigned int Curl_rand(void);
static unsigned int randseed;

void Curl_srand(void)
{
    randseed = (unsigned int)time(0);
    Curl_rand();
    Curl_rand();
    Curl_rand();
}

/* Global variable through the GOT. */
extern void (*Curl_cfree)(void *);

void Curl_safefree(void *ptr)
{
    if (ptr)
        Curl_cfree(ptr);
}

}

/* Table with pointers to defined functions and to an import. */
namespace vox {

class MiniBus {
public:
    virtual ~MiniBus();
    virtual void pure() = 0;
};

MiniBus::~MiniBus()
{
}

}

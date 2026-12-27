/*
 * Compiler calibration probe: small functions of the public libpng 1.5 API.
 * The structure keeps only the two members the retail code reads, at the
 * offsets it reads them from. This file earns no game progress.
 */
typedef unsigned char png_byte;
typedef unsigned int png_uint_32;

typedef struct {
    png_byte unknown_00[12];
    png_uint_32 rowbytes;
    png_byte unknown_10[13];
    png_byte channels;
} png_info;

png_uint_32 png_access_version_number(void)
{
    return 10526;
}

png_uint_32 png_get_uint_32(const png_byte *buf)
{
    return ((png_uint_32)buf[0] << 24) + ((png_uint_32)buf[1] << 16)
        + ((png_uint_32)buf[2] << 8) + (png_uint_32)buf[3];
}

void png_save_uint_32(png_byte *buf, png_uint_32 i)
{
    buf[0] = (png_byte)(i >> 24);
    buf[1] = (png_byte)(i >> 16);
    buf[2] = (png_byte)(i >> 8);
    buf[3] = (png_byte)i;
}

png_uint_32 png_get_rowbytes(const void *png_ptr, const png_info *info_ptr)
{
    if (png_ptr != 0 && info_ptr != 0)
        return info_ptr->rowbytes;
    return 0;
}

png_byte png_get_channels(const void *png_ptr, const png_info *info_ptr)
{
    if (png_ptr != 0 && info_ptr != 0)
        return info_ptr->channels;
    return 0;
}

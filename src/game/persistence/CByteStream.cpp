// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CByteStream.h"

CByteStream::CByteStream(int capacity) : capacity(capacity)
{
    size = 0;
    position = 0;
    data = new char[capacity];
    hasDictionary = false;
    usesWideStrings = true;
}

CByteStream::CByteStream(const void *source, unsigned int bytes, bool ownsData)
{
    capacity = ownsData ? bytes : 0;
    data = static_cast<char *>(const_cast<void *>(source));
    position = 0;
    usesWideStrings = true;
    hasDictionary = false;
    size = bytes;
}

CByteStream::~CByteStream()
{
    if (capacity)
        delete[] data;
}

void CByteStream::Allocate(int newCapacity)
{
    delete[] data;
    capacity = newCapacity;
    data = new char[newCapacity];
    position = 0;
}

bool CByteStream::AssureAddSize(int added)
{
    if (capacity == 0)
        return false;
    const int needed = position + added;
    if (needed > capacity) {
        char *const old = data;
        const int newCapacity = needed * 2;
        data = new char[newCapacity];
        memcpy(data, old, capacity);
        capacity = newCapacity;
        delete[] old;
    }
    return true;
}

void CByteStream::AddPading8()
{
    const int oldSize = size;
    if (oldSize % 8 != 0) {
        size = oldSize / 8 * 8 + 8;
        const int padding = size - oldSize;
        for (int i = 0; i < padding; ++i)
            WriteChar(0);
    }
}

void CByteStream::WriteBool(bool value)
{
    if (!AssureAddSize(1))
        return;
    int end = position;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

void CByteStream::ReadBool(bool &value)
{
    int next = position;
    value = data[next++] != 0;
    position = next;
}

void CByteStream::Write(bool value)
{
    if (!AssureAddSize(1))
        return;
    int end = position;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

void CByteStream::Read(bool &value)
{
    int next = position;
    value = data[next++] != 0;
    position = next;
}

void CByteStream::WriteChar(char value)
{
    if (!AssureAddSize(1))
        return;
    int end = position;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

char CByteStream::ReadChar()
{
    int next = position;
    const char value = data[next++];
    position = next;
    return value;
}

void CByteStream::Write(char value)
{
    if (!AssureAddSize(1))
        return;
    int end = position;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

void CByteStream::Read(char &value)
{
    int next = position;
    value = data[next++];
    position = next;
}

void CByteStream::WriteByte(unsigned char value)
{
    if (!AssureAddSize(1))
        return;
    int end = position;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

unsigned char CByteStream::ReadByte()
{
    int next = position;
    const unsigned char value = data[next++];
    position = next;
    return value;
}

void CByteStream::Write(unsigned char value)
{
    if (!AssureAddSize(1))
        return;
    int end = position;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

void CByteStream::Read(unsigned char &value)
{
    int next = position;
    value = data[next++];
    position = next;
}

void CByteStream::WriteShort(short value)
{
    if (!AssureAddSize(2))
        return;
    int end = position;
    data[end++] = value >> 8;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

short CByteStream::ReadShort()
{
    short value;
    int next = position;
    value = data[next++] << 8;
    position = next;
    value |= static_cast<unsigned char>(data[next++]);
    position = next;
    return value;
}

void CByteStream::Write(short value)
{
    if (!AssureAddSize(2))
        return;
    int end = position;
    data[end++] = value >> 8;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

void CByteStream::Read(short &value)
{
    int next = position;
    value = data[next++] << 8;
    position = next;
    value |= static_cast<unsigned char>(data[next++]);
    position = next;
}

void CByteStream::Write(unsigned short value)
{
    if (!AssureAddSize(2))
        return;
    int end = position;
    data[end++] = (value >> 8) & 0xff;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

void CByteStream::Read(unsigned short &value)
{
    int next = position;
    value = data[next++] << 8;
    position = next;
    value |= static_cast<unsigned char>(data[next++]);
    position = next;
}

void CByteStream::WriteInt(int value)
{
    if (!AssureAddSize(4))
        return;
    int end = position;
    data[end++] = (value >> 24) & 0xff;
    data[end++] = value >> 16;
    data[end++] = value >> 8;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

int CByteStream::ReadInt()
{
    int value;
    int next = position;
    value = data[next++] << 24;
    position = next;
    value |= static_cast<unsigned char>(data[next++]) << 16;
    position = next;
    value |= static_cast<unsigned char>(data[next++]) << 8;
    position = next;
    value |= static_cast<unsigned char>(data[next++]);
    position = next;
    return value;
}

void CByteStream::Write(int value)
{
    if (!AssureAddSize(4))
        return;
    int end = position;
    data[end++] = (value >> 24) & 0xff;
    data[end++] = value >> 16;
    data[end++] = value >> 8;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

void CByteStream::Read(int &value)
{
    int next = position;
    value = data[next++] << 24;
    position = next;
    value |= static_cast<unsigned char>(data[next++]) << 16;
    position = next;
    value |= static_cast<unsigned char>(data[next++]) << 8;
    position = next;
    value |= static_cast<unsigned char>(data[next++]);
    position = next;
}

void CByteStream::Write(unsigned int value)
{
    if (!AssureAddSize(4))
        return;
    int end = position;
    data[end++] = (value >> 24) & 0xff;
    data[end++] = value >> 16;
    data[end++] = value >> 8;
    data[end++] = value;
    position = end;
    if (position > size)
        size = position;
}

void CByteStream::Read(unsigned int &value)
{
    int next = position;
    value = data[next++] << 24;
    position = next;
    value |= static_cast<unsigned char>(data[next++]) << 16;
    position = next;
    value |= static_cast<unsigned char>(data[next++]) << 8;
    position = next;
    value |= static_cast<unsigned char>(data[next++]);
    position = next;
}

void CByteStream::WriteFloat(float value)
{
    if (!AssureAddSize(4))
        return;
    const int bits = *reinterpret_cast<int *>(&value);
    int end = position;
    data[end++] = (bits >> 24) & 0xff;
    data[end++] = bits >> 16;
    data[end++] = bits >> 8;
    data[end++] = bits;
    position = end;
    if (position > size)
        size = position;
}

float CByteStream::ReadFloat()
{
    float value;
    int &bits = reinterpret_cast<int &>(value);
    int next = position;
    bits = data[next++] << 24;
    position = next;
    bits |= static_cast<unsigned char>(data[next++]) << 16;
    position = next;
    bits |= static_cast<unsigned char>(data[next++]) << 8;
    position = next;
    bits |= static_cast<unsigned char>(data[next++]);
    position = next;
    return value;
}

void CByteStream::Write(float value)
{
    if (!AssureAddSize(4))
        return;
    const int bits = *reinterpret_cast<int *>(&value);
    int end = position;
    data[end++] = (bits >> 24) & 0xff;
    data[end++] = bits >> 16;
    data[end++] = bits >> 8;
    data[end++] = bits;
    position = end;
    if (position > size)
        size = position;
}

void CByteStream::Read(float &value)
{
    int &bits = reinterpret_cast<int &>(value);
    int next = position;
    bits = data[next++] << 24;
    position = next;
    bits |= static_cast<unsigned char>(data[next++]) << 16;
    position = next;
    bits |= static_cast<unsigned char>(data[next++]) << 8;
    position = next;
    bits |= static_cast<unsigned char>(data[next++]);
    position = next;
}

void CByteStream::Write(const glitch::core::vector3d<float> &value)
{
    WriteFloat(value.X);
    WriteFloat(value.Y);
    WriteFloat(value.Z);
}

void CByteStream::Read(glitch::core::vector3d<float> &value)
{
    value.X = ReadFloat();
    value.Y = ReadFloat();
    value.Z = ReadFloat();
}

void CByteStream::Write(const glitch::core::vector2d<float> &value)
{
    WriteFloat(value.X);
    WriteFloat(value.Y);
}

void CByteStream::Read(glitch::core::vector2d<float> &value)
{
    value.X = ReadFloat();
    value.Y = ReadFloat();
}

void CByteStream::Write(const glitch::core::vector4d<float> &value)
{
    WriteFloat(value.X);
    WriteFloat(value.Y);
    WriteFloat(value.Z);
    WriteFloat(value.W);
}

void CByteStream::Read(glitch::core::vector4d<float> &value)
{
    value.X = ReadFloat();
    value.Y = ReadFloat();
    value.Z = ReadFloat();
    value.W = ReadFloat();
}

unsigned short CByteStream::ReadBlockStart()
{
    short length;
    Read(length);
    return length;
}

void CByteStream::ReadBlockEnd()
{
    char marker;
    Read(marker);
}

void CByteStream::SkipBlock()
{
    const int length = ReadBlockStart();
    position += length;
    ReadBlockEnd();
}

void CByteStream::WriteBlockStart()
{
    blockStarts.push_back(position);
    Write(static_cast<short>(-1));
}

void CByteStream::WriteBlockEnd()
{
    const int end = position;
    const int start = blockStarts.back();
    blockStarts.pop_back();
    position = start;
    Write(static_cast<unsigned short>(end - 2 - start));
    position = end;
    Write('U');
}

int CByteStream::ReadBlockStartInt()
{
    int length;
    Read(length);
    return length;
}

void CByteStream::ReadBlockEndInt()
{
    char marker;
    Read(marker);
}

void CByteStream::SkipBlockInt()
{
    const int length = ReadBlockStartInt();
    position += length;
    ReadBlockEnd();
}

void CByteStream::WriteBlockStartInt()
{
    blockStarts.push_back(position);
    Write(-1);
}

void CByteStream::WriteBlockEndInt()
{
    const int end = position;
    const int start = blockStarts.back();
    blockStarts.pop_back();
    position = start;
    Write(static_cast<int>(end - 2 - start));
    position = end;
    Write('U');
}

void CByteStream::WriteData(const void *source, int bytes)
{
    if (!AssureAddSize(bytes))
        return;
    memcpy(data + position, source, bytes);
    position += bytes;
    if (position > size)
        size = position;
}

void CByteStream::ReadData(void *destination, int bytes)
{
    memcpy(destination, data + position, bytes);
    position += bytes;
}

void *CByteStream::ReadData(int bytes)
{
    position += bytes;
    return data + (position - bytes);
}

void CByteStream::BeginWrite(bool wide)
{
    usesWideStrings = wide;
    hasDictionary = true;
    position = 0;
    WriteInt('DICT');
    WriteInt(-1); // replaced by the offset of the dictionary in EndWrite
    WriteBool(usesWideStrings);
}

void CByteStream::EndWrite()
{
    const int end = position;
    position = 4;
    WriteInt(end);
    position = end;
    if (usesWideStrings) {
        WriteInt(wideStrings.size());
        for (unsigned int i = 0; i < wideStrings.size(); ++i)
            WriteStringW(wideStrings[i]);
        wideStrings.clear();
    } else {
        WriteInt(narrowStrings.size());
        for (unsigned int i = 0; i < narrowStrings.size(); ++i)
            WriteStringC(narrowStrings[i]);
        narrowStrings.clear();
    }
    hasDictionary = false;
}

void CByteStream::BeginRead()
{
    hasDictionary = true;
    position = 0;
    if (ReadInt() != 'DICT') {
        position = 0;
        hasDictionary = false;
        return;
    }
    const int dictionary = ReadInt();
    ReadBool(usesWideStrings);
    position = dictionary;
    if (usesWideStrings) {
        static const glitch::core::stringw empty((glitch::core::stringw::allocator_type()));
        const int count = ReadInt();
        for (int i = 0; i < count; ++i) {
            wideStrings.push_back(empty);
            ReadStringW(wideStrings[i]);
        }
    } else {
        static const glitch::core::stringc empty((glitch::core::stringc::allocator_type()));
        const int count = ReadInt();
        for (int i = 0; i < count; ++i) {
            narrowStrings.push_back(empty);
            ReadStringC(narrowStrings[i]);
        }
    }
    position = 9; // after the header
}

void CByteStream::EndRead()
{
    if (usesWideStrings)
        wideStrings.clear();
    else
        narrowStrings.clear();
    hasDictionary = false;
}

const glitch::core::stringc &CByteStream::GetStringC(int index)
{
    static const glitch::core::stringc empty((glitch::core::stringc::allocator_type()));
    if (index >= 0 && index < narrowStrings.size())
        return narrowStrings[index];
    return empty;
}

const glitch::core::stringw &CByteStream::GetStringW(int index)
{
    static const glitch::core::stringw empty((glitch::core::stringw::allocator_type()));
    if (index >= 0 && index < wideStrings.size())
        return wideStrings[index];
    return empty;
}

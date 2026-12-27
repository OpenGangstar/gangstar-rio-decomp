// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Retail calls the string helpers in these functions and inlines them in the rest of the class, so
// they have a file of their own.
#define BYTE_STREAM_STRING_CALLS
#include "CByteStream.h"

void CByteStream::WriteString(const glitch::core::stringc &text)
{
    if (hasDictionary) {
        if (usesWideStrings)
            WriteInt(SetStringW(glitch::core::stringc2stringw(text)));
        else
            WriteInt(SetStringC(text));
    } else {
        WriteStringW(glitch::core::stringc2stringw(text));
    }
}

void CByteStream::ReadString(glitch::core::stringc &text)
{
    if (hasDictionary) {
        if (usesWideStrings)
            text = glitch::core::stringw2stringc(GetStringW(ReadInt()));
        else
            text = GetStringC(ReadInt());
    } else {
        glitch::core::stringw wide;
        ReadStringW(wide);
        text = glitch::core::stringw2stringc(wide);
    }
}

void CByteStream::WriteString(const glitch::core::stringw &text)
{
    if (hasDictionary) {
        if (usesWideStrings)
            WriteInt(SetStringW(text));
        else
            WriteInt(SetStringC(glitch::core::stringw2stringc(text)));
    } else {
        WriteStringW(text);
    }
}

void CByteStream::ReadString(glitch::core::stringw &text)
{
    if (hasDictionary) {
        if (usesWideStrings)
            text = GetStringW(ReadInt());
        else
            text = glitch::core::stringc2stringw(GetStringC(ReadInt()));
    } else {
        ReadStringW(text);
    }
}

// Returns the text only for a dictionary of narrow strings; otherwise the string is skipped.
const glitch::core::stringc &CByteStream::ReadString()
{
    if (hasDictionary) {
        if (usesWideStrings) {
            ReadInt();
            return m_EmptyString;
        }
        return GetStringC(ReadInt());
    }
    const int bytes = ReadInt();
    position += bytes;
    return m_EmptyString;
}

void CByteStream::WriteStringC(const glitch::core::stringc &text)
{
    const int bytes = text.size();
    if (!AssureAddSize(bytes + 4))
        return;
    WriteInt(bytes);
    if (bytes > 0) {
        memcpy(data + position, text.c_str(), bytes);
        position += bytes;
        if (position > size)
            size = position;
    }
}

void CByteStream::ReadStringC(glitch::core::stringc &text)
{
    const int bytes = ReadInt();
    static const glitch::core::stringc empty((glitch::core::stringc::allocator_type()));
    text = empty;
    if (bytes > 0) {
        text.append(data + position, bytes);
        position += bytes;
    }
}

void CByteStream::WriteStringW(const glitch::core::stringw &text)
{
    const int bytes = text.size() * sizeof(wchar_t);
    if (!AssureAddSize(bytes + 4))
        return;
    WriteInt(bytes);
    if (bytes > 0) {
        memcpy(data + position, text.c_str(), bytes);
        position += bytes;
        if (position > size)
            size = position;
    }
}

void CByteStream::ReadStringW(glitch::core::stringw &text)
{
    const int bytes = ReadInt();
    static const glitch::core::stringw empty((glitch::core::stringw::allocator_type()));
    text = empty;
    if (bytes > 0) {
        text.append(reinterpret_cast<const wchar_t *>(data + position), bytes / sizeof(wchar_t));
        position += bytes;
    }
}

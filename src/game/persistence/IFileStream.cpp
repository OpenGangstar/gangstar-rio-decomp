// FLAGS: -fno-strict-aliasing -fsigned-char
class IFileStream {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~IFileStream() {}
};

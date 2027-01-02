// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

struct EvMouseWheel {
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~EvMouseWheel() {}
};

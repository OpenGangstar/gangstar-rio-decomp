// Only the destructors are present in retail; the event's fields are unknown.
class EvUpDownStickMove {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~EvUpDownStickMove() {}
};

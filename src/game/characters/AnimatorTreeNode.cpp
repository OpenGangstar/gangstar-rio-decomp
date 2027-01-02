class AnimatorTreeNode {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~AnimatorTreeNode() {}
    virtual void unknown_08() = 0;
};

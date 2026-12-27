class IUpdatable {
public:
    __attribute__((used)) virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    __attribute__((used)) virtual bool canUpdate() const { return true; }
};

class IDrawable {
public:
    __attribute__((used)) virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
    virtual bool canDraw() const;

    static bool comp(IDrawable *left, IDrawable *right);
};

bool IDrawable::canDraw() const
{
    return true;
}

bool IDrawable::comp(IDrawable *left, IDrawable *right)
{
    return left->getDrawingLayer() < right->getDrawingLayer();
}

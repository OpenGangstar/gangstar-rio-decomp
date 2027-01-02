// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" int strcmp(const char *left, const char *right);

namespace iap {
class StoreItem {
public:
    const char *GetProperty(const char *name) const;
    double GetDoubleProperty(const char *name) const;
};
}

namespace glwt {
template <class T>
class ObjectArray {
public:
    class Comparator {
    public:
        virtual bool operator()(const T &left, const T &right) const;
        virtual bool Compare(const T &left, const T &right) const;

    protected:
        const Comparator *original; // name inferred
    };
};
}

class ItemsComparator : public glwt::ObjectArray<iap::StoreItem *>::Comparator {
public:
    virtual bool Compare(iap::StoreItem *const &left, iap::StoreItem *const &right) const;
};

// Orders shop items by currency type, then by price.
bool ItemsComparator::Compare(iap::StoreItem *const &left, iap::StoreItem *const &right) const
{
    int order = strcmp(left->GetProperty("virtual_cash_type"), right->GetProperty("virtual_cash_type"));
    if (order == 0)
        return left->GetDoubleProperty("price") < right->GetDoubleProperty("price");
    return order < 0;
}

// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace iap {
class StoreItem {
public:
    const char *GetName() const;
    const char *GetUid() const;
};
}

// The name of a store item, or else the last part of its dotted identifier.
const char *GetTitle(iap::StoreItem *item)
{
    if (item->GetName() && *item->GetName())
        return item->GetName();
    const char *text = item->GetUid();
    const char *title = text;
    while (text && *text) {
        const bool isSeparator = *text == '.';
        ++text;
        if (isSeparator)
            title = text;
    }
    return title;
}

// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace gameswf {

class ASValue {
public:
    ASValue() : m_type(0), m_flags(0) {}
    ASValue(bool value) : m_type(1), m_flags(0) { m_bool = value; }
    ASValue(const char *value) : m_type(0), m_flags(0) { setString(value); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();
    double toNumber() const;
    const char *toCStr() const;

private:
    unsigned char m_type;
    unsigned char m_flags;
    union {
        bool m_bool;
        double *unknown_04;
    };
    int unknown_08;
};

struct ASEnvironment {
    ASValue *m_stack;
};

struct FunctionCall {
    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *env;
    int argumentCount;
    int firstArgument;

    ASValue &arg(int index) const { return env->m_stack[firstArgument - index]; }
};

}

class InGameAppStore {
public:
    bool PurchaseItem(unsigned int item);
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97020];
    InGameAppStore *m_appStore;
};

extern bool s_SaveLoadDoneIAP;
void showTransactionSuccess(bool success);

void NativeBuyCheat(const gameswf::FunctionCall &call)
{
    int item = (int)call.arg(0).toNumber();
    if (Application::s_application->m_appStore) {
        s_SaveLoadDoneIAP = true;
        if (!Application::s_application->m_appStore->PurchaseItem(item))
            showTransactionSuccess(false);
    }
}

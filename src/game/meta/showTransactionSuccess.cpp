// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void showTransactionResultDialog(const char *message);

class InGameAppStore {
public:
    int GetTransactionError();
};

// Partial layout.
class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17afc];
    InGameAppStore *store;
};

void showTransactionSuccess(bool succeeded)
{
    InGameAppStore *store = Application::s_application->store;
    if (succeeded)
        showTransactionResultDialog("shop_purchase_success");
    else if (store && store->GetTransactionError() < -9999)
        showTransactionResultDialog("shop_purchase_not_completed");
    else
        showTransactionResultDialog("shop_purchase_failed");
}

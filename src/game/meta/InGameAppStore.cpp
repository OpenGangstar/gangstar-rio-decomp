// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char

#include "InGameAppStore.h"

InGameAppStore::InGameAppStore()
    : unknown_00(false), purchasing(false), timeout(0), state(STATE_INITIALIZED), store(0), unknown_14(0)
{
    InitializeStore();
    glwt::GlWebTools::GetInstance()->initialize();
}

InGameAppStore::~InGameAppStore()
{
    glwt::GlWebTools::GetInstance()->terminate();
    iap::InAppStore::DestroyStoreInstance();
}

void InGameAppStore::RequestAllItems()
{
    if (state == STATE_IDLE || state == STATE_READY)
        if (store->RefreshStoreItems())
            state = STATE_REFRESHING;
}

bool InGameAppStore::PurchaseItem(unsigned int index)
{
    if (state == STATE_READY && timeout <= 0) {
        glwt::ObjectArrayRef<iap::StoreItem *> items = GetAllItems();
        if (index < items.Size()) {
            store->Buy(items[index]->GetUid(), 1);
            purchasing = true;
            timeout = 120000;
            elapsed = 0;
            return true;
        }
    }
    return false;
}

int InGameAppStore::GetTransactionError()
{
    iap::Transaction *transaction = store->GetCurrentTransaction();
    return transaction ? transaction->getError() : -1;
}

void InGameAppStore::ClearTransactionStatus()
{
    if (state == STATE_PURCHASED || state == STATE_FAILED)
        state = STATE_READY;
}

void InGameAppStore::ResetStore()
{
    if (store->GetState() < 0 && (store->GetError() == 1 || store->GetError() == 8))
        state = STATE_UNAVAILABLE;
    else
        state = STATE_NONE;
}

bool InGameAppStore::CheckStoreState()
{
    return true;
}

int InGameAppStore::ReturnAppStoreLanguageIfPossible()
{
    return Application::s_application->strings->language;
}

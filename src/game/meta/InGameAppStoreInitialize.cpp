// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char -fno-early-inlining
// The last flag puts the temporaries of the string destructors in retail's order.

#include "InGameAppStore.h"

void InGameAppStore::InitializeStore()
{
    if (state == STATE_DISABLED)
        return;
    store = iap::InAppStore::GetStoreInstance();
    char version[32];
    sprintf(version, "%d.%d.%d%c", 1, 1, 5, '0');
    iap::InAppStore::CreationSettings settings(false, true);
    settings.product = "1273";
    settings.unknown_10 = "27120";
    settings.unknown_48 = true;
    settings.application = "com.gameloft.android.ANMP.GloftG4HM";
    settings.game = "G4HM";
    settings.itemTypes = "xp|cash";
    store->Initialize(settings);
    state = STATE_INITIALIZED;
}

// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-ipa-cp --param large-unit-insns=0 --param inline-unit-growth=19
// Retail reached GCC's inlining limit here and calls intrusive_ptr<MyBillboard>::operator=, so it is only declared.
// -fno-ipa-cp keeps GCC from specializing functions for constant arguments.

#include "CustomSkyBoxSceneNode.h"

namespace boost {
template <> intrusive_ptr<MyBillboard> &intrusive_ptr<MyBillboard>::operator=(MyBillboard *pointer);
}

CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
{
    for (int i = 0; i < 8; ++i) {
        delete cells[i];
        cells[i] = 0;
    }
    if (sun) {
        sun->remove();
        sun = 0;
    }
    if (moon) {
        moon->remove();
        moon = 0;
    }
}

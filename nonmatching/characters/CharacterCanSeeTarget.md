# Character::canSeeTarget, open

The draft is in `Character.cpp`: 1,688 of 1,664 bytes. Round 25 (w16), one attempt with 20 variants:

- Retail calls the first `FactionsManager::getInstance()`. The draft expands it, which costs about 12 instructions. The draft is only
  6 instructions too long, so about 6 others are missing elsewhere.
- The group search in a late helper (an inline template with an extern template), together with `isInAVehicle()` in place of `isRiding()`,
  gives 1,664 bytes. The size is a coincidence: 398 words differ and `getInstance()` is still expanded.
- At most 225 of 416 instructions agreed in any variant (`getInstance()` marked as used, `isInAVehicle()`, no helper, 1,668 bytes).

/* _ZN12StoryManager19ThrowOutAllShopItemEv
 * StoryManager::ThrowOutAllShopItem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12721
 * Address: 0x00463a60  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 12721
 * Status: analysis listing
 */

00463a60 <_ZN12StoryManager19ThrowOutAllShopItemEv>:
  463a60:	e59f2014 	ldr	r2, [pc, #20]	; 463a7c <_ZN12StoryManager19ThrowOutAllShopItemEv+0x1c>
  463a64:	e3073aec 	movw	r3, #31468	; 0x7aec
  463a68:	e3403001 	movt	r3, #1	; 0x1
  463a6c:	e79f2002 	ldr	r2, [pc, r2]
  463a70:	e5922000 	ldr	r2, [r2]
  463a74:	e7920003 	ldr	r0, [r2, r3]
  463a78:	eafe144c 	b	3e8bb0 <_ZN15ShopItemManager20ThrowOutAllShopItemsEv>
  463a7c:	00a26218 	.word	0x00a26218

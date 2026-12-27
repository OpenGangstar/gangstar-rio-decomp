/* _ZN12StoryManager15LockAllShopItemEv
 * StoryManager::LockAllShopItem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24158
 * Address: 0x00463a20  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 24158
 * Status: analysis listing
 */

00463a20 <_ZN12StoryManager15LockAllShopItemEv>:
  463a20:	e59f2014 	ldr	r2, [pc, #20]	; 463a3c <_ZN12StoryManager15LockAllShopItemEv+0x1c>
  463a24:	e3073aec 	movw	r3, #31468	; 0x7aec
  463a28:	e3403001 	movt	r3, #1	; 0x1
  463a2c:	e79f2002 	ldr	r2, [pc, r2]
  463a30:	e5922000 	ldr	r2, [r2]
  463a34:	e7920003 	ldr	r0, [r2, r3]
  463a38:	eafe14d2 	b	3e8d88 <_ZN15ShopItemManager16LockAllShopItemsEv>
  463a3c:	00a26258 	.word	0x00a26258

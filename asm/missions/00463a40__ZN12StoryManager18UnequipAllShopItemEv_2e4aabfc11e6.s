/* _ZN12StoryManager18UnequipAllShopItemEv
 * StoryManager::UnequipAllShopItem()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13308
 * Address: 0x00463a40  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 13308
 * Status: analysis listing
 */

00463a40 <_ZN12StoryManager18UnequipAllShopItemEv>:
  463a40:	e59f2014 	ldr	r2, [pc, #20]	; 463a5c <_ZN12StoryManager18UnequipAllShopItemEv+0x1c>
  463a44:	e3073aec 	movw	r3, #31468	; 0x7aec
  463a48:	e3403001 	movt	r3, #1	; 0x1
  463a4c:	e79f2002 	ldr	r2, [pc, r2]
  463a50:	e5922000 	ldr	r2, [r2]
  463a54:	e7920003 	ldr	r0, [r2, r3]
  463a58:	eafe15f1 	b	3e9224 <_ZN15ShopItemManager19UnequipAllShopItemsEv>
  463a5c:	00a26238 	.word	0x00a26238

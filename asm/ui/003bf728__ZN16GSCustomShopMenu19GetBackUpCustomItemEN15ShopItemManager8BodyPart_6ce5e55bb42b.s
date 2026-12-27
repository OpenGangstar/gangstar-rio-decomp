/* _ZN16GSCustomShopMenu19GetBackUpCustomItemEN15ShopItemManager8BodyPartE
 * GSCustomShopMenu::GetBackUpCustomItem(ShopItemManager::BodyPart)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19834
 * Address: 0x003bf728  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCustomShopMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19834
 * Status: analysis listing
 */

003bf728 <_ZN16GSCustomShopMenu19GetBackUpCustomItemEN15ShopItemManager8BodyPartE>:
  3bf728:	e3510003 	cmp	r1, #3	; 0x3
  3bf72c:	d281100e 	addle	r1, r1, #14	; 0xe
  3bf730:	c3a00000 	movgt	r0, #0	; 0x0
  3bf734:	d7900101 	ldrle	r0, [r0, r1, lsl #2]
  3bf738:	e12fff1e 	bx	lr

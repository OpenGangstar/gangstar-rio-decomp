/* _ZN8ShopItem5EquipEP6Player
 * ShopItem::Equip(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11394
 * Address: 0x00390574  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11394
 * Status: analysis listing
 */

00390574 <_ZN8ShopItem5EquipEP6Player>:
  390574:	e3a03001 	mov	r3, #1	; 0x1
  390578:	e5c03012 	strb	r3, [r0, #18]
  39057c:	e12fff1e 	bx	lr

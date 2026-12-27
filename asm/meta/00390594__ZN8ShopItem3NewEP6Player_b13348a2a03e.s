/* _ZN8ShopItem3NewEP6Player
 * ShopItem::New(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13439
 * Address: 0x00390594  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13439
 * Status: analysis listing
 */

00390594 <_ZN8ShopItem3NewEP6Player>:
  390594:	e3a03001 	mov	r3, #1	; 0x1
  390598:	e5c03013 	strb	r3, [r0, #19]
  39059c:	e12fff1e 	bx	lr

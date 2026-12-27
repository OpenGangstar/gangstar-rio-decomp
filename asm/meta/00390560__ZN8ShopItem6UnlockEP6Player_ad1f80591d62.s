/* _ZN8ShopItem6UnlockEP6Player
 * ShopItem::Unlock(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7360
 * Address: 0x00390560  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7360
 * Status: analysis listing
 */

00390560 <_ZN8ShopItem6UnlockEP6Player>:
  390560:	e3a03000 	mov	r3, #0	; 0x0
  390564:	e5c03011 	strb	r3, [r0, #17]
  390568:	e12fff1e 	bx	lr

/* _ZN8ShopItem4LockEP6Player
 * ShopItem::Lock(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35713
 * Address: 0x00390554  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35713
 * Status: analysis listing
 */

00390554 <_ZN8ShopItem4LockEP6Player>:
  390554:	e3a03001 	mov	r3, #1	; 0x1
  390558:	e5c03011 	strb	r3, [r0, #17]
  39055c:	e12fff1e 	bx	lr

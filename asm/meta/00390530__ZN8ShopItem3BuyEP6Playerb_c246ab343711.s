/* _ZN8ShopItem3BuyEP6Playerb
 * ShopItem::Buy(Player*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5726
 * Address: 0x00390530  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5726
 * Status: analysis listing
 */

00390530 <_ZN8ShopItem3BuyEP6Playerb>:
  390530:	e3a03001 	mov	r3, #1	; 0x1
  390534:	e5c03010 	strb	r3, [r0, #16]
  390538:	e1a00003 	mov	r0, r3
  39053c:	e12fff1e 	bx	lr

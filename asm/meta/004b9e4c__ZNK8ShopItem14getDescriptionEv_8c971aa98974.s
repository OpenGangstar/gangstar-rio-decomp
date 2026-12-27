/* _ZNK8ShopItem14getDescriptionEv
 * ShopItem::getDescription() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27428
 * Address: 0x004b9e4c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27428
 * Status: analysis listing
 */

004b9e4c <_ZNK8ShopItem14getDescriptionEv>:
  4b9e4c:	e5d03011 	ldrb	r3, [r0, #17]
  4b9e50:	e3530000 	cmp	r3, #0	; 0x0
  4b9e54:	0a000003 	beq	4b9e68 <_ZNK8ShopItem14getDescriptionEv+0x1c>
  4b9e58:	e5d03028 	ldrb	r3, [r0, #40]
  4b9e5c:	e3530000 	cmp	r3, #0	; 0x0
  4b9e60:	15900034 	ldrne	r0, [r0, #52]
  4b9e64:	112fff1e 	bxne	lr
  4b9e68:	e5900020 	ldr	r0, [r0, #32]
  4b9e6c:	e12fff1e 	bx	lr

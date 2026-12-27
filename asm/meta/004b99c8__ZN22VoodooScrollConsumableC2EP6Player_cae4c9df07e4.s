/* _ZN22VoodooScrollConsumableC2EP6Player
 * VoodooScrollConsumable::VoodooScrollConsumable(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11500
 * Address: 0x004b99c8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:VoodooScrollConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11500
 * Status: analysis listing
 */

004b99c8 <_ZN22VoodooScrollConsumableC2EP6Player>:
  4b99c8:	e92d4070 	push	{r4, r5, r6, lr}
  4b99cc:	e3a02002 	mov	r2, #2	; 0x2
  4b99d0:	e59f4020 	ldr	r4, [pc, #32]	; 4b99f8 <_ZN22VoodooScrollConsumableC2EP6Player+0x30>
  4b99d4:	e1a05000 	mov	r5, r0
  4b99d8:	ebff34bb 	bl	486ccc <_ZN14ConsumableItemC2EP6Playeri>
  4b99dc:	e59f3018 	ldr	r3, [pc, #24]	; 4b99fc <_ZN22VoodooScrollConsumableC2EP6Player+0x34>
  4b99e0:	e08f4004 	add	r4, pc, r4
  4b99e4:	e1a00005 	mov	r0, r5
  4b99e8:	e7943003 	ldr	r3, [r4, r3]
  4b99ec:	e2833008 	add	r3, r3, #8	; 0x8
  4b99f0:	e5853000 	str	r3, [r5]
  4b99f4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b99f8:	009cbac4 	.word	0x009cbac4
  4b99fc:	000019d0 	.word	0x000019d0

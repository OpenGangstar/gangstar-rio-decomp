/* _ZN22VoodooScrollConsumableC1EP6Player
 * VoodooScrollConsumable::VoodooScrollConsumable(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14996
 * Address: 0x004b9a00  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:VoodooScrollConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14996
 * Status: analysis listing
 */

004b9a00 <_ZN22VoodooScrollConsumableC1EP6Player>:
  4b9a00:	e92d4070 	push	{r4, r5, r6, lr}
  4b9a04:	e3a02002 	mov	r2, #2	; 0x2
  4b9a08:	e59f4020 	ldr	r4, [pc, #32]	; 4b9a30 <_ZN22VoodooScrollConsumableC1EP6Player+0x30>
  4b9a0c:	e1a05000 	mov	r5, r0
  4b9a10:	ebff34ad 	bl	486ccc <_ZN14ConsumableItemC2EP6Playeri>
  4b9a14:	e59f3018 	ldr	r3, [pc, #24]	; 4b9a34 <_ZN22VoodooScrollConsumableC1EP6Player+0x34>
  4b9a18:	e08f4004 	add	r4, pc, r4
  4b9a1c:	e1a00005 	mov	r0, r5
  4b9a20:	e7943003 	ldr	r3, [r4, r3]
  4b9a24:	e2833008 	add	r3, r3, #8	; 0x8
  4b9a28:	e5853000 	str	r3, [r5]
  4b9a2c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b9a30:	009cba8c 	.word	0x009cba8c
  4b9a34:	000019d0 	.word	0x000019d0

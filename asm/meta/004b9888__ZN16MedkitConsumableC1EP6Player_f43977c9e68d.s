/* _ZN16MedkitConsumableC1EP6Player
 * MedkitConsumable::MedkitConsumable(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8366
 * Address: 0x004b9888  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:MedkitConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8366
 * Status: analysis listing
 */

004b9888 <_ZN16MedkitConsumableC1EP6Player>:
  4b9888:	e92d4070 	push	{r4, r5, r6, lr}
  4b988c:	e3a02000 	mov	r2, #0	; 0x0
  4b9890:	e59f4020 	ldr	r4, [pc, #32]	; 4b98b8 <_ZN16MedkitConsumableC1EP6Player+0x30>
  4b9894:	e1a05000 	mov	r5, r0
  4b9898:	ebff350b 	bl	486ccc <_ZN14ConsumableItemC2EP6Playeri>
  4b989c:	e59f3018 	ldr	r3, [pc, #24]	; 4b98bc <_ZN16MedkitConsumableC1EP6Player+0x34>
  4b98a0:	e08f4004 	add	r4, pc, r4
  4b98a4:	e1a00005 	mov	r0, r5
  4b98a8:	e7943003 	ldr	r3, [r4, r3]
  4b98ac:	e2833008 	add	r3, r3, #8	; 0x8
  4b98b0:	e5853000 	str	r3, [r5]
  4b98b4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b98b8:	009cbc04 	.word	0x009cbc04
  4b98bc:	00002ad8 	.word	0x00002ad8

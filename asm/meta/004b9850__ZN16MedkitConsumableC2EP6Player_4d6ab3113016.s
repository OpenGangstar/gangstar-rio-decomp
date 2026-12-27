/* _ZN16MedkitConsumableC2EP6Player
 * MedkitConsumable::MedkitConsumable(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26924
 * Address: 0x004b9850  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:MedkitConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26924
 * Status: analysis listing
 */

004b9850 <_ZN16MedkitConsumableC2EP6Player>:
  4b9850:	e92d4070 	push	{r4, r5, r6, lr}
  4b9854:	e3a02000 	mov	r2, #0	; 0x0
  4b9858:	e59f4020 	ldr	r4, [pc, #32]	; 4b9880 <_ZN16MedkitConsumableC2EP6Player+0x30>
  4b985c:	e1a05000 	mov	r5, r0
  4b9860:	ebff3519 	bl	486ccc <_ZN14ConsumableItemC2EP6Playeri>
  4b9864:	e59f3018 	ldr	r3, [pc, #24]	; 4b9884 <_ZN16MedkitConsumableC2EP6Player+0x34>
  4b9868:	e08f4004 	add	r4, pc, r4
  4b986c:	e1a00005 	mov	r0, r5
  4b9870:	e7943003 	ldr	r3, [r4, r3]
  4b9874:	e2833008 	add	r3, r3, #8	; 0x8
  4b9878:	e5853000 	str	r3, [r5]
  4b987c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b9880:	009cbc3c 	.word	0x009cbc3c
  4b9884:	00002ad8 	.word	0x00002ad8

/* _ZN17DefenseConsumableC2EP6Player
 * DefenseConsumable::DefenseConsumable(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12736
 * Address: 0x004b9ab8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:DefenseConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12736
 * Status: analysis listing
 */

004b9ab8 <_ZN17DefenseConsumableC2EP6Player>:
  4b9ab8:	e92d4070 	push	{r4, r5, r6, lr}
  4b9abc:	e3a02003 	mov	r2, #3	; 0x3
  4b9ac0:	e59f4020 	ldr	r4, [pc, #32]	; 4b9ae8 <_ZN17DefenseConsumableC2EP6Player+0x30>
  4b9ac4:	e1a05000 	mov	r5, r0
  4b9ac8:	ebff347f 	bl	486ccc <_ZN14ConsumableItemC2EP6Playeri>
  4b9acc:	e59f3018 	ldr	r3, [pc, #24]	; 4b9aec <_ZN17DefenseConsumableC2EP6Player+0x34>
  4b9ad0:	e08f4004 	add	r4, pc, r4
  4b9ad4:	e1a00005 	mov	r0, r5
  4b9ad8:	e7943003 	ldr	r3, [r4, r3]
  4b9adc:	e2833008 	add	r3, r3, #8	; 0x8
  4b9ae0:	e5853000 	str	r3, [r5]
  4b9ae4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b9ae8:	009cb9d4 	.word	0x009cb9d4
  4b9aec:	00003d40 	.word	0x00003d40

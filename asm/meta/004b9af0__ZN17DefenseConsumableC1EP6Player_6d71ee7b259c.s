/* _ZN17DefenseConsumableC1EP6Player
 * DefenseConsumable::DefenseConsumable(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21980
 * Address: 0x004b9af0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:DefenseConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21980
 * Status: analysis listing
 */

004b9af0 <_ZN17DefenseConsumableC1EP6Player>:
  4b9af0:	e92d4070 	push	{r4, r5, r6, lr}
  4b9af4:	e3a02003 	mov	r2, #3	; 0x3
  4b9af8:	e59f4020 	ldr	r4, [pc, #32]	; 4b9b20 <_ZN17DefenseConsumableC1EP6Player+0x30>
  4b9afc:	e1a05000 	mov	r5, r0
  4b9b00:	ebff3471 	bl	486ccc <_ZN14ConsumableItemC2EP6Playeri>
  4b9b04:	e59f3018 	ldr	r3, [pc, #24]	; 4b9b24 <_ZN17DefenseConsumableC1EP6Player+0x34>
  4b9b08:	e08f4004 	add	r4, pc, r4
  4b9b0c:	e1a00005 	mov	r0, r5
  4b9b10:	e7943003 	ldr	r3, [r4, r3]
  4b9b14:	e2833008 	add	r3, r3, #8	; 0x8
  4b9b18:	e5853000 	str	r3, [r5]
  4b9b1c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b9b20:	009cb99c 	.word	0x009cb99c
  4b9b24:	00003d40 	.word	0x00003d40

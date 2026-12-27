/* _ZN19BloodlustConsumableC1EP6Player
 * BloodlustConsumable::BloodlustConsumable(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17026
 * Address: 0x004b9968  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:BloodlustConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17026
 * Status: analysis listing
 */

004b9968 <_ZN19BloodlustConsumableC1EP6Player>:
  4b9968:	e92d4070 	push	{r4, r5, r6, lr}
  4b996c:	e3a02001 	mov	r2, #1	; 0x1
  4b9970:	e59f4020 	ldr	r4, [pc, #32]	; 4b9998 <_ZN19BloodlustConsumableC1EP6Player+0x30>
  4b9974:	e1a05000 	mov	r5, r0
  4b9978:	ebff34d3 	bl	486ccc <_ZN14ConsumableItemC2EP6Playeri>
  4b997c:	e59f3018 	ldr	r3, [pc, #24]	; 4b999c <_ZN19BloodlustConsumableC1EP6Player+0x34>
  4b9980:	e08f4004 	add	r4, pc, r4
  4b9984:	e1a00005 	mov	r0, r5
  4b9988:	e7943003 	ldr	r3, [r4, r3]
  4b998c:	e2833008 	add	r3, r3, #8	; 0x8
  4b9990:	e5853000 	str	r3, [r5]
  4b9994:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b9998:	009cbb24 	.word	0x009cbb24
  4b999c:	000031e0 	.word	0x000031e0

/* _ZN19BloodlustConsumableC2EP6Player
 * BloodlustConsumable::BloodlustConsumable(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22261
 * Address: 0x004b9930  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:BloodlustConsumable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22261
 * Status: analysis listing
 */

004b9930 <_ZN19BloodlustConsumableC2EP6Player>:
  4b9930:	e92d4070 	push	{r4, r5, r6, lr}
  4b9934:	e3a02001 	mov	r2, #1	; 0x1
  4b9938:	e59f4020 	ldr	r4, [pc, #32]	; 4b9960 <_ZN19BloodlustConsumableC2EP6Player+0x30>
  4b993c:	e1a05000 	mov	r5, r0
  4b9940:	ebff34e1 	bl	486ccc <_ZN14ConsumableItemC2EP6Playeri>
  4b9944:	e59f3018 	ldr	r3, [pc, #24]	; 4b9964 <_ZN19BloodlustConsumableC2EP6Player+0x34>
  4b9948:	e08f4004 	add	r4, pc, r4
  4b994c:	e1a00005 	mov	r0, r5
  4b9950:	e7943003 	ldr	r3, [r4, r3]
  4b9954:	e2833008 	add	r3, r3, #8	; 0x8
  4b9958:	e5853000 	str	r3, [r5]
  4b995c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b9960:	009cbb5c 	.word	0x009cbb5c
  4b9964:	000031e0 	.word	0x000031e0

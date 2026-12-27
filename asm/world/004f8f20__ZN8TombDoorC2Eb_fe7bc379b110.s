/* _ZN8TombDoorC2Eb
 * TombDoor::TombDoor(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13997
 * Address: 0x004f8f20  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TombDoor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13997
 * Status: analysis listing
 */

004f8f20 <_ZN8TombDoorC2Eb>:
  4f8f20:	e92d4070 	push	{r4, r5, r6, lr}
  4f8f24:	e59f4028 	ldr	r4, [pc, #40]	; 4f8f54 <_ZN8TombDoorC2Eb+0x34>
  4f8f28:	e1a05000 	mov	r5, r0
  4f8f2c:	ebfff5d9 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f8f30:	e59f3020 	ldr	r3, [pc, #32]	; 4f8f58 <_ZN8TombDoorC2Eb+0x38>
  4f8f34:	e08f4004 	add	r4, pc, r4
  4f8f38:	e1a00005 	mov	r0, r5
  4f8f3c:	e7943003 	ldr	r3, [r4, r3]
  4f8f40:	e2832e16 	add	r2, r3, #352	; 0x160
  4f8f44:	e2833008 	add	r3, r3, #8	; 0x8
  4f8f48:	e5852004 	str	r2, [r5, #4]
  4f8f4c:	e5853000 	str	r3, [r5]
  4f8f50:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f8f54:	0098c570 	.word	0x0098c570
  4f8f58:	00000f84 	.word	0x00000f84

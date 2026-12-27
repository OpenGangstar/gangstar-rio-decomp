/* _ZN8TombDoorC1Eb
 * TombDoor::TombDoor(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7637
 * Address: 0x004f8f5c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TombDoor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7637
 * Status: analysis listing
 */

004f8f5c <_ZN8TombDoorC1Eb>:
  4f8f5c:	e92d4070 	push	{r4, r5, r6, lr}
  4f8f60:	e59f4028 	ldr	r4, [pc, #40]	; 4f8f90 <_ZN8TombDoorC1Eb+0x34>
  4f8f64:	e1a05000 	mov	r5, r0
  4f8f68:	ebfff5ca 	bl	4f6698 <_ZN10GameObjectC2Eb>
  4f8f6c:	e59f3020 	ldr	r3, [pc, #32]	; 4f8f94 <_ZN8TombDoorC1Eb+0x38>
  4f8f70:	e08f4004 	add	r4, pc, r4
  4f8f74:	e1a00005 	mov	r0, r5
  4f8f78:	e7943003 	ldr	r3, [r4, r3]
  4f8f7c:	e2832e16 	add	r2, r3, #352	; 0x160
  4f8f80:	e2833008 	add	r3, r3, #8	; 0x8
  4f8f84:	e5852004 	str	r2, [r5, #4]
  4f8f88:	e5853000 	str	r3, [r5]
  4f8f8c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f8f90:	0098c534 	.word	0x0098c534
  4f8f94:	00000f84 	.word	0x00000f84

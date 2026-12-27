/* _ZN12PassengerCarC2Eb
 * PassengerCar::PassengerCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23342
 * Address: 0x004fd108  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:PassengerCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23342
 * Status: analysis listing
 */

004fd108 <_ZN12PassengerCarC2Eb>:
  4fd108:	e92d4070 	push	{r4, r5, r6, lr}
  4fd10c:	e59f4028 	ldr	r4, [pc, #40]	; 4fd13c <_ZN12PassengerCarC2Eb+0x34>
  4fd110:	e1a05000 	mov	r5, r0
  4fd114:	ebfff315 	bl	4f9d70 <_ZN8TrainCarC2Eb>
  4fd118:	e59f3020 	ldr	r3, [pc, #32]	; 4fd140 <_ZN12PassengerCarC2Eb+0x38>
  4fd11c:	e08f4004 	add	r4, pc, r4
  4fd120:	e1a00005 	mov	r0, r5
  4fd124:	e7943003 	ldr	r3, [r4, r3]
  4fd128:	e2832e17 	add	r2, r3, #368	; 0x170
  4fd12c:	e2833008 	add	r3, r3, #8	; 0x8
  4fd130:	e5852004 	str	r2, [r5, #4]
  4fd134:	e5853000 	str	r3, [r5]
  4fd138:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fd13c:	00988388 	.word	0x00988388
  4fd140:	00002e1c 	.word	0x00002e1c

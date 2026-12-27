/* _ZN12PassengerCarC1Eb
 * PassengerCar::PassengerCar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4391
 * Address: 0x004fd144  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:PassengerCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4391
 * Status: analysis listing
 */

004fd144 <_ZN12PassengerCarC1Eb>:
  4fd144:	e92d4070 	push	{r4, r5, r6, lr}
  4fd148:	e59f4028 	ldr	r4, [pc, #40]	; 4fd178 <_ZN12PassengerCarC1Eb+0x34>
  4fd14c:	e1a05000 	mov	r5, r0
  4fd150:	ebfff306 	bl	4f9d70 <_ZN8TrainCarC2Eb>
  4fd154:	e59f3020 	ldr	r3, [pc, #32]	; 4fd17c <_ZN12PassengerCarC1Eb+0x38>
  4fd158:	e08f4004 	add	r4, pc, r4
  4fd15c:	e1a00005 	mov	r0, r5
  4fd160:	e7943003 	ldr	r3, [r4, r3]
  4fd164:	e2832e17 	add	r2, r3, #368	; 0x170
  4fd168:	e2833008 	add	r3, r3, #8	; 0x8
  4fd16c:	e5852004 	str	r2, [r5, #4]
  4fd170:	e5853000 	str	r3, [r5]
  4fd174:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fd178:	0098834c 	.word	0x0098834c
  4fd17c:	00002e1c 	.word	0x00002e1c

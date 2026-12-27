/* _ZN12TrainManager16destroyAllTrainsEv
 * TrainManager::destroyAllTrains()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35287
 * Address: 0x004ffb60  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35287
 * Status: analysis listing
 */

004ffb60 <_ZN12TrainManager16destroyAllTrainsEv>:
  4ffb60:	e92d4070 	push	{r4, r5, r6, lr}
  4ffb64:	e1a05000 	mov	r5, r0
  4ffb68:	e590400c 	ldr	r4, [r0, #12]
  4ffb6c:	ea000001 	b	4ffb78 <_ZN12TrainManager16destroyAllTrainsEv+0x18>
  4ffb70:	e4940004 	ldr	r0, [r4], #4
  4ffb74:	ebffeddc 	bl	4fb2ec <_ZN9EngineCar10disableAllEv>
  4ffb78:	e5953010 	ldr	r3, [r5, #16]
  4ffb7c:	e1530004 	cmp	r3, r4
  4ffb80:	1afffffa 	bne	4ffb70 <_ZN12TrainManager16destroyAllTrainsEv+0x10>
  4ffb84:	e595300c 	ldr	r3, [r5, #12]
  4ffb88:	e3e02000 	mvn	r2, #0	; 0x0
  4ffb8c:	e5852028 	str	r2, [r5, #40]
  4ffb90:	e5853010 	str	r3, [r5, #16]
  4ffb94:	e8bd8070 	pop	{r4, r5, r6, pc}

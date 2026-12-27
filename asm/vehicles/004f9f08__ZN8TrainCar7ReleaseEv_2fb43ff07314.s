/* _ZN8TrainCar7ReleaseEv
 * TrainCar::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21837
 * Address: 0x004f9f08  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21837
 * Status: analysis listing
 */

004f9f08 <_ZN8TrainCar7ReleaseEv>:
  4f9f08:	e92d4010 	push	{r4, lr}
  4f9f0c:	e5903000 	ldr	r3, [r0]
  4f9f10:	e1a04000 	mov	r4, r0
  4f9f14:	e1a0e00f 	mov	lr, pc
  4f9f18:	e593f0cc 	ldr	pc, [r3, #204]
  4f9f1c:	e1a00004 	mov	r0, r4
  4f9f20:	e8bd4010 	pop	{r4, lr}
  4f9f24:	eafff21f 	b	4f67a8 <_ZN10GameObject7ReleaseEv>

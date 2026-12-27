/* _ZN9EngineCar7ReleaseEv
 * EngineCar::Release()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26274
 * Address: 0x004fb268  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26274
 * Status: analysis listing
 */

004fb268 <_ZN9EngineCar7ReleaseEv>:
  4fb268:	e92d4010 	push	{r4, lr}
  4fb26c:	e5903000 	ldr	r3, [r0]
  4fb270:	e1a04000 	mov	r4, r0
  4fb274:	e1a0e00f 	mov	lr, pc
  4fb278:	e593f0cc 	ldr	pc, [r3, #204]
  4fb27c:	e1a00004 	mov	r0, r4
  4fb280:	e8bd4010 	pop	{r4, lr}
  4fb284:	eafffb1f 	b	4f9f08 <_ZN8TrainCar7ReleaseEv>

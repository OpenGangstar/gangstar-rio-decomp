/* _ZNK13CameraManager6getFOVEv
 * CameraManager::getFOV() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6302
 * Address: 0x00501f08  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 6302
 * Status: analysis listing
 */

00501f08 <_ZNK13CameraManager6getFOVEv>:
  501f08:	e92d4010 	push	{r4, lr}
  501f0c:	e5903004 	ldr	r3, [r0, #4]
  501f10:	e1a00003 	mov	r0, r3
  501f14:	e5933000 	ldr	r3, [r3]
  501f18:	e1a0e00f 	mov	lr, pc
  501f1c:	e593f120 	ldr	pc, [r3, #288]
  501f20:	eddf7a03 	flds	s15, [pc, #12]
  501f24:	ee070a10 	fmsr	s14, r0
  501f28:	ee676a27 	fmuls	s13, s14, s15
  501f2c:	ee160a90 	fmrs	r0, s13
  501f30:	e8bd8010 	pop	{r4, pc}
  501f34:	42652ee0 	.word	0x42652ee0

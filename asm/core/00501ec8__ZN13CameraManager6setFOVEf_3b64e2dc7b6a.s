/* _ZN13CameraManager6setFOVEf
 * CameraManager::setFOV(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28932
 * Address: 0x00501ec8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 28932
 * Status: analysis listing
 */

00501ec8 <_ZN13CameraManager6setFOVEf>:
  501ec8:	e92d4010 	push	{r4, lr}
  501ecc:	ee071a90 	fmsr	s15, r1
  501ed0:	e590201c 	ldr	r2, [r0, #28]
  501ed4:	e590302c 	ldr	r3, [r0, #44]
  501ed8:	e1520003 	cmp	r2, r3
  501edc:	08bd8010 	popeq	{r4, pc}
  501ee0:	ed9f7a07 	flds	s14, [pc, #28]
  501ee4:	ee676a87 	fmuls	s13, s15, s14
  501ee8:	e5903004 	ldr	r3, [r0, #4]
  501eec:	e1a00003 	mov	r0, r3
  501ef0:	e5933000 	ldr	r3, [r3]
  501ef4:	ee161a90 	fmrs	r1, s13
  501ef8:	e1a0e00f 	mov	lr, pc
  501efc:	e593f134 	ldr	pc, [r3, #308]
  501f00:	e8bd8010 	pop	{r4, pc}
  501f04:	3c8efa35 	.word	0x3c8efa35

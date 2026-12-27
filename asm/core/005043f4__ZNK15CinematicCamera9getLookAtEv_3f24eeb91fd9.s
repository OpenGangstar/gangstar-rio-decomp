/* _ZNK15CinematicCamera9getLookAtEv
 * CinematicCamera::getLookAt() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23883
 * Address: 0x005043f4  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CinematicCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23883
 * Status: analysis listing
 */

005043f4 <_ZNK15CinematicCamera9getLookAtEv>:
  5043f4:	e92d4010 	push	{r4, lr}
  5043f8:	e5913100 	ldr	r3, [r1, #256]
  5043fc:	e1a04000 	mov	r4, r0
  504400:	e1a00003 	mov	r0, r3
  504404:	e5933000 	ldr	r3, [r3]
  504408:	e1a0e00f 	mov	lr, pc
  50440c:	e593f104 	ldr	pc, [r3, #260]
  504410:	e1a03000 	mov	r3, r0
  504414:	e1a00004 	mov	r0, r4
  504418:	edd37a00 	flds	s15, [r3]
  50441c:	edc47a00 	fsts	s15, [r4]
  504420:	edd37a01 	flds	s15, [r3, #4]
  504424:	edc47a01 	fsts	s15, [r4, #4]
  504428:	edd37a02 	flds	s15, [r3, #8]
  50442c:	edc47a02 	fsts	s15, [r4, #8]
  504430:	e8bd8010 	pop	{r4, pc}

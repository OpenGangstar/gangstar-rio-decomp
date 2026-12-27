/* _ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE
 * GS3DStuff::drawPoint(glitch::core::vector3d<float>, float, float, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20261
 * Address: 0x003b3398  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 20261
 * Status: analysis listing
 */

003b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>:
  3b3398:	e92d4010 	push	{r4, lr}
  3b339c:	ee071a90 	fmsr	s15, r1
  3b33a0:	ed907a02 	flds	s14, [r0, #8]
  3b33a4:	ee377a87 	fadds	s14, s15, s14
  3b33a8:	ee072a90 	fmsr	s15, r2
  3b33ac:	e24dd018 	sub	sp, sp, #24	; 0x18
  3b33b0:	ed906a00 	flds	s12, [r0]
  3b33b4:	edd06a01 	flds	s13, [r0, #4]
  3b33b8:	e1a04003 	mov	r4, r3
  3b33bc:	ee775a87 	fadds	s11, s15, s14
  3b33c0:	ee365a27 	fadds	s10, s12, s15
  3b33c4:	edcd5a05 	fsts	s11, [sp, #20]
  3b33c8:	ee366a67 	fsubs	s12, s12, s15
  3b33cc:	ed8d5a03 	fsts	s10, [sp, #12]
  3b33d0:	ee775aa6 	fadds	s11, s15, s13
  3b33d4:	ed8d6a00 	fsts	s12, [sp]
  3b33d8:	ee766ae7 	fsubs	s13, s13, s15
  3b33dc:	edcd5a04 	fsts	s11, [sp, #16]
  3b33e0:	ee777a67 	fsubs	s15, s14, s15
  3b33e4:	edcd6a01 	fsts	s13, [sp, #4]
  3b33e8:	edcd7a02 	fsts	s15, [sp, #8]
  3b33ec:	ebff7875 	bl	3915c8 <_Z14GetVideoDriverv>
  3b33f0:	e1a01004 	mov	r1, r4
  3b33f4:	e1a0000d 	mov	r0, sp
  3b33f8:	eb00004b 	bl	3b352c <_ZN9GS3DStuff17draw3DBoxBufferedERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE>
  3b33fc:	e28dd018 	add	sp, sp, #24	; 0x18
  3b3400:	e8bd8010 	pop	{r4, pc}

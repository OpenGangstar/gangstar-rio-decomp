/* _ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE
 * GS3DStuff::drawLine(glitch::core::vector3d<float>, glitch::core::vector3d<float>, float, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27000
 * Address: 0x003b334c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 27000
 * Status: analysis listing
 */

003b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>:
  3b334c:	e92d4070 	push	{r4, r5, r6, lr}
  3b3350:	ed2d8b02 	vstmdb	sp!, {d8}
  3b3354:	e1a05000 	mov	r5, r0
  3b3358:	ee082a10 	fmsr	s16, r2
  3b335c:	e1a04001 	mov	r4, r1
  3b3360:	e1a06003 	mov	r6, r3
  3b3364:	ebff7897 	bl	3915c8 <_Z14GetVideoDriverv>
  3b3368:	edd57a02 	flds	s15, [r5, #8]
  3b336c:	ee777a88 	fadds	s15, s15, s16
  3b3370:	e1a00005 	mov	r0, r5
  3b3374:	e1a01004 	mov	r1, r4
  3b3378:	e1a02006 	mov	r2, r6
  3b337c:	edc57a02 	fsts	s15, [r5, #8]
  3b3380:	edd47a02 	flds	s15, [r4, #8]
  3b3384:	ee378a88 	fadds	s16, s15, s16
  3b3388:	ed848a02 	fsts	s16, [r4, #8]
  3b338c:	ecbd8b02 	vldmia	sp!, {d8}
  3b3390:	e8bd4070 	pop	{r4, r5, r6, lr}
  3b3394:	ea00001a 	b	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>

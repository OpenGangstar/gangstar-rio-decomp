/* _ZN16CCarMorphingMesh13addBackWeightEf
 * CCarMorphingMesh::addBackWeight(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17643
 * Address: 0x0046d32c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17643
 * Status: analysis listing
 */

0046d32c <_ZN16CCarMorphingMesh13addBackWeightEf>:
  46d32c:	e92d4010 	push	{r4, lr}
  46d330:	ed2d8b02 	vstmdb	sp!, {d8}
  46d334:	e5902038 	ldr	r2, [r0, #56]
  46d338:	ee081a10 	fmsr	s16, r1
  46d33c:	e5903034 	ldr	r3, [r0, #52]
  46d340:	e1a04000 	mov	r4, r0
  46d344:	e0633002 	rsb	r3, r3, r2
  46d348:	e1a031c3 	asr	r3, r3, #3
  46d34c:	e3530002 	cmp	r3, #2	; 0x2
  46d350:	8a000001 	bhi	46d35c <_ZN16CCarMorphingMesh13addBackWeightEf+0x30>
  46d354:	ecbd8b02 	vldmia	sp!, {d8}
  46d358:	e8bd8010 	pop	{r4, pc}
  46d35c:	ebffffd6 	bl	46d2bc <_ZN16CCarMorphingMesh13getBackWeightEv>
  46d360:	ee070a90 	fmsr	s15, r0
  46d364:	ee378a88 	fadds	s16, s15, s16
  46d368:	e1a00004 	mov	r0, r4
  46d36c:	ee181a10 	fmrs	r1, s16
  46d370:	ecbd8b02 	vldmia	sp!, {d8}
  46d374:	e8bd4010 	pop	{r4, lr}
  46d378:	eaffffa2 	b	46d208 <_ZN16CCarMorphingMesh13setBackWeightEf>

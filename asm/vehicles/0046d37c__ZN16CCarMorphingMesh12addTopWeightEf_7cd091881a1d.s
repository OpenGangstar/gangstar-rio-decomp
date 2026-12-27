/* _ZN16CCarMorphingMesh12addTopWeightEf
 * CCarMorphingMesh::addTopWeight(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27489
 * Address: 0x0046d37c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27489
 * Status: analysis listing
 */

0046d37c <_ZN16CCarMorphingMesh12addTopWeightEf>:
  46d37c:	e92d4010 	push	{r4, lr}
  46d380:	ed2d8b02 	vstmdb	sp!, {d8}
  46d384:	e5902038 	ldr	r2, [r0, #56]
  46d388:	ee081a10 	fmsr	s16, r1
  46d38c:	e5903034 	ldr	r3, [r0, #52]
  46d390:	e1a04000 	mov	r4, r0
  46d394:	e0633002 	rsb	r3, r3, r2
  46d398:	e1a031c3 	asr	r3, r3, #3
  46d39c:	e3530003 	cmp	r3, #3	; 0x3
  46d3a0:	8a000001 	bhi	46d3ac <_ZN16CCarMorphingMesh12addTopWeightEf+0x30>
  46d3a4:	ecbd8b02 	vldmia	sp!, {d8}
  46d3a8:	e8bd8010 	pop	{r4, pc}
  46d3ac:	ebffffca 	bl	46d2dc <_ZN16CCarMorphingMesh12getTopWeightEv>
  46d3b0:	ee070a90 	fmsr	s15, r0
  46d3b4:	ee378a88 	fadds	s16, s15, s16
  46d3b8:	e1a00004 	mov	r0, r4
  46d3bc:	ee181a10 	fmrs	r1, s16
  46d3c0:	ecbd8b02 	vldmia	sp!, {d8}
  46d3c4:	e8bd4010 	pop	{r4, lr}
  46d3c8:	eaffffa3 	b	46d25c <_ZN16CCarMorphingMesh12setTopWeightEf>

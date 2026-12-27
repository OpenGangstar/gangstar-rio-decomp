/* _ZN16CCarMorphingMesh14addFrontWeightEf
 * CCarMorphingMesh::addFrontWeight(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28157
 * Address: 0x0046d2fc  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28157
 * Status: analysis listing
 */

0046d2fc <_ZN16CCarMorphingMesh14addFrontWeightEf>:
  46d2fc:	e92d4010 	push	{r4, lr}
  46d300:	ed2d8b02 	vstmdb	sp!, {d8}
  46d304:	e1a04000 	mov	r4, r0
  46d308:	ee081a10 	fmsr	s16, r1
  46d30c:	ebffffe7 	bl	46d2b0 <_ZN16CCarMorphingMesh14getFrontWeightEv>
  46d310:	ee070a90 	fmsr	s15, r0
  46d314:	ee378a88 	fadds	s16, s15, s16
  46d318:	e1a00004 	mov	r0, r4
  46d31c:	ee181a10 	fmrs	r1, s16
  46d320:	ecbd8b02 	vldmia	sp!, {d8}
  46d324:	e8bd4010 	pop	{r4, lr}
  46d328:	eaffffa6 	b	46d1c8 <_ZN16CCarMorphingMesh14setFrontWeightEf>

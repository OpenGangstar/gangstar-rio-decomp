/* _ZN16CCarMorphingMesh14setFrontWeightEf
 * CCarMorphingMesh::setFrontWeight(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6224
 * Address: 0x0046d1c8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6224
 * Status: analysis listing
 */

0046d1c8 <_ZN16CCarMorphingMesh14setFrontWeightEf>:
  46d1c8:	eeb77a00 	fconsts	s14, #112
  46d1cc:	ee071a90 	fmsr	s15, r1
  46d1d0:	e5903034 	ldr	r3, [r0, #52]
  46d1d4:	e2833008 	add	r3, r3, #8	; 0x8
  46d1d8:	edd36a01 	flds	s13, [r3, #4]
  46d1dc:	eef47a47 	fcmps	s15, s14
  46d1e0:	eef1fa10 	fmstat
  46d1e4:	cef07a47 	fcpysgt	s15, s14
  46d1e8:	eef47a66 	fcmps	s15, s13
  46d1ec:	eef1fa10 	fmstat
  46d1f0:	1dc37a01 	fstsne	s15, [r3, #4]
  46d1f4:	13e03000 	mvnne	r3, #0	; 0x0
  46d1f8:	1580304c 	strne	r3, [r0, #76]
  46d1fc:	13a03001 	movne	r3, #1	; 0x1
  46d200:	15c03050 	strbne	r3, [r0, #80]
  46d204:	e12fff1e 	bx	lr

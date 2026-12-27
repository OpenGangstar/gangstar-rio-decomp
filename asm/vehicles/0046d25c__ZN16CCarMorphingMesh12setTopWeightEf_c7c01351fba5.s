/* _ZN16CCarMorphingMesh12setTopWeightEf
 * CCarMorphingMesh::setTopWeight(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29999
 * Address: 0x0046d25c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29999
 * Status: analysis listing
 */

0046d25c <_ZN16CCarMorphingMesh12setTopWeightEf>:
  46d25c:	e5903034 	ldr	r3, [r0, #52]
  46d260:	ee071a90 	fmsr	s15, r1
  46d264:	e5902038 	ldr	r2, [r0, #56]
  46d268:	e0632002 	rsb	r2, r3, r2
  46d26c:	e1a021c2 	asr	r2, r2, #3
  46d270:	e3520003 	cmp	r2, #3	; 0x3
  46d274:	912fff1e 	bxls	lr
  46d278:	eeb77a00 	fconsts	s14, #112
  46d27c:	e2833018 	add	r3, r3, #24	; 0x18
  46d280:	edd36a01 	flds	s13, [r3, #4]
  46d284:	eef47a47 	fcmps	s15, s14
  46d288:	eef1fa10 	fmstat
  46d28c:	cef07a47 	fcpysgt	s15, s14
  46d290:	eef47a66 	fcmps	s15, s13
  46d294:	eef1fa10 	fmstat
  46d298:	1dc37a01 	fstsne	s15, [r3, #4]
  46d29c:	13e03000 	mvnne	r3, #0	; 0x0
  46d2a0:	1580304c 	strne	r3, [r0, #76]
  46d2a4:	13a03001 	movne	r3, #1	; 0x1
  46d2a8:	15c03050 	strbne	r3, [r0, #80]
  46d2ac:	e12fff1e 	bx	lr

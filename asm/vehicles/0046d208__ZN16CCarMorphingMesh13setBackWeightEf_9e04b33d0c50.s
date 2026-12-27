/* _ZN16CCarMorphingMesh13setBackWeightEf
 * CCarMorphingMesh::setBackWeight(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7244
 * Address: 0x0046d208  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7244
 * Status: analysis listing
 */

0046d208 <_ZN16CCarMorphingMesh13setBackWeightEf>:
  46d208:	e5903034 	ldr	r3, [r0, #52]
  46d20c:	ee071a90 	fmsr	s15, r1
  46d210:	e5902038 	ldr	r2, [r0, #56]
  46d214:	e0632002 	rsb	r2, r3, r2
  46d218:	e1a021c2 	asr	r2, r2, #3
  46d21c:	e3520002 	cmp	r2, #2	; 0x2
  46d220:	912fff1e 	bxls	lr
  46d224:	eeb77a00 	fconsts	s14, #112
  46d228:	e2833010 	add	r3, r3, #16	; 0x10
  46d22c:	edd36a01 	flds	s13, [r3, #4]
  46d230:	eef47a47 	fcmps	s15, s14
  46d234:	eef1fa10 	fmstat
  46d238:	cef07a47 	fcpysgt	s15, s14
  46d23c:	eef47a66 	fcmps	s15, s13
  46d240:	eef1fa10 	fmstat
  46d244:	1dc37a01 	fstsne	s15, [r3, #4]
  46d248:	13e03000 	mvnne	r3, #0	; 0x0
  46d24c:	1580304c 	strne	r3, [r0, #76]
  46d250:	13a03001 	movne	r3, #1	; 0x1
  46d254:	15c03050 	strbne	r3, [r0, #80]
  46d258:	e12fff1e 	bx	lr

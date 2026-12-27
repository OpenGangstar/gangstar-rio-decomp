/* _ZN13CubeMapValuesC1Ev
 * CubeMapValues::CubeMapValues()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11233
 * Address: 0x0050cc30  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CubeMapValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11233
 * Status: analysis listing
 */

0050cc30 <_ZN13CubeMapValuesC1Ev>:
  50cc30:	eef77a00 	fconsts	s15, #112
  50cc34:	e3a01000 	mov	r1, #0	; 0x0
  50cc38:	e1a03001 	mov	r3, r1
  50cc3c:	e3e0c000 	mvn	ip, #0	; 0x0
  50cc40:	e7c73011 	bfi	r3, r1, #0, #8
  50cc44:	e580c008 	str	ip, [r0, #8]
  50cc48:	e7cf3411 	bfi	r3, r1, #8, #8
  50cc4c:	e5c01000 	strb	r1, [r0]
  50cc50:	e7d73811 	bfi	r3, r1, #16, #8
  50cc54:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  50cc58:	e5803004 	str	r3, [r0, #4]
  50cc5c:	edc07a04 	fsts	s15, [r0, #16]
  50cc60:	edc07a03 	fsts	s15, [r0, #12]
  50cc64:	e12fff1e 	bx	lr

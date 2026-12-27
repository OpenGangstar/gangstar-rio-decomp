/* _ZN13CubeMapValuesC2Ev
 * CubeMapValues::CubeMapValues()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 861
 * Address: 0x0050cbf8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CubeMapValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 861
 * Status: analysis listing
 */

0050cbf8 <_ZN13CubeMapValuesC2Ev>:
  50cbf8:	eef77a00 	fconsts	s15, #112
  50cbfc:	e3a01000 	mov	r1, #0	; 0x0
  50cc00:	e1a03001 	mov	r3, r1
  50cc04:	e3e0c000 	mvn	ip, #0	; 0x0
  50cc08:	e7c73011 	bfi	r3, r1, #0, #8
  50cc0c:	e580c008 	str	ip, [r0, #8]
  50cc10:	e7cf3411 	bfi	r3, r1, #8, #8
  50cc14:	e5c01000 	strb	r1, [r0]
  50cc18:	e7d73811 	bfi	r3, r1, #16, #8
  50cc1c:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  50cc20:	e5803004 	str	r3, [r0, #4]
  50cc24:	edc07a04 	fsts	s15, [r0, #16]
  50cc28:	edc07a03 	fsts	s15, [r0, #12]
  50cc2c:	e12fff1e 	bx	lr

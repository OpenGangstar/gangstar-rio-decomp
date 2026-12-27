/* _ZN11LightValuesC1Ev
 * LightValues::LightValues()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19874
 * Address: 0x0050d4c8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19874
 * Status: analysis listing
 */

0050d4c8 <_ZN11LightValuesC1Ev>:
  50d4c8:	eddf7a13 	flds	s15, [pc, #76]
  50d4cc:	edc07a06 	fsts	s15, [r0, #24]
  50d4d0:	edc07a05 	fsts	s15, [r0, #20]
  50d4d4:	eef77a00 	fconsts	s15, #112
  50d4d8:	e3e02000 	mvn	r2, #0	; 0x0
  50d4dc:	e3a01001 	mov	r1, #1	; 0x1
  50d4e0:	e5c0200e 	strb	r2, [r0, #14]
  50d4e4:	e5c02007 	strb	r2, [r0, #7]
  50d4e8:	e5c02004 	strb	r2, [r0, #4]
  50d4ec:	e5c01000 	strb	r1, [r0]
  50d4f0:	e5c02005 	strb	r2, [r0, #5]
  50d4f4:	e5c02006 	strb	r2, [r0, #6]
  50d4f8:	e5c0200b 	strb	r2, [r0, #11]
  50d4fc:	e5c02008 	strb	r2, [r0, #8]
  50d500:	edc07a04 	fsts	s15, [r0, #16]
  50d504:	e5c02009 	strb	r2, [r0, #9]
  50d508:	e5c0200a 	strb	r2, [r0, #10]
  50d50c:	e5c0200f 	strb	r2, [r0, #15]
  50d510:	e5c0200c 	strb	r2, [r0, #12]
  50d514:	e5c0200d 	strb	r2, [r0, #13]
  50d518:	e12fff1e 	bx	lr
  50d51c:	00000000 	.word	0x00000000

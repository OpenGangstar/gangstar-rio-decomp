/* _ZN11LightValuesC2Ev
 * LightValues::LightValues()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25697
 * Address: 0x0050d470  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25697
 * Status: analysis listing
 */

0050d470 <_ZN11LightValuesC2Ev>:
  50d470:	eddf7a13 	flds	s15, [pc, #76]
  50d474:	edc07a06 	fsts	s15, [r0, #24]
  50d478:	edc07a05 	fsts	s15, [r0, #20]
  50d47c:	eef77a00 	fconsts	s15, #112
  50d480:	e3e02000 	mvn	r2, #0	; 0x0
  50d484:	e3a01001 	mov	r1, #1	; 0x1
  50d488:	e5c0200e 	strb	r2, [r0, #14]
  50d48c:	e5c02007 	strb	r2, [r0, #7]
  50d490:	e5c02004 	strb	r2, [r0, #4]
  50d494:	e5c01000 	strb	r1, [r0]
  50d498:	e5c02005 	strb	r2, [r0, #5]
  50d49c:	e5c02006 	strb	r2, [r0, #6]
  50d4a0:	e5c0200b 	strb	r2, [r0, #11]
  50d4a4:	e5c02008 	strb	r2, [r0, #8]
  50d4a8:	edc07a04 	fsts	s15, [r0, #16]
  50d4ac:	e5c02009 	strb	r2, [r0, #9]
  50d4b0:	e5c0200a 	strb	r2, [r0, #10]
  50d4b4:	e5c0200f 	strb	r2, [r0, #15]
  50d4b8:	e5c0200c 	strb	r2, [r0, #12]
  50d4bc:	e5c0200d 	strb	r2, [r0, #13]
  50d4c0:	e12fff1e 	bx	lr
  50d4c4:	00000000 	.word	0x00000000

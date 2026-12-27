/* _ZN11DebugCamera5enterEv
 * DebugCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4849
 * Address: 0x005047a4  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4849
 * Status: analysis listing
 */

005047a4 <_ZN11DebugCamera5enterEv>:
  5047a4:	e3a03000 	mov	r3, #0	; 0x0
  5047a8:	eddf7a07 	flds	s15, [pc, #28]
  5047ac:	e3a02001 	mov	r2, #1	; 0x1
  5047b0:	edc07a13 	fsts	s15, [r0, #76]
  5047b4:	e5803058 	str	r3, [r0, #88]
  5047b8:	edc07a12 	fsts	s15, [r0, #72]
  5047bc:	e5803050 	str	r3, [r0, #80]
  5047c0:	e5c02020 	strb	r2, [r0, #32]
  5047c4:	e5803054 	str	r3, [r0, #84]
  5047c8:	e12fff1e 	bx	lr
  5047cc:	00000000 	.word	0x00000000

/* _ZN12TargetMarkerC1Ev
 * TargetMarker::TargetMarker()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1980
 * Address: 0x0043ba14  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:TargetMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1980
 * Status: analysis listing
 */

0043ba14 <_ZN12TargetMarkerC1Ev>:
  43ba14:	e3a02000 	mov	r2, #0	; 0x0
  43ba18:	eddf7a07 	flds	s15, [pc, #28]
  43ba1c:	e3a01001 	mov	r1, #1	; 0x1
  43ba20:	edc07a03 	fsts	s15, [r0, #12]
  43ba24:	e5802018 	str	r2, [r0, #24]
  43ba28:	edc07a02 	fsts	s15, [r0, #8]
  43ba2c:	e5802000 	str	r2, [r0]
  43ba30:	e5c01010 	strb	r1, [r0, #16]
  43ba34:	e5802014 	str	r2, [r0, #20]
  43ba38:	e12fff1e 	bx	lr
  43ba3c:	00000000 	.word	0x00000000

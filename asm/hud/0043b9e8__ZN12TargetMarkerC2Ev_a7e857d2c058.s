/* _ZN12TargetMarkerC2Ev
 * TargetMarker::TargetMarker()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27468
 * Address: 0x0043b9e8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:TargetMarker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27468
 * Status: analysis listing
 */

0043b9e8 <_ZN12TargetMarkerC2Ev>:
  43b9e8:	e3a02000 	mov	r2, #0	; 0x0
  43b9ec:	eddf7a07 	flds	s15, [pc, #28]
  43b9f0:	e3a01001 	mov	r1, #1	; 0x1
  43b9f4:	edc07a03 	fsts	s15, [r0, #12]
  43b9f8:	e5802018 	str	r2, [r0, #24]
  43b9fc:	edc07a02 	fsts	s15, [r0, #8]
  43ba00:	e5802000 	str	r2, [r0]
  43ba04:	e5c01010 	strb	r1, [r0, #16]
  43ba08:	e5802014 	str	r2, [r0, #20]
  43ba0c:	e12fff1e 	bx	lr
  43ba10:	00000000 	.word	0x00000000

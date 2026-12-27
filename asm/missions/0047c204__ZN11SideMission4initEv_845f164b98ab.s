/* _ZN11SideMission4initEv
 * SideMission::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24378
 * Address: 0x0047c204  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24378
 * Status: analysis listing
 */

0047c204 <_ZN11SideMission4initEv>:
  47c204:	e30d28f1 	movw	r2, #55537	; 0xd8f1
  47c208:	e3a03000 	mov	r3, #0	; 0x0
  47c20c:	e34f2fff 	movt	r2, #65535	; 0xffff
  47c210:	eddf7a08 	flds	s15, [pc, #32]
  47c214:	e580200c 	str	r2, [r0, #12]
  47c218:	edc07a04 	fsts	s15, [r0, #16]
  47c21c:	e3a02001 	mov	r2, #1	; 0x1
  47c220:	e5c0301c 	strb	r3, [r0, #28]
  47c224:	e5802008 	str	r2, [r0, #8]
  47c228:	e5803004 	str	r3, [r0, #4]
  47c22c:	e5803014 	str	r3, [r0, #20]
  47c230:	e5803018 	str	r3, [r0, #24]
  47c234:	e12fff1e 	bx	lr
  47c238:	00000000 	.word	0x00000000

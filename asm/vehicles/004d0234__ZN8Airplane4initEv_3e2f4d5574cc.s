/* _ZN8Airplane4initEv
 * Airplane::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12735
 * Address: 0x004d0234  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 12735
 * Status: analysis listing
 */

004d0234 <_ZN8Airplane4initEv>:
  4d0234:	e92d4010 	push	{r4, lr}
  4d0238:	e1a04000 	mov	r4, r0
  4d023c:	eb056739 	bl	629f28 <_ZN7Vehicle4initEv>
  4d0240:	e3a03000 	mov	r3, #0	; 0x0
  4d0244:	eddf7a03 	flds	s15, [pc, #12]
  4d0248:	e5c43960 	strb	r3, [r4, #2400]
  4d024c:	ee173a90 	fmrs	r3, s15
  4d0250:	e5843820 	str	r3, [r4, #2080]
  4d0254:	e8bd8010 	pop	{r4, pc}
  4d0258:	00000000 	.word	0x00000000

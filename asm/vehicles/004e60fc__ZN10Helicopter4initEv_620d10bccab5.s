/* _ZN10Helicopter4initEv
 * Helicopter::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31157
 * Address: 0x004e60fc  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 31157
 * Status: analysis listing
 */

004e60fc <_ZN10Helicopter4initEv>:
  4e60fc:	e92d4010 	push	{r4, lr}
  4e6100:	e1a04000 	mov	r4, r0
  4e6104:	eb050f87 	bl	629f28 <_ZN7Vehicle4initEv>
  4e6108:	eddf7a09 	flds	s15, [pc, #36]
  4e610c:	ee173a90 	fmrs	r3, s15
  4e6110:	e58438cc 	str	r3, [r4, #2252]
  4e6114:	e3a03000 	mov	r3, #0	; 0x0
  4e6118:	e5843838 	str	r3, [r4, #2104]
  4e611c:	ee173a90 	fmrs	r3, s15
  4e6120:	e584382c 	str	r3, [r4, #2092]
  4e6124:	e5843830 	str	r3, [r4, #2096]
  4e6128:	e5843834 	str	r3, [r4, #2100]
  4e612c:	e5843820 	str	r3, [r4, #2080]
  4e6130:	e8bd8010 	pop	{r4, pc}
  4e6134:	00000000 	.word	0x00000000

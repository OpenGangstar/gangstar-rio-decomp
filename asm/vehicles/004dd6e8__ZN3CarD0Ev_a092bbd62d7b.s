/* _ZN3CarD0Ev
 * Car::~Car()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30221
 * Address: 0x004dd6e8  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 30221
 * Status: analysis listing
 */

004dd6e8 <_ZN3CarD0Ev>:
  4dd6e8:	e92d4010 	push	{r4, lr}
  4dd6ec:	e1a04000 	mov	r4, r0
  4dd6f0:	ebffffcd 	bl	4dd62c <_ZN3CarD1Ev>
  4dd6f4:	e1a00004 	mov	r0, r4
  4dd6f8:	ebfabbd9 	bl	38c664 <_ZdlPv>
  4dd6fc:	e1a00004 	mov	r0, r4
  4dd700:	e8bd8010 	pop	{r4, pc}

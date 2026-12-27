/* _ZN8AirplaneD0Ev
 * Airplane::~Airplane()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6846
 * Address: 0x004bbcdc  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 6846
 * Status: analysis listing
 */

004bbcdc <_ZN8AirplaneD0Ev>:
  4bbcdc:	e92d4010 	push	{r4, lr}
  4bbce0:	e1a04000 	mov	r4, r0
  4bbce4:	ebffffbf 	bl	4bbbe8 <_ZN8AirplaneD1Ev>
  4bbce8:	e1a00004 	mov	r0, r4
  4bbcec:	ebfb425c 	bl	38c664 <_ZdlPv>
  4bbcf0:	e1a00004 	mov	r0, r4
  4bbcf4:	e8bd8010 	pop	{r4, pc}

/* _ZN5WorldD0Ev
 * World::~World()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11805
 * Address: 0x003ee1d4  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 11805
 * Status: analysis listing
 */

003ee1d4 <_ZN5WorldD0Ev>:
  3ee1d4:	e92d4010 	push	{r4, lr}
  3ee1d8:	e1a04000 	mov	r4, r0
  3ee1dc:	ebffffdb 	bl	3ee150 <_ZN5WorldD1Ev>
  3ee1e0:	e1a00004 	mov	r0, r4
  3ee1e4:	ebfe791e 	bl	38c664 <_ZdlPv>
  3ee1e8:	e1a00004 	mov	r0, r4
  3ee1ec:	e8bd8010 	pop	{r4, pc}

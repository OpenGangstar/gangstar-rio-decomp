/* _ZNK7Mission20getLastObjectiveTextEv
 * Mission::getLastObjectiveText() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29064
 * Address: 0x005cb9e8  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 29064
 * Status: analysis listing
 */

005cb9e8 <_ZNK7Mission20getLastObjectiveTextEv>:
  5cb9e8:	e590303c 	ldr	r3, [r0, #60]
  5cb9ec:	e3530005 	cmp	r3, #5	; 0x5
  5cb9f0:	13e00000 	mvnne	r0, #0	; 0x0
  5cb9f4:	05900028 	ldreq	r0, [r0, #40]
  5cb9f8:	e12fff1e 	bx	lr

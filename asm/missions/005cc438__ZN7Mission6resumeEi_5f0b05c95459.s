/* _ZN7Mission6resumeEi
 * Mission::resume(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23898
 * Address: 0x005cc438  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 23898
 * Status: analysis listing
 */

005cc438 <_ZN7Mission6resumeEi>:
  5cc438:	e590303c 	ldr	r3, [r0, #60]
  5cc43c:	e3530000 	cmp	r3, #0	; 0x0
  5cc440:	05801014 	streq	r1, [r0, #20]
  5cc444:	e12fff1e 	bx	lr

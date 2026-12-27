/* _ZN9Character23resetAnimationToMonitorEv
 * Character::resetAnimationToMonitor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10147
 * Address: 0x005666d4  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 10147
 * Status: analysis listing
 */

005666d4 <_ZN9Character23resetAnimationToMonitorEv>:
  5666d4:	e3a03001 	mov	r3, #1	; 0x1
  5666d8:	e5c03769 	strb	r3, [r0, #1897]
  5666dc:	e3e03000 	mvn	r3, #0	; 0x0
  5666e0:	e5803764 	str	r3, [r0, #1892]
  5666e4:	e3a03000 	mov	r3, #0	; 0x0
  5666e8:	e5c03768 	strb	r3, [r0, #1896]
  5666ec:	e12fff1e 	bx	lr

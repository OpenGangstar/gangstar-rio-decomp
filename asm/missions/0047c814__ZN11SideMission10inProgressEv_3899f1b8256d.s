/* _ZN11SideMission10inProgressEv
 * SideMission::inProgress()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6608
 * Address: 0x0047c814  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6608
 * Status: analysis listing
 */

0047c814 <_ZN11SideMission10inProgressEv>:
  47c814:	e5900004 	ldr	r0, [r0, #4]
  47c818:	e2500000 	subs	r0, r0, #0	; 0x0
  47c81c:	13a00001 	movne	r0, #1	; 0x1
  47c820:	e12fff1e 	bx	lr

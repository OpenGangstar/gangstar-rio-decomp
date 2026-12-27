/* _ZNK7Mission7missionEi
 * Mission::mission(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21810
 * Address: 0x005cb488  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 21810
 * Status: analysis listing
 */

005cb488 <_ZNK7Mission7missionEi>:
  5cb488:	e3510000 	cmp	r1, #0	; 0x0
  5cb48c:	aa000001 	bge	5cb498 <_ZNK7Mission7missionEi+0x10>
  5cb490:	e3a00000 	mov	r0, #0	; 0x0
  5cb494:	e12fff1e 	bx	lr
  5cb498:	e5903078 	ldr	r3, [r0, #120]
  5cb49c:	e1510003 	cmp	r1, r3
  5cb4a0:	aafffffa 	bge	5cb490 <_ZNK7Mission7missionEi+0x8>
  5cb4a4:	e5903070 	ldr	r3, [r0, #112]
  5cb4a8:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  5cb4ac:	e12fff1e 	bx	lr

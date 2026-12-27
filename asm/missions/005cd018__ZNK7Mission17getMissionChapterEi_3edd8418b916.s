/* _ZNK7Mission17getMissionChapterEi
 * Mission::getMissionChapter(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15864
 * Address: 0x005cd018  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 15864
 * Status: analysis listing
 */

005cd018 <_ZNK7Mission17getMissionChapterEi>:
  5cd018:	e3510000 	cmp	r1, #0	; 0x0
  5cd01c:	aa000001 	bge	5cd028 <_ZNK7Mission17getMissionChapterEi+0x10>
  5cd020:	e3e00000 	mvn	r0, #0	; 0x0
  5cd024:	e12fff1e 	bx	lr
  5cd028:	e5903078 	ldr	r3, [r0, #120]
  5cd02c:	e1510003 	cmp	r1, r3
  5cd030:	aafffffa 	bge	5cd020 <_ZNK7Mission17getMissionChapterEi+0x8>
  5cd034:	e5903070 	ldr	r3, [r0, #112]
  5cd038:	e7933101 	ldr	r3, [r3, r1, lsl #2]
  5cd03c:	e5930004 	ldr	r0, [r3, #4]
  5cd040:	e12fff1e 	bx	lr

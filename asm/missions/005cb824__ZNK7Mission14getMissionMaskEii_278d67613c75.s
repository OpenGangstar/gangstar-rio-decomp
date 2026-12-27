/* _ZNK7Mission14getMissionMaskEii
 * Mission::getMissionMask(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28896
 * Address: 0x005cb824  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 28896
 * Status: analysis listing
 */

005cb824 <_ZNK7Mission14getMissionMaskEii>:
  5cb824:	e2811031 	add	r1, r1, #49	; 0x31
  5cb828:	e2422001 	sub	r2, r2, #1	; 0x1
  5cb82c:	e7900101 	ldr	r0, [r0, r1, lsl #2]
  5cb830:	e0822102 	add	r2, r2, r2, lsl #2
  5cb834:	e1a00250 	asr	r0, r0, r2
  5cb838:	e200001f 	and	r0, r0, #31	; 0x1f
  5cb83c:	e12fff1e 	bx	lr

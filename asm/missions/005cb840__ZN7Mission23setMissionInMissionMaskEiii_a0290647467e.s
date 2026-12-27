/* _ZN7Mission23setMissionInMissionMaskEiii
 * Mission::setMissionInMissionMask(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3766
 * Address: 0x005cb840  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 3766
 * Status: analysis listing
 */

005cb840 <_ZN7Mission23setMissionInMissionMaskEiii>:
  5cb840:	e2422001 	sub	r2, r2, #1	; 0x1
  5cb844:	e2811031 	add	r1, r1, #49	; 0x31
  5cb848:	e2433001 	sub	r3, r3, #1	; 0x1
  5cb84c:	e0822102 	add	r2, r2, r2, lsl #2
  5cb850:	e790c101 	ldr	ip, [r0, r1, lsl #2]
  5cb854:	e0832002 	add	r2, r3, r2
  5cb858:	e3a03001 	mov	r3, #1	; 0x1
  5cb85c:	e18c2213 	orr	r2, ip, r3, lsl r2
  5cb860:	e7802101 	str	r2, [r0, r1, lsl #2]
  5cb864:	e12fff1e 	bx	lr

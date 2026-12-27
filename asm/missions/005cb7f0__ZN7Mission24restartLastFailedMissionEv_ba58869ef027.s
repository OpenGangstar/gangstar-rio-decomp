/* _ZN7Mission24restartLastFailedMissionEv
 * Mission::restartLastFailedMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25193
 * Address: 0x005cb7f0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 25193
 * Status: analysis listing
 */

005cb7f0 <_ZN7Mission24restartLastFailedMissionEv>:
  5cb7f0:	e59f2028 	ldr	r2, [pc, #40]	; 5cb820 <_ZN7Mission24restartLastFailedMissionEv+0x30>
  5cb7f4:	e3a03064 	mov	r3, #100	; 0x64
  5cb7f8:	e3a01002 	mov	r1, #2	; 0x2
  5cb7fc:	e79f2002 	ldr	r2, [pc, r2]
  5cb800:	e5922000 	ldr	r2, [r2]
  5cb804:	e580103c 	str	r1, [r0, #60]
  5cb808:	e3a01000 	mov	r1, #0	; 0x0
  5cb80c:	e580301c 	str	r3, [r0, #28]
  5cb810:	e5c010b1 	strb	r1, [r0, #177]
  5cb814:	e5802014 	str	r2, [r0, #20]
  5cb818:	e5803018 	str	r3, [r0, #24]
  5cb81c:	e12fff1e 	bx	lr
  5cb820:	008be304 	.word	0x008be304

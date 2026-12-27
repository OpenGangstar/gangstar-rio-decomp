/* _ZN18SideMissionManager15isInSideMissionEv
 * SideMissionManager::isInSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24832
 * Address: 0x0047d078  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager; source candidate from embedded path
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Alias symbol indices: 24832
 * Status: analysis listing
 */

0047d078 <_ZN18SideMissionManager15isInSideMissionEv>:
  47d078:	e59f3010 	ldr	r3, [pc, #16]	; 47d090 <_ZN18SideMissionManager15isInSideMissionEv+0x18>
  47d07c:	e79f3003 	ldr	r3, [pc, r3]
  47d080:	e5930000 	ldr	r0, [r3]
  47d084:	e3500000 	cmp	r0, #0	; 0x0
  47d088:	012fff1e 	bxeq	lr
  47d08c:	eafffde0 	b	47c814 <_ZN11SideMission10inProgressEv>
  47d090:	00a0aa60 	.word	0x00a0aa60

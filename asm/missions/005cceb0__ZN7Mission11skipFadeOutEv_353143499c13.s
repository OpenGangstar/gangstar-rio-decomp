/* _ZN7Mission11skipFadeOutEv
 * Mission::skipFadeOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13982
 * Address: 0x005cceb0  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission; source candidate from embedded path
 * Source file candidate: Mission.cpp
 * Section: .text
 * Alias symbol indices: 13982
 * Status: analysis listing
 */

005cceb0 <_ZN7Mission11skipFadeOutEv>:
  5cceb0:	e3a03001 	mov	r3, #1	; 0x1
  5cceb4:	e5c030b1 	strb	r3, [r0, #177]
  5cceb8:	e12fff1e 	bx	lr

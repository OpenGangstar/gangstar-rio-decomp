/* _ZN7DayTime12getLightZoneEv
 * DayTime::getLightZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1232
 * Address: 0x005d7694  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 1232
 * Status: analysis listing
 */

005d7694 <_ZN7DayTime12getLightZoneEv>:
  5d7694:	e5903178 	ldr	r3, [r0, #376]
  5d7698:	e3530000 	cmp	r3, #0	; 0x0
  5d769c:	05903174 	ldreq	r3, [r0, #372]
  5d76a0:	e1a00003 	mov	r0, r3
  5d76a4:	e12fff1e 	bx	lr

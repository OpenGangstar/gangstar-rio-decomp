/* _ZN13LightsManager15deleteLightZoneEi
 * LightsManager::deleteLightZone(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17998
 * Address: 0x005124dc  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightsManager; source candidate from embedded path
 * Source file candidate: LightsManager.cpp
 * Section: .text
 * Alias symbol indices: 17998
 * Status: analysis listing
 */

005124dc <_ZN13LightsManager15deleteLightZoneEi>:
  5124dc:	e5903000 	ldr	r3, [r0]
  5124e0:	e0811101 	add	r1, r1, r1, lsl #2
  5124e4:	e3a02001 	mov	r2, #1	; 0x1
  5124e8:	e0833181 	add	r3, r3, r1, lsl #3
  5124ec:	e5c32024 	strb	r2, [r3, #36]
  5124f0:	e12fff1e 	bx	lr

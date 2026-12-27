/* _ZN3GPS10disableGPSEv
 * GPS::disableGPS()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8901
 * Address: 0x00430530  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 8901
 * Status: analysis listing
 */

00430530 <_ZN3GPS10disableGPSEv>:
  430530:	e92d4010 	push	{r4, lr}
  430534:	e1a04000 	mov	r4, r0
  430538:	eb000002 	bl	430548 <_ZN3GPS5cleanEv>
  43053c:	e3a03000 	mov	r3, #0	; 0x0
  430540:	e5c43039 	strb	r3, [r4, #57]
  430544:	e8bd8010 	pop	{r4, pc}

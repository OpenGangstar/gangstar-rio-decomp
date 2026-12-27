/* _ZN9Character12getGuardZoneEv
 * Character::getGuardZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20424
 * Address: 0x0057e8ec  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20424
 * Status: analysis listing
 */

0057e8ec <_ZN9Character12getGuardZoneEv>:
  57e8ec:	e92d4070 	push	{r4, r5, r6, lr}
  57e8f0:	e5905914 	ldr	r5, [r0, #2324]
  57e8f4:	e1a04000 	mov	r4, r0
  57e8f8:	e3550000 	cmp	r5, #0	; 0x0
  57e8fc:	0a000006 	beq	57e91c <_ZN9Character12getGuardZoneEv+0x30>
  57e900:	e5906924 	ldr	r6, [r0, #2340]
  57e904:	e5900930 	ldr	r0, [r0, #2352]
  57e908:	ebfd2824 	bl	4c89a0 <_ZN14Transformation11getPositionEv>
  57e90c:	e1a01006 	mov	r1, r6
  57e910:	e1a02000 	mov	r2, r0
  57e914:	e1a00005 	mov	r0, r5
  57e918:	ebfcc163 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  57e91c:	e5940930 	ldr	r0, [r4, #2352]
  57e920:	e8bd8070 	pop	{r4, r5, r6, pc}

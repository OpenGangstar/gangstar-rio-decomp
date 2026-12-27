/* _ZN19DeliverySideMission5cleanEv
 * DeliverySideMission::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23488
 * Address: 0x0047b628  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23488
 * Status: analysis listing
 */

0047b628 <_ZN19DeliverySideMission5cleanEv>:
  47b628:	e92d4010 	push	{r4, lr}
  47b62c:	e1a04000 	mov	r4, r0
  47b630:	e2800028 	add	r0, r0, #40	; 0x28
  47b634:	eb0001bc 	bl	47bd2c <_ZN11SideMission18disableCheckpointsERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE>
  47b638:	e2840034 	add	r0, r4, #52	; 0x34
  47b63c:	e8bd4010 	pop	{r4, lr}
  47b640:	ea000034 	b	47b718 <_ZN11SideMission16removeCheckpointERP10Checkpoint>

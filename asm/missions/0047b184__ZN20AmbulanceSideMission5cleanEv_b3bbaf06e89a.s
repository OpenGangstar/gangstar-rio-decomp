/* _ZN20AmbulanceSideMission5cleanEv
 * AmbulanceSideMission::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18252
 * Address: 0x0047b184  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18252
 * Status: analysis listing
 */

0047b184 <_ZN20AmbulanceSideMission5cleanEv>:
  47b184:	e92d4010 	push	{r4, lr}
  47b188:	e1a04000 	mov	r4, r0
  47b18c:	e2800028 	add	r0, r0, #40	; 0x28
  47b190:	eb000160 	bl	47b718 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  47b194:	e5943018 	ldr	r3, [r4, #24]
  47b198:	e3530000 	cmp	r3, #0	; 0x0
  47b19c:	08bd8010 	popeq	{r4, pc}
  47b1a0:	e1a00004 	mov	r0, r4
  47b1a4:	e8bd4010 	pop	{r4, lr}
  47b1a8:	ea000405 	b	47c1c4 <_ZN11SideMission9removeNPCEv>

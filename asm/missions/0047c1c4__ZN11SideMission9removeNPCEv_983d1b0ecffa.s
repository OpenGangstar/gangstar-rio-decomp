/* _ZN11SideMission9removeNPCEv
 * SideMission::removeNPC()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23137
 * Address: 0x0047c1c4  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23137
 * Status: analysis listing
 */

0047c1c4 <_ZN11SideMission9removeNPCEv>:
  47c1c4:	e92d4010 	push	{r4, lr}
  47c1c8:	e59f301c 	ldr	r3, [pc, #28]	; 47c1ec <_ZN11SideMission9removeNPCEv+0x28>
  47c1cc:	e1a04000 	mov	r4, r0
  47c1d0:	e3a02001 	mov	r2, #1	; 0x1
  47c1d4:	e79f0003 	ldr	r0, [pc, r3]
  47c1d8:	e5941018 	ldr	r1, [r4, #24]
  47c1dc:	eb058b94 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  47c1e0:	e3a03000 	mov	r3, #0	; 0x0
  47c1e4:	e5843018 	str	r3, [r4, #24]
  47c1e8:	e8bd8010 	pop	{r4, pc}
  47c1ec:	00a0c8d0 	.word	0x00a0c8d0

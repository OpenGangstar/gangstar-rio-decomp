/* _ZN11SideMission16removeCheckpointERP10Checkpoint
 * SideMission::removeCheckpoint(Checkpoint*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8164
 * Address: 0x0047b718  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8164
 * Status: analysis listing
 */

0047b718 <_ZN11SideMission16removeCheckpointERP10Checkpoint>:
  47b718:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47b71c:	e1a04000 	mov	r4, r0
  47b720:	e5900000 	ldr	r0, [r0]
  47b724:	e24dd010 	sub	sp, sp, #16	; 0x10
  47b728:	e3500000 	cmp	r0, #0	; 0x0
  47b72c:	0a000021 	beq	47b7b8 <_ZN11SideMission16removeCheckpointERP10Checkpoint+0xa0>
  47b730:	e3a01000 	mov	r1, #0	; 0x0
  47b734:	e3a02001 	mov	r2, #1	; 0x1
  47b738:	ebfe9372 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47b73c:	ebfc54b2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47b740:	e5947000 	ldr	r7, [r4]
  47b744:	e1a06000 	mov	r6, r0
  47b748:	e5b680fc 	ldr	r8, [r6, #252]!
  47b74c:	e1580006 	cmp	r8, r6
  47b750:	0a000007 	beq	47b774 <_ZN11SideMission16removeCheckpointERP10Checkpoint+0x5c>
  47b754:	e5983008 	ldr	r3, [r8, #8]
  47b758:	e5985000 	ldr	r5, [r8]
  47b75c:	e1570003 	cmp	r7, r3
  47b760:	0a000018 	beq	47b7c8 <_ZN11SideMission16removeCheckpointERP10Checkpoint+0xb0>
  47b764:	e1560005 	cmp	r6, r5
  47b768:	e1a08005 	mov	r8, r5
  47b76c:	1afffff8 	bne	47b754 <_ZN11SideMission16removeCheckpointERP10Checkpoint+0x3c>
  47b770:	e5947000 	ldr	r7, [r4]
  47b774:	e59f3064 	ldr	r3, [pc, #100]	; 47b7e0 <_ZN11SideMission16removeCheckpointERP10Checkpoint+0xc8>
  47b778:	e1a01007 	mov	r1, r7
  47b77c:	e3a02000 	mov	r2, #0	; 0x0
  47b780:	e28d5004 	add	r5, sp, #4	; 0x4
  47b784:	e79f0003 	ldr	r0, [pc, r3]
  47b788:	eb058e29 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  47b78c:	ebfed6cc 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  47b790:	e5943000 	ldr	r3, [r4]
  47b794:	e1a01003 	mov	r1, r3
  47b798:	e5933000 	ldr	r3, [r3]
  47b79c:	e1a06000 	mov	r6, r0
  47b7a0:	e1a00005 	mov	r0, r5
  47b7a4:	e1a0e00f 	mov	lr, pc
  47b7a8:	e593f06c 	ldr	pc, [r3, #108]
  47b7ac:	e1a00006 	mov	r0, r6
  47b7b0:	e1a01005 	mov	r1, r5
  47b7b4:	ebfed70b 	bl	4313e8 <_ZN10GPSManager23unsetMissionDestinationERKN6glitch4core8vector3dIfEE>
  47b7b8:	e3a03000 	mov	r3, #0	; 0x0
  47b7bc:	e5843000 	str	r3, [r4]
  47b7c0:	e28dd010 	add	sp, sp, #16	; 0x10
  47b7c4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47b7c8:	e1a00008 	mov	r0, r8
  47b7cc:	eb1eff19 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  47b7d0:	e1a00008 	mov	r0, r8
  47b7d4:	e3a01000 	mov	r1, #0	; 0x0
  47b7d8:	ebfc42e8 	bl	38c380 <_Z10CustomFreePvi>
  47b7dc:	eaffffe0 	b	47b764 <_ZN11SideMission16removeCheckpointERP10Checkpoint+0x4c>
  47b7e0:	00a0d320 	.word	0x00a0d320

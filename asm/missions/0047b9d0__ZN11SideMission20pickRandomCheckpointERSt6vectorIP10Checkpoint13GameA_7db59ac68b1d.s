/* _ZN11SideMission20pickRandomCheckpointERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE
 * SideMission::pickRandomCheckpoint(std::vector<Checkpoint*, GameAllocator<Checkpoint*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12635
 * Address: 0x0047b9d0  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12635
 * Status: analysis listing
 */

0047b9d0 <_ZN11SideMission20pickRandomCheckpointERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE>:
  47b9d0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  47b9d4:	e89000c0 	ldm	r0, {r6, r7}
  47b9d8:	e24dd010 	sub	sp, sp, #16	; 0x10
  47b9dc:	e1a08000 	mov	r8, r0
  47b9e0:	e1560007 	cmp	r6, r7
  47b9e4:	0a00000f 	beq	47ba28 <_ZN11SideMission20pickRandomCheckpointERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x58>
  47b9e8:	e2864004 	add	r4, r6, #4	; 0x4
  47b9ec:	e1570004 	cmp	r7, r4
  47b9f0:	0a00000c 	beq	47ba28 <_ZN11SideMission20pickRandomCheckpointERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x58>
  47b9f4:	e3a05004 	mov	r5, #4	; 0x4
  47b9f8:	ebfbd6ba 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  47b9fc:	e1a01145 	asr	r1, r5, #2
  47ba00:	e2811001 	add	r1, r1, #1	; 0x1
  47ba04:	e2855004 	add	r5, r5, #4	; 0x4
  47ba08:	ebfc16ff 	bl	38160c <__aeabi_idivmod>
  47ba0c:	e5943000 	ldr	r3, [r4]
  47ba10:	e7962101 	ldr	r2, [r6, r1, lsl #2]
  47ba14:	e4842004 	str	r2, [r4], #4
  47ba18:	e1570004 	cmp	r7, r4
  47ba1c:	e7863101 	str	r3, [r6, r1, lsl #2]
  47ba20:	1afffff4 	bne	47b9f8 <_ZN11SideMission20pickRandomCheckpointERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0x28>
  47ba24:	e5986000 	ldr	r6, [r8]
  47ba28:	e5964000 	ldr	r4, [r6]
  47ba2c:	e28d5004 	add	r5, sp, #4	; 0x4
  47ba30:	e59f3058 	ldr	r3, [pc, #88]	; 47ba90 <_ZN11SideMission20pickRandomCheckpointERSt6vectorIP10Checkpoint13GameAllocatorIS2_EE+0xc0>
  47ba34:	e1a01004 	mov	r1, r4
  47ba38:	e79f0003 	ldr	r0, [pc, r3]
  47ba3c:	eb058d53 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  47ba40:	e3a01001 	mov	r1, #1	; 0x1
  47ba44:	e1a02001 	mov	r2, r1
  47ba48:	e1a00004 	mov	r0, r4
  47ba4c:	ebfe92ad 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47ba50:	ebfed61b 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  47ba54:	e5943000 	ldr	r3, [r4]
  47ba58:	e1a01004 	mov	r1, r4
  47ba5c:	e1a06000 	mov	r6, r0
  47ba60:	e1a00005 	mov	r0, r5
  47ba64:	e1a0e00f 	mov	lr, pc
  47ba68:	e593f06c 	ldr	pc, [r3, #108]
  47ba6c:	e1a01005 	mov	r1, r5
  47ba70:	e1a00006 	mov	r0, r6
  47ba74:	ebfed642 	bl	431384 <_ZN10GPSManager21setMissionDestinationERKN6glitch4core8vector3dIfEE>
  47ba78:	ebfc53e3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47ba7c:	e1a01004 	mov	r1, r4
  47ba80:	ebff679f 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47ba84:	e1a00004 	mov	r0, r4
  47ba88:	e28dd010 	add	sp, sp, #16	; 0x10
  47ba8c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  47ba90:	00a0d06c 	.word	0x00a0d06c

/* _ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftR11TriangleUID
 * SideMission::addCheckpoint(int, glitch::core::vector3d<float>, float, float, unsigned short, TriangleUID&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34440
 * Address: 0x0047b674  Size: 0xa4
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34440
 * Status: analysis listing
 */

0047b674 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftR11TriangleUID>:
  47b674:	e92d4070 	push	{r4, r5, r6, lr}
  47b678:	e24dd020 	sub	sp, sp, #32	; 0x20
  47b67c:	e28d4014 	add	r4, sp, #20	; 0x14
  47b680:	e1a05000 	mov	r5, r0
  47b684:	e1ddc3b0 	ldrh	ip, [sp, #48]
  47b688:	e1a00004 	mov	r0, r4
  47b68c:	e58d2000 	str	r2, [sp]
  47b690:	e58d3004 	str	r3, [sp, #4]
  47b694:	e1a03001 	mov	r3, r1
  47b698:	e59d2034 	ldr	r2, [sp, #52]
  47b69c:	e1a0100c 	mov	r1, ip
  47b6a0:	e3a0c000 	mov	ip, #0	; 0x0
  47b6a4:	e58dc008 	str	ip, [sp, #8]
  47b6a8:	ebfd8dac 	bl	3ded60 <_ZN16PhysicAttributes20GetRandomDestinationEtR11TriangleUIDRKN6glitch4core8vector3dIfEEffb>
  47b6ac:	e59f3060 	ldr	r3, [pc, #96]	; 47b714 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftR11TriangleUID+0xa0>
  47b6b0:	e1a01005 	mov	r1, r5
  47b6b4:	e79f6003 	ldr	r6, [pc, r3]
  47b6b8:	e1a00006 	mov	r0, r6
  47b6bc:	eb05877e 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  47b6c0:	e1a01004 	mov	r1, r4
  47b6c4:	e5903000 	ldr	r3, [r0]
  47b6c8:	e1a05000 	mov	r5, r0
  47b6cc:	e1a0e00f 	mov	lr, pc
  47b6d0:	e593f07c 	ldr	pc, [r3, #124]
  47b6d4:	e1a00006 	mov	r0, r6
  47b6d8:	e1a01005 	mov	r1, r5
  47b6dc:	eb058e2b 	bl	5def90 <_ZN17GameObjectManager6enableEP11LevelObject>
  47b6e0:	e3a01001 	mov	r1, #1	; 0x1
  47b6e4:	e1a02001 	mov	r2, r1
  47b6e8:	e1a00005 	mov	r0, r5
  47b6ec:	ebfe9385 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  47b6f0:	ebfed6f3 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  47b6f4:	e1a01004 	mov	r1, r4
  47b6f8:	ebfed721 	bl	431384 <_ZN10GPSManager21setMissionDestinationERKN6glitch4core8vector3dIfEE>
  47b6fc:	ebfc54c2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47b700:	e1a01005 	mov	r1, r5
  47b704:	ebff687e 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  47b708:	e1a00005 	mov	r0, r5
  47b70c:	e28dd020 	add	sp, sp, #32	; 0x20
  47b710:	e8bd8070 	pop	{r4, r5, r6, pc}
  47b714:	00a0d3f0 	.word	0x00a0d3f0

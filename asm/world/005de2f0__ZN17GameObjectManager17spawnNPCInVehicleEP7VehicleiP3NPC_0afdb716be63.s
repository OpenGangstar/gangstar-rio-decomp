/* _ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC
 * GameObjectManager::spawnNPCInVehicle(Vehicle*, int, NPC*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6144
 * Address: 0x005de2f0  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 6144
 * Status: analysis listing
 */

005de2f0 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC>:
  5de2f0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5de2f4:	e2534000 	subs	r4, r3, #0	; 0x0
  5de2f8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  5de2fc:	e1a06000 	mov	r6, r0
  5de300:	e1a05001 	mov	r5, r1
  5de304:	0a00004c 	beq	5de43c <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x14c>
  5de308:	e59537d0 	ldr	r3, [r5, #2000]
  5de30c:	e3530000 	cmp	r3, #0	; 0x0
  5de310:	da000003 	ble	5de324 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x34>
  5de314:	e3540000 	cmp	r4, #0	; 0x0
  5de318:	0a000053 	beq	5de46c <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x17c>
  5de31c:	e59537dc 	ldr	r3, [r5, #2012]
  5de320:	e5834000 	str	r4, [r3]
  5de324:	e5942000 	ldr	r2, [r4]
  5de328:	e28d700c 	add	r7, sp, #12	; 0xc
  5de32c:	e5953000 	ldr	r3, [r5]
  5de330:	e1a00007 	mov	r0, r7
  5de334:	e1a01005 	mov	r1, r5
  5de338:	e592807c 	ldr	r8, [r2, #124]
  5de33c:	e1a0e00f 	mov	lr, pc
  5de340:	e593f06c 	ldr	pc, [r3, #108]
  5de344:	e1a01007 	mov	r1, r7
  5de348:	e1a00004 	mov	r0, r4
  5de34c:	e12fff38 	blx	r8
  5de350:	e1a00004 	mov	r0, r4
  5de354:	e5943000 	ldr	r3, [r4]
  5de358:	e1a0e00f 	mov	lr, pc
  5de35c:	e593f040 	ldr	pc, [r3, #64]
  5de360:	e5942000 	ldr	r2, [r4]
  5de364:	e5953000 	ldr	r3, [r5]
  5de368:	e1a0000d 	mov	r0, sp
  5de36c:	e1a01005 	mov	r1, r5
  5de370:	e592707c 	ldr	r7, [r2, #124]
  5de374:	e1a0e00f 	mov	lr, pc
  5de378:	e593f06c 	ldr	pc, [r3, #108]
  5de37c:	e1a00004 	mov	r0, r4
  5de380:	e1a0100d 	mov	r1, sp
  5de384:	e12fff37 	blx	r7
  5de388:	e59537d0 	ldr	r3, [r5, #2000]
  5de38c:	e3530000 	cmp	r3, #0	; 0x0
  5de390:	da000009 	ble	5de3bc <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0xcc>
  5de394:	e59537dc 	ldr	r3, [r5, #2012]
  5de398:	e5932000 	ldr	r2, [r3]
  5de39c:	e1d223db 	ldrsb	r2, [r2, #59]
  5de3a0:	e3720001 	cmn	r2, #1	; 0x1
  5de3a4:	0a000002 	beq	5de3b4 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0xc4>
  5de3a8:	e1d513db 	ldrsb	r1, [r5, #59]
  5de3ac:	e1510002 	cmp	r1, r2
  5de3b0:	0a000028 	beq	5de458 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x168>
  5de3b4:	e3a02000 	mov	r2, #0	; 0x0
  5de3b8:	e5832000 	str	r2, [r3]
  5de3bc:	e595202c 	ldr	r2, [r5, #44]
  5de3c0:	e1a00004 	mov	r0, r4
  5de3c4:	e594302c 	ldr	r3, [r4, #44]
  5de3c8:	e3a08502 	mov	r8, #8388608	; 0x800000
  5de3cc:	e3a09000 	mov	r9, #0	; 0x0
  5de3d0:	e5922094 	ldr	r2, [r2, #148]
  5de3d4:	e5933094 	ldr	r3, [r3, #148]
  5de3d8:	e1d215b8 	ldrh	r1, [r2, #88]
  5de3dc:	e1c315b8 	strh	r1, [r3, #88]
  5de3e0:	e1d225ba 	ldrh	r2, [r2, #90]
  5de3e4:	e1c325ba 	strh	r2, [r3, #90]
  5de3e8:	e5943000 	ldr	r3, [r4]
  5de3ec:	e1a0e00f 	mov	lr, pc
  5de3f0:	e593f17c 	ldr	pc, [r3, #380]
  5de3f4:	e59f30cc 	ldr	r3, [pc, #204]	; 5de4c8 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x1d8>
  5de3f8:	e79f3003 	ldr	r3, [pc, r3]
  5de3fc:	e5931000 	ldr	r1, [r3]
  5de400:	ebf9c0a5 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  5de404:	e1a00004 	mov	r0, r4
  5de408:	e5943000 	ldr	r3, [r4]
  5de40c:	e1a01005 	mov	r1, r5
  5de410:	e3a02001 	mov	r2, #1	; 0x1
  5de414:	e1a0e00f 	mov	lr, pc
  5de418:	e593f1dc 	ldr	pc, [r3, #476]
  5de41c:	e30038b8 	movw	r3, #2232	; 0x8b8
  5de420:	e1a00004 	mov	r0, r4
  5de424:	e184a0d3 	ldrd	sl, [r4, r3]
  5de428:	e18a6008 	orr	r6, sl, r8
  5de42c:	e18b7009 	orr	r7, fp, r9
  5de430:	e18460f3 	strd	r6, [r4, r3]
  5de434:	e28dd01c 	add	sp, sp, #28	; 0x1c
  5de438:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5de43c:	e3720001 	cmn	r2, #1	; 0x1
  5de440:	0a000016 	beq	5de4a0 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x1b0>
  5de444:	e1a00006 	mov	r0, r6
  5de448:	e1a01002 	mov	r1, r2
  5de44c:	ebfffc4b 	bl	5dd580 <_ZN17GameObjectManager15SpawnGameObjectEi>
  5de450:	e1a04000 	mov	r4, r0
  5de454:	eaffffab 	b	5de308 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x18>
  5de458:	e1a00005 	mov	r0, r5
  5de45c:	e3e01000 	mvn	r1, #0	; 0x0
  5de460:	ebf7b466 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  5de464:	e59537dc 	ldr	r3, [r5, #2012]
  5de468:	eaffffd1 	b	5de3b4 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0xc4>
  5de46c:	e59537dc 	ldr	r3, [r5, #2012]
  5de470:	e5932000 	ldr	r2, [r3]
  5de474:	e1d223db 	ldrsb	r2, [r2, #59]
  5de478:	e3720001 	cmn	r2, #1	; 0x1
  5de47c:	0affffa7 	beq	5de320 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x30>
  5de480:	e1d513db 	ldrsb	r1, [r5, #59]
  5de484:	e1510002 	cmp	r1, r2
  5de488:	1affffa4 	bne	5de320 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x30>
  5de48c:	e1a00005 	mov	r0, r5
  5de490:	e3e01000 	mvn	r1, #0	; 0x0
  5de494:	ebf7b459 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  5de498:	e59537dc 	ldr	r3, [r5, #2012]
  5de49c:	eaffff9f 	b	5de320 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x30>
  5de4a0:	ebf64c10 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  5de4a4:	e1a04000 	mov	r4, r0
  5de4a8:	e2850fa1 	add	r0, r5, #644	; 0x284
  5de4ac:	ebf85dc4 	bl	3f5bc4 <_ZNKSt6vectorIi13GameAllocatorIiEE4sizeEv>
  5de4b0:	e1a01000 	mov	r1, r0
  5de4b4:	e1a00004 	mov	r0, r4
  5de4b8:	ebf68c16 	bl	381518 <__aeabi_uidivmod>
  5de4bc:	e5953284 	ldr	r3, [r5, #644]
  5de4c0:	e7932101 	ldr	r2, [r3, r1, lsl #2]
  5de4c4:	eaffffde 	b	5de444 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC+0x154>
  5de4c8:	008a7fd4 	.word	0x008a7fd4

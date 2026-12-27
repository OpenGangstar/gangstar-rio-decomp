/* _ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE
 * SpawnPoint::getSpawnObject(Metatype::Enum)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30631
 * Address: 0x004c232c  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint; source candidate from embedded path
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Alias symbol indices: 30631
 * Status: analysis listing
 */

004c232c <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE>:
  4c232c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4c2330:	e59f511c 	ldr	r5, [pc, #284]	; 4c2454 <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0x128>
  4c2334:	e59f611c 	ldr	r6, [pc, #284]	; 4c2458 <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0x12c>
  4c2338:	e1a01180 	lsl	r1, r0, #3
  4c233c:	e08f5005 	add	r5, pc, r5
  4c2340:	e1a0a300 	lsl	sl, r0, #6
  4c2344:	e061300a 	rsb	r3, r1, sl
  4c2348:	e7952006 	ldr	r2, [r5, r6]
  4c234c:	e0823003 	add	r3, r2, r3
  4c2350:	e593c0a8 	ldr	ip, [r3, #168]
  4c2354:	e59320ac 	ldr	r2, [r3, #172]
  4c2358:	e15c0002 	cmp	ip, r2
  4c235c:	0a00000d 	beq	4c2398 <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0x6c>
  4c2360:	e5124004 	ldr	r4, [r2, #-4]
  4c2364:	e2422004 	sub	r2, r2, #4	; 0x4
  4c2368:	e58320ac 	str	r2, [r3, #172]
  4c236c:	e3540000 	cmp	r4, #0	; 0x0
  4c2370:	0a000008 	beq	4c2398 <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0x6c>
  4c2374:	e59f70e0 	ldr	r7, [pc, #224]	; 4c245c <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0x130>
  4c2378:	e1a00004 	mov	r0, r4
  4c237c:	ebfc224c 	bl	3cacb4 <_ZNK11LevelObject15getFrameActionsEv>
  4c2380:	e1a01004 	mov	r1, r4
  4c2384:	e1a02000 	mov	r2, r0
  4c2388:	e7950007 	ldr	r0, [r5, r7]
  4c238c:	eb046e31 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4c2390:	e1a00004 	mov	r0, r4
  4c2394:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4c2398:	e59f70bc 	ldr	r7, [pc, #188]	; 4c245c <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0x130>
  4c239c:	e061800a 	rsb	r8, r1, sl
  4c23a0:	e7953007 	ldr	r3, [r5, r7]
  4c23a4:	e5933010 	ldr	r3, [r3, #16]
  4c23a8:	e0832008 	add	r2, r3, r8
  4c23ac:	e5d22020 	ldrb	r2, [r2, #32]
  4c23b0:	e3520000 	cmp	r2, #0	; 0x0
  4c23b4:	0a000007 	beq	4c23d8 <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0xac>
  4c23b8:	e7952006 	ldr	r2, [r5, r6]
  4c23bc:	e0822008 	add	r2, r2, r8
  4c23c0:	e59220d4 	ldr	r2, [r2, #212]
  4c23c4:	e3520000 	cmp	r2, #0	; 0x0
  4c23c8:	1a000002 	bne	4c23d8 <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0xac>
  4c23cc:	e3a04000 	mov	r4, #0	; 0x0
  4c23d0:	e1a00004 	mov	r0, r4
  4c23d4:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4c23d8:	e061a00a 	rsb	sl, r1, sl
  4c23dc:	e083300a 	add	r3, r3, sl
  4c23e0:	e5933010 	ldr	r3, [r3, #16]
  4c23e4:	e353000a 	cmp	r3, #10	; 0xa
  4c23e8:	1afffff7 	bne	4c23cc <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0xa0>
  4c23ec:	e7959007 	ldr	r9, [r5, r7]
  4c23f0:	e1a01000 	mov	r1, r0
  4c23f4:	e1a00009 	mov	r0, r9
  4c23f8:	eb046c2f 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  4c23fc:	e3a01001 	mov	r1, #1	; 0x1
  4c2400:	e5903000 	ldr	r3, [r0]
  4c2404:	e1a04000 	mov	r4, r0
  4c2408:	e1a0e00f 	mov	lr, pc
  4c240c:	e593f038 	ldr	pc, [r3, #56]
  4c2410:	e59f1048 	ldr	r1, [pc, #72]	; 4c2460 <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0x134>
  4c2414:	e1a00004 	mov	r0, r4
  4c2418:	e08f1001 	add	r1, pc, r1
  4c241c:	ebfc2d44 	bl	3cd934 <_ZN11LevelObject7SetNameEPKc>
  4c2420:	e5943008 	ldr	r3, [r4, #8]
  4c2424:	e3833c01 	orr	r3, r3, #256	; 0x100
  4c2428:	e5843008 	str	r3, [r4, #8]
  4c242c:	e5993010 	ldr	r3, [r9, #16]
  4c2430:	e0838008 	add	r8, r3, r8
  4c2434:	e5d83020 	ldrb	r3, [r8, #32]
  4c2438:	e3530000 	cmp	r3, #0	; 0x0
  4c243c:	17953006 	ldrne	r3, [r5, r6]
  4c2440:	1083a00a 	addne	sl, r3, sl
  4c2444:	159a30d4 	ldrne	r3, [sl, #212]
  4c2448:	12833001 	addne	r3, r3, #1	; 0x1
  4c244c:	158a30d4 	strne	r3, [sl, #212]
  4c2450:	eaffffc8 	b	4c2378 <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE+0x4c>
  4c2454:	009c3168 	.word	0x009c3168
  4c2458:	000029f4 	.word	0x000029f4
  4c245c:	00003600 	.word	0x00003600
  4c2460:	008b20cc 	.word	0x008b20cc

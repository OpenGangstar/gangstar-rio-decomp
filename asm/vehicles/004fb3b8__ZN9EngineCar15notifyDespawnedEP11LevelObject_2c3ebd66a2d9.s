/* _ZN9EngineCar15notifyDespawnedEP11LevelObject
 * EngineCar::notifyDespawned(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15350
 * Address: 0x004fb3b8  Size: 0x1a0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15350
 * Status: analysis listing
 */

004fb3b8 <_ZN9EngineCar15notifyDespawnedEP11LevelObject>:
  4fb3b8:	e92d4070 	push	{r4, r5, r6, lr}
  4fb3bc:	e1a05000 	mov	r5, r0
  4fb3c0:	e5900170 	ldr	r0, [r0, #368]
  4fb3c4:	e1a04001 	mov	r4, r1
  4fb3c8:	e5952174 	ldr	r2, [r5, #372]
  4fb3cc:	e1500002 	cmp	r0, r2
  4fb3d0:	0a00000b 	beq	4fb404 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x4c>
  4fb3d4:	e5913050 	ldr	r3, [r1, #80]
  4fb3d8:	e30011f9 	movw	r1, #505	; 0x1f9
  4fb3dc:	e1530001 	cmp	r3, r1
  4fb3e0:	0a00000b 	beq	4fb414 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x5c>
  4fb3e4:	e35300d6 	cmp	r3, #214	; 0xd6
  4fb3e8:	0a000009 	beq	4fb414 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x5c>
  4fb3ec:	e3530f56 	cmp	r3, #344	; 0x158
  4fb3f0:	0a000007 	beq	4fb414 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x5c>
  4fb3f4:	e35300ec 	cmp	r3, #236	; 0xec
  4fb3f8:	0a000005 	beq	4fb414 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x5c>
  4fb3fc:	e353004d 	cmp	r3, #77	; 0x4d
  4fb400:	0a000003 	beq	4fb414 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x5c>
  4fb404:	e1a00005 	mov	r0, r5
  4fb408:	e1a01004 	mov	r1, r4
  4fb40c:	e8bd4070 	pop	{r4, r5, r6, lr}
  4fb410:	eafff171 	b	4f79dc <_ZN10GameObject15notifyDespawnedEP11LevelObject>
  4fb414:	e0601002 	rsb	r1, r0, r2
  4fb418:	e1a03241 	asr	r3, r1, #4
  4fb41c:	e1a01141 	asr	r1, r1, #2
  4fb420:	e3530000 	cmp	r3, #0	; 0x0
  4fb424:	da000021 	ble	4fb4b0 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0xf8>
  4fb428:	e5901000 	ldr	r1, [r0]
  4fb42c:	e1510004 	cmp	r1, r4
  4fb430:	0a000025 	beq	4fb4cc <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x114>
  4fb434:	e590c004 	ldr	ip, [r0, #4]
  4fb438:	e2801004 	add	r1, r0, #4	; 0x4
  4fb43c:	e15c0004 	cmp	ip, r4
  4fb440:	0a00002e 	beq	4fb500 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x148>
  4fb444:	e591c004 	ldr	ip, [r1, #4]
  4fb448:	e2811004 	add	r1, r1, #4	; 0x4
  4fb44c:	e15c0004 	cmp	ip, r4
  4fb450:	0a00002a 	beq	4fb500 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x148>
  4fb454:	e591c004 	ldr	ip, [r1, #4]
  4fb458:	e2811004 	add	r1, r1, #4	; 0x4
  4fb45c:	e15c0004 	cmp	ip, r4
  4fb460:	1a00000d 	bne	4fb49c <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0xe4>
  4fb464:	ea000025 	b	4fb500 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x148>
  4fb468:	e5901010 	ldr	r1, [r0, #16]
  4fb46c:	e1510004 	cmp	r1, r4
  4fb470:	0a000030 	beq	4fb538 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x180>
  4fb474:	e5901014 	ldr	r1, [r0, #20]
  4fb478:	e1510004 	cmp	r1, r4
  4fb47c:	0a00002f 	beq	4fb540 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x188>
  4fb480:	e5901018 	ldr	r1, [r0, #24]
  4fb484:	e1510004 	cmp	r1, r4
  4fb488:	0a00002f 	beq	4fb54c <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x194>
  4fb48c:	e590101c 	ldr	r1, [r0, #28]
  4fb490:	e2800010 	add	r0, r0, #16	; 0x10
  4fb494:	e1510004 	cmp	r1, r4
  4fb498:	0a000017 	beq	4fb4fc <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x144>
  4fb49c:	e2533001 	subs	r3, r3, #1	; 0x1
  4fb4a0:	1afffff0 	bne	4fb468 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0xb0>
  4fb4a4:	e2800010 	add	r0, r0, #16	; 0x10
  4fb4a8:	e0601002 	rsb	r1, r0, r2
  4fb4ac:	e1a01141 	asr	r1, r1, #2
  4fb4b0:	e3510002 	cmp	r1, #2	; 0x2
  4fb4b4:	0a000017 	beq	4fb518 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x160>
  4fb4b8:	e3510003 	cmp	r1, #3	; 0x3
  4fb4bc:	0a000011 	beq	4fb508 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x150>
  4fb4c0:	e3510001 	cmp	r1, #1	; 0x1
  4fb4c4:	0a000017 	beq	4fb528 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x170>
  4fb4c8:	e1a00002 	mov	r0, r2
  4fb4cc:	e1520000 	cmp	r2, r0
  4fb4d0:	0affffcb 	beq	4fb404 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x4c>
  4fb4d4:	e2801004 	add	r1, r0, #4	; 0x4
  4fb4d8:	e1520001 	cmp	r2, r1
  4fb4dc:	0a000003 	beq	4fb4f0 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x138>
  4fb4e0:	e0612002 	rsb	r2, r1, r2
  4fb4e4:	e3c22003 	bic	r2, r2, #3	; 0x3
  4fb4e8:	ebf9d450 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  4fb4ec:	e5951174 	ldr	r1, [r5, #372]
  4fb4f0:	e2411004 	sub	r1, r1, #4	; 0x4
  4fb4f4:	e5851174 	str	r1, [r5, #372]
  4fb4f8:	eaffffc1 	b	4fb404 <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x4c>
  4fb4fc:	e280100c 	add	r1, r0, #12	; 0xc
  4fb500:	e1a00001 	mov	r0, r1
  4fb504:	eafffff0 	b	4fb4cc <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x114>
  4fb508:	e5903000 	ldr	r3, [r0]
  4fb50c:	e1530004 	cmp	r3, r4
  4fb510:	0affffed 	beq	4fb4cc <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x114>
  4fb514:	e2800004 	add	r0, r0, #4	; 0x4
  4fb518:	e5903000 	ldr	r3, [r0]
  4fb51c:	e1530004 	cmp	r3, r4
  4fb520:	0affffe9 	beq	4fb4cc <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x114>
  4fb524:	e2800004 	add	r0, r0, #4	; 0x4
  4fb528:	e5903000 	ldr	r3, [r0]
  4fb52c:	e1530004 	cmp	r3, r4
  4fb530:	11a00002 	movne	r0, r2
  4fb534:	eaffffe4 	b	4fb4cc <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x114>
  4fb538:	e2800010 	add	r0, r0, #16	; 0x10
  4fb53c:	eaffffe2 	b	4fb4cc <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x114>
  4fb540:	e2801014 	add	r1, r0, #20	; 0x14
  4fb544:	e1a00001 	mov	r0, r1
  4fb548:	eaffffdf 	b	4fb4cc <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x114>
  4fb54c:	e2801018 	add	r1, r0, #24	; 0x18
  4fb550:	e1a00001 	mov	r0, r1
  4fb554:	eaffffdc 	b	4fb4cc <_ZN9EngineCar15notifyDespawnedEP11LevelObject+0x114>

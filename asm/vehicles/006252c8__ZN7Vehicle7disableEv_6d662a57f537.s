/* _ZN7Vehicle7disableEv
 * Vehicle::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34041
 * Address: 0x006252c8  Size: 0x1b0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 34041
 * Status: analysis listing
 */

006252c8 <_ZN7Vehicle7disableEv>:
  6252c8:	e92d4070 	push	{r4, r5, r6, lr}
  6252cc:	e24dd008 	sub	sp, sp, #8	; 0x8
  6252d0:	e1a04000 	mov	r4, r0
  6252d4:	ebf69bc6 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  6252d8:	e3500000 	cmp	r0, #0	; 0x0
  6252dc:	0a000040 	beq	6253e4 <_ZN7Vehicle7disableEv+0x11c>
  6252e0:	e59437d0 	ldr	r3, [r4, #2000]
  6252e4:	e3530000 	cmp	r3, #0	; 0x0
  6252e8:	da00000b 	ble	62531c <_ZN7Vehicle7disableEv+0x54>
  6252ec:	e59437dc 	ldr	r3, [r4, #2012]
  6252f0:	e5935000 	ldr	r5, [r3]
  6252f4:	e3550000 	cmp	r5, #0	; 0x0
  6252f8:	0a000007 	beq	62531c <_ZN7Vehicle7disableEv+0x54>
  6252fc:	e5953000 	ldr	r3, [r5]
  625300:	e1a00005 	mov	r0, r5
  625304:	e1a0e00f 	mov	lr, pc
  625308:	e593f1e0 	ldr	pc, [r3, #480]
  62530c:	e1a00005 	mov	r0, r5
  625310:	ebfd1675 	bl	56acec <_ZNK9Character8isPlayerEv>
  625314:	e3500000 	cmp	r0, #0	; 0x0
  625318:	0a00003b 	beq	62540c <_ZN7Vehicle7disableEv+0x144>
  62531c:	e5943518 	ldr	r3, [r4, #1304]
  625320:	e3130402 	tst	r3, #33554432	; 0x2000000
  625324:	1a000030 	bne	6253ec <_ZN7Vehicle7disableEv+0x124>
  625328:	e59430e0 	ldr	r3, [r4, #224]
  62532c:	e3530000 	cmp	r3, #0	; 0x0
  625330:	0a000017 	beq	625394 <_ZN7Vehicle7disableEv+0xcc>
  625334:	e5945024 	ldr	r5, [r4, #36]
  625338:	e3550000 	cmp	r5, #0	; 0x0
  62533c:	0a00003a 	beq	62542c <_ZN7Vehicle7disableEv+0x164>
  625340:	e5952000 	ldr	r2, [r5]
  625344:	e5926070 	ldr	r6, [r2, #112]
  625348:	e58d3004 	str	r3, [sp, #4]
  62534c:	e5932000 	ldr	r2, [r3]
  625350:	e3a01001 	mov	r1, #1	; 0x1
  625354:	e512000c 	ldr	r0, [r2, #-12]
  625358:	e2800004 	add	r0, r0, #4	; 0x4
  62535c:	e0830000 	add	r0, r3, r0
  625360:	ebf58636 	bl	386c40 <__aeabi_uwrite8+0x610>
  625364:	e1a00005 	mov	r0, r5
  625368:	e28d1004 	add	r1, sp, #4	; 0x4
  62536c:	e12fff36 	blx	r6
  625370:	e59d3004 	ldr	r3, [sp, #4]
  625374:	e3530000 	cmp	r3, #0	; 0x0
  625378:	0a000003 	beq	62538c <_ZN7Vehicle7disableEv+0xc4>
  62537c:	e5932000 	ldr	r2, [r3]
  625380:	e512000c 	ldr	r0, [r2, #-12]
  625384:	e0830000 	add	r0, r3, r0
  625388:	ebf59093 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  62538c:	e3a03000 	mov	r3, #0	; 0x0
  625390:	e58430e0 	str	r3, [r4, #224]
  625394:	e1a00004 	mov	r0, r4
  625398:	eb00066b 	bl	626d4c <_ZN7Vehicle9stopSirenEv>
  62539c:	e5943000 	ldr	r3, [r4]
  6253a0:	e1a00004 	mov	r0, r4
  6253a4:	e3a01001 	mov	r1, #1	; 0x1
  6253a8:	e1a0e00f 	mov	lr, pc
  6253ac:	e593f180 	ldr	pc, [r3, #384]
  6253b0:	e3a01000 	mov	r1, #0	; 0x0
  6253b4:	e1a00004 	mov	r0, r4
  6253b8:	eb001106 	bl	6297d8 <_ZN7Vehicle6repairEb>
  6253bc:	e1a00004 	mov	r0, r4
  6253c0:	e5943000 	ldr	r3, [r4]
  6253c4:	e1a0e00f 	mov	lr, pc
  6253c8:	e593f0c4 	ldr	pc, [r3, #196]
  6253cc:	e1a00004 	mov	r0, r4
  6253d0:	e5943000 	ldr	r3, [r4]
  6253d4:	e1a0e00f 	mov	lr, pc
  6253d8:	e593f0cc 	ldr	pc, [r3, #204]
  6253dc:	e1a00004 	mov	r0, r4
  6253e0:	ebf69b4f 	bl	3cc124 <_ZN11LevelObject7disableEv>
  6253e4:	e28dd008 	add	sp, sp, #8	; 0x8
  6253e8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6253ec:	e1a00004 	mov	r0, r4
  6253f0:	e3a01000 	mov	r1, #0	; 0x0
  6253f4:	e3a02001 	mov	r2, #1	; 0x1
  6253f8:	eb0011d5 	bl	629b54 <_ZN7Vehicle10tagForKillEbb>
  6253fc:	e59430e0 	ldr	r3, [r4, #224]
  625400:	e3530000 	cmp	r3, #0	; 0x0
  625404:	1affffca 	bne	625334 <_ZN7Vehicle7disableEv+0x6c>
  625408:	eaffffe1 	b	625394 <_ZN7Vehicle7disableEv+0xcc>
  62540c:	e1a00005 	mov	r0, r5
  625410:	ebf69981 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  625414:	e2502000 	subs	r2, r0, #0	; 0x0
  625418:	1affffbf 	bne	62531c <_ZN7Vehicle7disableEv+0x54>
  62541c:	e1a01005 	mov	r1, r5
  625420:	e594000c 	ldr	r0, [r4, #12]
  625424:	ebfee702 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  625428:	eaffffbb 	b	62531c <_ZN7Vehicle7disableEv+0x54>
  62542c:	e59f0038 	ldr	r0, [pc, #56]	; 62546c <_ZN7Vehicle7disableEv+0x1a4>
  625430:	e3a010a6 	mov	r1, #166	; 0xa6
  625434:	e59f2034 	ldr	r2, [pc, #52]	; 625470 <_ZN7Vehicle7disableEv+0x1a8>
  625438:	e59f3034 	ldr	r3, [pc, #52]	; 625474 <_ZN7Vehicle7disableEv+0x1ac>
  62543c:	e08f0000 	add	r0, pc, r0
  625440:	e08f2002 	add	r2, pc, r2
  625444:	e08f3003 	add	r3, pc, r3
  625448:	ebf52fcc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  62544c:	e5945024 	ldr	r5, [r4, #36]
  625450:	e59430e0 	ldr	r3, [r4, #224]
  625454:	e5952000 	ldr	r2, [r5]
  625458:	e3530000 	cmp	r3, #0	; 0x0
  62545c:	e5926070 	ldr	r6, [r2, #112]
  625460:	e58d3004 	str	r3, [sp, #4]
  625464:	0affffbe 	beq	625364 <_ZN7Vehicle7disableEv+0x9c>
  625468:	eaffffb7 	b	62534c <_ZN7Vehicle7disableEv+0x84>
  62546c:	00704958 	.word	0x00704958
  625470:	00730890 	.word	0x00730890
  625474:	0070498c 	.word	0x0070498c

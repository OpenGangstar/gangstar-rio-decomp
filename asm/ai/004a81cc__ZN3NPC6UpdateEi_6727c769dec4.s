/* _ZN3NPC6UpdateEi
 * NPC::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18747
 * Address: 0x004a81cc  Size: 0x524
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18747
 * Status: analysis listing
 */

004a81cc <_ZN3NPC6UpdateEi>:
  4a81cc:	e30038b8 	movw	r3, #2232	; 0x8b8
  4a81d0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4a81d4:	e1a07000 	mov	r7, r0
  4a81d8:	e1a0a001 	mov	sl, r1
  4a81dc:	e18000d3 	ldrd	r0, [r0, r3]
  4a81e0:	e3a04a02 	mov	r4, #8192	; 0x2000
  4a81e4:	e3a05000 	mov	r5, #0	; 0x0
  4a81e8:	e0002004 	and	r2, r0, r4
  4a81ec:	e24dd024 	sub	sp, sp, #36	; 0x24
  4a81f0:	e3520a02 	cmp	r2, #8192	; 0x2000
  4a81f4:	e0013005 	and	r3, r1, r5
  4a81f8:	0a000056 	beq	4a8358 <_ZN3NPC6UpdateEi+0x18c>
  4a81fc:	e5973000 	ldr	r3, [r7]
  4a8200:	e1a00007 	mov	r0, r7
  4a8204:	e1a0e00f 	mov	lr, pc
  4a8208:	e593f098 	ldr	pc, [r3, #152]
  4a820c:	e3500000 	cmp	r0, #0	; 0x0
  4a8210:	1a000029 	bne	4a82bc <_ZN3NPC6UpdateEi+0xf0>
  4a8214:	e5d738f8 	ldrb	r3, [r7, #2296]
  4a8218:	e3530000 	cmp	r3, #0	; 0x0
  4a821c:	0a000008 	beq	4a8244 <_ZN3NPC6UpdateEi+0x78>
  4a8220:	e5d736b0 	ldrb	r3, [r7, #1712]
  4a8224:	e3530000 	cmp	r3, #0	; 0x0
  4a8228:	0a000005 	beq	4a8244 <_ZN3NPC6UpdateEi+0x78>
  4a822c:	e5973000 	ldr	r3, [r7]
  4a8230:	e1a00007 	mov	r0, r7
  4a8234:	e1a0e00f 	mov	lr, pc
  4a8238:	e593f180 	ldr	pc, [r3, #384]
  4a823c:	e3500000 	cmp	r0, #0	; 0x0
  4a8240:	1a00011a 	bne	4a86b0 <_ZN3NPC6UpdateEi+0x4e4>
  4a8244:	e5d73554 	ldrb	r3, [r7, #1364]
  4a8248:	e3530000 	cmp	r3, #0	; 0x0
  4a824c:	0a000007 	beq	4a8270 <_ZN3NPC6UpdateEi+0xa4>
  4a8250:	e59735ac 	ldr	r3, [r7, #1452]
  4a8254:	e3530000 	cmp	r3, #0	; 0x0
  4a8258:	0a000004 	beq	4a8270 <_ZN3NPC6UpdateEi+0xa4>
  4a825c:	e5d3203a 	ldrb	r2, [r3, #58]
  4a8260:	e3520000 	cmp	r2, #0	; 0x0
  4a8264:	05933020 	ldreq	r3, [r3, #32]
  4a8268:	059330a4 	ldreq	r3, [r3, #164]
  4a826c:	0583200c 	streq	r2, [r3, #12]
  4a8270:	e3a03000 	mov	r3, #0	; 0x0
  4a8274:	e3a02001 	mov	r2, #1	; 0x1
  4a8278:	eddf7aef 	flds	s15, [pc, #956]
  4a827c:	e5c72557 	strb	r2, [r7, #1367]
  4a8280:	e5c735b0 	strb	r3, [r7, #1456]
  4a8284:	e3a02004 	mov	r2, #4	; 0x4
  4a8288:	e5c73554 	strb	r3, [r7, #1364]
  4a828c:	e587255c 	str	r2, [r7, #1372]
  4a8290:	e3e02000 	mvn	r2, #0	; 0x0
  4a8294:	e5c73558 	strb	r3, [r7, #1368]
  4a8298:	e5872560 	str	r2, [r7, #1376]
  4a829c:	ee172a90 	fmrs	r2, s15
  4a82a0:	e5c73559 	strb	r3, [r7, #1369]
  4a82a4:	e5872564 	str	r2, [r7, #1380]
  4a82a8:	e58735ac 	str	r3, [r7, #1452]
  4a82ac:	e5973000 	ldr	r3, [r7]
  4a82b0:	e1a00007 	mov	r0, r7
  4a82b4:	e1a0e00f 	mov	lr, pc
  4a82b8:	e593f138 	ldr	pc, [r3, #312]
  4a82bc:	e1a00007 	mov	r0, r7
  4a82c0:	e1a0100a 	mov	r1, sl
  4a82c4:	eb030b51 	bl	56b010 <_ZN9Character6UpdateEi>
  4a82c8:	e5973b18 	ldr	r3, [r7, #2840]
  4a82cc:	e3530000 	cmp	r3, #0	; 0x0
  4a82d0:	ba000007 	blt	4a82f4 <_ZN3NPC6UpdateEi+0x128>
  4a82d4:	e2874eb2 	add	r4, r7, #2848	; 0xb20
  4a82d8:	ebfba294 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4a82dc:	e1a01004 	mov	r1, r4
  4a82e0:	eb02683e 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  4a82e4:	e3500000 	cmp	r0, #0	; 0x0
  4a82e8:	03e03000 	mvneq	r3, #0	; 0x0
  4a82ec:	05873b18 	streq	r3, [r7, #2840]
  4a82f0:	1a0000a1 	bne	4a857c <_ZN3NPC6UpdateEi+0x3b0>
  4a82f4:	e5d736e8 	ldrb	r3, [r7, #1768]
  4a82f8:	e3530000 	cmp	r3, #0	; 0x0
  4a82fc:	1a000001 	bne	4a8308 <_ZN3NPC6UpdateEi+0x13c>
  4a8300:	e28dd024 	add	sp, sp, #36	; 0x24
  4a8304:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4a8308:	e1a00007 	mov	r0, r7
  4a830c:	ebfc8dc2 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4a8310:	e2501000 	subs	r1, r0, #0	; 0x0
  4a8314:	1a0000df 	bne	4a8698 <_ZN3NPC6UpdateEi+0x4cc>
  4a8318:	e59736e4 	ldr	r3, [r7, #1764]
  4a831c:	e06aa003 	rsb	sl, sl, r3
  4a8320:	e587a6e4 	str	sl, [r7, #1764]
  4a8324:	e35a0000 	cmp	sl, #0	; 0x0
  4a8328:	da0000a6 	ble	4a85c8 <_ZN3NPC6UpdateEi+0x3fc>
  4a832c:	ee07aa90 	fmsr	s15, sl
  4a8330:	eeb87ae7 	fsitos	s14, s15
  4a8334:	eddf7ac1 	flds	s15, [pc, #772]
  4a8338:	e1a00007 	mov	r0, r7
  4a833c:	e3a01001 	mov	r1, #1	; 0x1
  4a8340:	ee877a27 	fdivs	s14, s14, s15
  4a8344:	eef77a00 	fconsts	s15, #112
  4a8348:	ee777a27 	fadds	s15, s14, s15
  4a834c:	ee172a90 	fmrs	r2, s15
  4a8350:	eb0000e6 	bl	4a86f0 <_ZN3NPC14setTransparentEbf>
  4a8354:	eaffffe9 	b	4a8300 <_ZN3NPC6UpdateEi+0x134>
  4a8358:	e3530000 	cmp	r3, #0	; 0x0
  4a835c:	1affffa6 	bne	4a81fc <_ZN3NPC6UpdateEi+0x30>
  4a8360:	e3a04a01 	mov	r4, #4096	; 0x1000
  4a8364:	e3a05000 	mov	r5, #0	; 0x0
  4a8368:	e0002004 	and	r2, r0, r4
  4a836c:	e0013005 	and	r3, r1, r5
  4a8370:	e3520a01 	cmp	r2, #4096	; 0x1000
  4a8374:	0a000090 	beq	4a85bc <_ZN3NPC6UpdateEi+0x3f0>
  4a8378:	e5973000 	ldr	r3, [r7]
  4a837c:	e1a00007 	mov	r0, r7
  4a8380:	e1a0e00f 	mov	lr, pc
  4a8384:	e593f184 	ldr	pc, [r3, #388]
  4a8388:	e3500000 	cmp	r0, #0	; 0x0
  4a838c:	1affff9a 	bne	4a81fc <_ZN3NPC6UpdateEi+0x30>
  4a8390:	e5973008 	ldr	r3, [r7, #8]
  4a8394:	e3130080 	tst	r3, #128	; 0x80
  4a8398:	0affff97 	beq	4a81fc <_ZN3NPC6UpdateEi+0x30>
  4a839c:	e1a00007 	mov	r0, r7
  4a83a0:	ebfc8d9d 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4a83a4:	e3500000 	cmp	r0, #0	; 0x0
  4a83a8:	1affff93 	bne	4a81fc <_ZN3NPC6UpdateEi+0x30>
  4a83ac:	e59736e0 	ldr	r3, [r7, #1760]
  4a83b0:	eeb77a00 	fconsts	s14, #112
  4a83b4:	e08a3003 	add	r3, sl, r3
  4a83b8:	ee073a90 	fmsr	s15, r3
  4a83bc:	e58736e0 	str	r3, [r7, #1760]
  4a83c0:	eef86ae7 	fsitos	s13, s15
  4a83c4:	eddf7a9e 	flds	s15, [pc, #632]
  4a83c8:	eec67aa7 	fdivs	s15, s13, s15
  4a83cc:	ee777a87 	fadds	s15, s15, s14
  4a83d0:	eef47ac7 	fcmpes	s15, s14
  4a83d4:	eef1fa10 	fmstat
  4a83d8:	cef07a47 	fcpysgt	s15, s14
  4a83dc:	da000084 	ble	4a85f4 <_ZN3NPC6UpdateEi+0x428>
  4a83e0:	e59f3260 	ldr	r3, [pc, #608]	; 4a8648 <_ZN3NPC6UpdateEi+0x47c>
  4a83e4:	edcd7a07 	fsts	s15, [sp, #28]
  4a83e8:	e59f225c 	ldr	r2, [pc, #604]	; 4a864c <_ZN3NPC6UpdateEi+0x480>
  4a83ec:	e3a04000 	mov	r4, #0	; 0x0
  4a83f0:	e08f3003 	add	r3, pc, r3
  4a83f4:	e58d3000 	str	r3, [sp]
  4a83f8:	e5975024 	ldr	r5, [r7, #36]
  4a83fc:	e58d2004 	str	r2, [sp, #4]
  4a8400:	e59f9248 	ldr	r9, [pc, #584]	; 4a8650 <_ZN3NPC6UpdateEi+0x484>
  4a8404:	e5953124 	ldr	r3, [r5, #292]
  4a8408:	e59fb244 	ldr	fp, [pc, #580]	; 4a8654 <_ZN3NPC6UpdateEi+0x488>
  4a840c:	e08f9009 	add	r9, pc, r9
  4a8410:	e59f8240 	ldr	r8, [pc, #576]	; 4a8658 <_ZN3NPC6UpdateEi+0x48c>
  4a8414:	e3530000 	cmp	r3, #0	; 0x0
  4a8418:	e08fb00b 	add	fp, pc, fp
  4a841c:	e08f8008 	add	r8, pc, r8
  4a8420:	0a00002d 	beq	4a84dc <_ZN3NPC6UpdateEi+0x310>
  4a8424:	e5933010 	ldr	r3, [r3, #16]
  4a8428:	e5933020 	ldr	r3, [r3, #32]
  4a842c:	e5933064 	ldr	r3, [r3, #100]
  4a8430:	e1540003 	cmp	r4, r3
  4a8434:	aa000033 	bge	4a8508 <_ZN3NPC6UpdateEi+0x33c>
  4a8438:	e5953000 	ldr	r3, [r5]
  4a843c:	e28d0018 	add	r0, sp, #24	; 0x18
  4a8440:	e1a01005 	mov	r1, r5
  4a8444:	e1a02004 	mov	r2, r4
  4a8448:	e1a0e00f 	mov	lr, pc
  4a844c:	e593f08c 	ldr	pc, [r3, #140]
  4a8450:	e59d6018 	ldr	r6, [sp, #24]
  4a8454:	e3560000 	cmp	r6, #0	; 0x0
  4a8458:	0a00001b 	beq	4a84cc <_ZN3NPC6UpdateEi+0x300>
  4a845c:	e5960004 	ldr	r0, [r6, #4]
  4a8460:	e3500000 	cmp	r0, #0	; 0x0
  4a8464:	0a00006a 	beq	4a8614 <_ZN3NPC6UpdateEi+0x448>
  4a8468:	e1a01008 	mov	r1, r8
  4a846c:	e3a02000 	mov	r2, #0	; 0x0
  4a8470:	eb0a9877 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  4a8474:	e30f3fff 	movw	r3, #65535	; 0xffff
  4a8478:	e1500003 	cmp	r0, r3
  4a847c:	e1a06000 	mov	r6, r0
  4a8480:	0a000006 	beq	4a84a0 <_ZN3NPC6UpdateEi+0x2d4>
  4a8484:	e59d0018 	ldr	r0, [sp, #24]
  4a8488:	e3500000 	cmp	r0, #0	; 0x0
  4a848c:	0a000077 	beq	4a8670 <_ZN3NPC6UpdateEi+0x4a4>
  4a8490:	e1a01006 	mov	r1, r6
  4a8494:	e3a02000 	mov	r2, #0	; 0x0
  4a8498:	e28d301c 	add	r3, sp, #28	; 0x1c
  4a849c:	eb0b690b 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  4a84a0:	e59d6018 	ldr	r6, [sp, #24]
  4a84a4:	e3560000 	cmp	r6, #0	; 0x0
  4a84a8:	0a000007 	beq	4a84cc <_ZN3NPC6UpdateEi+0x300>
  4a84ac:	e5963000 	ldr	r3, [r6]
  4a84b0:	e3530002 	cmp	r3, #2	; 0x2
  4a84b4:	0a000053 	beq	4a8608 <_ZN3NPC6UpdateEi+0x43c>
  4a84b8:	e1a00006 	mov	r0, r6
  4a84bc:	e3a01001 	mov	r1, #1	; 0x1
  4a84c0:	ebfb79ec 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a84c4:	e3500000 	cmp	r0, #0	; 0x0
  4a84c8:	0a000043 	beq	4a85dc <_ZN3NPC6UpdateEi+0x410>
  4a84cc:	e2844001 	add	r4, r4, #1	; 0x1
  4a84d0:	e5953124 	ldr	r3, [r5, #292]
  4a84d4:	e3530000 	cmp	r3, #0	; 0x0
  4a84d8:	1affffd1 	bne	4a8424 <_ZN3NPC6UpdateEi+0x258>
  4a84dc:	e59d3000 	ldr	r3, [sp]
  4a84e0:	e1a00009 	mov	r0, r9
  4a84e4:	e3a010a6 	mov	r1, #166	; 0xa6
  4a84e8:	e1a0200b 	mov	r2, fp
  4a84ec:	ebfb23a3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a84f0:	e5953124 	ldr	r3, [r5, #292]
  4a84f4:	e5933010 	ldr	r3, [r3, #16]
  4a84f8:	e5933020 	ldr	r3, [r3, #32]
  4a84fc:	e5933064 	ldr	r3, [r3, #100]
  4a8500:	e1540003 	cmp	r4, r3
  4a8504:	baffffcb 	blt	4a8438 <_ZN3NPC6UpdateEi+0x26c>
  4a8508:	e5973794 	ldr	r3, [r7, #1940]
  4a850c:	e3530000 	cmp	r3, #0	; 0x0
  4a8510:	0a000003 	beq	4a8524 <_ZN3NPC6UpdateEi+0x358>
  4a8514:	e2870e79 	add	r0, r7, #1936	; 0x790
  4a8518:	e59d101c 	ldr	r1, [sp, #28]
  4a851c:	e2800004 	add	r0, r0, #4	; 0x4
  4a8520:	ebfc98c5 	bl	3ce83c <_ZN11LevelObject22AttachedParticleSystem4fadeEf>
  4a8524:	e59737d4 	ldr	r3, [r7, #2004]
  4a8528:	e3530000 	cmp	r3, #0	; 0x0
  4a852c:	0a000003 	beq	4a8540 <_ZN3NPC6UpdateEi+0x374>
  4a8530:	e2870e7d 	add	r0, r7, #2000	; 0x7d0
  4a8534:	e59d101c 	ldr	r1, [sp, #28]
  4a8538:	e2800004 	add	r0, r0, #4	; 0x4
  4a853c:	ebfc98be 	bl	3ce83c <_ZN11LevelObject22AttachedParticleSystem4fadeEf>
  4a8540:	e59737e4 	ldr	r3, [r7, #2020]
  4a8544:	e3530000 	cmp	r3, #0	; 0x0
  4a8548:	0a000003 	beq	4a855c <_ZN3NPC6UpdateEi+0x390>
  4a854c:	e2870e7e 	add	r0, r7, #2016	; 0x7e0
  4a8550:	e59d101c 	ldr	r1, [sp, #28]
  4a8554:	e2800004 	add	r0, r0, #4	; 0x4
  4a8558:	ebfc98b7 	bl	3ce83c <_ZN11LevelObject22AttachedParticleSystem4fadeEf>
  4a855c:	eddd7a07 	flds	s15, [sp, #28]
  4a8560:	eef57a40 	fcmpzs	s15
  4a8564:	eef1fa10 	fmstat
  4a8568:	1affff23 	bne	4a81fc <_ZN3NPC6UpdateEi+0x30>
  4a856c:	e5973008 	ldr	r3, [r7, #8]
  4a8570:	e3833a01 	orr	r3, r3, #4096	; 0x1000
  4a8574:	e5873008 	str	r3, [r7, #8]
  4a8578:	eaffff60 	b	4a8300 <_ZN3NPC6UpdateEi+0x134>
  4a857c:	ebfba1eb 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4a8580:	e28d500c 	add	r5, sp, #12	; 0xc
  4a8584:	e5973000 	ldr	r3, [r7]
  4a8588:	e1a01007 	mov	r1, r7
  4a858c:	e1a06000 	mov	r6, r0
  4a8590:	e1a00005 	mov	r0, r5
  4a8594:	e1a0e00f 	mov	lr, pc
  4a8598:	e593f06c 	ldr	pc, [r3, #108]
  4a859c:	e1a00006 	mov	r0, r6
  4a85a0:	e1a01004 	mov	r1, r4
  4a85a4:	e1a02005 	mov	r2, r5
  4a85a8:	eb026894 	bl	542800 <_ZN12SoundManager12setSourcePosERN3vox13EmitterHandleERKN6glitch4core8vector3dIfEE>
  4a85ac:	e5d736e8 	ldrb	r3, [r7, #1768]
  4a85b0:	e3530000 	cmp	r3, #0	; 0x0
  4a85b4:	0affff51 	beq	4a8300 <_ZN3NPC6UpdateEi+0x134>
  4a85b8:	eaffff52 	b	4a8308 <_ZN3NPC6UpdateEi+0x13c>
  4a85bc:	e3530000 	cmp	r3, #0	; 0x0
  4a85c0:	0affff0d 	beq	4a81fc <_ZN3NPC6UpdateEi+0x30>
  4a85c4:	eaffff6b 	b	4a8378 <_ZN3NPC6UpdateEi+0x1ac>
  4a85c8:	e5c716e8 	strb	r1, [r7, #1768]
  4a85cc:	e1a00007 	mov	r0, r7
  4a85d0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4a85d4:	eb000045 	bl	4a86f0 <_ZN3NPC14setTransparentEbf>
  4a85d8:	eaffff48 	b	4a8300 <_ZN3NPC6UpdateEi+0x134>
  4a85dc:	e1a00006 	mov	r0, r6
  4a85e0:	e2844001 	add	r4, r4, #1	; 0x1
  4a85e4:	eb0a8b76 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4a85e8:	e1a00006 	mov	r0, r6
  4a85ec:	ebfb901c 	bl	38c664 <_ZdlPv>
  4a85f0:	eaffffb6 	b	4a84d0 <_ZN3NPC6UpdateEi+0x304>
  4a85f4:	eef57a40 	fcmpzs	s15
  4a85f8:	ed9f7a0f 	flds	s14, [pc, #60]
  4a85fc:	eef1fa10 	fmstat
  4a8600:	4ef07a47 	fcpysmi	s15, s14
  4a8604:	eaffff75 	b	4a83e0 <_ZN3NPC6UpdateEi+0x214>
  4a8608:	e1a00006 	mov	r0, r6
  4a860c:	eb0a91f7 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4a8610:	eaffffa8 	b	4a84b8 <_ZN3NPC6UpdateEi+0x2ec>
  4a8614:	e59f0040 	ldr	r0, [pc, #64]	; 4a865c <_ZN3NPC6UpdateEi+0x490>
  4a8618:	e3a010a6 	mov	r1, #166	; 0xa6
  4a861c:	e59f203c 	ldr	r2, [pc, #60]	; 4a8660 <_ZN3NPC6UpdateEi+0x494>
  4a8620:	e59f303c 	ldr	r3, [pc, #60]	; 4a8664 <_ZN3NPC6UpdateEi+0x498>
  4a8624:	e08f0000 	add	r0, pc, r0
  4a8628:	e08f2002 	add	r2, pc, r2
  4a862c:	e08f3003 	add	r3, pc, r3
  4a8630:	ebfb2352 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8634:	e5960004 	ldr	r0, [r6, #4]
  4a8638:	eaffff8a 	b	4a8468 <_ZN3NPC6UpdateEi+0x29c>
  4a863c:	00000000 	.word	0x00000000
  4a8640:	c47a0000 	.word	0xc47a0000
  4a8644:	c53b8000 	.word	0xc53b8000
  4a8648:	008819e0 	.word	0x008819e0
  4a864c:	00881718 	.word	0x00881718
  4a8650:	00881988 	.word	0x00881988
  4a8654:	0089c8d0 	.word	0x0089c8d0
  4a8658:	008845f0 	.word	0x008845f0
  4a865c:	00881770 	.word	0x00881770
  4a8660:	0089c5fc 	.word	0x0089c5fc
  4a8664:	008817a4 	.word	0x008817a4
  4a8668:	0089c4f8 	.word	0x0089c4f8
  4a866c:	00881748 	.word	0x00881748
  4a8670:	e59d3004 	ldr	r3, [sp, #4]
  4a8674:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8678:	e51f2018 	ldr	r2, [pc, #-24]	; 4a8668 <_ZN3NPC6UpdateEi+0x49c>
  4a867c:	e08f0003 	add	r0, pc, r3
  4a8680:	e51f301c 	ldr	r3, [pc, #-28]	; 4a866c <_ZN3NPC6UpdateEi+0x4a0>
  4a8684:	e08f2002 	add	r2, pc, r2
  4a8688:	e08f3003 	add	r3, pc, r3
  4a868c:	ebfb233b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8690:	e59d0018 	ldr	r0, [sp, #24]
  4a8694:	eaffff7d 	b	4a8490 <_ZN3NPC6UpdateEi+0x2c4>
  4a8698:	e3a01000 	mov	r1, #0	; 0x0
  4a869c:	e1a00007 	mov	r0, r7
  4a86a0:	e5c716e8 	strb	r1, [r7, #1768]
  4a86a4:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4a86a8:	eb000010 	bl	4a86f0 <_ZN3NPC14setTransparentEbf>
  4a86ac:	eaffff13 	b	4a8300 <_ZN3NPC6UpdateEi+0x134>
  4a86b0:	e1a00007 	mov	r0, r7
  4a86b4:	ebfc8cd8 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4a86b8:	e3500000 	cmp	r0, #0	; 0x0
  4a86bc:	0a000007 	beq	4a86e0 <_ZN3NPC6UpdateEi+0x514>
  4a86c0:	e5d73554 	ldrb	r3, [r7, #1364]
  4a86c4:	e3530000 	cmp	r3, #0	; 0x0
  4a86c8:	1afffef7 	bne	4a82ac <_ZN3NPC6UpdateEi+0xe0>
  4a86cc:	e5973000 	ldr	r3, [r7]
  4a86d0:	e1a00007 	mov	r0, r7
  4a86d4:	e1a0e00f 	mov	lr, pc
  4a86d8:	e593f148 	ldr	pc, [r3, #328]
  4a86dc:	eafffef2 	b	4a82ac <_ZN3NPC6UpdateEi+0xe0>
  4a86e0:	e5d736de 	ldrb	r3, [r7, #1758]
  4a86e4:	e3530000 	cmp	r3, #0	; 0x0
  4a86e8:	0afffed5 	beq	4a8244 <_ZN3NPC6UpdateEi+0x78>
  4a86ec:	eafffff3 	b	4a86c0 <_ZN3NPC6UpdateEi+0x4f4>

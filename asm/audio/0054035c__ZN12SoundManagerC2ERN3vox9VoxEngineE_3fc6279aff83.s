/* _ZN12SoundManagerC2ERN3vox9VoxEngineE
 * SoundManager::SoundManager(vox::VoxEngine&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7684
 * Address: 0x0054035c  Size: 0x2b4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 7684
 * Status: analysis listing
 */

0054035c <_ZN12SoundManagerC2ERN3vox9VoxEngineE>:
  54035c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  540360:	eddf7a9a 	flds	s15, [pc, #616]
  540364:	e59f6268 	ldr	r6, [pc, #616]	; 5405d4 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x278>
  540368:	e1a04000 	mov	r4, r0
  54036c:	e59f3264 	ldr	r3, [pc, #612]	; 5405d8 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x27c>
  540370:	e59fe264 	ldr	lr, [pc, #612]	; 5405dc <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x280>
  540374:	e08f6006 	add	r6, pc, r6
  540378:	e2802038 	add	r2, r0, #56	; 0x38
  54037c:	e2800050 	add	r0, r0, #80	; 0x50
  540380:	e584005c 	str	r0, [r4, #92]
  540384:	e3a05000 	mov	r5, #0	; 0x0
  540388:	e5840058 	str	r0, [r4, #88]
  54038c:	e3e08000 	mvn	r8, #0	; 0x0
  540390:	e59f0248 	ldr	r0, [pc, #584]	; 5405e0 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x284>
  540394:	e3e09000 	mvn	r9, #0	; 0x0
  540398:	e7963003 	ldr	r3, [r6, r3]
  54039c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5403a0:	e796e00e 	ldr	lr, [r6, lr]
  5403a4:	e5842044 	str	r2, [r4, #68]
  5403a8:	e2833008 	add	r3, r3, #8	; 0x8
  5403ac:	e28ee008 	add	lr, lr, #8	; 0x8
  5403b0:	e5843000 	str	r3, [r4]
  5403b4:	e584e070 	str	lr, [r4, #112]
  5403b8:	e3a03002 	mov	r3, #2	; 0x2
  5403bc:	e5842040 	str	r2, [r4, #64]
  5403c0:	e3a02f4b 	mov	r2, #300	; 0x12c
  5403c4:	e1c487f8 	strd	r8, [r4, #120]
  5403c8:	e5845004 	str	r5, [r4, #4]
  5403cc:	e5845008 	str	r5, [r4, #8]
  5403d0:	e584500c 	str	r5, [r4, #12]
  5403d4:	e5845010 	str	r5, [r4, #16]
  5403d8:	e5845014 	str	r5, [r4, #20]
  5403dc:	e5845018 	str	r5, [r4, #24]
  5403e0:	e584501c 	str	r5, [r4, #28]
  5403e4:	e5845020 	str	r5, [r4, #32]
  5403e8:	e5845024 	str	r5, [r4, #36]
  5403ec:	e5845028 	str	r5, [r4, #40]
  5403f0:	e584502c 	str	r5, [r4, #44]
  5403f4:	e5845030 	str	r5, [r4, #48]
  5403f8:	e5845038 	str	r5, [r4, #56]
  5403fc:	e584503c 	str	r5, [r4, #60]
  540400:	e5845048 	str	r5, [r4, #72]
  540404:	e5845050 	str	r5, [r4, #80]
  540408:	e5845054 	str	r5, [r4, #84]
  54040c:	e5845060 	str	r5, [r4, #96]
  540410:	e5845064 	str	r5, [r4, #100]
  540414:	e5845080 	str	r5, [r4, #128]
  540418:	e5845084 	str	r5, [r4, #132]
  54041c:	e5845088 	str	r5, [r4, #136]
  540420:	e584508c 	str	r5, [r4, #140]
  540424:	e5845090 	str	r5, [r4, #144]
  540428:	edc47a32 	fsts	s15, [r4, #200]
  54042c:	e7960000 	ldr	r0, [r6, r0]
  540430:	e58410cc 	str	r1, [r4, #204]
  540434:	e59f11a8 	ldr	r1, [pc, #424]	; 5405e4 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x288>
  540438:	e5907004 	ldr	r7, [r0, #4]
  54043c:	e590c000 	ldr	ip, [r0]
  540440:	e08f1001 	add	r1, pc, r1
  540444:	e5900008 	ldr	r0, [r0, #8]
  540448:	e087c00c 	add	ip, r7, ip
  54044c:	e584e098 	str	lr, [r4, #152]
  540450:	e08cc000 	add	ip, ip, r0
  540454:	e1c48af0 	strd	r8, [r4, #160]
  540458:	e584c0d4 	str	ip, [r4, #212]
  54045c:	e3e00001 	mvn	r0, #1	; 0x1
  540460:	e584c0d8 	str	ip, [r4, #216]
  540464:	e58400d0 	str	r0, [r4, #208]
  540468:	e1a0031c 	lsl	r0, ip, r3
  54046c:	e58450a8 	str	r5, [r4, #168]
  540470:	e58450ac 	str	r5, [r4, #172]
  540474:	e58450b0 	str	r5, [r4, #176]
  540478:	e58450b4 	str	r5, [r4, #180]
  54047c:	e58450b8 	str	r5, [r4, #184]
  540480:	e58450c0 	str	r5, [r4, #192]
  540484:	e58450c4 	str	r5, [r4, #196]
  540488:	ebf92f87 	bl	38c2ac <_Z11CustomAllocjPKcii>
  54048c:	e59f1154 	ldr	r1, [pc, #340]	; 5405e8 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x28c>
  540490:	e59f2154 	ldr	r2, [pc, #340]	; 5405ec <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x290>
  540494:	e3e03000 	mvn	r3, #0	; 0x0
  540498:	e08f1001 	add	r1, pc, r1
  54049c:	e58430e8 	str	r3, [r4, #232]
  5404a0:	e08f2002 	add	r2, pc, r2
  5404a4:	e5c450e0 	strb	r5, [r4, #224]
  5404a8:	e58450e4 	str	r5, [r4, #228]
  5404ac:	e59f713c 	ldr	r7, [pc, #316]	; 5405f0 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x294>
  5404b0:	e08f7007 	add	r7, pc, r7
  5404b4:	e58400dc 	str	r0, [r4, #220]
  5404b8:	e28400ec 	add	r0, r4, #236	; 0xec
  5404bc:	ebfff647 	bl	53dde0 <_ZN22RadioStationControllerC1EPKcS1_>
  5404c0:	eef77a00 	fconsts	s15, #112
  5404c4:	e59f3128 	ldr	r3, [pc, #296]	; 5405f4 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x298>
  5404c8:	e59f2128 	ldr	r2, [pc, #296]	; 5405f8 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x29c>
  5404cc:	e5c4513c 	strb	r5, [r4, #316]
  5404d0:	e7963003 	ldr	r3, [r6, r3]
  5404d4:	e7962002 	ldr	r2, [r6, r2]
  5404d8:	e5c4513d 	strb	r5, [r4, #317]
  5404dc:	e5c45150 	strb	r5, [r4, #336]
  5404e0:	e5c45151 	strb	r5, [r4, #337]
  5404e4:	e5c45152 	strb	r5, [r4, #338]
  5404e8:	edc47a53 	fsts	s15, [r4, #332]
  5404ec:	edc47a51 	fsts	s15, [r4, #324]
  5404f0:	edc47a52 	fsts	s15, [r4, #328]
  5404f4:	e5c25000 	strb	r5, [r2]
  5404f8:	e5835000 	str	r5, [r3]
  5404fc:	eb10303f 	bl	94c600 <_ZN3vox19FileSystemInterface11GetInstanceEv>
  540500:	e1a08000 	mov	r8, r0
  540504:	e1a00007 	mov	r0, r7
  540508:	eb0f30c3 	bl	90c81c <_ZN3glf2fs13DoesFileExistEPKc>
  54050c:	e59f30e8 	ldr	r3, [pc, #232]	; 5405fc <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x2a0>
  540510:	e7965003 	ldr	r5, [r6, r3]
  540514:	e5953000 	ldr	r3, [r5]
  540518:	e5d31110 	ldrb	r1, [r3, #272]
  54051c:	e1a02000 	mov	r2, r0
  540520:	e59f00d8 	ldr	r0, [pc, #216]	; 540600 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x2a4>
  540524:	e08f0000 	add	r0, pc, r0
  540528:	eb0f1276 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  54052c:	e5953000 	ldr	r3, [r5]
  540530:	e5d33110 	ldrb	r3, [r3, #272]
  540534:	e3530000 	cmp	r3, #0	; 0x0
  540538:	1a00000d 	bne	540574 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x218>
  54053c:	e59f10c0 	ldr	r1, [pc, #192]	; 540604 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x2a8>
  540540:	e1a00008 	mov	r0, r8
  540544:	e5983000 	ldr	r3, [r8]
  540548:	e08f1001 	add	r1, pc, r1
  54054c:	e1a0e00f 	mov	lr, pc
  540550:	e593f018 	ldr	pc, [r3, #24]
  540554:	eb000918 	bl	5429bc <_ZN12SoundManager21initVehicleSoundPacksEv>
  540558:	e1a00004 	mov	r0, r4
  54055c:	eb000769 	bl	542308 <_ZN12SoundManager17_resetFrequenciesEv>
  540560:	e3a03000 	mov	r3, #0	; 0x0
  540564:	e1a00004 	mov	r0, r4
  540568:	e58430e8 	str	r3, [r4, #232]
  54056c:	e28dd00c 	add	sp, sp, #12	; 0xc
  540570:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  540574:	e1a00007 	mov	r0, r7
  540578:	eb0f30a7 	bl	90c81c <_ZN3glf2fs13DoesFileExistEPKc>
  54057c:	e3500000 	cmp	r0, #0	; 0x0
  540580:	0affffed 	beq	54053c <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x1e0>
  540584:	e59f307c 	ldr	r3, [pc, #124]	; 540608 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x2ac>
  540588:	e7963003 	ldr	r3, [r6, r3]
  54058c:	e5d33000 	ldrb	r3, [r3]
  540590:	e3530000 	cmp	r3, #0	; 0x0
  540594:	0affffe8 	beq	54053c <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x1e0>
  540598:	e3a0e001 	mov	lr, #1	; 0x1
  54059c:	e1a01007 	mov	r1, r7
  5405a0:	e598c000 	ldr	ip, [r8]
  5405a4:	e1a0200e 	mov	r2, lr
  5405a8:	e1a00008 	mov	r0, r8
  5405ac:	e1a0300e 	mov	r3, lr
  5405b0:	e58de000 	str	lr, [sp]
  5405b4:	e1a0e00f 	mov	lr, pc
  5405b8:	e59cf010 	ldr	pc, [ip, #16]
  5405bc:	e1a01000 	mov	r1, r0
  5405c0:	e59f0044 	ldr	r0, [pc, #68]	; 54060c <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x2b0>
  5405c4:	e08f0000 	add	r0, pc, r0
  5405c8:	eb0f124e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5405cc:	eaffffe0 	b	540554 <_ZN12SoundManagerC2ERN3vox9VoxEngineE+0x1f8>
  5405d0:	00000000 	.word	0x00000000
  5405d4:	00945130 	.word	0x00945130
  5405d8:	00004a34 	.word	0x00004a34
  5405dc:	00002e28 	.word	0x00002e28
  5405e0:	00003f64 	.word	0x00003f64
  5405e4:	00806280 	.word	0x00806280
  5405e8:	00806274 	.word	0x00806274
  5405ec:	00806280 	.word	0x00806280
  5405f0:	00806284 	.word	0x00806284
  5405f4:	00003468 	.word	0x00003468
  5405f8:	000042e8 	.word	0x000042e8
  5405fc:	000019f8 	.word	0x000019f8
  540600:	0080621c 	.word	0x0080621c
  540604:	00806224 	.word	0x00806224
  540608:	00000ff0 	.word	0x00000ff0
  54060c:	00806198 	.word	0x00806198

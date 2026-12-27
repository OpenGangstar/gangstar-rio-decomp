/* _ZN9CarSounds4InitEP16CSInitParameters
 * CarSounds::Init(CSInitParameters*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14391
 * Address: 0x00538198  Size: 0x834
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14391
 * Status: analysis listing
 */

00538198 <_ZN9CarSounds4InitEP16CSInitParameters>:
  538198:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  53819c:	e5d13464 	ldrb	r3, [r1, #1124]
  5381a0:	e1a0e001 	mov	lr, r1
  5381a4:	e1a04000 	mov	r4, r0
  5381a8:	e1a05001 	mov	r5, r1
  5381ac:	e280a018 	add	sl, r0, #24	; 0x18
  5381b0:	e5c03014 	strb	r3, [r0, #20]
  5381b4:	e1a0c00a 	mov	ip, sl
  5381b8:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  5381bc:	eef67a00 	fconsts	s15, #96
  5381c0:	e24dde12 	sub	sp, sp, #288	; 0x120
  5381c4:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5381c8:	e89e000f 	ldm	lr, {r0, r1, r2, r3}
  5381cc:	eeb77a00 	fconsts	s14, #112
  5381d0:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  5381d4:	e5953020 	ldr	r3, [r5, #32]
  5381d8:	e3e02000 	mvn	r2, #0	; 0x0
  5381dc:	e5843038 	str	r3, [r4, #56]
  5381e0:	e5953024 	ldr	r3, [r5, #36]
  5381e4:	e584303c 	str	r3, [r4, #60]
  5381e8:	e5953028 	ldr	r3, [r5, #40]
  5381ec:	e5843040 	str	r3, [r4, #64]
  5381f0:	e595302c 	ldr	r3, [r5, #44]
  5381f4:	e5843044 	str	r3, [r4, #68]
  5381f8:	e5953030 	ldr	r3, [r5, #48]
  5381fc:	edc47a18 	fsts	s15, [r4, #96]
  538200:	e5842058 	str	r2, [r4, #88]
  538204:	edc47a17 	fsts	s15, [r4, #92]
  538208:	e3a02000 	mov	r2, #0	; 0x0
  53820c:	e584304c 	str	r3, [r4, #76]
  538210:	e5843048 	str	r3, [r4, #72]
  538214:	edd57a0e 	flds	s15, [r5, #56]
  538218:	edc47a19 	fsts	s15, [r4, #100]
  53821c:	edd56a0f 	flds	s13, [r5, #60]
  538220:	eddf7aee 	flds	s15, [pc, #952]
  538224:	ee667aa7 	fmuls	s15, s13, s15
  538228:	eef47ac7 	fcmpes	s15, s14
  53822c:	edc47a1a 	fsts	s15, [r4, #104]
  538230:	eddf7aeb 	flds	s15, [pc, #940]
  538234:	edc47a1b 	fsts	s15, [r4, #108]
  538238:	eef1fa10 	fmstat
  53823c:	4d847a1a 	fstsmi	s14, [r4, #104]
  538240:	edd57a10 	flds	s15, [r5, #64]
  538244:	edc47a1c 	fsts	s15, [r4, #112]
  538248:	e5953034 	ldr	r3, [r5, #52]
  53824c:	e5843050 	str	r3, [r4, #80]
  538250:	e5953048 	ldr	r3, [r5, #72]
  538254:	e5843098 	str	r3, [r4, #152]
  538258:	e595304c 	ldr	r3, [r5, #76]
  53825c:	e584309c 	str	r3, [r4, #156]
  538260:	e5953044 	ldr	r3, [r5, #68]
  538264:	e5c420a0 	strb	r2, [r4, #160]
  538268:	e5843094 	str	r3, [r4, #148]
  53826c:	e5843090 	str	r3, [r4, #144]
  538270:	e5d5345c 	ldrb	r3, [r5, #1116]
  538274:	e1530002 	cmp	r3, r2
  538278:	e5c4307c 	strb	r3, [r4, #124]
  53827c:	e5951460 	ldr	r1, [r5, #1120]
  538280:	e5841080 	str	r1, [r4, #128]
  538284:	1a0001ba 	bne	538974 <_ZN9CarSounds4InitEP16CSInitParameters+0x7dc>
  538288:	e5950050 	ldr	r0, [r5, #80]
  53828c:	e58400a4 	str	r0, [r4, #164]
  538290:	e1a00100 	lsl	r0, r0, #2
  538294:	edd57a7a 	flds	s15, [r5, #488]
  538298:	edc47af2 	fsts	s15, [r4, #968]
  53829c:	ebf950cb 	bl	38c5d0 <_Z8VoxAllocj>
  5382a0:	e59430a4 	ldr	r3, [r4, #164]
  5382a4:	e58403cc 	str	r0, [r4, #972]
  5382a8:	e1a00103 	lsl	r0, r3, #2
  5382ac:	ebf950c7 	bl	38c5d0 <_Z8VoxAllocj>
  5382b0:	e59430a4 	ldr	r3, [r4, #164]
  5382b4:	e58403d0 	str	r0, [r4, #976]
  5382b8:	e1a00103 	lsl	r0, r3, #2
  5382bc:	ebf950c3 	bl	38c5d0 <_Z8VoxAllocj>
  5382c0:	e59430a4 	ldr	r3, [r4, #164]
  5382c4:	e3530000 	cmp	r3, #0	; 0x0
  5382c8:	e58403d4 	str	r0, [r4, #980]
  5382cc:	da000017 	ble	538330 <_ZN9CarSounds4InitEP16CSInitParameters+0x198>
  5382d0:	e3a06000 	mov	r6, #0	; 0x0
  5382d4:	e0860106 	add	r0, r6, r6, lsl #2
  5382d8:	e1a00180 	lsl	r0, r0, #3
  5382dc:	e2801058 	add	r1, r0, #88	; 0x58
  5382e0:	e28000a8 	add	r0, r0, #168	; 0xa8
  5382e4:	e0840000 	add	r0, r4, r0
  5382e8:	e0851001 	add	r1, r5, r1
  5382ec:	eb0f80c1 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  5382f0:	e59521ec 	ldr	r2, [r5, #492]
  5382f4:	e59433cc 	ldr	r3, [r4, #972]
  5382f8:	e7922106 	ldr	r2, [r2, r6, lsl #2]
  5382fc:	e7832106 	str	r2, [r3, r6, lsl #2]
  538300:	e59521f0 	ldr	r2, [r5, #496]
  538304:	e59433d0 	ldr	r3, [r4, #976]
  538308:	e7922106 	ldr	r2, [r2, r6, lsl #2]
  53830c:	e7832106 	str	r2, [r3, r6, lsl #2]
  538310:	e59521f4 	ldr	r2, [r5, #500]
  538314:	e59433d4 	ldr	r3, [r4, #980]
  538318:	e7922106 	ldr	r2, [r2, r6, lsl #2]
  53831c:	e7832106 	str	r2, [r3, r6, lsl #2]
  538320:	e2866001 	add	r6, r6, #1	; 0x1
  538324:	e59430a4 	ldr	r3, [r4, #164]
  538328:	e1530006 	cmp	r3, r6
  53832c:	caffffe8 	bgt	5382d4 <_ZN9CarSounds4InitEP16CSInitParameters+0x13c>
  538330:	ed947a1c 	flds	s14, [r4, #112]
  538334:	e3a03000 	mov	r3, #0	; 0x0
  538338:	e58433d8 	str	r3, [r4, #984]
  53833c:	edd57a7e 	flds	s15, [r5, #504]
  538340:	ee776ac7 	fsubs	s13, s15, s14
  538344:	edc47af7 	fsts	s15, [r4, #988]
  538348:	eef56ac0 	fcmpezs	s13
  53834c:	eef1fa10 	fmstat
  538350:	4ddf7aa3 	fldsmi	s15, [pc, #652]
  538354:	4e377a27 	faddsmi	s14, s14, s15
  538358:	4d847af7 	fstsmi	s14, [r4, #988]
  53835c:	eeb77a00 	fconsts	s14, #112
  538360:	edd57a7f 	flds	s15, [r5, #508]
  538364:	edc47af8 	fsts	s15, [r4, #992]
  538368:	eef47ac7 	fcmpes	s15, s14
  53836c:	eef1fa10 	fmstat
  538370:	cd847af8 	fstsgt	s14, [r4, #992]
  538374:	e5950200 	ldr	r0, [r5, #512]
  538378:	e58403e4 	str	r0, [r4, #996]
  53837c:	e1a00100 	lsl	r0, r0, #2
  538380:	edd57ae6 	flds	s15, [r5, #920]
  538384:	ee173a90 	fmrs	r3, s15
  538388:	e5843708 	str	r3, [r4, #1800]
  53838c:	ebf9508f 	bl	38c5d0 <_Z8VoxAllocj>
  538390:	e59433e4 	ldr	r3, [r4, #996]
  538394:	e584070c 	str	r0, [r4, #1804]
  538398:	e1a00103 	lsl	r0, r3, #2
  53839c:	ebf9508b 	bl	38c5d0 <_Z8VoxAllocj>
  5383a0:	e59433e4 	ldr	r3, [r4, #996]
  5383a4:	e5840710 	str	r0, [r4, #1808]
  5383a8:	e1a00103 	lsl	r0, r3, #2
  5383ac:	ebf95087 	bl	38c5d0 <_Z8VoxAllocj>
  5383b0:	e59433e4 	ldr	r3, [r4, #996]
  5383b4:	e3530000 	cmp	r3, #0	; 0x0
  5383b8:	e5840714 	str	r0, [r4, #1812]
  5383bc:	da000017 	ble	538420 <_ZN9CarSounds4InitEP16CSInitParameters+0x288>
  5383c0:	e3a06000 	mov	r6, #0	; 0x0
  5383c4:	e0860106 	add	r0, r6, r6, lsl #2
  5383c8:	e1a00180 	lsl	r0, r0, #3
  5383cc:	e2801f82 	add	r1, r0, #520	; 0x208
  5383d0:	e2800ffa 	add	r0, r0, #1000	; 0x3e8
  5383d4:	e0840000 	add	r0, r4, r0
  5383d8:	e0851001 	add	r1, r5, r1
  5383dc:	eb0f8085 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  5383e0:	e595239c 	ldr	r2, [r5, #924]
  5383e4:	e594370c 	ldr	r3, [r4, #1804]
  5383e8:	e7922106 	ldr	r2, [r2, r6, lsl #2]
  5383ec:	e7832106 	str	r2, [r3, r6, lsl #2]
  5383f0:	e59523a0 	ldr	r2, [r5, #928]
  5383f4:	e5943710 	ldr	r3, [r4, #1808]
  5383f8:	e7922106 	ldr	r2, [r2, r6, lsl #2]
  5383fc:	e7832106 	str	r2, [r3, r6, lsl #2]
  538400:	e59523a4 	ldr	r2, [r5, #932]
  538404:	e5943714 	ldr	r3, [r4, #1812]
  538408:	e7922106 	ldr	r2, [r2, r6, lsl #2]
  53840c:	e7832106 	str	r2, [r3, r6, lsl #2]
  538410:	e2866001 	add	r6, r6, #1	; 0x1
  538414:	e59433e4 	ldr	r3, [r4, #996]
  538418:	e1530006 	cmp	r3, r6
  53841c:	caffffe8 	bgt	5383c4 <_ZN9CarSounds4InitEP16CSInitParameters+0x22c>
  538420:	e3a03000 	mov	r3, #0	; 0x0
  538424:	e5843718 	str	r3, [r4, #1816]
  538428:	edd57aea 	flds	s15, [r5, #936]
  53842c:	eef57ac0 	fcmpezs	s15
  538430:	ee173a90 	fmrs	r3, s15
  538434:	ed947a1c 	flds	s14, [r4, #112]
  538438:	e584371c 	str	r3, [r4, #1820]
  53843c:	eef1fa10 	fmstat
  538440:	4ddf7a67 	fldsmi	s15, [pc, #412]
  538444:	4e173a90 	fmrsmi	r3, s15
  538448:	4584371c 	strmi	r3, [r4, #1820]
  53844c:	edd57aeb 	flds	s15, [r5, #940]
  538450:	ee173a90 	fmrs	r3, s15
  538454:	ee776a87 	fadds	s13, s15, s14
  538458:	e5843720 	str	r3, [r4, #1824]
  53845c:	eef77a00 	fconsts	s15, #112
  538460:	eef46ae7 	fcmpes	s13, s15
  538464:	eef1fa10 	fmstat
  538468:	ce777ac7 	fsubsgt	s15, s15, s14
  53846c:	ce173a90 	fmrsgt	r3, s15
  538470:	c5843720 	strgt	r3, [r4, #1824]
  538474:	e5d533b0 	ldrb	r3, [r5, #944]
  538478:	e3530000 	cmp	r3, #0	; 0x0
  53847c:	e5c43724 	strb	r3, [r4, #1828]
  538480:	1a000123 	bne	538914 <_ZN9CarSounds4InitEP16CSInitParameters+0x77c>
  538484:	e5d533fc 	ldrb	r3, [r5, #1020]
  538488:	e3530000 	cmp	r3, #0	; 0x0
  53848c:	e5c43794 	strb	r3, [r4, #1940]
  538490:	1a000112 	bne	5388e0 <_ZN9CarSounds4InitEP16CSInitParameters+0x748>
  538494:	e5d5342c 	ldrb	r3, [r5, #1068]
  538498:	e3530000 	cmp	r3, #0	; 0x0
  53849c:	e5c437f0 	strb	r3, [r4, #2032]
  5384a0:	1a000102 	bne	5388b0 <_ZN9CarSounds4InitEP16CSInitParameters+0x718>
  5384a4:	eb0f608b 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  5384a8:	e59430a4 	ldr	r3, [r4, #164]
  5384ac:	e3530000 	cmp	r3, #0	; 0x0
  5384b0:	e1a05000 	mov	r5, r0
  5384b4:	da000022 	ble	538544 <_ZN9CarSounds4InitEP16CSInitParameters+0x3ac>
  5384b8:	e3a06000 	mov	r6, #0	; 0x0
  5384bc:	e28d70f8 	add	r7, sp, #248	; 0xf8
  5384c0:	e1a09006 	mov	r9, r6
  5384c4:	ea00000f 	b	538508 <_ZN9CarSounds4InitEP16CSInitParameters+0x370>
  5384c8:	e594303c 	ldr	r3, [r4, #60]
  5384cc:	e58d9000 	str	r9, [sp]
  5384d0:	eb0f62c5 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  5384d4:	e1a01007 	mov	r1, r7
  5384d8:	e1a00008 	mov	r0, r8
  5384dc:	eb0f8128 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5384e0:	e1a00007 	mov	r0, r7
  5384e4:	eb0f80c3 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5384e8:	e1a00005 	mov	r0, r5
  5384ec:	e1a01008 	mov	r1, r8
  5384f0:	e1a0200a 	mov	r2, sl
  5384f4:	eb0f640d 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  5384f8:	e59430a4 	ldr	r3, [r4, #164]
  5384fc:	e2866001 	add	r6, r6, #1	; 0x1
  538500:	e1530006 	cmp	r3, r6
  538504:	da00000e 	ble	538544 <_ZN9CarSounds4InitEP16CSInitParameters+0x3ac>
  538508:	e5d4c014 	ldrb	ip, [r4, #20]
  53850c:	e0868106 	add	r8, r6, r6, lsl #2
  538510:	e1a00007 	mov	r0, r7
  538514:	e1a01005 	mov	r1, r5
  538518:	e1a08188 	lsl	r8, r8, #3
  53851c:	e35c0000 	cmp	ip, #0	; 0x0
  538520:	e28820a8 	add	r2, r8, #168	; 0xa8
  538524:	e2888f8e 	add	r8, r8, #568	; 0x238
  538528:	e0842002 	add	r2, r4, r2
  53852c:	e0848008 	add	r8, r4, r8
  538530:	1affffe4 	bne	5384c8 <_ZN9CarSounds4InitEP16CSInitParameters+0x330>
  538534:	e594303c 	ldr	r3, [r4, #60]
  538538:	e58dc000 	str	ip, [sp]
  53853c:	eb0f6293 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  538540:	eaffffe3 	b	5384d4 <_ZN9CarSounds4InitEP16CSInitParameters+0x33c>
  538544:	e59433e4 	ldr	r3, [r4, #996]
  538548:	e3530000 	cmp	r3, #0	; 0x0
  53854c:	da000025 	ble	5385e8 <_ZN9CarSounds4InitEP16CSInitParameters+0x450>
  538550:	e3a06000 	mov	r6, #0	; 0x0
  538554:	e28d70d0 	add	r7, sp, #208	; 0xd0
  538558:	e1a09006 	mov	r9, r6
  53855c:	ea00000f 	b	5385a0 <_ZN9CarSounds4InitEP16CSInitParameters+0x408>
  538560:	e594303c 	ldr	r3, [r4, #60]
  538564:	e58d9000 	str	r9, [sp]
  538568:	eb0f629f 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  53856c:	e1a01007 	mov	r1, r7
  538570:	e1a00008 	mov	r0, r8
  538574:	eb0f8102 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  538578:	e1a00007 	mov	r0, r7
  53857c:	eb0f809d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  538580:	e1a00005 	mov	r0, r5
  538584:	e1a01008 	mov	r1, r8
  538588:	e1a0200a 	mov	r2, sl
  53858c:	eb0f63e7 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  538590:	e59433e4 	ldr	r3, [r4, #996]
  538594:	e2866001 	add	r6, r6, #1	; 0x1
  538598:	e1530006 	cmp	r3, r6
  53859c:	da000011 	ble	5385e8 <_ZN9CarSounds4InitEP16CSInitParameters+0x450>
  5385a0:	e0868106 	add	r8, r6, r6, lsl #2
  5385a4:	e5d4c014 	ldrb	ip, [r4, #20]
  5385a8:	e1a00007 	mov	r0, r7
  5385ac:	e1a01005 	mov	r1, r5
  5385b0:	e1a08188 	lsl	r8, r8, #3
  5385b4:	e35c0000 	cmp	ip, #0	; 0x0
  5385b8:	e2882ffa 	add	r2, r8, #1000	; 0x3e8
  5385bc:	e2888e57 	add	r8, r8, #1392	; 0x570
  5385c0:	e2888008 	add	r8, r8, #8	; 0x8
  5385c4:	e0842002 	add	r2, r4, r2
  5385c8:	e0848008 	add	r8, r4, r8
  5385cc:	1affffe3 	bne	538560 <_ZN9CarSounds4InitEP16CSInitParameters+0x3c8>
  5385d0:	e594303c 	ldr	r3, [r4, #60]
  5385d4:	e58dc000 	str	ip, [sp]
  5385d8:	eb0f626c 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  5385dc:	eaffffe2 	b	53856c <_ZN9CarSounds4InitEP16CSInitParameters+0x3d4>
  5385e0:	42c80000 	.word	0x42c80000
  5385e4:	00000000 	.word	0x00000000
  5385e8:	e5d43724 	ldrb	r3, [r4, #1828]
  5385ec:	e3530000 	cmp	r3, #0	; 0x0
  5385f0:	0a000014 	beq	538648 <_ZN9CarSounds4InitEP16CSInitParameters+0x4b0>
  5385f4:	e5d4c014 	ldrb	ip, [r4, #20]
  5385f8:	e2847e75 	add	r7, r4, #1872	; 0x750
  5385fc:	e35c0000 	cmp	ip, #0	; 0x0
  538600:	1a000097 	bne	538864 <_ZN9CarSounds4InitEP16CSInitParameters+0x6cc>
  538604:	e28d60a8 	add	r6, sp, #168	; 0xa8
  538608:	e2842e72 	add	r2, r4, #1824	; 0x720
  53860c:	e594303c 	ldr	r3, [r4, #60]
  538610:	e1a00006 	mov	r0, r6
  538614:	e2822008 	add	r2, r2, #8	; 0x8
  538618:	e1a01005 	mov	r1, r5
  53861c:	e58dc000 	str	ip, [sp]
  538620:	eb0f625a 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  538624:	e1a01006 	mov	r1, r6
  538628:	e1a00007 	mov	r0, r7
  53862c:	eb0f80d4 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  538630:	e1a00006 	mov	r0, r6
  538634:	eb0f806f 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  538638:	e1a00005 	mov	r0, r5
  53863c:	e1a01007 	mov	r1, r7
  538640:	e1a0200a 	mov	r2, sl
  538644:	eb0f63b9 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  538648:	e5d43794 	ldrb	r3, [r4, #1940]
  53864c:	e3530000 	cmp	r3, #0	; 0x0
  538650:	0a000015 	beq	5386ac <_ZN9CarSounds4InitEP16CSInitParameters+0x514>
  538654:	e5d4c014 	ldrb	ip, [r4, #20]
  538658:	e2847d1f 	add	r7, r4, #1984	; 0x7c0
  53865c:	e35c0000 	cmp	ip, #0	; 0x0
  538660:	1a000075 	bne	53883c <_ZN9CarSounds4InitEP16CSInitParameters+0x6a4>
  538664:	e28d6080 	add	r6, sp, #128	; 0x80
  538668:	e2842e79 	add	r2, r4, #1936	; 0x790
  53866c:	e5943038 	ldr	r3, [r4, #56]
  538670:	e1a00006 	mov	r0, r6
  538674:	e2822008 	add	r2, r2, #8	; 0x8
  538678:	e1a01005 	mov	r1, r5
  53867c:	e58dc000 	str	ip, [sp]
  538680:	eb0f6242 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  538684:	e1a01006 	mov	r1, r6
  538688:	e1a00007 	mov	r0, r7
  53868c:	eb0f80bc 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  538690:	e1a00006 	mov	r0, r6
  538694:	eb0f8057 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  538698:	e1a00005 	mov	r0, r5
  53869c:	e1a01007 	mov	r1, r7
  5386a0:	eb0f633e 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  5386a4:	e3500000 	cmp	r0, #0	; 0x0
  5386a8:	1a0000b4 	bne	538980 <_ZN9CarSounds4InitEP16CSInitParameters+0x7e8>
  5386ac:	e5d437f0 	ldrb	r3, [r4, #2032]
  5386b0:	e3530000 	cmp	r3, #0	; 0x0
  5386b4:	0a000015 	beq	538710 <_ZN9CarSounds4InitEP16CSInitParameters+0x578>
  5386b8:	e5d4c014 	ldrb	ip, [r4, #20]
  5386bc:	e2847e82 	add	r7, r4, #2080	; 0x820
  5386c0:	e35c0000 	cmp	ip, #0	; 0x0
  5386c4:	1a000052 	bne	538814 <_ZN9CarSounds4InitEP16CSInitParameters+0x67c>
  5386c8:	e28d6058 	add	r6, sp, #88	; 0x58
  5386cc:	e2842e7f 	add	r2, r4, #2032	; 0x7f0
  5386d0:	e594303c 	ldr	r3, [r4, #60]
  5386d4:	e1a00006 	mov	r0, r6
  5386d8:	e2822008 	add	r2, r2, #8	; 0x8
  5386dc:	e1a01005 	mov	r1, r5
  5386e0:	e58dc000 	str	ip, [sp]
  5386e4:	eb0f6229 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  5386e8:	e1a01006 	mov	r1, r6
  5386ec:	e1a00007 	mov	r0, r7
  5386f0:	eb0f80a3 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5386f4:	e1a00006 	mov	r0, r6
  5386f8:	eb0f803e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5386fc:	e1a00005 	mov	r0, r5
  538700:	e1a01007 	mov	r1, r7
  538704:	eb0f6325 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  538708:	e3500000 	cmp	r0, #0	; 0x0
  53870c:	1a0000a2 	bne	53899c <_ZN9CarSounds4InitEP16CSInitParameters+0x804>
  538710:	e5d43850 	ldrb	r3, [r4, #2128]
  538714:	e3530000 	cmp	r3, #0	; 0x0
  538718:	0a000030 	beq	5387e0 <_ZN9CarSounds4InitEP16CSInitParameters+0x648>
  53871c:	e5d4c014 	ldrb	ip, [r4, #20]
  538720:	e2846d22 	add	r6, r4, #2176	; 0x880
  538724:	e2866008 	add	r6, r6, #8	; 0x8
  538728:	e35c0000 	cmp	ip, #0	; 0x0
  53872c:	1a00002f 	bne	5387f0 <_ZN9CarSounds4InitEP16CSInitParameters+0x658>
  538730:	e28d7030 	add	r7, sp, #48	; 0x30
  538734:	e594303c 	ldr	r3, [r4, #60]
  538738:	e1a00007 	mov	r0, r7
  53873c:	e1a01005 	mov	r1, r5
  538740:	e2842e86 	add	r2, r4, #2144	; 0x860
  538744:	e58dc000 	str	ip, [sp]
  538748:	eb0f6210 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  53874c:	e1a01007 	mov	r1, r7
  538750:	e1a00006 	mov	r0, r6
  538754:	eb0f808a 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  538758:	e1a00007 	mov	r0, r7
  53875c:	eb0f8025 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  538760:	e1a00005 	mov	r0, r5
  538764:	e1a01006 	mov	r1, r6
  538768:	eb0f630c 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  53876c:	e3500000 	cmp	r0, #0	; 0x0
  538770:	1a000090 	bne	5389b8 <_ZN9CarSounds4InitEP16CSInitParameters+0x820>
  538774:	e5d4c014 	ldrb	ip, [r4, #20]
  538778:	e2847e8f 	add	r7, r4, #2288	; 0x8f0
  53877c:	e35c0000 	cmp	ip, #0	; 0x0
  538780:	0a000041 	beq	53888c <_ZN9CarSounds4InitEP16CSInitParameters+0x6f4>
  538784:	e28d6008 	add	r6, sp, #8	; 0x8
  538788:	e2842d23 	add	r2, r4, #2240	; 0x8c0
  53878c:	e594303c 	ldr	r3, [r4, #60]
  538790:	e1a00006 	mov	r0, r6
  538794:	e2822008 	add	r2, r2, #8	; 0x8
  538798:	e1a01005 	mov	r1, r5
  53879c:	e3a0c000 	mov	ip, #0	; 0x0
  5387a0:	e58dc000 	str	ip, [sp]
  5387a4:	eb0f6210 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  5387a8:	e1a01006 	mov	r1, r6
  5387ac:	e1a00007 	mov	r0, r7
  5387b0:	eb0f8073 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  5387b4:	e1a00006 	mov	r0, r6
  5387b8:	eb0f800e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  5387bc:	e1a00005 	mov	r0, r5
  5387c0:	e1a01007 	mov	r1, r7
  5387c4:	eb0f62f5 	bl	9113a0 <_ZN3vox9VoxEngine7IsValidERNS_13EmitterHandleE>
  5387c8:	e3500000 	cmp	r0, #0	; 0x0
  5387cc:	0a000003 	beq	5387e0 <_ZN9CarSounds4InitEP16CSInitParameters+0x648>
  5387d0:	e1a00005 	mov	r0, r5
  5387d4:	e1a01007 	mov	r1, r7
  5387d8:	e1a0200a 	mov	r2, sl
  5387dc:	eb0f6353 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  5387e0:	e3a03001 	mov	r3, #1	; 0x1
  5387e4:	e5c43008 	strb	r3, [r4, #8]
  5387e8:	e28dde12 	add	sp, sp, #288	; 0x120
  5387ec:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5387f0:	e28d7030 	add	r7, sp, #48	; 0x30
  5387f4:	e594303c 	ldr	r3, [r4, #60]
  5387f8:	e1a00007 	mov	r0, r7
  5387fc:	e1a01005 	mov	r1, r5
  538800:	e2842e86 	add	r2, r4, #2144	; 0x860
  538804:	e3a0c000 	mov	ip, #0	; 0x0
  538808:	e58dc000 	str	ip, [sp]
  53880c:	eb0f61f6 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  538810:	eaffffcd 	b	53874c <_ZN9CarSounds4InitEP16CSInitParameters+0x5b4>
  538814:	e28d6058 	add	r6, sp, #88	; 0x58
  538818:	e2842e7f 	add	r2, r4, #2032	; 0x7f0
  53881c:	e594303c 	ldr	r3, [r4, #60]
  538820:	e1a00006 	mov	r0, r6
  538824:	e2822008 	add	r2, r2, #8	; 0x8
  538828:	e1a01005 	mov	r1, r5
  53882c:	e3a0c000 	mov	ip, #0	; 0x0
  538830:	e58dc000 	str	ip, [sp]
  538834:	eb0f61ec 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  538838:	eaffffaa 	b	5386e8 <_ZN9CarSounds4InitEP16CSInitParameters+0x550>
  53883c:	e28d6080 	add	r6, sp, #128	; 0x80
  538840:	e2842e79 	add	r2, r4, #1936	; 0x790
  538844:	e5943038 	ldr	r3, [r4, #56]
  538848:	e1a00006 	mov	r0, r6
  53884c:	e2822008 	add	r2, r2, #8	; 0x8
  538850:	e1a01005 	mov	r1, r5
  538854:	e3a0c000 	mov	ip, #0	; 0x0
  538858:	e58dc000 	str	ip, [sp]
  53885c:	eb0f61e2 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  538860:	eaffff87 	b	538684 <_ZN9CarSounds4InitEP16CSInitParameters+0x4ec>
  538864:	e28d60a8 	add	r6, sp, #168	; 0xa8
  538868:	e2842e72 	add	r2, r4, #1824	; 0x720
  53886c:	e594303c 	ldr	r3, [r4, #60]
  538870:	e1a00006 	mov	r0, r6
  538874:	e2822008 	add	r2, r2, #8	; 0x8
  538878:	e1a01005 	mov	r1, r5
  53887c:	e3a0c000 	mov	ip, #0	; 0x0
  538880:	e58dc000 	str	ip, [sp]
  538884:	eb0f61d8 	bl	910fec <_ZN3vox9VoxEngine18CreateEmitterAsyncERNS_10DataHandleEiPv>
  538888:	eaffff65 	b	538624 <_ZN9CarSounds4InitEP16CSInitParameters+0x48c>
  53888c:	e28d6008 	add	r6, sp, #8	; 0x8
  538890:	e2842d23 	add	r2, r4, #2240	; 0x8c0
  538894:	e594303c 	ldr	r3, [r4, #60]
  538898:	e1a00006 	mov	r0, r6
  53889c:	e2822008 	add	r2, r2, #8	; 0x8
  5388a0:	e1a01005 	mov	r1, r5
  5388a4:	e58dc000 	str	ip, [sp]
  5388a8:	eb0f61b8 	bl	910f90 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  5388ac:	eaffffbd 	b	5387a8 <_ZN9CarSounds4InitEP16CSInitParameters+0x610>
  5388b0:	e2840e7f 	add	r0, r4, #2032	; 0x7f0
  5388b4:	e2851e43 	add	r1, r5, #1072	; 0x430
  5388b8:	e2800008 	add	r0, r0, #8	; 0x8
  5388bc:	e2855e45 	add	r5, r5, #1104	; 0x450
  5388c0:	eb0f7f4c 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  5388c4:	e2855008 	add	r5, r5, #8	; 0x8
  5388c8:	e3a03000 	mov	r3, #0	; 0x0
  5388cc:	e5843848 	str	r3, [r4, #2120]
  5388d0:	edd57a00 	flds	s15, [r5]
  5388d4:	ee173a90 	fmrs	r3, s15
  5388d8:	e584384c 	str	r3, [r4, #2124]
  5388dc:	eafffef0 	b	5384a4 <_ZN9CarSounds4InitEP16CSInitParameters+0x30c>
  5388e0:	e2840e79 	add	r0, r4, #1936	; 0x790
  5388e4:	e3a06000 	mov	r6, #0	; 0x0
  5388e8:	e2800008 	add	r0, r0, #8	; 0x8
  5388ec:	e5c46795 	strb	r6, [r4, #1941]
  5388f0:	e2851b01 	add	r1, r5, #1024	; 0x400
  5388f4:	eb0f7f3f 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  5388f8:	e2853e42 	add	r3, r5, #1056	; 0x420
  5388fc:	e2833008 	add	r3, r3, #8	; 0x8
  538900:	e58467e8 	str	r6, [r4, #2024]
  538904:	edd37a00 	flds	s15, [r3]
  538908:	ee173a90 	fmrs	r3, s15
  53890c:	e58437ec 	str	r3, [r4, #2028]
  538910:	eafffedf 	b	538494 <_ZN9CarSounds4InitEP16CSInitParameters+0x2fc>
  538914:	e5d533b1 	ldrb	r3, [r5, #945]
  538918:	e2840e72 	add	r0, r4, #1824	; 0x720
  53891c:	e2800008 	add	r0, r0, #8	; 0x8
  538920:	e2851fee 	add	r1, r5, #952	; 0x3b8
  538924:	e5c43725 	strb	r3, [r4, #1829]
  538928:	eb0f7f32 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  53892c:	edd57af8 	flds	s15, [r5, #992]
  538930:	ee173a90 	fmrs	r3, s15
  538934:	e5843778 	str	r3, [r4, #1912]
  538938:	e59533e4 	ldr	r3, [r5, #996]
  53893c:	e584377c 	str	r3, [r4, #1916]
  538940:	e59533e8 	ldr	r3, [r5, #1000]
  538944:	e5843780 	str	r3, [r4, #1920]
  538948:	e59533ec 	ldr	r3, [r5, #1004]
  53894c:	e5843784 	str	r3, [r4, #1924]
  538950:	e59533f0 	ldr	r3, [r5, #1008]
  538954:	e5843788 	str	r3, [r4, #1928]
  538958:	edd57afd 	flds	s15, [r5, #1012]
  53895c:	ee173a90 	fmrs	r3, s15
  538960:	e584378c 	str	r3, [r4, #1932]
  538964:	edd57afe 	flds	s15, [r5, #1016]
  538968:	ee173a90 	fmrs	r3, s15
  53896c:	e5843790 	str	r3, [r4, #1936]
  538970:	eafffec3 	b	538484 <_ZN9CarSounds4InitEP16CSInitParameters+0x2ec>
  538974:	e1a00004 	mov	r0, r4
  538978:	eb0001e6 	bl	539118 <_ZN9CarSounds24SetRPMFilterCoefficientsEf>
  53897c:	eafffe41 	b	538288 <_ZN9CarSounds4InitEP16CSInitParameters+0xf0>
  538980:	e3a03001 	mov	r3, #1	; 0x1
  538984:	e1a01007 	mov	r1, r7
  538988:	e58437e8 	str	r3, [r4, #2024]
  53898c:	e1a00005 	mov	r0, r5
  538990:	e1a0200a 	mov	r2, sl
  538994:	eb0f62e5 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  538998:	eaffff43 	b	5386ac <_ZN9CarSounds4InitEP16CSInitParameters+0x514>
  53899c:	e3a03001 	mov	r3, #1	; 0x1
  5389a0:	e1a01007 	mov	r1, r7
  5389a4:	e5843848 	str	r3, [r4, #2120]
  5389a8:	e1a00005 	mov	r0, r5
  5389ac:	e1a0200a 	mov	r2, sl
  5389b0:	eb0f62de 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  5389b4:	eaffff55 	b	538710 <_ZN9CarSounds4InitEP16CSInitParameters+0x578>
  5389b8:	e1a01006 	mov	r1, r6
  5389bc:	e1a00005 	mov	r0, r5
  5389c0:	e1a0200a 	mov	r2, sl
  5389c4:	eb0f62d9 	bl	911530 <_ZN3vox9VoxEngine22Set3DEmitterParametersERNS_13EmitterHandleERKNS_22Vox3DEmitterParametersE>
  5389c8:	eaffff69 	b	538774 <_ZN9CarSounds4InitEP16CSInitParameters+0x5dc>

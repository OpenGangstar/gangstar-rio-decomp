/* _ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi
 * LightZoneInfo::getSkyboxValues(long long, SkyBoxColors&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11854
 * Address: 0x00510234  Size: 0x384
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightZoneInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11854
 * Status: analysis listing
 */

00510234 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi>:
  510234:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  510238:	ed2d8b02 	vstmdb	sp!, {d8}
  51023c:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  510240:	e28d1010 	add	r1, sp, #16	; 0x10
  510244:	e1a05000 	mov	r5, r0
  510248:	e1a00001 	mov	r0, r1
  51024c:	e1cd20f8 	strd	r2, [sp, #8]
  510250:	e58d1004 	str	r1, [sp, #4]
  510254:	e59d407c 	ldr	r4, [sp, #124]
  510258:	ebfff2fb 	bl	50ce4c <_ZN12SkyBoxColorsC1Ev>
  51025c:	e5958018 	ldr	r8, [r5, #24]
  510260:	e595301c 	ldr	r3, [r5, #28]
  510264:	e59f9340 	ldr	r9, [pc, #832]	; 5105ac <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x378>
  510268:	e0683003 	rsb	r3, r8, r3
  51026c:	e59d1004 	ldr	r1, [sp, #4]
  510270:	e08f9009 	add	r9, pc, r9
  510274:	e1a031c3 	asr	r3, r3, #3
  510278:	e083a183 	add	sl, r3, r3, lsl #3
  51027c:	e083a08a 	add	sl, r3, sl, lsl #1
  510280:	e06aa48a 	rsb	sl, sl, sl, lsl #9
  510284:	e08aa90a 	add	sl, sl, sl, lsl #18
  510288:	e26aa000 	rsb	sl, sl, #0	; 0x0
  51028c:	e35a0000 	cmp	sl, #0	; 0x0
  510290:	0a000024 	beq	510328 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xf4>
  510294:	e35a0001 	cmp	sl, #1	; 0x1
  510298:	0a000038 	beq	510380 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x14c>
  51029c:	e3740001 	cmn	r4, #1	; 0x1
  5102a0:	1a000025 	bne	51033c <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x108>
  5102a4:	e35a0000 	cmp	sl, #0	; 0x0
  5102a8:	da000010 	ble	5102f0 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xbc>
  5102ac:	e3a02000 	mov	r2, #0	; 0x0
  5102b0:	e1a07005 	mov	r7, r5
  5102b4:	e1cd40d8 	ldrd	r4, [sp, #8]
  5102b8:	e24ae001 	sub	lr, sl, #1	; 0x1
  5102bc:	e1a03002 	mov	r3, r2
  5102c0:	e0880002 	add	r0, r8, r2
  5102c4:	e28220d8 	add	r2, r2, #216	; 0xd8
  5102c8:	e5d0c06c 	ldrb	ip, [r0, #108]
  5102cc:	e35c0000 	cmp	ip, #0	; 0x0
  5102d0:	0a000023 	beq	510364 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x130>
  5102d4:	e590c00c 	ldr	ip, [r0, #12]
  5102d8:	e15c0005 	cmp	ip, r5
  5102dc:	da00001c 	ble	510354 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x120>
  5102e0:	e3530000 	cmp	r3, #0	; 0x0
  5102e4:	e1a05007 	mov	r5, r7
  5102e8:	024a6001 	subeq	r6, sl, #1	; 0x1
  5102ec:	12436001 	subne	r6, r3, #1	; 0x1
  5102f0:	e1a07006 	mov	r7, r6
  5102f4:	e3a000d8 	mov	r0, #216	; 0xd8
  5102f8:	e24ac001 	sub	ip, sl, #1	; 0x1
  5102fc:	e0040790 	mul	r4, r0, r7
  510300:	e3a030d8 	mov	r3, #216	; 0xd8
  510304:	e088b004 	add	fp, r8, r4
  510308:	e5db206c 	ldrb	r2, [fp, #108]
  51030c:	e3520000 	cmp	r2, #0	; 0x0
  510310:	1a000021 	bne	51039c <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x168>
  510314:	e2477001 	sub	r7, r7, #1	; 0x1
  510318:	e3770001 	cmn	r7, #1	; 0x1
  51031c:	01a0700c 	moveq	r7, ip
  510320:	e1560007 	cmp	r6, r7
  510324:	1afffff4 	bne	5102fc <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xc8>
  510328:	e59d0078 	ldr	r0, [sp, #120]
  51032c:	ebfff2db 	bl	50cea0 <_ZN12SkyBoxColorsaSERKS_>
  510330:	e28dd04c 	add	sp, sp, #76	; 0x4c
  510334:	ecbd8b02 	vldmia	sp!, {d8}
  510338:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  51033c:	e3a010d8 	mov	r1, #216	; 0xd8
  510340:	e59d0078 	ldr	r0, [sp, #120]
  510344:	e0218491 	mla	r1, r1, r4, r8
  510348:	e281106c 	add	r1, r1, #108	; 0x6c
  51034c:	ebfff2d3 	bl	50cea0 <_ZN12SkyBoxColorsaSERKS_>
  510350:	eafffff6 	b	510330 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xfc>
  510354:	1a000002 	bne	510364 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x130>
  510358:	e5900008 	ldr	r0, [r0, #8]
  51035c:	e1500004 	cmp	r0, r4
  510360:	8affffde 	bhi	5102e0 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xac>
  510364:	e15e0003 	cmp	lr, r3
  510368:	01a06003 	moveq	r6, r3
  51036c:	e2833001 	add	r3, r3, #1	; 0x1
  510370:	e153000a 	cmp	r3, sl
  510374:	1affffd1 	bne	5102c0 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x8c>
  510378:	e1a05007 	mov	r5, r7
  51037c:	eaffffdb 	b	5102f0 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xbc>
  510380:	e5d8306c 	ldrb	r3, [r8, #108]
  510384:	e3530000 	cmp	r3, #0	; 0x0
  510388:	0affffe6 	beq	510328 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xf4>
  51038c:	e59d0078 	ldr	r0, [sp, #120]
  510390:	e288106c 	add	r1, r8, #108	; 0x6c
  510394:	ebfff2c1 	bl	50cea0 <_ZN12SkyBoxColorsaSERKS_>
  510398:	eaffffe4 	b	510330 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xfc>
  51039c:	e5d52008 	ldrb	r2, [r5, #8]
  5103a0:	e3520000 	cmp	r2, #0	; 0x0
  5103a4:	1a00004d 	bne	5104e0 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x2ac>
  5103a8:	e2870001 	add	r0, r7, #1	; 0x1
  5103ac:	e1a0100a 	mov	r1, sl
  5103b0:	e58d3000 	str	r3, [sp]
  5103b4:	ebf9c494 	bl	38160c <__aeabi_idivmod>
  5103b8:	e59d3000 	ldr	r3, [sp]
  5103bc:	e1510007 	cmp	r1, r7
  5103c0:	0a000046 	beq	5104e0 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x2ac>
  5103c4:	e0268193 	mla	r6, r3, r1, r8
  5103c8:	e5d6206c 	ldrb	r2, [r6, #108]
  5103cc:	e3520000 	cmp	r2, #0	; 0x0
  5103d0:	0a00003b 	beq	5104c4 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x290>
  5103d4:	e1570001 	cmp	r7, r1
  5103d8:	aa000044 	bge	5104f0 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x2bc>
  5103dc:	e1cb20d8 	ldrd	r2, [fp, #8]
  5103e0:	e1cd00d8 	ldrd	r0, [sp, #8]
  5103e4:	e0500002 	subs	r0, r0, r2
  5103e8:	e0c11003 	sbc	r1, r1, r3
  5103ec:	e58d2004 	str	r2, [sp, #4]
  5103f0:	e58d3000 	str	r3, [sp]
  5103f4:	ebf9c91a 	bl	382864 <__aeabi_l2f>
  5103f8:	e59d3000 	ldr	r3, [sp]
  5103fc:	e59d2004 	ldr	r2, [sp, #4]
  510400:	ee080a10 	fmsr	s16, r0
  510404:	e1c600d8 	ldrd	r0, [r6, #8]
  510408:	e0500002 	subs	r0, r0, r2
  51040c:	e0c11003 	sbc	r1, r1, r3
  510410:	ebf9c913 	bl	382864 <__aeabi_l2f>
  510414:	e59f3194 	ldr	r3, [pc, #404]	; 5105b0 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x37c>
  510418:	e7993003 	ldr	r3, [r9, r3]
  51041c:	e5937000 	ldr	r7, [r3]
  510420:	ee070a10 	fmsr	s14, r0
  510424:	eec87a07 	fdivs	s15, s16, s14
  510428:	e28b106c 	add	r1, fp, #108	; 0x6c
  51042c:	e286206c 	add	r2, r6, #108	; 0x6c
  510430:	ee173a90 	fmrs	r3, s15
  510434:	e59d0078 	ldr	r0, [sp, #120]
  510438:	ebfff2b5 	bl	50cf14 <_ZN12SkyBoxColors4lerpERS_S0_S0_f>
  51043c:	e1a03187 	lsl	r3, r7, #3
  510440:	e0830007 	add	r0, r3, r7
  510444:	e59d200c 	ldr	r2, [sp, #12]
  510448:	e1a00080 	lsl	r0, r0, #1
  51044c:	e1a01fc0 	asr	r1, r0, #31
  510450:	e1520001 	cmp	r2, r1
  510454:	ca000003 	bgt	510468 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x234>
  510458:	1affffb4 	bne	510330 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xfc>
  51045c:	e59d2008 	ldr	r2, [sp, #8]
  510460:	e1520000 	cmp	r2, r0
  510464:	9affffb1 	bls	510330 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xfc>
  510468:	e0833007 	add	r3, r3, r7
  51046c:	e59d100c 	ldr	r1, [sp, #12]
  510470:	e0872083 	add	r2, r7, r3, lsl #1
  510474:	e1a03fc2 	asr	r3, r2, #31
  510478:	e1530001 	cmp	r3, r1
  51047c:	ca000003 	bgt	510490 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x25c>
  510480:	1affffaa 	bne	510330 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xfc>
  510484:	e59d1008 	ldr	r1, [sp, #8]
  510488:	e1520001 	cmp	r2, r1
  51048c:	9affffa7 	bls	510330 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xfc>
  510490:	e5953018 	ldr	r3, [r5, #24]
  510494:	e59d2078 	ldr	r2, [sp, #120]
  510498:	e0833004 	add	r3, r3, r4
  51049c:	e5933090 	ldr	r3, [r3, #144]
  5104a0:	e5823024 	str	r3, [r2, #36]
  5104a4:	e5953018 	ldr	r3, [r5, #24]
  5104a8:	e0834004 	add	r4, r3, r4
  5104ac:	e5943094 	ldr	r3, [r4, #148]
  5104b0:	e5823028 	str	r3, [r2, #40]
  5104b4:	eaffff9d 	b	510330 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xfc>
  5104b8:	e5d6306c 	ldrb	r3, [r6, #108]
  5104bc:	e3530000 	cmp	r3, #0	; 0x0
  5104c0:	1affffc3 	bne	5103d4 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x1a0>
  5104c4:	e2810001 	add	r0, r1, #1	; 0x1
  5104c8:	e1a0100a 	mov	r1, sl
  5104cc:	ebf9c44e 	bl	38160c <__aeabi_idivmod>
  5104d0:	e3a020d8 	mov	r2, #216	; 0xd8
  5104d4:	e1510007 	cmp	r1, r7
  5104d8:	e0268192 	mla	r6, r2, r1, r8
  5104dc:	1afffff5 	bne	5104b8 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x284>
  5104e0:	e59d0078 	ldr	r0, [sp, #120]
  5104e4:	e28b106c 	add	r1, fp, #108	; 0x6c
  5104e8:	ebfff26c 	bl	50cea0 <_ZN12SkyBoxColorsaSERKS_>
  5104ec:	eaffff8f 	b	510330 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0xfc>
  5104f0:	e59f30b8 	ldr	r3, [pc, #184]	; 5105b0 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x37c>
  5104f4:	e5962000 	ldr	r2, [r6]
  5104f8:	e59d100c 	ldr	r1, [sp, #12]
  5104fc:	e7993003 	ldr	r3, [r9, r3]
  510500:	e5937000 	ldr	r7, [r3]
  510504:	e0020792 	mul	r2, r2, r7
  510508:	e1a03fc2 	asr	r3, r2, #31
  51050c:	e1530001 	cmp	r3, r1
  510510:	ca00001a 	bgt	510580 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x34c>
  510514:	0a000016 	beq	510574 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x340>
  510518:	e59f3094 	ldr	r3, [pc, #148]	; 5105b4 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x380>
  51051c:	e1cd00d8 	ldrd	r0, [sp, #8]
  510520:	e7993003 	ldr	r3, [r9, r3]
  510524:	e5938000 	ldr	r8, [r3]
  510528:	e1a09fc8 	asr	r9, r8, #31
  51052c:	e1cb20d8 	ldrd	r2, [fp, #8]
  510530:	e0500002 	subs	r0, r0, r2
  510534:	e0c11003 	sbc	r1, r1, r3
  510538:	e58d2004 	str	r2, [sp, #4]
  51053c:	e58d3000 	str	r3, [sp]
  510540:	ebf9c8c7 	bl	382864 <__aeabi_l2f>
  510544:	e59d2004 	ldr	r2, [sp, #4]
  510548:	e59d3000 	ldr	r3, [sp]
  51054c:	ee080a10 	fmsr	s16, r0
  510550:	e1c600d8 	ldrd	r0, [r6, #8]
  510554:	e0500002 	subs	r0, r0, r2
  510558:	e0c11003 	sbc	r1, r1, r3
  51055c:	e0900008 	adds	r0, r0, r8
  510560:	e0a11009 	adc	r1, r1, r9
  510564:	ebf9c8be 	bl	382864 <__aeabi_l2f>
  510568:	ee070a10 	fmsr	s14, r0
  51056c:	eec87a07 	fdivs	s15, s16, s14
  510570:	eaffffac 	b	510428 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x1f4>
  510574:	e59d1008 	ldr	r1, [sp, #8]
  510578:	e1520001 	cmp	r2, r1
  51057c:	9affffe5 	bls	510518 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x2e4>
  510580:	e59f302c 	ldr	r3, [pc, #44]	; 5105b4 <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x380>
  510584:	e7993003 	ldr	r3, [r9, r3]
  510588:	e5938000 	ldr	r8, [r3]
  51058c:	e1cd20d8 	ldrd	r2, [sp, #8]
  510590:	e1a09fc8 	asr	r9, r8, #31
  510594:	e0922008 	adds	r2, r2, r8
  510598:	e0a33009 	adc	r3, r3, r9
  51059c:	e1a00002 	mov	r0, r2
  5105a0:	e1cd20f8 	strd	r2, [sp, #8]
  5105a4:	e1a01003 	mov	r1, r3
  5105a8:	eaffffdf 	b	51052c <_ZN13LightZoneInfo15getSkyboxValuesExR12SkyBoxColorsi+0x2f8>
  5105ac:	00975234 	.word	0x00975234
  5105b0:	0000276c 	.word	0x0000276c
  5105b4:	00001610 	.word	0x00001610

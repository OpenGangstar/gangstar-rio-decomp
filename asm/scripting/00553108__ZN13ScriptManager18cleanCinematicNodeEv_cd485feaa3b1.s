/* _ZN13ScriptManager18cleanCinematicNodeEv
 * ScriptManager::cleanCinematicNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14967
 * Address: 0x00553108  Size: 0x3bc
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 14967
 * Status: analysis listing
 */

00553108 <_ZN13ScriptManager18cleanCinematicNodeEv>:
  553108:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  55310c:	e59f5384 	ldr	r5, [pc, #900]	; 553498 <_ZN13ScriptManager18cleanCinematicNodeEv+0x390>
  553110:	e59f3384 	ldr	r3, [pc, #900]	; 55349c <_ZN13ScriptManager18cleanCinematicNodeEv+0x394>
  553114:	e24dd054 	sub	sp, sp, #84	; 0x54
  553118:	e08f5005 	add	r5, pc, r5
  55311c:	e58d0004 	str	r0, [sp, #4]
  553120:	e7956003 	ldr	r6, [r5, r3]
  553124:	e5963000 	ldr	r3, [r6]
  553128:	e3130001 	tst	r3, #1	; 0x1
  55312c:	0a0000ab 	beq	5533e0 <_ZN13ScriptManager18cleanCinematicNodeEv+0x2d8>
  553130:	e59f4368 	ldr	r4, [pc, #872]	; 5534a0 <_ZN13ScriptManager18cleanCinematicNodeEv+0x398>
  553134:	e59f6368 	ldr	r6, [pc, #872]	; 5534a4 <_ZN13ScriptManager18cleanCinematicNodeEv+0x39c>
  553138:	e3067db7 	movw	r7, #28087	; 0x6db7
  55313c:	e7950004 	ldr	r0, [r5, r4]
  553140:	e34b76db 	movt	r7, #46811	; 0xb6db
  553144:	eb021392 	bl	5d7f94 <_ZN7DayTime16RemoveCineLightsEv>
  553148:	e7953006 	ldr	r3, [r5, r6]
  55314c:	e8930500 	ldm	r3, {r8, sl}
  553150:	e068200a 	rsb	r2, r8, sl
  553154:	e1a02142 	asr	r2, r2, #2
  553158:	e0020297 	mul	r2, r7, r2
  55315c:	e3520000 	cmp	r2, #0	; 0x0
  553160:	0a00003e 	beq	553260 <_ZN13ScriptManager18cleanCinematicNodeEv+0x158>
  553164:	e3a03000 	mov	r3, #0	; 0x0
  553168:	e1a04003 	mov	r4, r3
  55316c:	e1a09283 	lsl	r9, r3, #5
  553170:	e2844001 	add	r4, r4, #1	; 0x1
  553174:	e0499103 	sub	r9, r9, r3, lsl #2
  553178:	e088a009 	add	sl, r8, r9
  55317c:	e7983009 	ldr	r3, [r8, r9]
  553180:	e2530000 	subs	r0, r3, #0	; 0x0
  553184:	0a000017 	beq	5531e8 <_ZN13ScriptManager18cleanCinematicNodeEv+0xe0>
  553188:	e5933000 	ldr	r3, [r3]
  55318c:	e1a0e00f 	mov	lr, pc
  553190:	e593f07c 	ldr	pc, [r3, #124]
  553194:	e798b009 	ldr	fp, [r8, r9]
  553198:	e3a02000 	mov	r2, #0	; 0x0
  55319c:	e3a01001 	mov	r1, #1	; 0x1
  5531a0:	e15b0002 	cmp	fp, r2
  5531a4:	e7882009 	str	r2, [r8, r9]
  5531a8:	0a00000e 	beq	5531e8 <_ZN13ScriptManager18cleanCinematicNodeEv+0xe0>
  5531ac:	e59b3000 	ldr	r3, [fp]
  5531b0:	e513900c 	ldr	r9, [r3, #-12]
  5531b4:	e08b8009 	add	r8, fp, r9
  5531b8:	e2880004 	add	r0, r8, #4	; 0x4
  5531bc:	ebf8cead 	bl	386c78 <__aeabi_uwrite8+0x648>
  5531c0:	e3500000 	cmp	r0, #0	; 0x0
  5531c4:	1a000007 	bne	5531e8 <_ZN13ScriptManager18cleanCinematicNodeEv+0xe0>
  5531c8:	e1a00008 	mov	r0, r8
  5531cc:	e79b3009 	ldr	r3, [fp, r9]
  5531d0:	e1a0e00f 	mov	lr, pc
  5531d4:	e593f008 	ldr	pc, [r3, #8]
  5531d8:	e79b3009 	ldr	r3, [fp, r9]
  5531dc:	e1a00008 	mov	r0, r8
  5531e0:	e1a0e00f 	mov	lr, pc
  5531e4:	e593f004 	ldr	pc, [r3, #4]
  5531e8:	e59a3010 	ldr	r3, [sl, #16]
  5531ec:	e2531000 	subs	r1, r3, #0	; 0x0
  5531f0:	0a000012 	beq	553240 <_ZN13ScriptManager18cleanCinematicNodeEv+0x138>
  5531f4:	e5933034 	ldr	r3, [r3, #52]
  5531f8:	e1a00003 	mov	r0, r3
  5531fc:	e5933000 	ldr	r3, [r3]
  553200:	e1a0e00f 	mov	lr, pc
  553204:	e593f00c 	ldr	pc, [r3, #12]
  553208:	e59a3010 	ldr	r3, [sl, #16]
  55320c:	e5da1018 	ldrb	r1, [sl, #24]
  553210:	e5933024 	ldr	r3, [r3, #36]
  553214:	e1a00003 	mov	r0, r3
  553218:	e5933000 	ldr	r3, [r3]
  55321c:	e1a0e00f 	mov	lr, pc
  553220:	e593f054 	ldr	pc, [r3, #84]
  553224:	e59a3014 	ldr	r3, [sl, #20]
  553228:	e59a1010 	ldr	r1, [sl, #16]
  55322c:	e3a02000 	mov	r2, #0	; 0x0
  553230:	e1a00003 	mov	r0, r3
  553234:	e5933000 	ldr	r3, [r3]
  553238:	e1a0e00f 	mov	lr, pc
  55323c:	e593f008 	ldr	pc, [r3, #8]
  553240:	e7952006 	ldr	r2, [r5, r6]
  553244:	e1a03004 	mov	r3, r4
  553248:	e8920500 	ldm	r2, {r8, sl}
  55324c:	e068200a 	rsb	r2, r8, sl
  553250:	e1a02142 	asr	r2, r2, #2
  553254:	e0020297 	mul	r2, r7, r2
  553258:	e1520004 	cmp	r2, r4
  55325c:	8affffc2 	bhi	55316c <_ZN13ScriptManager18cleanCinematicNodeEv+0x64>
  553260:	e3520000 	cmp	r2, #0	; 0x0
  553264:	e3a03000 	mov	r3, #0	; 0x0
  553268:	058da04c 	streq	sl, [sp, #76]
  55326c:	e58d3028 	str	r3, [sp, #40]
  553270:	0a000025 	beq	55330c <_ZN13ScriptManager18cleanCinematicNodeEv+0x204>
  553274:	e158000a 	cmp	r8, sl
  553278:	0a000016 	beq	5532d8 <_ZN13ScriptManager18cleanCinematicNodeEv+0x1d0>
  55327c:	e1a07008 	mov	r7, r8
  553280:	e5974000 	ldr	r4, [r7]
  553284:	e3a01001 	mov	r1, #1	; 0x1
  553288:	e287701c 	add	r7, r7, #28	; 0x1c
  55328c:	e3540000 	cmp	r4, #0	; 0x0
  553290:	0a00000e 	beq	5532d0 <_ZN13ScriptManager18cleanCinematicNodeEv+0x1c8>
  553294:	e5943000 	ldr	r3, [r4]
  553298:	e513b00c 	ldr	fp, [r3, #-12]
  55329c:	e084900b 	add	r9, r4, fp
  5532a0:	e2890004 	add	r0, r9, #4	; 0x4
  5532a4:	ebf8ce73 	bl	386c78 <__aeabi_uwrite8+0x648>
  5532a8:	e3500000 	cmp	r0, #0	; 0x0
  5532ac:	1a000007 	bne	5532d0 <_ZN13ScriptManager18cleanCinematicNodeEv+0x1c8>
  5532b0:	e1a00009 	mov	r0, r9
  5532b4:	e794300b 	ldr	r3, [r4, fp]
  5532b8:	e1a0e00f 	mov	lr, pc
  5532bc:	e593f008 	ldr	pc, [r3, #8]
  5532c0:	e794300b 	ldr	r3, [r4, fp]
  5532c4:	e1a00009 	mov	r0, r9
  5532c8:	e1a0e00f 	mov	lr, pc
  5532cc:	e593f004 	ldr	pc, [r3, #4]
  5532d0:	e157000a 	cmp	r7, sl
  5532d4:	1affffe9 	bne	553280 <_ZN13ScriptManager18cleanCinematicNodeEv+0x178>
  5532d8:	e59d4028 	ldr	r4, [sp, #40]
  5532dc:	e7953006 	ldr	r3, [r5, r6]
  5532e0:	e3540000 	cmp	r4, #0	; 0x0
  5532e4:	e5838004 	str	r8, [r3, #4]
  5532e8:	0a000007 	beq	55330c <_ZN13ScriptManager18cleanCinematicNodeEv+0x204>
  5532ec:	e5943000 	ldr	r3, [r4]
  5532f0:	e3a01001 	mov	r1, #1	; 0x1
  5532f4:	e513700c 	ldr	r7, [r3, #-12]
  5532f8:	e0846007 	add	r6, r4, r7
  5532fc:	e2860004 	add	r0, r6, #4	; 0x4
  553300:	ebf8ce5c 	bl	386c78 <__aeabi_uwrite8+0x648>
  553304:	e3500000 	cmp	r0, #0	; 0x0
  553308:	0a000045 	beq	553424 <_ZN13ScriptManager18cleanCinematicNodeEv+0x31c>
  55330c:	e59d1004 	ldr	r1, [sp, #4]
  553310:	e5913540 	ldr	r3, [r1, #1344]
  553314:	e3530000 	cmp	r3, #0	; 0x0
  553318:	0a000029 	beq	5533c4 <_ZN13ScriptManager18cleanCinematicNodeEv+0x2bc>
  55331c:	e59f2184 	ldr	r2, [pc, #388]	; 5534a8 <_ZN13ScriptManager18cleanCinematicNodeEv+0x3a0>
  553320:	e7952002 	ldr	r2, [r5, r2]
  553324:	e5922000 	ldr	r2, [r2]
  553328:	e3520000 	cmp	r2, #0	; 0x0
  55332c:	0a000007 	beq	553350 <_ZN13ScriptManager18cleanCinematicNodeEv+0x248>
  553330:	e5923000 	ldr	r3, [r2]
  553334:	e1a00002 	mov	r0, r2
  553338:	e1a0e00f 	mov	lr, pc
  55333c:	e593f07c 	ldr	pc, [r3, #124]
  553340:	e59d2004 	ldr	r2, [sp, #4]
  553344:	e5923540 	ldr	r3, [r2, #1344]
  553348:	e3530000 	cmp	r3, #0	; 0x0
  55334c:	0a000046 	beq	55346c <_ZN13ScriptManager18cleanCinematicNodeEv+0x364>
  553350:	e1a00003 	mov	r0, r3
  553354:	e5933000 	ldr	r3, [r3]
  553358:	e1a0e00f 	mov	lr, pc
  55335c:	e593f07c 	ldr	pc, [r3, #124]
  553360:	e59d2004 	ldr	r2, [sp, #4]
  553364:	e3a03000 	mov	r3, #0	; 0x0
  553368:	e5924544 	ldr	r4, [r2, #1348]
  55336c:	e5823544 	str	r3, [r2, #1348]
  553370:	e1540003 	cmp	r4, r3
  553374:	0a000007 	beq	553398 <_ZN13ScriptManager18cleanCinematicNodeEv+0x290>
  553378:	e5943000 	ldr	r3, [r4]
  55337c:	e3a01001 	mov	r1, #1	; 0x1
  553380:	e513600c 	ldr	r6, [r3, #-12]
  553384:	e0845006 	add	r5, r4, r6
  553388:	e2850004 	add	r0, r5, #4	; 0x4
  55338c:	ebf8ce39 	bl	386c78 <__aeabi_uwrite8+0x648>
  553390:	e3500000 	cmp	r0, #0	; 0x0
  553394:	0a00002b 	beq	553448 <_ZN13ScriptManager18cleanCinematicNodeEv+0x340>
  553398:	e59d1004 	ldr	r1, [sp, #4]
  55339c:	e3a02000 	mov	r2, #0	; 0x0
  5533a0:	e5913540 	ldr	r3, [r1, #1344]
  5533a4:	e5812548 	str	r2, [r1, #1352]
  5533a8:	e1530002 	cmp	r3, r2
  5533ac:	e5812540 	str	r2, [r1, #1344]
  5533b0:	0a000003 	beq	5533c4 <_ZN13ScriptManager18cleanCinematicNodeEv+0x2bc>
  5533b4:	e5932000 	ldr	r2, [r3]
  5533b8:	e512000c 	ldr	r0, [r2, #-12]
  5533bc:	e0830000 	add	r0, r3, r0
  5533c0:	ebf8d885 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5533c4:	e59d2004 	ldr	r2, [sp, #4]
  5533c8:	e59f10dc 	ldr	r1, [pc, #220]	; 5534ac <_ZN13ScriptManager18cleanCinematicNodeEv+0x3a4>
  5533cc:	e2820e57 	add	r0, r2, #1392	; 0x570
  5533d0:	e08f1001 	add	r1, pc, r1
  5533d4:	ebfa8b27 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  5533d8:	e28dd054 	add	sp, sp, #84	; 0x54
  5533dc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5533e0:	e1a00006 	mov	r0, r6
  5533e4:	ebf876b3 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5533e8:	e3500000 	cmp	r0, #0	; 0x0
  5533ec:	0affff4f 	beq	553130 <_ZN13ScriptManager18cleanCinematicNodeEv+0x28>
  5533f0:	e59f40a8 	ldr	r4, [pc, #168]	; 5534a0 <_ZN13ScriptManager18cleanCinematicNodeEv+0x398>
  5533f4:	e7957004 	ldr	r7, [r5, r4]
  5533f8:	e1a00007 	mov	r0, r7
  5533fc:	eb01f614 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  553400:	e1a00006 	mov	r0, r6
  553404:	ebf87759 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  553408:	e59f30a0 	ldr	r3, [pc, #160]	; 5534b0 <_ZN13ScriptManager18cleanCinematicNodeEv+0x3a8>
  55340c:	e1a00007 	mov	r0, r7
  553410:	e7951003 	ldr	r1, [r5, r3]
  553414:	e59f3098 	ldr	r3, [pc, #152]	; 5534b4 <_ZN13ScriptManager18cleanCinematicNodeEv+0x3ac>
  553418:	e7952003 	ldr	r2, [r5, r3]
  55341c:	ebf8757f 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  553420:	eaffff43 	b	553134 <_ZN13ScriptManager18cleanCinematicNodeEv+0x2c>
  553424:	e1a00006 	mov	r0, r6
  553428:	e7943007 	ldr	r3, [r4, r7]
  55342c:	e1a0e00f 	mov	lr, pc
  553430:	e593f008 	ldr	pc, [r3, #8]
  553434:	e7943007 	ldr	r3, [r4, r7]
  553438:	e1a00006 	mov	r0, r6
  55343c:	e1a0e00f 	mov	lr, pc
  553440:	e593f004 	ldr	pc, [r3, #4]
  553444:	eaffffb0 	b	55330c <_ZN13ScriptManager18cleanCinematicNodeEv+0x204>
  553448:	e1a00005 	mov	r0, r5
  55344c:	e7943006 	ldr	r3, [r4, r6]
  553450:	e1a0e00f 	mov	lr, pc
  553454:	e593f008 	ldr	pc, [r3, #8]
  553458:	e7943006 	ldr	r3, [r4, r6]
  55345c:	e1a00005 	mov	r0, r5
  553460:	e1a0e00f 	mov	lr, pc
  553464:	e593f004 	ldr	pc, [r3, #4]
  553468:	eaffffca 	b	553398 <_ZN13ScriptManager18cleanCinematicNodeEv+0x290>
  55346c:	e59f0044 	ldr	r0, [pc, #68]	; 5534b8 <_ZN13ScriptManager18cleanCinematicNodeEv+0x3b0>
  553470:	e3a010a6 	mov	r1, #166	; 0xa6
  553474:	e59f2040 	ldr	r2, [pc, #64]	; 5534bc <_ZN13ScriptManager18cleanCinematicNodeEv+0x3b4>
  553478:	e59f3040 	ldr	r3, [pc, #64]	; 5534c0 <_ZN13ScriptManager18cleanCinematicNodeEv+0x3b8>
  55347c:	e08f0000 	add	r0, pc, r0
  553480:	e08f2002 	add	r2, pc, r2
  553484:	e08f3003 	add	r3, pc, r3
  553488:	ebf877bc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  55348c:	e59d1004 	ldr	r1, [sp, #4]
  553490:	e5913540 	ldr	r3, [r1, #1344]
  553494:	eaffffad 	b	553350 <_ZN13ScriptManager18cleanCinematicNodeEv+0x248>
  553498:	0093238c 	.word	0x0093238c
  55349c:	00002a20 	.word	0x00002a20
  5534a0:	000037d8 	.word	0x000037d8
  5534a4:	00001984 	.word	0x00001984
  5534a8:	00003e48 	.word	0x00003e48
  5534ac:	00821114 	.word	0x00821114
  5534b0:	00003878 	.word	0x00003878
  5534b4:	00001838 	.word	0x00001838
  5534b8:	007d6918 	.word	0x007d6918
  5534bc:	007f8c34 	.word	0x007f8c34
  5534c0:	007d694c 	.word	0x007d694c

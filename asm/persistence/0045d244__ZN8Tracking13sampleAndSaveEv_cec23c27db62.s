/* _ZN8Tracking13sampleAndSaveEv
 * Tracking::sampleAndSave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4914
 * Address: 0x0045d244  Size: 0x2a8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Tracking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4914
 * Status: analysis listing
 */

0045d244 <_ZN8Tracking13sampleAndSaveEv>:
  45d244:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  45d248:	e59f426c 	ldr	r4, [pc, #620]	; 45d4bc <_ZN8Tracking13sampleAndSaveEv+0x278>
  45d24c:	e59f526c 	ldr	r5, [pc, #620]	; 45d4c0 <_ZN8Tracking13sampleAndSaveEv+0x27c>
  45d250:	e24dde5d 	sub	sp, sp, #1488	; 0x5d0
  45d254:	e08f4004 	add	r4, pc, r4
  45d258:	e24dd004 	sub	sp, sp, #4	; 0x4
  45d25c:	e1a06000 	mov	r6, r0
  45d260:	e7943005 	ldr	r3, [r4, r5]
  45d264:	e5933000 	ldr	r3, [r3]
  45d268:	e58d35cc 	str	r3, [sp, #1484]
  45d26c:	ebfcd0dd 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  45d270:	e2508000 	subs	r8, r0, #0	; 0x0
  45d274:	1a000008 	bne	45d29c <_ZN8Tracking13sampleAndSaveEv+0x58>
  45d278:	e7943005 	ldr	r3, [r4, r5]
  45d27c:	e1a00008 	mov	r0, r8
  45d280:	e59d25cc 	ldr	r2, [sp, #1484]
  45d284:	e5933000 	ldr	r3, [r3]
  45d288:	e1520003 	cmp	r2, r3
  45d28c:	1a000089 	bne	45d4b8 <_ZN8Tracking13sampleAndSaveEv+0x274>
  45d290:	e28ddf75 	add	sp, sp, #468	; 0x1d4
  45d294:	e28ddb01 	add	sp, sp, #1024	; 0x400
  45d298:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  45d29c:	e59f1220 	ldr	r1, [pc, #544]	; 45d4c4 <_ZN8Tracking13sampleAndSaveEv+0x280>
  45d2a0:	e28d7050 	add	r7, sp, #80	; 0x50
  45d2a4:	e3a020b2 	mov	r2, #178	; 0xb2
  45d2a8:	e1a00007 	mov	r0, r7
  45d2ac:	e08f1001 	add	r1, pc, r1
  45d2b0:	eb036222 	bl	535b40 <_ZN10FileStreamC1EPKci>
  45d2b4:	e1a00007 	mov	r0, r7
  45d2b8:	eb0362f9 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  45d2bc:	e2508000 	subs	r8, r0, #0	; 0x0
  45d2c0:	1a000002 	bne	45d2d0 <_ZN8Tracking13sampleAndSaveEv+0x8c>
  45d2c4:	e1a00007 	mov	r0, r7
  45d2c8:	eb036246 	bl	535be8 <_ZN10FileStreamD1Ev>
  45d2cc:	eaffffe9 	b	45d278 <_ZN8Tracking13sampleAndSaveEv+0x34>
  45d2d0:	e28d8040 	add	r8, sp, #64	; 0x40
  45d2d4:	e3a02000 	mov	r2, #0	; 0x0
  45d2d8:	e1a00008 	mov	r0, r8
  45d2dc:	e1a01007 	mov	r1, r7
  45d2e0:	eb035fe1 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  45d2e4:	e1a01008 	mov	r1, r8
  45d2e8:	e1a00006 	mov	r0, r6
  45d2ec:	e28da030 	add	sl, sp, #48	; 0x30
  45d2f0:	ebffd472 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45d2f4:	e59f31cc 	ldr	r3, [pc, #460]	; 45d4c8 <_ZN8Tracking13sampleAndSaveEv+0x284>
  45d2f8:	e1a0100a 	mov	r1, sl
  45d2fc:	e1a00006 	mov	r0, r6
  45d300:	e3a0c000 	mov	ip, #0	; 0x0
  45d304:	e3e02000 	mvn	r2, #0	; 0x0
  45d308:	e7943003 	ldr	r3, [r4, r3]
  45d30c:	e3a08001 	mov	r8, #1	; 0x1
  45d310:	e58dc034 	str	ip, [sp, #52]
  45d314:	e307babc 	movw	fp, #31420	; 0x7abc
  45d318:	e58dc014 	str	ip, [sp, #20]
  45d31c:	e2833008 	add	r3, r3, #8	; 0x8
  45d320:	e58d203c 	str	r2, [sp, #60]
  45d324:	e340b001 	movt	fp, #1	; 0x1
  45d328:	e58d3030 	str	r3, [sp, #48]
  45d32c:	ebffd465 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45d330:	e59f3194 	ldr	r3, [pc, #404]	; 45d4cc <_ZN8Tracking13sampleAndSaveEv+0x288>
  45d334:	e1a0100a 	mov	r1, sl
  45d338:	e1a00006 	mov	r0, r6
  45d33c:	e58d8034 	str	r8, [sp, #52]
  45d340:	e30f9a58 	movw	r9, #64088	; 0xfa58
  45d344:	e7943003 	ldr	r3, [r4, r3]
  45d348:	e34f9fff 	movt	r9, #65535	; 0xffff
  45d34c:	e5933000 	ldr	r3, [r3]
  45d350:	e58d303c 	str	r3, [sp, #60]
  45d354:	ebffd45b 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45d358:	e3a03002 	mov	r3, #2	; 0x2
  45d35c:	e58d3034 	str	r3, [sp, #52]
  45d360:	e59f3168 	ldr	r3, [pc, #360]	; 45d4d0 <_ZN8Tracking13sampleAndSaveEv+0x28c>
  45d364:	e1a0100a 	mov	r1, sl
  45d368:	e1a00006 	mov	r0, r6
  45d36c:	e7943003 	ldr	r3, [r4, r3]
  45d370:	e5933000 	ldr	r3, [r3]
  45d374:	e58d303c 	str	r3, [sp, #60]
  45d378:	ebffd452 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45d37c:	e3a03005 	mov	r3, #5	; 0x5
  45d380:	e58d3034 	str	r3, [sp, #52]
  45d384:	e59f3148 	ldr	r3, [pc, #328]	; 45d4d4 <_ZN8Tracking13sampleAndSaveEv+0x290>
  45d388:	e1a0100a 	mov	r1, sl
  45d38c:	e1a00006 	mov	r0, r6
  45d390:	e7943003 	ldr	r3, [r4, r3]
  45d394:	e5933000 	ldr	r3, [r3]
  45d398:	e58d303c 	str	r3, [sp, #60]
  45d39c:	ebffd449 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45d3a0:	e3a03003 	mov	r3, #3	; 0x3
  45d3a4:	e58d301c 	str	r3, [sp, #28]
  45d3a8:	e59f3128 	ldr	r3, [pc, #296]	; 45d4d8 <_ZN8Tracking13sampleAndSaveEv+0x294>
  45d3ac:	e59f2128 	ldr	r2, [pc, #296]	; 45d4dc <_ZN8Tracking13sampleAndSaveEv+0x298>
  45d3b0:	e7943003 	ldr	r3, [r4, r3]
  45d3b4:	e7942002 	ldr	r2, [r4, r2]
  45d3b8:	e5931000 	ldr	r1, [r3]
  45d3bc:	e2822008 	add	r2, r2, #8	; 0x8
  45d3c0:	e58d3004 	str	r3, [sp, #4]
  45d3c4:	e58d2018 	str	r2, [sp, #24]
  45d3c8:	e791200b 	ldr	r2, [r1, fp]
  45d3cc:	e592201c 	ldr	r2, [r2, #28]
  45d3d0:	e1a00002 	mov	r0, r2
  45d3d4:	e5922000 	ldr	r2, [r2]
  45d3d8:	e1a0e00f 	mov	lr, pc
  45d3dc:	e592f010 	ldr	pc, [r2, #16]
  45d3e0:	e28d2020 	add	r2, sp, #32	; 0x20
  45d3e4:	e2422008 	sub	r2, r2, #8	; 0x8
  45d3e8:	e28dee5d 	add	lr, sp, #1488	; 0x5d0
  45d3ec:	e1a01002 	mov	r1, r2
  45d3f0:	e58d2000 	str	r2, [sp]
  45d3f4:	ee050a90 	fmsr	s11, r0
  45d3f8:	eeb87b65 	fuitod	d7, s11
  45d3fc:	e1a00006 	mov	r0, r6
  45d400:	ec532b17 	vmov	r2, r3, d7
  45d404:	e18e20f9 	strd	r2, [lr, r9]
  45d408:	ebffd42e 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45d40c:	e59d2004 	ldr	r2, [sp, #4]
  45d410:	e3a01004 	mov	r1, #4	; 0x4
  45d414:	e58d101c 	str	r1, [sp, #28]
  45d418:	e5923000 	ldr	r3, [r2]
  45d41c:	e793300b 	ldr	r3, [r3, fp]
  45d420:	e593301c 	ldr	r3, [r3, #28]
  45d424:	e1a00003 	mov	r0, r3
  45d428:	e5933000 	ldr	r3, [r3]
  45d42c:	e1a0e00f 	mov	lr, pc
  45d430:	e593f010 	ldr	pc, [r3, #16]
  45d434:	e59f30a4 	ldr	r3, [pc, #164]	; 45d4e0 <_ZN8Tracking13sampleAndSaveEv+0x29c>
  45d438:	e28dee5d 	add	lr, sp, #1488	; 0x5d0
  45d43c:	e59d1000 	ldr	r1, [sp]
  45d440:	e7943003 	ldr	r3, [r4, r3]
  45d444:	ed937b00 	vldr	d7, [r3]
  45d448:	ee050a90 	fmsr	s11, r0
  45d44c:	eeb86b65 	fuitod	d6, s11
  45d450:	e1a00006 	mov	r0, r6
  45d454:	ee367b47 	fsubd	d7, d6, d7
  45d458:	ec532b17 	vmov	r2, r3, d7
  45d45c:	e18e20f9 	strd	r2, [lr, r9]
  45d460:	ebffd418 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45d464:	e1a0100a 	mov	r1, sl
  45d468:	e1a00006 	mov	r0, r6
  45d46c:	e3003bad 	movw	r3, #2989	; 0xbad
  45d470:	e58d3034 	str	r3, [sp, #52]
  45d474:	ebffd413 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45d478:	e59dc014 	ldr	ip, [sp, #20]
  45d47c:	e1a00006 	mov	r0, r6
  45d480:	e1a0100c 	mov	r1, ip
  45d484:	ebffd40d 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  45d488:	e1a00007 	mov	r0, r7
  45d48c:	eb036241 	bl	535d98 <_ZN10FileStream5CloseEv>
  45d490:	e59f204c 	ldr	r2, [pc, #76]	; 45d4e4 <_ZN8Tracking13sampleAndSaveEv+0x2a0>
  45d494:	e59f304c 	ldr	r3, [pc, #76]	; 45d4e8 <_ZN8Tracking13sampleAndSaveEv+0x2a4>
  45d498:	e7942002 	ldr	r2, [r4, r2]
  45d49c:	e7943003 	ldr	r3, [r4, r3]
  45d4a0:	e2822008 	add	r2, r2, #8	; 0x8
  45d4a4:	e58d2030 	str	r2, [sp, #48]
  45d4a8:	e2833008 	add	r3, r3, #8	; 0x8
  45d4ac:	e58d2018 	str	r2, [sp, #24]
  45d4b0:	e58d3040 	str	r3, [sp, #64]
  45d4b4:	eaffff82 	b	45d2c4 <_ZN8Tracking13sampleAndSaveEv+0x80>
  45d4b8:	ebfc4d5b 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  45d4bc:	00a28250 	.word	0x00a28250
  45d4c0:	00004038 	.word	0x00004038
  45d4c4:	008da6a4 	.word	0x008da6a4
  45d4c8:	000009d8 	.word	0x000009d8
  45d4cc:	000036dc 	.word	0x000036dc
  45d4d0:	00001304 	.word	0x00001304
  45d4d4:	00002c18 	.word	0x00002c18
  45d4d8:	000047e0 	.word	0x000047e0
  45d4dc:	000033b8 	.word	0x000033b8
  45d4e0:	00001440 	.word	0x00001440
  45d4e4:	00003e40 	.word	0x00003e40
  45d4e8:	00003058 	.word	0x00003058

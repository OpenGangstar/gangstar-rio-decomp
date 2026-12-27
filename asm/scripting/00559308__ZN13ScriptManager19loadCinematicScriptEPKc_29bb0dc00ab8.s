/* _ZN13ScriptManager19loadCinematicScriptEPKc
 * ScriptManager::loadCinematicScript(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12087
 * Address: 0x00559308  Size: 0x210
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 12087
 * Status: analysis listing
 */

00559308 <_ZN13ScriptManager19loadCinematicScriptEPKc>:
  559308:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  55930c:	e59f61f4 	ldr	r6, [pc, #500]	; 559508 <_ZN13ScriptManager19loadCinematicScriptEPKc+0x200>
  559310:	e59f81f4 	ldr	r8, [pc, #500]	; 55950c <_ZN13ScriptManager19loadCinematicScriptEPKc+0x204>
  559314:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  559318:	e08f6006 	add	r6, pc, r6
  55931c:	e24dd004 	sub	sp, sp, #4	; 0x4
  559320:	e590c550 	ldr	ip, [r0, #1360]
  559324:	e1a04000 	mov	r4, r0
  559328:	e7963008 	ldr	r3, [r6, r8]
  55932c:	e28da020 	add	sl, sp, #32	; 0x20
  559330:	e590e55c 	ldr	lr, [r0, #1372]
  559334:	e24a7004 	sub	r7, sl, #4	; 0x4
  559338:	e28d5010 	add	r5, sp, #16	; 0x10
  55933c:	e3a02001 	mov	r2, #1	; 0x1
  559340:	e5933000 	ldr	r3, [r3]
  559344:	e1a00007 	mov	r0, r7
  559348:	e584c554 	str	ip, [r4, #1364]
  55934c:	e2455008 	sub	r5, r5, #8	; 0x8
  559350:	e584e560 	str	lr, [r4, #1376]
  559354:	e1a09001 	mov	r9, r1
  559358:	e58d343c 	str	r3, [sp, #1084]
  55935c:	ebff73b5 	bl	536238 <_ZN9ResStreamC1EPKci>
  559360:	e1a01007 	mov	r1, r7
  559364:	e3a02000 	mov	r2, #0	; 0x0
  559368:	e1a00005 	mov	r0, r5
  55936c:	ebff6fbe 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  559370:	e5dd3020 	ldrb	r3, [sp, #32]
  559374:	e3530000 	cmp	r3, #0	; 0x0
  559378:	0a000042 	beq	559488 <_ZN13ScriptManager19loadCinematicScriptEPKc+0x180>
  55937c:	e1a00005 	mov	r0, r5
  559380:	ebff7018 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  559384:	e5941554 	ldr	r1, [r4, #1364]
  559388:	e594b550 	ldr	fp, [r4, #1360]
  55938c:	e3a03000 	mov	r3, #0	; 0x0
  559390:	e58d3018 	str	r3, [sp, #24]
  559394:	e06b2001 	rsb	r2, fp, r1
  559398:	e1a02142 	asr	r2, r2, #2
  55939c:	e1500002 	cmp	r0, r2
  5593a0:	3a00004c 	bcc	5594d8 <_ZN13ScriptManager19loadCinematicScriptEPKc+0x1d0>
  5593a4:	e0622000 	rsb	r2, r2, r0
  5593a8:	e24a3008 	sub	r3, sl, #8	; 0x8
  5593ac:	e2840e55 	add	r0, r4, #1360	; 0x550
  5593b0:	ebfbea1c 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  5593b4:	e5940554 	ldr	r0, [r4, #1364]
  5593b8:	e594b550 	ldr	fp, [r4, #1360]
  5593bc:	e06b0000 	rsb	r0, fp, r0
  5593c0:	e1b00120 	lsrs	r0, r0, #2
  5593c4:	13a03000 	movne	r3, #0	; 0x0
  5593c8:	11a09003 	movne	r9, r3
  5593cc:	0a00000b 	beq	559400 <_ZN13ScriptManager19loadCinematicScriptEPKc+0xf8>
  5593d0:	e1a00005 	mov	r0, r5
  5593d4:	e58d3004 	str	r3, [sp, #4]
  5593d8:	ebff7002 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  5593dc:	e59d3004 	ldr	r3, [sp, #4]
  5593e0:	e2899001 	add	r9, r9, #1	; 0x1
  5593e4:	e78b0103 	str	r0, [fp, r3, lsl #2]
  5593e8:	e1a03009 	mov	r3, r9
  5593ec:	e594b550 	ldr	fp, [r4, #1360]
  5593f0:	e5942554 	ldr	r2, [r4, #1364]
  5593f4:	e06b2002 	rsb	r2, fp, r2
  5593f8:	e1590142 	cmp	r9, r2, asr #2
  5593fc:	3afffff3 	bcc	5593d0 <_ZN13ScriptManager19loadCinematicScriptEPKc+0xc8>
  559400:	e1a00005 	mov	r0, r5
  559404:	ebff6ff7 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  559408:	e5941560 	ldr	r1, [r4, #1376]
  55940c:	e594955c 	ldr	r9, [r4, #1372]
  559410:	e3a02000 	mov	r2, #0	; 0x0
  559414:	e58d2018 	str	r2, [sp, #24]
  559418:	e0692001 	rsb	r2, r9, r1
  55941c:	e1a02142 	asr	r2, r2, #2
  559420:	e1500002 	cmp	r0, r2
  559424:	e1a03000 	mov	r3, r0
  559428:	2a00002d 	bcs	5594e4 <_ZN13ScriptManager19loadCinematicScriptEPKc+0x1dc>
  55942c:	e0893100 	add	r3, r9, r0, lsl #2
  559430:	e5843560 	str	r3, [r4, #1376]
  559434:	e0693003 	rsb	r3, r9, r3
  559438:	e1b03123 	lsrs	r3, r3, #2
  55943c:	13a0b000 	movne	fp, #0	; 0x0
  559440:	11a0a00b 	movne	sl, fp
  559444:	0a000009 	beq	559470 <_ZN13ScriptManager19loadCinematicScriptEPKc+0x168>
  559448:	e1a00005 	mov	r0, r5
  55944c:	e28aa001 	add	sl, sl, #1	; 0x1
  559450:	ebff6fe4 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  559454:	e789010b 	str	r0, [r9, fp, lsl #2]
  559458:	e1a0b00a 	mov	fp, sl
  55945c:	e594955c 	ldr	r9, [r4, #1372]
  559460:	e5943560 	ldr	r3, [r4, #1376]
  559464:	e0693003 	rsb	r3, r9, r3
  559468:	e15a0143 	cmp	sl, r3, asr #2
  55946c:	3afffff5 	bcc	559448 <_ZN13ScriptManager19loadCinematicScriptEPKc+0x140>
  559470:	e1a00005 	mov	r0, r5
  559474:	e3a04001 	mov	r4, #1	; 0x1
  559478:	ebff73d1 	bl	5363c4 <_ZN6Stream5CloseEv>
  55947c:	e1a00007 	mov	r0, r7
  559480:	ebff64ad 	bl	53273c <_ZN12BufferStream5CloseEv>
  559484:	ea000004 	b	55949c <_ZN13ScriptManager19loadCinematicScriptEPKc+0x194>
  559488:	e59f0080 	ldr	r0, [pc, #128]	; 559510 <_ZN13ScriptManager19loadCinematicScriptEPKc+0x208>
  55948c:	e1a01009 	mov	r1, r9
  559490:	e1a04003 	mov	r4, r3
  559494:	e08f0000 	add	r0, pc, r0
  559498:	eb0eae9a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  55949c:	e59f3070 	ldr	r3, [pc, #112]	; 559514 <_ZN13ScriptManager19loadCinematicScriptEPKc+0x20c>
  5594a0:	e1a00007 	mov	r0, r7
  5594a4:	e7963003 	ldr	r3, [r6, r3]
  5594a8:	e2833008 	add	r3, r3, #8	; 0x8
  5594ac:	e58d3008 	str	r3, [sp, #8]
  5594b0:	ebff7393 	bl	536304 <_ZN9ResStreamD1Ev>
  5594b4:	e7963008 	ldr	r3, [r6, r8]
  5594b8:	e59d243c 	ldr	r2, [sp, #1084]
  5594bc:	e1a00004 	mov	r0, r4
  5594c0:	e5933000 	ldr	r3, [r3]
  5594c4:	e1520003 	cmp	r2, r3
  5594c8:	1a00000d 	bne	559504 <_ZN13ScriptManager19loadCinematicScriptEPKc+0x1fc>
  5594cc:	e28dd044 	add	sp, sp, #68	; 0x44
  5594d0:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5594d4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5594d8:	e08b0100 	add	r0, fp, r0, lsl #2
  5594dc:	e5840554 	str	r0, [r4, #1364]
  5594e0:	eaffffb5 	b	5593bc <_ZN13ScriptManager19loadCinematicScriptEPKc+0xb4>
  5594e4:	e2840e55 	add	r0, r4, #1360	; 0x550
  5594e8:	e0622003 	rsb	r2, r2, r3
  5594ec:	e280000c 	add	r0, r0, #12	; 0xc
  5594f0:	e24a3008 	sub	r3, sl, #8	; 0x8
  5594f4:	ebfbe9cb 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  5594f8:	e5943560 	ldr	r3, [r4, #1376]
  5594fc:	e594955c 	ldr	r9, [r4, #1372]
  559500:	eaffffcb 	b	559434 <_ZN13ScriptManager19loadCinematicScriptEPKc+0x12c>
  559504:	ebf85d48 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  559508:	0092c18c 	.word	0x0092c18c
  55950c:	00004038 	.word	0x00004038
  559510:	007f2a50 	.word	0x007f2a50
  559514:	00003058 	.word	0x00003058

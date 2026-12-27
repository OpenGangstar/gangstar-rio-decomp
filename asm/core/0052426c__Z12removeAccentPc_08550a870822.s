/* _Z12removeAccentPc
 * removeAccent(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19015
 * Address: 0x0052426c  Size: 0x2dc
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:removeAccent
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19015
 * Status: analysis listing
 */

0052426c <_Z12removeAccentPc>:
  52426c:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  524270:	e5d03000 	ldrb	r3, [r0]
  524274:	e1a05000 	mov	r5, r0
  524278:	e3530000 	cmp	r3, #0	; 0x0
  52427c:	0a000017 	beq	5242e0 <_Z12removeAccentPc+0x74>
  524280:	e5d02001 	ldrb	r2, [r0, #1]
  524284:	e2807001 	add	r7, r0, #1	; 0x1
  524288:	e3520000 	cmp	r2, #0	; 0x0
  52428c:	0a000013 	beq	5242e0 <_Z12removeAccentPc+0x74>
  524290:	e3a08000 	mov	r8, #0	; 0x0
  524294:	e6ef1073 	uxtb	r1, r3
  524298:	e1a06000 	mov	r6, r0
  52429c:	e1a04008 	mov	r4, r8
  5242a0:	e3a0b045 	mov	fp, #69	; 0x45
  5242a4:	ea000003 	b	5242b8 <_Z12removeAccentPc+0x4c>
  5242a8:	e5f72001 	ldrb	r2, [r7, #1]!
  5242ac:	e3520000 	cmp	r2, #0	; 0x0
  5242b0:	0a00000a 	beq	5242e0 <_Z12removeAccentPc+0x74>
  5242b4:	e6ef1073 	uxtb	r1, r3
  5242b8:	e35100c3 	cmp	r1, #195	; 0xc3
  5242bc:	0a000009 	beq	5242e8 <_Z12removeAccentPc+0x7c>
  5242c0:	e35300c3 	cmp	r3, #195	; 0xc3
  5242c4:	0a00000c 	beq	5242fc <_Z12removeAccentPc+0x90>
  5242c8:	e2844001 	add	r4, r4, #1	; 0x1
  5242cc:	e1a06007 	mov	r6, r7
  5242d0:	e1a08004 	mov	r8, r4
  5242d4:	e7d53004 	ldrb	r3, [r5, r4]
  5242d8:	e3530000 	cmp	r3, #0	; 0x0
  5242dc:	1afffff1 	bne	5242a8 <_Z12removeAccentPc+0x3c>
  5242e0:	e1a00005 	mov	r0, r5
  5242e4:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5242e8:	e3520082 	cmp	r2, #130	; 0x82
  5242ec:	0a000022 	beq	52437c <_Z12removeAccentPc+0x110>
  5242f0:	e5d63000 	ldrb	r3, [r6]
  5242f4:	e35300c3 	cmp	r3, #195	; 0xc3
  5242f8:	1afffff2 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  5242fc:	e288a001 	add	sl, r8, #1	; 0x1
  524300:	e085900a 	add	r9, r5, sl
  524304:	e19530da 	ldrsb	r3, [r5, sl]
  524308:	e3730080 	cmn	r3, #128	; 0x80
  52430c:	0a000082 	beq	52451c <_Z12removeAccentPc+0x2b0>
  524310:	e3730077 	cmn	r3, #119	; 0x77
  524314:	0a000076 	beq	5244f4 <_Z12removeAccentPc+0x288>
  524318:	e3730078 	cmn	r3, #120	; 0x78
  52431c:	0a00006a 	beq	5244cc <_Z12removeAccentPc+0x260>
  524320:	e3730075 	cmn	r3, #117	; 0x75
  524324:	0a00005e 	beq	5244a4 <_Z12removeAccentPc+0x238>
  524328:	e3730076 	cmn	r3, #118	; 0x76
  52432c:	0a000052 	beq	52447c <_Z12removeAccentPc+0x210>
  524330:	e3730072 	cmn	r3, #114	; 0x72
  524334:	0a000045 	beq	524450 <_Z12removeAccentPc+0x1e4>
  524338:	e3730071 	cmn	r3, #113	; 0x71
  52433c:	0a000038 	beq	524424 <_Z12removeAccentPc+0x1b8>
  524340:	e373006c 	cmn	r3, #108	; 0x6c
  524344:	0a00002b 	beq	5243f8 <_Z12removeAccentPc+0x18c>
  524348:	e3730067 	cmn	r3, #103	; 0x67
  52434c:	0a00001e 	beq	5243cc <_Z12removeAccentPc+0x160>
  524350:	e3730065 	cmn	r3, #101	; 0x65
  524354:	0a000011 	beq	5243a0 <_Z12removeAccentPc+0x134>
  524358:	e3730079 	cmn	r3, #121	; 0x79
  52435c:	1affffd9 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  524360:	e2881002 	add	r1, r8, #2	; 0x2
  524364:	e3a03043 	mov	r3, #67	; 0x43
  524368:	e1a00009 	mov	r0, r9
  52436c:	e5c63000 	strb	r3, [r6]
  524370:	e0851001 	add	r1, r5, r1
  524374:	ebf93233 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  524378:	eaffffd2 	b	5242c8 <_Z12removeAccentPc+0x5c>
  52437c:	e2880001 	add	r0, r8, #1	; 0x1
  524380:	e2881002 	add	r1, r8, #2	; 0x2
  524384:	e3a03041 	mov	r3, #65	; 0x41
  524388:	e0850000 	add	r0, r5, r0
  52438c:	e5c63000 	strb	r3, [r6]
  524390:	e0851001 	add	r1, r5, r1
  524394:	ebf9322b 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  524398:	e5d63000 	ldrb	r3, [r6]
  52439c:	eaffffd4 	b	5242f4 <_Z12removeAccentPc+0x88>
  5243a0:	e2881002 	add	r1, r8, #2	; 0x2
  5243a4:	e3a03055 	mov	r3, #85	; 0x55
  5243a8:	e0851001 	add	r1, r5, r1
  5243ac:	e5c63000 	strb	r3, [r6]
  5243b0:	e1a00009 	mov	r0, r9
  5243b4:	ebf93223 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  5243b8:	e1d630d0 	ldrsb	r3, [r6]
  5243bc:	e373003d 	cmn	r3, #61	; 0x3d
  5243c0:	1affffc0 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  5243c4:	e19530da 	ldrsb	r3, [r5, sl]
  5243c8:	eaffffe2 	b	524358 <_Z12removeAccentPc+0xec>
  5243cc:	e2881002 	add	r1, r8, #2	; 0x2
  5243d0:	e3a03055 	mov	r3, #85	; 0x55
  5243d4:	e0851001 	add	r1, r5, r1
  5243d8:	e5c63000 	strb	r3, [r6]
  5243dc:	e1a00009 	mov	r0, r9
  5243e0:	ebf93218 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  5243e4:	e1d630d0 	ldrsb	r3, [r6]
  5243e8:	e373003d 	cmn	r3, #61	; 0x3d
  5243ec:	1affffb5 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  5243f0:	e19530da 	ldrsb	r3, [r5, sl]
  5243f4:	eaffffd5 	b	524350 <_Z12removeAccentPc+0xe4>
  5243f8:	e2881002 	add	r1, r8, #2	; 0x2
  5243fc:	e3a0304f 	mov	r3, #79	; 0x4f
  524400:	e0851001 	add	r1, r5, r1
  524404:	e5c63000 	strb	r3, [r6]
  524408:	e1a00009 	mov	r0, r9
  52440c:	ebf9320d 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  524410:	e1d630d0 	ldrsb	r3, [r6]
  524414:	e373003d 	cmn	r3, #61	; 0x3d
  524418:	1affffaa 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  52441c:	e19530da 	ldrsb	r3, [r5, sl]
  524420:	eaffffc8 	b	524348 <_Z12removeAccentPc+0xdc>
  524424:	e2881002 	add	r1, r8, #2	; 0x2
  524428:	e3a03049 	mov	r3, #73	; 0x49
  52442c:	e0851001 	add	r1, r5, r1
  524430:	e5c63000 	strb	r3, [r6]
  524434:	e1a00009 	mov	r0, r9
  524438:	ebf93202 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  52443c:	e1d630d0 	ldrsb	r3, [r6]
  524440:	e373003d 	cmn	r3, #61	; 0x3d
  524444:	1affff9f 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  524448:	e19530da 	ldrsb	r3, [r5, sl]
  52444c:	eaffffbb 	b	524340 <_Z12removeAccentPc+0xd4>
  524450:	e2881002 	add	r1, r8, #2	; 0x2
  524454:	e3a03049 	mov	r3, #73	; 0x49
  524458:	e0851001 	add	r1, r5, r1
  52445c:	e5c63000 	strb	r3, [r6]
  524460:	e1a00009 	mov	r0, r9
  524464:	ebf931f7 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  524468:	e1d630d0 	ldrsb	r3, [r6]
  52446c:	e373003d 	cmn	r3, #61	; 0x3d
  524470:	1affff94 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  524474:	e19530da 	ldrsb	r3, [r5, sl]
  524478:	eaffffae 	b	524338 <_Z12removeAccentPc+0xcc>
  52447c:	e2881002 	add	r1, r8, #2	; 0x2
  524480:	e5c6b000 	strb	fp, [r6]
  524484:	e0851001 	add	r1, r5, r1
  524488:	e1a00009 	mov	r0, r9
  52448c:	ebf931ed 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  524490:	e1d630d0 	ldrsb	r3, [r6]
  524494:	e373003d 	cmn	r3, #61	; 0x3d
  524498:	1affff8a 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  52449c:	e19530da 	ldrsb	r3, [r5, sl]
  5244a0:	eaffffa2 	b	524330 <_Z12removeAccentPc+0xc4>
  5244a4:	e2881002 	add	r1, r8, #2	; 0x2
  5244a8:	e5c6b000 	strb	fp, [r6]
  5244ac:	e0851001 	add	r1, r5, r1
  5244b0:	e1a00009 	mov	r0, r9
  5244b4:	ebf931e3 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  5244b8:	e1d630d0 	ldrsb	r3, [r6]
  5244bc:	e373003d 	cmn	r3, #61	; 0x3d
  5244c0:	1affff80 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  5244c4:	e19530da 	ldrsb	r3, [r5, sl]
  5244c8:	eaffff96 	b	524328 <_Z12removeAccentPc+0xbc>
  5244cc:	e2881002 	add	r1, r8, #2	; 0x2
  5244d0:	e5c6b000 	strb	fp, [r6]
  5244d4:	e0851001 	add	r1, r5, r1
  5244d8:	e1a00009 	mov	r0, r9
  5244dc:	ebf931d9 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  5244e0:	e1d630d0 	ldrsb	r3, [r6]
  5244e4:	e373003d 	cmn	r3, #61	; 0x3d
  5244e8:	1affff76 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  5244ec:	e19530da 	ldrsb	r3, [r5, sl]
  5244f0:	eaffff8a 	b	524320 <_Z12removeAccentPc+0xb4>
  5244f4:	e2881002 	add	r1, r8, #2	; 0x2
  5244f8:	e5c6b000 	strb	fp, [r6]
  5244fc:	e0851001 	add	r1, r5, r1
  524500:	e1a00009 	mov	r0, r9
  524504:	ebf931cf 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  524508:	e1d630d0 	ldrsb	r3, [r6]
  52450c:	e373003d 	cmn	r3, #61	; 0x3d
  524510:	1affff6c 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  524514:	e19530da 	ldrsb	r3, [r5, sl]
  524518:	eaffff7e 	b	524318 <_Z12removeAccentPc+0xac>
  52451c:	e2881002 	add	r1, r8, #2	; 0x2
  524520:	e3a03041 	mov	r3, #65	; 0x41
  524524:	e0851001 	add	r1, r5, r1
  524528:	e5c63000 	strb	r3, [r6]
  52452c:	e1a00009 	mov	r0, r9
  524530:	ebf931c4 	bl	370c48 <_ZN3glf11GlobalsBaseD1Ev-0x900>
  524534:	e1d630d0 	ldrsb	r3, [r6]
  524538:	e373003d 	cmn	r3, #61	; 0x3d
  52453c:	1affff61 	bne	5242c8 <_Z12removeAccentPc+0x5c>
  524540:	e19530da 	ldrsb	r3, [r5, sl]
  524544:	eaffff71 	b	524310 <_Z12removeAccentPc+0xa4>

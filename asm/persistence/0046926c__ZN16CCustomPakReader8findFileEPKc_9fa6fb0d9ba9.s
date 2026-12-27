/* _ZN16CCustomPakReader8findFileEPKc
 * CCustomPakReader::findFile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8456
 * Address: 0x0046926c  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomPakReader; source candidate from embedded path
 * Source file candidate: CCustomPakReader.cpp
 * Section: .text
 * Alias symbol indices: 8456
 * Status: analysis listing
 */

0046926c <_ZN16CCustomPakReader8findFileEPKc>:
  46926c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  469270:	e2514000 	subs	r4, r1, #0	; 0x0
  469274:	e24dd00c 	sub	sp, sp, #12	; 0xc
  469278:	e1a06000 	mov	r6, r0
  46927c:	03e0a000 	mvneq	sl, #0	; 0x0
  469280:	0a000036 	beq	469360 <_ZN16CCustomPakReader8findFileEPKc+0xf4>
  469284:	e1a00004 	mov	r0, r4
  469288:	ebfc1cb5 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  46928c:	e5d6802c 	ldrb	r8, [r6, #44]
  469290:	e3580000 	cmp	r8, #0	; 0x0
  469294:	01a07004 	moveq	r7, r4
  469298:	e1a05000 	mov	r5, r0
  46929c:	1a000047 	bne	4693c0 <_ZN16CCustomPakReader8findFileEPKc+0x154>
  4692a0:	e5d6302d 	ldrb	r3, [r6, #45]
  4692a4:	e3530000 	cmp	r3, #0	; 0x0
  4692a8:	1a00002f 	bne	46936c <_ZN16CCustomPakReader8findFileEPKc+0x100>
  4692ac:	e5969024 	ldr	r9, [r6, #36]
  4692b0:	e596a020 	ldr	sl, [r6, #32]
  4692b4:	e15a0009 	cmp	sl, r9
  4692b8:	0a000023 	beq	46934c <_ZN16CCustomPakReader8findFileEPKc+0xe0>
  4692bc:	e06a5009 	rsb	r5, sl, r9
  4692c0:	e1a0b00a 	mov	fp, sl
  4692c4:	e1a05245 	asr	r5, r5, #4
  4692c8:	e3550000 	cmp	r5, #0	; 0x0
  4692cc:	ca000003 	bgt	4692e0 <_ZN16CCustomPakReader8findFileEPKc+0x74>
  4692d0:	ea00000e 	b	469310 <_ZN16CCustomPakReader8findFileEPKc+0xa4>
  4692d4:	e3540000 	cmp	r4, #0	; 0x0
  4692d8:	e1a05004 	mov	r5, r4
  4692dc:	0a00000b 	beq	469310 <_ZN16CCustomPakReader8findFileEPKc+0xa4>
  4692e0:	e1a040c5 	asr	r4, r5, #1
  4692e4:	e1a01007 	mov	r1, r7
  4692e8:	e08a6204 	add	r6, sl, r4, lsl #4
  4692ec:	e5960008 	ldr	r0, [r6, #8]
  4692f0:	ebfc1dd0 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  4692f4:	e3500000 	cmp	r0, #0	; 0x0
  4692f8:	aafffff5 	bge	4692d4 <_ZN16CCustomPakReader8findFileEPKc+0x68>
  4692fc:	e2455001 	sub	r5, r5, #1	; 0x1
  469300:	e286a010 	add	sl, r6, #16	; 0x10
  469304:	e0645005 	rsb	r5, r4, r5
  469308:	e3550000 	cmp	r5, #0	; 0x0
  46930c:	cafffff3 	bgt	4692e0 <_ZN16CCustomPakReader8findFileEPKc+0x74>
  469310:	e159000a 	cmp	r9, sl
  469314:	0a00000c 	beq	46934c <_ZN16CCustomPakReader8findFileEPKc+0xe0>
  469318:	e59a4008 	ldr	r4, [sl, #8]
  46931c:	e1a01007 	mov	r1, r7
  469320:	e1a00004 	mov	r0, r4
  469324:	ebfc1dc3 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  469328:	e3500000 	cmp	r0, #0	; 0x0
  46932c:	ba000006 	blt	46934c <_ZN16CCustomPakReader8findFileEPKc+0xe0>
  469330:	e1a00007 	mov	r0, r7
  469334:	e1a01004 	mov	r1, r4
  469338:	ebfc1dbe 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  46933c:	e3500000 	cmp	r0, #0	; 0x0
  469340:	a06ba00a 	rsbge	sl, fp, sl
  469344:	a1a0a24a 	asrge	sl, sl, #4
  469348:	aa000000 	bge	469350 <_ZN16CCustomPakReader8findFileEPKc+0xe4>
  46934c:	e3e0a000 	mvn	sl, #0	; 0x0
  469350:	e3580000 	cmp	r8, #0	; 0x0
  469354:	0a000001 	beq	469360 <_ZN16CCustomPakReader8findFileEPKc+0xf4>
  469358:	e1a00008 	mov	r0, r8
  46935c:	ebfc8cc2 	bl	38c66c <_ZdaPv>
  469360:	e1a0000a 	mov	r0, sl
  469364:	e28dd00c 	add	sp, sp, #12	; 0xc
  469368:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46936c:	e3580000 	cmp	r8, #0	; 0x0
  469370:	11a04008 	movne	r4, r8
  469374:	e0847005 	add	r7, r4, r5
  469378:	e19430d5 	ldrsb	r3, [r4, r5]
  46937c:	e353005c 	cmp	r3, #92	; 0x5c
  469380:	1353002f 	cmpne	r3, #47	; 0x2f
  469384:	0a00000a 	beq	4693b4 <_ZN16CCustomPakReader8findFileEPKc+0x148>
  469388:	e1540007 	cmp	r4, r7
  46938c:	1a000002 	bne	46939c <_ZN16CCustomPakReader8findFileEPKc+0x130>
  469390:	eaffffc5 	b	4692ac <_ZN16CCustomPakReader8findFileEPKc+0x40>
  469394:	e1530004 	cmp	r3, r4
  469398:	0a000021 	beq	469424 <_ZN16CCustomPakReader8findFileEPKc+0x1b8>
  46939c:	e1a03007 	mov	r3, r7
  4693a0:	e17320d1 	ldrsb	r2, [r3, #-1]!
  4693a4:	e352005c 	cmp	r2, #92	; 0x5c
  4693a8:	1352002f 	cmpne	r2, #47	; 0x2f
  4693ac:	e1a07003 	mov	r7, r3
  4693b0:	1afffff7 	bne	469394 <_ZN16CCustomPakReader8findFileEPKc+0x128>
  4693b4:	e1540007 	cmp	r4, r7
  4693b8:	12877001 	addne	r7, r7, #1	; 0x1
  4693bc:	eaffffba 	b	4692ac <_ZN16CCustomPakReader8findFileEPKc+0x40>
  4693c0:	e59f3064 	ldr	r3, [pc, #100]	; 46942c <_ZN16CCustomPakReader8findFileEPKc+0x1c0>
  4693c4:	e3a01000 	mov	r1, #0	; 0x0
  4693c8:	e2800001 	add	r0, r0, #1	; 0x1
  4693cc:	e1a02001 	mov	r2, r1
  4693d0:	e08f3003 	add	r3, pc, r3
  4693d4:	e3a0c0cd 	mov	ip, #205	; 0xcd
  4693d8:	e58dc000 	str	ip, [sp]
  4693dc:	ebfc8c9b 	bl	38c650 <_ZnajiiPKci>
  4693e0:	e3550000 	cmp	r5, #0	; 0x0
  4693e4:	e1a08000 	mov	r8, r0
  4693e8:	ba00000b 	blt	46941c <_ZN16CCustomPakReader8findFileEPKc+0x1b0>
  4693ec:	e3a03000 	mov	r3, #0	; 0x0
  4693f0:	e7d41003 	ldrb	r1, [r4, r3]
  4693f4:	e6ef2071 	uxtb	r2, r1
  4693f8:	e242c041 	sub	ip, r2, #65	; 0x41
  4693fc:	e2822020 	add	r2, r2, #32	; 0x20
  469400:	e6efc07c 	uxtb	ip, ip
  469404:	e35c0019 	cmp	ip, #25	; 0x19
  469408:	97c02003 	strbls	r2, [r0, r3]
  46940c:	87c01003 	strbhi	r1, [r0, r3]
  469410:	e2833001 	add	r3, r3, #1	; 0x1
  469414:	e1550003 	cmp	r5, r3
  469418:	aafffff4 	bge	4693f0 <_ZN16CCustomPakReader8findFileEPKc+0x184>
  46941c:	e1a07000 	mov	r7, r0
  469420:	eaffff9e 	b	4692a0 <_ZN16CCustomPakReader8findFileEPKc+0x34>
  469424:	e1a07004 	mov	r7, r4
  469428:	eaffff9f 	b	4692ac <_ZN16CCustomPakReader8findFileEPKc+0x40>
  46942c:	008ce950 	.word	0x008ce950

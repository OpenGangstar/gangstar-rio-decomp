/* _ZN13VirtualButton12processTouchEl
 * VirtualButton::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32579
 * Address: 0x0043c1f0  Size: 0x17c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32579
 * Status: analysis listing
 */

0043c1f0 <_ZN13VirtualButton12processTouchEl>:
  43c1f0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43c1f4:	e59f415c 	ldr	r4, [pc, #348]	; 43c358 <_ZN13VirtualButton12processTouchEl+0x168>
  43c1f8:	e59f315c 	ldr	r3, [pc, #348]	; 43c35c <_ZN13VirtualButton12processTouchEl+0x16c>
  43c1fc:	e24dd034 	sub	sp, sp, #52	; 0x34
  43c200:	e08f4004 	add	r4, pc, r4
  43c204:	e1a05000 	mov	r5, r0
  43c208:	e7943003 	ldr	r3, [r4, r3]
  43c20c:	e5930000 	ldr	r0, [r3]
  43c210:	ebfd55c6 	bl	391930 <_ZN11Application18getPowerAConnectedEv>
  43c214:	e3500000 	cmp	r0, #0	; 0x0
  43c218:	1a000004 	bne	43c230 <_ZN13VirtualButton12processTouchEl+0x40>
  43c21c:	e59f313c 	ldr	r3, [pc, #316]	; 43c360 <_ZN13VirtualButton12processTouchEl+0x170>
  43c220:	e7943003 	ldr	r3, [r4, r3]
  43c224:	e5d33000 	ldrb	r3, [r3]
  43c228:	e3530000 	cmp	r3, #0	; 0x0
  43c22c:	0a000003 	beq	43c240 <_ZN13VirtualButton12processTouchEl+0x50>
  43c230:	e5953068 	ldr	r3, [r5, #104]
  43c234:	e2433016 	sub	r3, r3, #22	; 0x16
  43c238:	e3530001 	cmp	r3, #1	; 0x1
  43c23c:	9a00001f 	bls	43c2c0 <_ZN13VirtualButton12processTouchEl+0xd0>
  43c240:	e5956024 	ldr	r6, [r5, #36]
  43c244:	e3160001 	tst	r6, #1	; 0x1
  43c248:	0a000016 	beq	43c2a8 <_ZN13VirtualButton12processTouchEl+0xb8>
  43c24c:	e2166002 	ands	r6, r6, #2	; 0x2
  43c250:	0a000025 	beq	43c2ec <_ZN13VirtualButton12processTouchEl+0xfc>
  43c254:	ebfd5214 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43c258:	e59f3104 	ldr	r3, [pc, #260]	; 43c364 <_ZN13VirtualButton12processTouchEl+0x174>
  43c25c:	e5952068 	ldr	r2, [r5, #104]
  43c260:	e28d1018 	add	r1, sp, #24	; 0x18
  43c264:	e3a0c00d 	mov	ip, #13	; 0xd
  43c268:	e58dc01c 	str	ip, [sp, #28]
  43c26c:	e7943003 	ldr	r3, [r4, r3]
  43c270:	e58d2024 	str	r2, [sp, #36]
  43c274:	e3a02001 	mov	r2, #1	; 0x1
  43c278:	e2833008 	add	r3, r3, #8	; 0x8
  43c27c:	e58d2020 	str	r2, [sp, #32]
  43c280:	e58d3018 	str	r3, [sp, #24]
  43c284:	e3e02000 	mvn	r2, #0	; 0x0
  43c288:	e3a03000 	mov	r3, #0	; 0x0
  43c28c:	e58d2028 	str	r2, [sp, #40]
  43c290:	e58d302c 	str	r3, [sp, #44]
  43c294:	eb063307 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43c298:	e59f30c8 	ldr	r3, [pc, #200]	; 43c368 <_ZN13VirtualButton12processTouchEl+0x178>
  43c29c:	e7943003 	ldr	r3, [r4, r3]
  43c2a0:	e2833008 	add	r3, r3, #8	; 0x8
  43c2a4:	e58d3018 	str	r3, [sp, #24]
  43c2a8:	e5953000 	ldr	r3, [r5]
  43c2ac:	e1a00005 	mov	r0, r5
  43c2b0:	e1a0e00f 	mov	lr, pc
  43c2b4:	e593f018 	ldr	pc, [r3, #24]
  43c2b8:	e3500000 	cmp	r0, #0	; 0x0
  43c2bc:	1a000001 	bne	43c2c8 <_ZN13VirtualButton12processTouchEl+0xd8>
  43c2c0:	e28dd034 	add	sp, sp, #52	; 0x34
  43c2c4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43c2c8:	e5953000 	ldr	r3, [r5]
  43c2cc:	e1a00005 	mov	r0, r5
  43c2d0:	e1a0e00f 	mov	lr, pc
  43c2d4:	e593f020 	ldr	pc, [r3, #32]
  43c2d8:	e3500000 	cmp	r0, #0	; 0x0
  43c2dc:	05953024 	ldreq	r3, [r5, #36]
  43c2e0:	03833002 	orreq	r3, r3, #2	; 0x2
  43c2e4:	05853024 	streq	r3, [r5, #36]
  43c2e8:	eafffff4 	b	43c2c0 <_ZN13VirtualButton12processTouchEl+0xd0>
  43c2ec:	ebfd51ee 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43c2f0:	e59f306c 	ldr	r3, [pc, #108]	; 43c364 <_ZN13VirtualButton12processTouchEl+0x174>
  43c2f4:	e595e068 	ldr	lr, [r5, #104]
  43c2f8:	e1a0100d 	mov	r1, sp
  43c2fc:	e595c06c 	ldr	ip, [r5, #108]
  43c300:	e3a0700d 	mov	r7, #13	; 0xd
  43c304:	e5952070 	ldr	r2, [r5, #112]
  43c308:	e7943003 	ldr	r3, [r4, r3]
  43c30c:	e58de00c 	str	lr, [sp, #12]
  43c310:	e2833008 	add	r3, r3, #8	; 0x8
  43c314:	e58dc010 	str	ip, [sp, #16]
  43c318:	e58d3000 	str	r3, [sp]
  43c31c:	e58d2014 	str	r2, [sp, #20]
  43c320:	e58d7004 	str	r7, [sp, #4]
  43c324:	e58d6008 	str	r6, [sp, #8]
  43c328:	eb0632e2 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43c32c:	e59f3034 	ldr	r3, [pc, #52]	; 43c368 <_ZN13VirtualButton12processTouchEl+0x178>
  43c330:	e1a00005 	mov	r0, r5
  43c334:	e7943003 	ldr	r3, [r4, r3]
  43c338:	e2833008 	add	r3, r3, #8	; 0x8
  43c33c:	e58d3000 	str	r3, [sp]
  43c340:	e5953000 	ldr	r3, [r5]
  43c344:	e1a0e00f 	mov	lr, pc
  43c348:	e593f018 	ldr	pc, [r3, #24]
  43c34c:	e3500000 	cmp	r0, #0	; 0x0
  43c350:	0affffda 	beq	43c2c0 <_ZN13VirtualButton12processTouchEl+0xd0>
  43c354:	eaffffdb 	b	43c2c8 <_ZN13VirtualButton12processTouchEl+0xd8>
  43c358:	00a492a4 	.word	0x00a492a4
  43c35c:	000047e0 	.word	0x000047e0
  43c360:	00003c28 	.word	0x00003c28
  43c364:	00001fc8 	.word	0x00001fc8
  43c368:	00000b74 	.word	0x00000b74

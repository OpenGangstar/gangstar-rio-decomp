/* _ZN18AchievementManager5clearEv
 * AchievementManager::clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17586
 * Address: 0x0045e25c  Size: 0x15c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17586
 * Status: analysis listing
 */

0045e25c <_ZN18AchievementManager5clearEv>:
  45e25c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  45e260:	e59f5140 	ldr	r5, [pc, #320]	; 45e3a8 <_ZN18AchievementManager5clearEv+0x14c>
  45e264:	e59f6140 	ldr	r6, [pc, #320]	; 45e3ac <_ZN18AchievementManager5clearEv+0x150>
  45e268:	e08f5005 	add	r5, pc, r5
  45e26c:	e7953006 	ldr	r3, [r5, r6]
  45e270:	e5933000 	ldr	r3, [r3]
  45e274:	e3530000 	cmp	r3, #0	; 0x0
  45e278:	0a000011 	beq	45e2c4 <_ZN18AchievementManager5clearEv+0x68>
  45e27c:	e5134004 	ldr	r4, [r3, #-4]
  45e280:	e0844184 	add	r4, r4, r4, lsl #3
  45e284:	e0834104 	add	r4, r3, r4, lsl #2
  45e288:	ea000008 	b	45e2b0 <_ZN18AchievementManager5clearEv+0x54>
  45e28c:	e2444024 	sub	r4, r4, #36	; 0x24
  45e290:	e5943018 	ldr	r3, [r4, #24]
  45e294:	e1530001 	cmp	r3, r1
  45e298:	e1a00003 	mov	r0, r3
  45e29c:	e584301c 	str	r3, [r4, #28]
  45e2a0:	0a000000 	beq	45e2a8 <_ZN18AchievementManager5clearEv+0x4c>
  45e2a4:	ebfcb835 	bl	38c380 <_Z10CustomFreePvi>
  45e2a8:	e7953006 	ldr	r3, [r5, r6]
  45e2ac:	e5933000 	ldr	r3, [r3]
  45e2b0:	e1540003 	cmp	r4, r3
  45e2b4:	e3a01000 	mov	r1, #0	; 0x0
  45e2b8:	1afffff3 	bne	45e28c <_ZN18AchievementManager5clearEv+0x30>
  45e2bc:	e2440008 	sub	r0, r4, #8	; 0x8
  45e2c0:	ebfcb8e9 	bl	38c66c <_ZdaPv>
  45e2c4:	e59f70e4 	ldr	r7, [pc, #228]	; 45e3b0 <_ZN18AchievementManager5clearEv+0x154>
  45e2c8:	e3a01000 	mov	r1, #0	; 0x0
  45e2cc:	e7952006 	ldr	r2, [r5, r6]
  45e2d0:	e7953007 	ldr	r3, [r5, r7]
  45e2d4:	e5821000 	str	r1, [r2]
  45e2d8:	e5933000 	ldr	r3, [r3]
  45e2dc:	e1530001 	cmp	r3, r1
  45e2e0:	0a000012 	beq	45e330 <_ZN18AchievementManager5clearEv+0xd4>
  45e2e4:	e5132004 	ldr	r2, [r3, #-4]
  45e2e8:	e1a01282 	lsl	r1, r2, #5
  45e2ec:	e0412102 	sub	r2, r1, r2, lsl #2
  45e2f0:	e0834002 	add	r4, r3, r2
  45e2f4:	ea000008 	b	45e31c <_ZN18AchievementManager5clearEv+0xc0>
  45e2f8:	e244401c 	sub	r4, r4, #28	; 0x1c
  45e2fc:	e5943010 	ldr	r3, [r4, #16]
  45e300:	e1530001 	cmp	r3, r1
  45e304:	e1a00003 	mov	r0, r3
  45e308:	e5843014 	str	r3, [r4, #20]
  45e30c:	0a000000 	beq	45e314 <_ZN18AchievementManager5clearEv+0xb8>
  45e310:	ebfcb81a 	bl	38c380 <_Z10CustomFreePvi>
  45e314:	e7953007 	ldr	r3, [r5, r7]
  45e318:	e5933000 	ldr	r3, [r3]
  45e31c:	e1540003 	cmp	r4, r3
  45e320:	e3a01000 	mov	r1, #0	; 0x0
  45e324:	1afffff3 	bne	45e2f8 <_ZN18AchievementManager5clearEv+0x9c>
  45e328:	e2440008 	sub	r0, r4, #8	; 0x8
  45e32c:	ebfcb8ce 	bl	38c66c <_ZdaPv>
  45e330:	e59f607c 	ldr	r6, [pc, #124]	; 45e3b4 <_ZN18AchievementManager5clearEv+0x158>
  45e334:	e3a01000 	mov	r1, #0	; 0x0
  45e338:	e7952007 	ldr	r2, [r5, r7]
  45e33c:	e7953006 	ldr	r3, [r5, r6]
  45e340:	e5821000 	str	r1, [r2]
  45e344:	e5933000 	ldr	r3, [r3]
  45e348:	e1530001 	cmp	r3, r1
  45e34c:	0a000011 	beq	45e398 <_ZN18AchievementManager5clearEv+0x13c>
  45e350:	e5134004 	ldr	r4, [r3, #-4]
  45e354:	e0844104 	add	r4, r4, r4, lsl #2
  45e358:	e0834184 	add	r4, r3, r4, lsl #3
  45e35c:	ea000008 	b	45e384 <_ZN18AchievementManager5clearEv+0x128>
  45e360:	e2444028 	sub	r4, r4, #40	; 0x28
  45e364:	e5943008 	ldr	r3, [r4, #8]
  45e368:	e1530001 	cmp	r3, r1
  45e36c:	e1a00003 	mov	r0, r3
  45e370:	e584300c 	str	r3, [r4, #12]
  45e374:	0a000000 	beq	45e37c <_ZN18AchievementManager5clearEv+0x120>
  45e378:	ebfcb800 	bl	38c380 <_Z10CustomFreePvi>
  45e37c:	e7953006 	ldr	r3, [r5, r6]
  45e380:	e5933000 	ldr	r3, [r3]
  45e384:	e1540003 	cmp	r4, r3
  45e388:	e3a01000 	mov	r1, #0	; 0x0
  45e38c:	1afffff3 	bne	45e360 <_ZN18AchievementManager5clearEv+0x104>
  45e390:	e2440008 	sub	r0, r4, #8	; 0x8
  45e394:	ebfcb8b4 	bl	38c66c <_ZdaPv>
  45e398:	e7953006 	ldr	r3, [r5, r6]
  45e39c:	e3a02000 	mov	r2, #0	; 0x0
  45e3a0:	e5832000 	str	r2, [r3]
  45e3a4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  45e3a8:	00a2723c 	.word	0x00a2723c
  45e3ac:	00002504 	.word	0x00002504
  45e3b0:	00002620 	.word	0x00002620
  45e3b4:	00003c14 	.word	0x00003c14

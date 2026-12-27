/* _ZN13VirtualButton19processTouchReleaseEv
 * VirtualButton::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25440
 * Address: 0x0043c374  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VirtualButton
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25440
 * Status: analysis listing
 */

0043c374 <_ZN13VirtualButton19processTouchReleaseEv>:
  43c374:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  43c378:	e5906024 	ldr	r6, [r0, #36]
  43c37c:	e59f511c 	ldr	r5, [pc, #284]	; 43c4a0 <_ZN13VirtualButton19processTouchReleaseEv+0x12c>
  43c380:	e24dd034 	sub	sp, sp, #52	; 0x34
  43c384:	e2066003 	and	r6, r6, #3	; 0x3
  43c388:	e1a04000 	mov	r4, r0
  43c38c:	e3560003 	cmp	r6, #3	; 0x3
  43c390:	e08f5005 	add	r5, pc, r5
  43c394:	1a000017 	bne	43c3f8 <_ZN13VirtualButton19processTouchReleaseEv+0x84>
  43c398:	e5d03028 	ldrb	r3, [r0, #40]
  43c39c:	e3530000 	cmp	r3, #0	; 0x0
  43c3a0:	0a000029 	beq	43c44c <_ZN13VirtualButton19processTouchReleaseEv+0xd8>
  43c3a4:	ebfd51c0 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43c3a8:	e59f30f4 	ldr	r3, [pc, #244]	; 43c4a4 <_ZN13VirtualButton19processTouchReleaseEv+0x130>
  43c3ac:	e594e068 	ldr	lr, [r4, #104]
  43c3b0:	e28d1018 	add	r1, sp, #24	; 0x18
  43c3b4:	e594c06c 	ldr	ip, [r4, #108]
  43c3b8:	e3a0600d 	mov	r6, #13	; 0xd
  43c3bc:	e5942070 	ldr	r2, [r4, #112]
  43c3c0:	e7953003 	ldr	r3, [r5, r3]
  43c3c4:	e58d601c 	str	r6, [sp, #28]
  43c3c8:	e3a06002 	mov	r6, #2	; 0x2
  43c3cc:	e2833008 	add	r3, r3, #8	; 0x8
  43c3d0:	e58d6020 	str	r6, [sp, #32]
  43c3d4:	e58d3018 	str	r3, [sp, #24]
  43c3d8:	e58de024 	str	lr, [sp, #36]
  43c3dc:	e58dc028 	str	ip, [sp, #40]
  43c3e0:	e58d202c 	str	r2, [sp, #44]
  43c3e4:	eb0632b3 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43c3e8:	e59f30b8 	ldr	r3, [pc, #184]	; 43c4a8 <_ZN13VirtualButton19processTouchReleaseEv+0x134>
  43c3ec:	e7953003 	ldr	r3, [r5, r3]
  43c3f0:	e2833008 	add	r3, r3, #8	; 0x8
  43c3f4:	e58d3018 	str	r3, [sp, #24]
  43c3f8:	e5943000 	ldr	r3, [r4]
  43c3fc:	e1a00004 	mov	r0, r4
  43c400:	e1a0e00f 	mov	lr, pc
  43c404:	e593f018 	ldr	pc, [r3, #24]
  43c408:	e3500000 	cmp	r0, #0	; 0x0
  43c40c:	1a000001 	bne	43c418 <_ZN13VirtualButton19processTouchReleaseEv+0xa4>
  43c410:	e28dd034 	add	sp, sp, #52	; 0x34
  43c414:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  43c418:	e5943000 	ldr	r3, [r4]
  43c41c:	e1a00004 	mov	r0, r4
  43c420:	e1a0e00f 	mov	lr, pc
  43c424:	e593f020 	ldr	pc, [r3, #32]
  43c428:	e3500000 	cmp	r0, #0	; 0x0
  43c42c:	1afffff7 	bne	43c410 <_ZN13VirtualButton19processTouchReleaseEv+0x9c>
  43c430:	e5943024 	ldr	r3, [r4, #36]
  43c434:	e3a020ff 	mov	r2, #255	; 0xff
  43c438:	e5840040 	str	r0, [r4, #64]
  43c43c:	e3c33002 	bic	r3, r3, #2	; 0x2
  43c440:	e5842054 	str	r2, [r4, #84]
  43c444:	e5843024 	str	r3, [r4, #36]
  43c448:	eafffff0 	b	43c410 <_ZN13VirtualButton19processTouchReleaseEv+0x9c>
  43c44c:	ebfd5196 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43c450:	e59f304c 	ldr	r3, [pc, #76]	; 43c4a4 <_ZN13VirtualButton19processTouchReleaseEv+0x130>
  43c454:	e594e068 	ldr	lr, [r4, #104]
  43c458:	e1a0100d 	mov	r1, sp
  43c45c:	e594c06c 	ldr	ip, [r4, #108]
  43c460:	e3a0700d 	mov	r7, #13	; 0xd
  43c464:	e5942070 	ldr	r2, [r4, #112]
  43c468:	e7953003 	ldr	r3, [r5, r3]
  43c46c:	e58d7004 	str	r7, [sp, #4]
  43c470:	e2833008 	add	r3, r3, #8	; 0x8
  43c474:	e58d6008 	str	r6, [sp, #8]
  43c478:	e58d3000 	str	r3, [sp]
  43c47c:	e58de00c 	str	lr, [sp, #12]
  43c480:	e58dc010 	str	ip, [sp, #16]
  43c484:	e58d2014 	str	r2, [sp, #20]
  43c488:	eb06328a 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43c48c:	e59f3014 	ldr	r3, [pc, #20]	; 43c4a8 <_ZN13VirtualButton19processTouchReleaseEv+0x134>
  43c490:	e7953003 	ldr	r3, [r5, r3]
  43c494:	e2833008 	add	r3, r3, #8	; 0x8
  43c498:	e58d3000 	str	r3, [sp]
  43c49c:	eaffffd5 	b	43c3f8 <_ZN13VirtualButton19processTouchReleaseEv+0x84>
  43c4a0:	00a49114 	.word	0x00a49114
  43c4a4:	00001fc8 	.word	0x00001fc8
  43c4a8:	00000b74 	.word	0x00000b74

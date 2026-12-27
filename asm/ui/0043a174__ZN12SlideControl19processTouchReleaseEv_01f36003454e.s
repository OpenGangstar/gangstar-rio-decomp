/* _ZN12SlideControl19processTouchReleaseEv
 * SlideControl::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4316
 * Address: 0x0043a174  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4316
 * Status: analysis listing
 */

0043a174 <_ZN12SlideControl19processTouchReleaseEv>:
  43a174:	e92d4030 	push	{r4, r5, lr}
  43a178:	e5903024 	ldr	r3, [r0, #36]
  43a17c:	e59f5118 	ldr	r5, [pc, #280]	; 43a29c <_ZN12SlideControl19processTouchReleaseEv+0x128>
  43a180:	e24dd024 	sub	sp, sp, #36	; 0x24
  43a184:	e3130001 	tst	r3, #1	; 0x1
  43a188:	e1a04000 	mov	r4, r0
  43a18c:	e08f5005 	add	r5, pc, r5
  43a190:	0a000004 	beq	43a1a8 <_ZN12SlideControl19processTouchReleaseEv+0x34>
  43a194:	e3130002 	tst	r3, #2	; 0x2
  43a198:	1a00000a 	bne	43a1c8 <_ZN12SlideControl19processTouchReleaseEv+0x54>
  43a19c:	eddf7a3d 	flds	s15, [pc, #244]
  43a1a0:	edc47a21 	fsts	s15, [r4, #132]
  43a1a4:	edc47a20 	fsts	s15, [r4, #128]
  43a1a8:	e5943000 	ldr	r3, [r4]
  43a1ac:	e1a00004 	mov	r0, r4
  43a1b0:	e1a0e00f 	mov	lr, pc
  43a1b4:	e593f018 	ldr	pc, [r3, #24]
  43a1b8:	e3500000 	cmp	r0, #0	; 0x0
  43a1bc:	1a000016 	bne	43a21c <_ZN12SlideControl19processTouchReleaseEv+0xa8>
  43a1c0:	e28dd024 	add	sp, sp, #36	; 0x24
  43a1c4:	e8bd8030 	pop	{r4, r5, pc}
  43a1c8:	e5903078 	ldr	r3, [r0, #120]
  43a1cc:	e3530000 	cmp	r3, #0	; 0x0
  43a1d0:	1a00001e 	bne	43a250 <_ZN12SlideControl19processTouchReleaseEv+0xdc>
  43a1d4:	ebfd5a34 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43a1d8:	e59f30c0 	ldr	r3, [pc, #192]	; 43a2a0 <_ZN12SlideControl19processTouchReleaseEv+0x12c>
  43a1dc:	e5d42091 	ldrb	r2, [r4, #145]
  43a1e0:	e28d1010 	add	r1, sp, #16	; 0x10
  43a1e4:	edd47a1f 	flds	s15, [r4, #124]
  43a1e8:	edcd7a07 	fsts	s15, [sp, #28]
  43a1ec:	e7953003 	ldr	r3, [r5, r3]
  43a1f0:	e5cd2018 	strb	r2, [sp, #24]
  43a1f4:	e3a0200a 	mov	r2, #10	; 0xa
  43a1f8:	e2833008 	add	r3, r3, #8	; 0x8
  43a1fc:	e58d2014 	str	r2, [sp, #20]
  43a200:	e58d3010 	str	r3, [sp, #16]
  43a204:	eb063b2b 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43a208:	e59f3094 	ldr	r3, [pc, #148]	; 43a2a4 <_ZN12SlideControl19processTouchReleaseEv+0x130>
  43a20c:	e7953003 	ldr	r3, [r5, r3]
  43a210:	e2833008 	add	r3, r3, #8	; 0x8
  43a214:	e58d3010 	str	r3, [sp, #16]
  43a218:	eaffffdf 	b	43a19c <_ZN12SlideControl19processTouchReleaseEv+0x28>
  43a21c:	e5943000 	ldr	r3, [r4]
  43a220:	e1a00004 	mov	r0, r4
  43a224:	e1a0e00f 	mov	lr, pc
  43a228:	e593f020 	ldr	pc, [r3, #32]
  43a22c:	e3500000 	cmp	r0, #0	; 0x0
  43a230:	1affffe2 	bne	43a1c0 <_ZN12SlideControl19processTouchReleaseEv+0x4c>
  43a234:	e5943024 	ldr	r3, [r4, #36]
  43a238:	e3a020ff 	mov	r2, #255	; 0xff
  43a23c:	e5840040 	str	r0, [r4, #64]
  43a240:	e3c33002 	bic	r3, r3, #2	; 0x2
  43a244:	e5842054 	str	r2, [r4, #84]
  43a248:	e5843024 	str	r3, [r4, #36]
  43a24c:	eaffffdb 	b	43a1c0 <_ZN12SlideControl19processTouchReleaseEv+0x4c>
  43a250:	ebfd5a15 	bl	390aac <_ZN12EventManager11getInstanceEv>
  43a254:	e59f304c 	ldr	r3, [pc, #76]	; 43a2a8 <_ZN12SlideControl19processTouchReleaseEv+0x134>
  43a258:	e5d42090 	ldrb	r2, [r4, #144]
  43a25c:	e1a0100d 	mov	r1, sp
  43a260:	edd47a1f 	flds	s15, [r4, #124]
  43a264:	edcd7a03 	fsts	s15, [sp, #12]
  43a268:	e7953003 	ldr	r3, [r5, r3]
  43a26c:	e5cd2008 	strb	r2, [sp, #8]
  43a270:	e3a0200c 	mov	r2, #12	; 0xc
  43a274:	e2833008 	add	r3, r3, #8	; 0x8
  43a278:	e58d2004 	str	r2, [sp, #4]
  43a27c:	e58d3000 	str	r3, [sp]
  43a280:	eb063b0c 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  43a284:	e59f3018 	ldr	r3, [pc, #24]	; 43a2a4 <_ZN12SlideControl19processTouchReleaseEv+0x130>
  43a288:	e7953003 	ldr	r3, [r5, r3]
  43a28c:	e2833008 	add	r3, r3, #8	; 0x8
  43a290:	e58d3000 	str	r3, [sp]
  43a294:	eaffffc0 	b	43a19c <_ZN12SlideControl19processTouchReleaseEv+0x28>
  43a298:	00000000 	.word	0x00000000
  43a29c:	00a4b318 	.word	0x00a4b318
  43a2a0:	000024a8 	.word	0x000024a8
  43a2a4:	00000b74 	.word	0x00000b74
  43a2a8:	00002114 	.word	0x00002114

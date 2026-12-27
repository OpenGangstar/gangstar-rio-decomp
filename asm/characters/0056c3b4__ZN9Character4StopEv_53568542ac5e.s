/* _ZN9Character4StopEv
 * Character::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15396
 * Address: 0x0056c3b4  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15396
 * Status: analysis listing
 */

0056c3b4 <_ZN9Character4StopEv>:
  56c3b4:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  56c3b8:	e1a04000 	mov	r4, r0
  56c3bc:	ebf97f1f 	bl	3cc040 <_ZN11LevelObject4StopEv>
  56c3c0:	e30058b8 	movw	r5, #2232	; 0x8b8
  56c3c4:	e3e0a001 	mvn	sl, #1	; 0x1
  56c3c8:	e59428b8 	ldr	r2, [r4, #2232]
  56c3cc:	e3e0b000 	mvn	fp, #0	; 0x0
  56c3d0:	e59418bc 	ldr	r1, [r4, #2236]
  56c3d4:	e1a00004 	mov	r0, r4
  56c3d8:	e5943000 	ldr	r3, [r4]
  56c3dc:	e1a02422 	lsr	r2, r2, #8
  56c3e0:	e3c170ff 	bic	r7, r1, #255	; 0xff
  56c3e4:	e1822c01 	orr	r2, r2, r1, lsl #24
  56c3e8:	e1877c22 	orr	r7, r7, r2, lsr #24
  56c3ec:	e1a06402 	lsl	r6, r2, #8
  56c3f0:	e006800a 	and	r8, r6, sl
  56c3f4:	e007900b 	and	r9, r7, fp
  56c3f8:	e18480f5 	strd	r8, [r4, r5]
  56c3fc:	e1a0e00f 	mov	lr, pc
  56c400:	e593f098 	ldr	pc, [r3, #152]
  56c404:	e3500000 	cmp	r0, #0	; 0x0
  56c408:	1a00002d 	bne	56c4c4 <_ZN9Character4StopEv+0x110>
  56c40c:	e5943884 	ldr	r3, [r4, #2180]
  56c410:	e3530000 	cmp	r3, #0	; 0x0
  56c414:	0a000038 	beq	56c4fc <_ZN9Character4StopEv+0x148>
  56c418:	e18420d5 	ldrd	r2, [r4, r5]
  56c41c:	e3a06c01 	mov	r6, #256	; 0x100
  56c420:	e3a07000 	mov	r7, #0	; 0x0
  56c424:	e0020006 	and	r0, r2, r6
  56c428:	e0031007 	and	r1, r3, r7
  56c42c:	e3500c01 	cmp	r0, #256	; 0x100
  56c430:	0a000021 	beq	56c4bc <_ZN9Character4StopEv+0x108>
  56c434:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  56c438:	e3a07000 	mov	r7, #0	; 0x0
  56c43c:	e0020006 	and	r0, r2, r6
  56c440:	e0031007 	and	r1, r3, r7
  56c444:	e3500102 	cmp	r0, #-2147483648	; 0x80000000
  56c448:	0a000030 	beq	56c510 <_ZN9Character4StopEv+0x15c>
  56c44c:	e3a06000 	mov	r6, #0	; 0x0
  56c450:	e3a07001 	mov	r7, #1	; 0x1
  56c454:	e0020006 	and	r0, r2, r6
  56c458:	e0031007 	and	r1, r3, r7
  56c45c:	e3500000 	cmp	r0, #0	; 0x0
  56c460:	0a000027 	beq	56c504 <_ZN9Character4StopEv+0x150>
  56c464:	e3a06000 	mov	r6, #0	; 0x0
  56c468:	e3a07004 	mov	r7, #4	; 0x4
  56c46c:	e0020006 	and	r0, r2, r6
  56c470:	e0031007 	and	r1, r3, r7
  56c474:	e3500000 	cmp	r0, #0	; 0x0
  56c478:	1a000001 	bne	56c484 <_ZN9Character4StopEv+0xd0>
  56c47c:	e3510004 	cmp	r1, #4	; 0x4
  56c480:	0a00000f 	beq	56c4c4 <_ZN9Character4StopEv+0x110>
  56c484:	e284006c 	add	r0, r4, #108	; 0x6c
  56c488:	e3a0106d 	mov	r1, #109	; 0x6d
  56c48c:	ebfd83bb 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56c490:	e3500000 	cmp	r0, #0	; 0x0
  56c494:	1a00000a 	bne	56c4c4 <_ZN9Character4StopEv+0x110>
  56c498:	e1a00004 	mov	r0, r4
  56c49c:	eb004f75 	bl	580278 <_ZN9Character13stopSprintingEv>
  56c4a0:	e3a01000 	mov	r1, #0	; 0x0
  56c4a4:	e1a00004 	mov	r0, r4
  56c4a8:	e5943000 	ldr	r3, [r4]
  56c4ac:	e1a02001 	mov	r2, r1
  56c4b0:	e1a0e00f 	mov	lr, pc
  56c4b4:	e593f18c 	ldr	pc, [r3, #396]
  56c4b8:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  56c4bc:	e3510000 	cmp	r1, #0	; 0x0
  56c4c0:	1affffdb 	bne	56c434 <_ZN9Character4StopEv+0x80>
  56c4c4:	e5943000 	ldr	r3, [r4]
  56c4c8:	e1a00004 	mov	r0, r4
  56c4cc:	e1a0e00f 	mov	lr, pc
  56c4d0:	e593f140 	ldr	pc, [r3, #320]
  56c4d4:	e3500000 	cmp	r0, #0	; 0x0
  56c4d8:	08bd8ff8 	popeq	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  56c4dc:	e5943000 	ldr	r3, [r4]
  56c4e0:	e1a00004 	mov	r0, r4
  56c4e4:	e1a0e00f 	mov	lr, pc
  56c4e8:	e593f140 	ldr	pc, [r3, #320]
  56c4ec:	e5903000 	ldr	r3, [r0]
  56c4f0:	e1a0e00f 	mov	lr, pc
  56c4f4:	e593f0c4 	ldr	pc, [r3, #196]
  56c4f8:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  56c4fc:	e18420d5 	ldrd	r2, [r4, r5]
  56c500:	eaffffcb 	b	56c434 <_ZN9Character4StopEv+0x80>
  56c504:	e3510001 	cmp	r1, #1	; 0x1
  56c508:	1affffd5 	bne	56c464 <_ZN9Character4StopEv+0xb0>
  56c50c:	eaffffec 	b	56c4c4 <_ZN9Character4StopEv+0x110>
  56c510:	e3510000 	cmp	r1, #0	; 0x0
  56c514:	1affffcc 	bne	56c44c <_ZN9Character4StopEv+0x98>
  56c518:	eaffffe9 	b	56c4c4 <_ZN9Character4StopEv+0x110>

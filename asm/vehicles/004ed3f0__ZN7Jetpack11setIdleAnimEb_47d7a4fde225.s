/* _ZN7Jetpack11setIdleAnimEb
 * Jetpack::setIdleAnim(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23668
 * Address: 0x004ed3f0  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 23668
 * Status: analysis listing
 */

004ed3f0 <_ZN7Jetpack11setIdleAnimEb>:
  4ed3f0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ed3f4:	e59f8120 	ldr	r8, [pc, #288]	; 4ed51c <_ZN7Jetpack11setIdleAnimEb+0x12c>
  4ed3f8:	e59fa120 	ldr	sl, [pc, #288]	; 4ed520 <_ZN7Jetpack11setIdleAnimEb+0x130>
  4ed3fc:	e1a07000 	mov	r7, r0
  4ed400:	e59f911c 	ldr	r9, [pc, #284]	; 4ed524 <_ZN7Jetpack11setIdleAnimEb+0x134>
  4ed404:	e1a06001 	mov	r6, r1
  4ed408:	e59048c0 	ldr	r4, [r0, #2240]
  4ed40c:	e08f8008 	add	r8, pc, r8
  4ed410:	e08fa00a 	add	sl, pc, sl
  4ed414:	e08f9009 	add	r9, pc, r9
  4ed418:	e59738c4 	ldr	r3, [r7, #2244]
  4ed41c:	e3a01001 	mov	r1, #1	; 0x1
  4ed420:	e1530004 	cmp	r3, r4
  4ed424:	0a000025 	beq	4ed4c0 <_ZN7Jetpack11setIdleAnimEb+0xd0>
  4ed428:	e5943000 	ldr	r3, [r4]
  4ed42c:	e1a00003 	mov	r0, r3
  4ed430:	e5933000 	ldr	r3, [r3]
  4ed434:	e1a0e00f 	mov	lr, pc
  4ed438:	e593f054 	ldr	pc, [r3, #84]
  4ed43c:	e4940004 	ldr	r0, [r4], #4
  4ed440:	eb06ac91 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4ed444:	e5905000 	ldr	r5, [r0]
  4ed448:	e5953008 	ldr	r3, [r5, #8]
  4ed44c:	e3530000 	cmp	r3, #0	; 0x0
  4ed450:	0a00002a 	beq	4ed500 <_ZN7Jetpack11setIdleAnimEb+0x110>
  4ed454:	e1a00003 	mov	r0, r3
  4ed458:	e5933000 	ldr	r3, [r3]
  4ed45c:	e1a0e00f 	mov	lr, pc
  4ed460:	e593f044 	ldr	pc, [r3, #68]
  4ed464:	e5905000 	ldr	r5, [r0]
  4ed468:	e2550000 	subs	r0, r5, #0	; 0x0
  4ed46c:	0affffe9 	beq	4ed418 <_ZN7Jetpack11setIdleAnimEb+0x28>
  4ed470:	e3560000 	cmp	r6, #0	; 0x0
  4ed474:	0a000012 	beq	4ed4c4 <_ZN7Jetpack11setIdleAnimEb+0xd4>
  4ed478:	e5951010 	ldr	r1, [r5, #16]
  4ed47c:	e5953000 	ldr	r3, [r5]
  4ed480:	e1a0e00f 	mov	lr, pc
  4ed484:	e593f010 	ldr	pc, [r3, #16]
  4ed488:	e1a00005 	mov	r0, r5
  4ed48c:	e5953000 	ldr	r3, [r5]
  4ed490:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4ed494:	e1a0e00f 	mov	lr, pc
  4ed498:	e593f04c 	ldr	pc, [r3, #76]
  4ed49c:	e5953000 	ldr	r3, [r5]
  4ed4a0:	e3a01001 	mov	r1, #1	; 0x1
  4ed4a4:	e1a00005 	mov	r0, r5
  4ed4a8:	e1a0e00f 	mov	lr, pc
  4ed4ac:	e593f044 	ldr	pc, [r3, #68]
  4ed4b0:	e59738c4 	ldr	r3, [r7, #2244]
  4ed4b4:	e3a01001 	mov	r1, #1	; 0x1
  4ed4b8:	e1530004 	cmp	r3, r4
  4ed4bc:	1affffd9 	bne	4ed428 <_ZN7Jetpack11setIdleAnimEb+0x38>
  4ed4c0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ed4c4:	e5951014 	ldr	r1, [r5, #20]
  4ed4c8:	e5953000 	ldr	r3, [r5]
  4ed4cc:	e1a0e00f 	mov	lr, pc
  4ed4d0:	e593f010 	ldr	pc, [r3, #16]
  4ed4d4:	e1a00005 	mov	r0, r5
  4ed4d8:	e5953000 	ldr	r3, [r5]
  4ed4dc:	e3a01000 	mov	r1, #0	; 0x0
  4ed4e0:	e1a0e00f 	mov	lr, pc
  4ed4e4:	e593f04c 	ldr	pc, [r3, #76]
  4ed4e8:	e1a00005 	mov	r0, r5
  4ed4ec:	e5953000 	ldr	r3, [r5]
  4ed4f0:	e1a01006 	mov	r1, r6
  4ed4f4:	e1a0e00f 	mov	lr, pc
  4ed4f8:	e593f044 	ldr	pc, [r3, #68]
  4ed4fc:	eaffffc5 	b	4ed418 <_ZN7Jetpack11setIdleAnimEb+0x28>
  4ed500:	e1a03009 	mov	r3, r9
  4ed504:	e1a0200a 	mov	r2, sl
  4ed508:	e3a010a6 	mov	r1, #166	; 0xa6
  4ed50c:	e1a00008 	mov	r0, r8
  4ed510:	ebfa0f9a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ed514:	e5953008 	ldr	r3, [r5, #8]
  4ed518:	eaffffcd 	b	4ed454 <_ZN7Jetpack11setIdleAnimEb+0x64>
  4ed51c:	0083c988 	.word	0x0083c988
  4ed520:	00857870 	.word	0x00857870
  4ed524:	0083c9bc 	.word	0x0083c9bc

/* _ZN7Jetpack12setSmokeAnimEb
 * Jetpack::setSmokeAnim(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34062
 * Address: 0x004ed528  Size: 0x138
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 34062
 * Status: analysis listing
 */

004ed528 <_ZN7Jetpack12setSmokeAnimEb>:
  4ed528:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4ed52c:	e59f8120 	ldr	r8, [pc, #288]	; 4ed654 <_ZN7Jetpack12setSmokeAnimEb+0x12c>
  4ed530:	e59fa120 	ldr	sl, [pc, #288]	; 4ed658 <_ZN7Jetpack12setSmokeAnimEb+0x130>
  4ed534:	e1a07000 	mov	r7, r0
  4ed538:	e59f911c 	ldr	r9, [pc, #284]	; 4ed65c <_ZN7Jetpack12setSmokeAnimEb+0x134>
  4ed53c:	e1a06001 	mov	r6, r1
  4ed540:	e59048cc 	ldr	r4, [r0, #2252]
  4ed544:	e08f8008 	add	r8, pc, r8
  4ed548:	e08fa00a 	add	sl, pc, sl
  4ed54c:	e08f9009 	add	r9, pc, r9
  4ed550:	e59738d0 	ldr	r3, [r7, #2256]
  4ed554:	e3a01001 	mov	r1, #1	; 0x1
  4ed558:	e1530004 	cmp	r3, r4
  4ed55c:	0a000025 	beq	4ed5f8 <_ZN7Jetpack12setSmokeAnimEb+0xd0>
  4ed560:	e5943000 	ldr	r3, [r4]
  4ed564:	e1a00003 	mov	r0, r3
  4ed568:	e5933000 	ldr	r3, [r3]
  4ed56c:	e1a0e00f 	mov	lr, pc
  4ed570:	e593f054 	ldr	pc, [r3, #84]
  4ed574:	e4940004 	ldr	r0, [r4], #4
  4ed578:	eb06ac43 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4ed57c:	e5905000 	ldr	r5, [r0]
  4ed580:	e5953008 	ldr	r3, [r5, #8]
  4ed584:	e3530000 	cmp	r3, #0	; 0x0
  4ed588:	0a00002a 	beq	4ed638 <_ZN7Jetpack12setSmokeAnimEb+0x110>
  4ed58c:	e1a00003 	mov	r0, r3
  4ed590:	e5933000 	ldr	r3, [r3]
  4ed594:	e1a0e00f 	mov	lr, pc
  4ed598:	e593f044 	ldr	pc, [r3, #68]
  4ed59c:	e5905000 	ldr	r5, [r0]
  4ed5a0:	e2550000 	subs	r0, r5, #0	; 0x0
  4ed5a4:	0affffe9 	beq	4ed550 <_ZN7Jetpack12setSmokeAnimEb+0x28>
  4ed5a8:	e3560000 	cmp	r6, #0	; 0x0
  4ed5ac:	0a000012 	beq	4ed5fc <_ZN7Jetpack12setSmokeAnimEb+0xd4>
  4ed5b0:	e5951010 	ldr	r1, [r5, #16]
  4ed5b4:	e5953000 	ldr	r3, [r5]
  4ed5b8:	e1a0e00f 	mov	lr, pc
  4ed5bc:	e593f010 	ldr	pc, [r3, #16]
  4ed5c0:	e1a00005 	mov	r0, r5
  4ed5c4:	e5953000 	ldr	r3, [r5]
  4ed5c8:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  4ed5cc:	e1a0e00f 	mov	lr, pc
  4ed5d0:	e593f04c 	ldr	pc, [r3, #76]
  4ed5d4:	e5953000 	ldr	r3, [r5]
  4ed5d8:	e3a01001 	mov	r1, #1	; 0x1
  4ed5dc:	e1a00005 	mov	r0, r5
  4ed5e0:	e1a0e00f 	mov	lr, pc
  4ed5e4:	e593f044 	ldr	pc, [r3, #68]
  4ed5e8:	e59738d0 	ldr	r3, [r7, #2256]
  4ed5ec:	e3a01001 	mov	r1, #1	; 0x1
  4ed5f0:	e1530004 	cmp	r3, r4
  4ed5f4:	1affffd9 	bne	4ed560 <_ZN7Jetpack12setSmokeAnimEb+0x38>
  4ed5f8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4ed5fc:	e5951014 	ldr	r1, [r5, #20]
  4ed600:	e5953000 	ldr	r3, [r5]
  4ed604:	e1a0e00f 	mov	lr, pc
  4ed608:	e593f010 	ldr	pc, [r3, #16]
  4ed60c:	e1a00005 	mov	r0, r5
  4ed610:	e5953000 	ldr	r3, [r5]
  4ed614:	e3a01000 	mov	r1, #0	; 0x0
  4ed618:	e1a0e00f 	mov	lr, pc
  4ed61c:	e593f04c 	ldr	pc, [r3, #76]
  4ed620:	e1a00005 	mov	r0, r5
  4ed624:	e5953000 	ldr	r3, [r5]
  4ed628:	e1a01006 	mov	r1, r6
  4ed62c:	e1a0e00f 	mov	lr, pc
  4ed630:	e593f044 	ldr	pc, [r3, #68]
  4ed634:	eaffffc5 	b	4ed550 <_ZN7Jetpack12setSmokeAnimEb+0x28>
  4ed638:	e1a03009 	mov	r3, r9
  4ed63c:	e1a0200a 	mov	r2, sl
  4ed640:	e3a010a6 	mov	r1, #166	; 0xa6
  4ed644:	e1a00008 	mov	r0, r8
  4ed648:	ebfa0f4c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ed64c:	e5953008 	ldr	r3, [r5, #8]
  4ed650:	eaffffcd 	b	4ed58c <_ZN7Jetpack12setSmokeAnimEb+0x64>
  4ed654:	0083c850 	.word	0x0083c850
  4ed658:	00857738 	.word	0x00857738
  4ed65c:	0083c884 	.word	0x0083c884

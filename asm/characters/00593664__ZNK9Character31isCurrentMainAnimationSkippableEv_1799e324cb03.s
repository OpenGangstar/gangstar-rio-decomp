/* _ZNK9Character31isCurrentMainAnimationSkippableEv
 * Character::isCurrentMainAnimationSkippable() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28111
 * Address: 0x00593664  Size: 0xb8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28111
 * Status: analysis listing
 */

00593664 <_ZNK9Character31isCurrentMainAnimationSkippableEv>:
  593664:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  593668:	e59f4098 	ldr	r4, [pc, #152]	; 593708 <_ZNK9Character31isCurrentMainAnimationSkippableEv+0xa4>
  59366c:	e59f3098 	ldr	r3, [pc, #152]	; 59370c <_ZNK9Character31isCurrentMainAnimationSkippableEv+0xa8>
  593670:	e1a06000 	mov	r6, r0
  593674:	e08f4004 	add	r4, pc, r4
  593678:	e7947003 	ldr	r7, [r4, r3]
  59367c:	e5973000 	ldr	r3, [r7]
  593680:	e3130001 	tst	r3, #1	; 0x1
  593684:	0a000006 	beq	5936a4 <_ZNK9Character31isCurrentMainAnimationSkippableEv+0x40>
  593688:	e59f5080 	ldr	r5, [pc, #128]	; 593710 <_ZNK9Character31isCurrentMainAnimationSkippableEv+0xac>
  59368c:	e7940005 	ldr	r0, [r4, r5]
  593690:	ebff0c9d 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  593694:	e3500000 	cmp	r0, #0	; 0x0
  593698:	0a000015 	beq	5936f4 <_ZNK9Character31isCurrentMainAnimationSkippableEv+0x90>
  59369c:	e3a00000 	mov	r0, #0	; 0x0
  5936a0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5936a4:	e1a00007 	mov	r0, r7
  5936a8:	ebf77602 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  5936ac:	e3500000 	cmp	r0, #0	; 0x0
  5936b0:	0afffff4 	beq	593688 <_ZNK9Character31isCurrentMainAnimationSkippableEv+0x24>
  5936b4:	e59f5054 	ldr	r5, [pc, #84]	; 593710 <_ZNK9Character31isCurrentMainAnimationSkippableEv+0xac>
  5936b8:	e7948005 	ldr	r8, [r4, r5]
  5936bc:	e1a00008 	mov	r0, r8
  5936c0:	ebfef6c6 	bl	5511e0 <_ZN13ScriptManagerC1Ev>
  5936c4:	e1a00007 	mov	r0, r7
  5936c8:	ebf776a8 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  5936cc:	e59f3040 	ldr	r3, [pc, #64]	; 593714 <_ZNK9Character31isCurrentMainAnimationSkippableEv+0xb0>
  5936d0:	e1a00008 	mov	r0, r8
  5936d4:	e7941003 	ldr	r1, [r4, r3]
  5936d8:	e59f3038 	ldr	r3, [pc, #56]	; 593718 <_ZNK9Character31isCurrentMainAnimationSkippableEv+0xb4>
  5936dc:	e7942003 	ldr	r2, [r4, r3]
  5936e0:	ebf774ce 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  5936e4:	e7940005 	ldr	r0, [r4, r5]
  5936e8:	ebff0c87 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  5936ec:	e3500000 	cmp	r0, #0	; 0x0
  5936f0:	1affffe9 	bne	59369c <_ZNK9Character31isCurrentMainAnimationSkippableEv+0x38>
  5936f4:	e2862070 	add	r2, r6, #112	; 0x70
  5936f8:	e5960494 	ldr	r0, [r6, #1172]
  5936fc:	e5961488 	ldr	r1, [r6, #1160]
  593700:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  593704:	ea014e15 	b	5e6f60 <_ZN16AnimationManager17canBeFrameSkippedEiiRKN4Data12AnimationSetE>
  593708:	008f1e30 	.word	0x008f1e30
  59370c:	00001684 	.word	0x00001684
  593710:	00000e9c 	.word	0x00000e9c
  593714:	00004830 	.word	0x00004830
  593718:	00001838 	.word	0x00001838

/* _ZNK17CharacterAnimator21isCurrentSubAnimationEi
 * CharacterAnimator::isCurrentSubAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4655
 * Address: 0x004cd414  Size: 0x8c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4655
 * Status: analysis listing
 */

004cd414 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi>:
  4cd414:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cd418:	e5903440 	ldr	r3, [r0, #1088]
  4cd41c:	e1a04000 	mov	r4, r0
  4cd420:	e1a05001 	mov	r5, r1
  4cd424:	e3730002 	cmn	r3, #2	; 0x2
  4cd428:	03a00000 	moveq	r0, #0	; 0x0
  4cd42c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4cd430:	e59f3060 	ldr	r3, [pc, #96]	; 4cd498 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi+0x84>
  4cd434:	e5947444 	ldr	r7, [r4, #1092]
  4cd438:	e79f6003 	ldr	r6, [pc, r3]
  4cd43c:	e5960000 	ldr	r0, [r6]
  4cd440:	e3500000 	cmp	r0, #0	; 0x0
  4cd444:	0a000006 	beq	4cd464 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi+0x50>
  4cd448:	e2841004 	add	r1, r4, #4	; 0x4
  4cd44c:	e1a02005 	mov	r2, r5
  4cd450:	eb04667f 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  4cd454:	e1570000 	cmp	r7, r0
  4cd458:	13a00000 	movne	r0, #0	; 0x0
  4cd45c:	03a00001 	moveq	r0, #1	; 0x1
  4cd460:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4cd464:	e59f1030 	ldr	r1, [pc, #48]	; 4cd49c <_ZNK17CharacterAnimator21isCurrentSubAnimationEi+0x88>
  4cd468:	e3a020c0 	mov	r2, #192	; 0xc0
  4cd46c:	e3a03001 	mov	r3, #1	; 0x1
  4cd470:	e3a0004c 	mov	r0, #76	; 0x4c
  4cd474:	e08f1001 	add	r1, pc, r1
  4cd478:	ebfafb8b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4cd47c:	e1a08000 	mov	r8, r0
  4cd480:	eb04610c 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  4cd484:	e1a00008 	mov	r0, r8
  4cd488:	e5868000 	str	r8, [r6]
  4cd48c:	eb04615a 	bl	5e59fc <_ZN16AnimationManager4initEv>
  4cd490:	e5960000 	ldr	r0, [r6]
  4cd494:	eaffffeb 	b	4cd448 <_ZNK17CharacterAnimator21isCurrentSubAnimationEi+0x34>
  4cd498:	009bc6a4 	.word	0x009bc6a4
  4cd49c:	00869584 	.word	0x00869584

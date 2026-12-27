/* _ZNK17CharacterAnimator22isCurrentMainAnimationEi
 * CharacterAnimator::isCurrentMainAnimation(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18619
 * Address: 0x004cd380  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18619
 * Status: analysis listing
 */

004cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>:
  4cd380:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cd384:	e2515000 	subs	r5, r1, #0	; 0x0
  4cd388:	e1a04000 	mov	r4, r0
  4cd38c:	aa000004 	bge	4cd3a4 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi+0x24>
  4cd390:	e5900418 	ldr	r0, [r0, #1048]
  4cd394:	e1500005 	cmp	r0, r5
  4cd398:	13a00000 	movne	r0, #0	; 0x0
  4cd39c:	03a00001 	moveq	r0, #1	; 0x1
  4cd3a0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4cd3a4:	e59f3060 	ldr	r3, [pc, #96]	; 4cd40c <_ZNK17CharacterAnimator22isCurrentMainAnimationEi+0x8c>
  4cd3a8:	e590741c 	ldr	r7, [r0, #1052]
  4cd3ac:	e79f6003 	ldr	r6, [pc, r3]
  4cd3b0:	e5960000 	ldr	r0, [r6]
  4cd3b4:	e3500000 	cmp	r0, #0	; 0x0
  4cd3b8:	0a000006 	beq	4cd3d8 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi+0x58>
  4cd3bc:	e2841004 	add	r1, r4, #4	; 0x4
  4cd3c0:	e1a02005 	mov	r2, r5
  4cd3c4:	eb0466a2 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  4cd3c8:	e1570000 	cmp	r7, r0
  4cd3cc:	13a00000 	movne	r0, #0	; 0x0
  4cd3d0:	03a00001 	moveq	r0, #1	; 0x1
  4cd3d4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4cd3d8:	e59f1030 	ldr	r1, [pc, #48]	; 4cd410 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi+0x90>
  4cd3dc:	e3a020c0 	mov	r2, #192	; 0xc0
  4cd3e0:	e3a03001 	mov	r3, #1	; 0x1
  4cd3e4:	e3a0004c 	mov	r0, #76	; 0x4c
  4cd3e8:	e08f1001 	add	r1, pc, r1
  4cd3ec:	ebfafbae 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4cd3f0:	e1a08000 	mov	r8, r0
  4cd3f4:	eb04612f 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  4cd3f8:	e1a00008 	mov	r0, r8
  4cd3fc:	e5868000 	str	r8, [r6]
  4cd400:	eb04617d 	bl	5e59fc <_ZN16AnimationManager4initEv>
  4cd404:	e5960000 	ldr	r0, [r6]
  4cd408:	eaffffeb 	b	4cd3bc <_ZNK17CharacterAnimator22isCurrentMainAnimationEi+0x3c>
  4cd40c:	009bc730 	.word	0x009bc730
  4cd410:	00869610 	.word	0x00869610

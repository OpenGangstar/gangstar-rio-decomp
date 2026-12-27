/* _ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi
 * CharacterAnimator::setAnimationClip(AnimationManager::Clip const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 260
 * Address: 0x004cd4d8  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 260
 * Status: analysis listing
 */

004cd4d8 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi>:
  4cd4d8:	e92d4070 	push	{r4, r5, r6, lr}
  4cd4dc:	e1a04000 	mov	r4, r0
  4cd4e0:	e591000c 	ldr	r0, [r1, #12]
  4cd4e4:	e1a05001 	mov	r5, r1
  4cd4e8:	e1a06002 	mov	r6, r2
  4cd4ec:	eb0461f4 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  4cd4f0:	e3e03000 	mvn	r3, #0	; 0x0
  4cd4f4:	e3500000 	cmp	r0, #0	; 0x0
  4cd4f8:	15843490 	strne	r3, [r4, #1168]
  4cd4fc:	05843468 	streq	r3, [r4, #1128]
  4cd500:	e59433dc 	ldr	r3, [r4, #988]
  4cd504:	e3530000 	cmp	r3, #0	; 0x0
  4cd508:	0a00001d 	beq	4cd584 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi+0xac>
  4cd50c:	e5953008 	ldr	r3, [r5, #8]
  4cd510:	e3730001 	cmn	r3, #1	; 0x1
  4cd514:	0a00001a 	beq	4cd584 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi+0xac>
  4cd518:	e2843e4b 	add	r3, r4, #1200	; 0x4b0
  4cd51c:	e595000c 	ldr	r0, [r5, #12]
  4cd520:	e2833008 	add	r3, r3, #8	; 0x8
  4cd524:	edd37a00 	flds	s15, [r3]
  4cd528:	eef57ac0 	fcmpezs	s15
  4cd52c:	eef1fa10 	fmstat
  4cd530:	ce066a90 	fmsrgt	s13, r6
  4cd534:	ceb87ae6 	fsitosgt	s14, s13
  4cd538:	cec77a27 	fdivsgt	s15, s14, s15
  4cd53c:	cefd7ae7 	ftosizsgt	s15, s15
  4cd540:	ce176a90 	fmrsgt	r6, s15
  4cd544:	eb0461de 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  4cd548:	e3500000 	cmp	r0, #0	; 0x0
  4cd54c:	1a000007 	bne	4cd570 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi+0x98>
  4cd550:	e1a01005 	mov	r1, r5
  4cd554:	e1a02006 	mov	r2, r6
  4cd558:	e1a00004 	mov	r0, r4
  4cd55c:	eb00000f 	bl	4cd5a0 <_ZN17CharacterAnimator16setMainAnimationERKN16AnimationManager4ClipEi>
  4cd560:	e2505000 	subs	r5, r0, #0	; 0x0
  4cd564:	1a000009 	bne	4cd590 <_ZN17CharacterAnimator16setAnimationClipERKN16AnimationManager4ClipEi+0xb8>
  4cd568:	e1a00005 	mov	r0, r5
  4cd56c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cd570:	e1a00004 	mov	r0, r4
  4cd574:	e1a01005 	mov	r1, r5
  4cd578:	e1a02006 	mov	r2, r6
  4cd57c:	e8bd4070 	pop	{r4, r5, r6, lr}
  4cd580:	ea0000ac 	b	4cd838 <_ZN17CharacterAnimator15setSubAnimationERKN16AnimationManager4ClipEi>
  4cd584:	e3a05000 	mov	r5, #0	; 0x0
  4cd588:	e1a00005 	mov	r0, r5
  4cd58c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4cd590:	e59403bc 	ldr	r0, [r4, #956]
  4cd594:	eb02b6b8 	bl	57b07c <_ZN9Character18updateSubAnimationEv>
  4cd598:	e1a00005 	mov	r0, r5
  4cd59c:	e8bd8070 	pop	{r4, r5, r6, pc}

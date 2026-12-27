/* _ZNK9Character13isBehindCoverEv
 * Character::isBehindCover() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23530
 * Address: 0x0056c530  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 23530
 * Status: analysis listing
 */

0056c530 <_ZNK9Character13isBehindCoverEv>:
  56c530:	e92d4010 	push	{r4, lr}
  56c534:	e280406c 	add	r4, r0, #108	; 0x6c
  56c538:	e3a01054 	mov	r1, #84	; 0x54
  56c53c:	e1a00004 	mov	r0, r4
  56c540:	ebfd838e 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56c544:	e3500000 	cmp	r0, #0	; 0x0
  56c548:	0a000001 	beq	56c554 <_ZNK9Character13isBehindCoverEv+0x24>
  56c54c:	e3a00001 	mov	r0, #1	; 0x1
  56c550:	e8bd8010 	pop	{r4, pc}
  56c554:	e1a00004 	mov	r0, r4
  56c558:	e3a010d8 	mov	r1, #216	; 0xd8
  56c55c:	ebfd8387 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56c560:	e3500000 	cmp	r0, #0	; 0x0
  56c564:	1afffff8 	bne	56c54c <_ZNK9Character13isBehindCoverEv+0x1c>
  56c568:	e1a00004 	mov	r0, r4
  56c56c:	e3a010da 	mov	r1, #218	; 0xda
  56c570:	ebfd8382 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56c574:	e3500000 	cmp	r0, #0	; 0x0
  56c578:	1afffff3 	bne	56c54c <_ZNK9Character13isBehindCoverEv+0x1c>
  56c57c:	e1a00004 	mov	r0, r4
  56c580:	e3a01052 	mov	r1, #82	; 0x52
  56c584:	ebfd837d 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56c588:	e3500000 	cmp	r0, #0	; 0x0
  56c58c:	1affffee 	bne	56c54c <_ZNK9Character13isBehindCoverEv+0x1c>
  56c590:	e1a00004 	mov	r0, r4
  56c594:	e3a01090 	mov	r1, #144	; 0x90
  56c598:	e8bd4010 	pop	{r4, lr}
  56c59c:	eafd8377 	b	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>

/* _ZNK9Character18isGoingBehindCoverEv
 * Character::isGoingBehindCover() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9033
 * Address: 0x0056c5a0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 9033
 * Status: analysis listing
 */

0056c5a0 <_ZNK9Character18isGoingBehindCoverEv>:
  56c5a0:	e92d4010 	push	{r4, lr}
  56c5a4:	e280406c 	add	r4, r0, #108	; 0x6c
  56c5a8:	e3a0109b 	mov	r1, #155	; 0x9b
  56c5ac:	e1a00004 	mov	r0, r4
  56c5b0:	ebfd8372 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  56c5b4:	e3500000 	cmp	r0, #0	; 0x0
  56c5b8:	0a000001 	beq	56c5c4 <_ZNK9Character18isGoingBehindCoverEv+0x24>
  56c5bc:	e3a00001 	mov	r0, #1	; 0x1
  56c5c0:	e8bd8010 	pop	{r4, pc}
  56c5c4:	e1a00004 	mov	r0, r4
  56c5c8:	e3a0109c 	mov	r1, #156	; 0x9c
  56c5cc:	e8bd4010 	pop	{r4, lr}
  56c5d0:	eafd836a 	b	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>

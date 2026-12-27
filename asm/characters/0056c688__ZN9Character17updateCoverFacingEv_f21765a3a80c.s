/* _ZN9Character17updateCoverFacingEv
 * Character::updateCoverFacing()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24872
 * Address: 0x0056c688  Size: 0xc0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24872
 * Status: analysis listing
 */

0056c688 <_ZN9Character17updateCoverFacingEv>:
  56c688:	e92d4030 	push	{r4, r5, lr}
  56c68c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  56c690:	e1a04000 	mov	r4, r0
  56c694:	e28d500c 	add	r5, sp, #12	; 0xc
  56c698:	e1a00005 	mov	r0, r5
  56c69c:	e1a01004 	mov	r1, r4
  56c6a0:	ebffffd7 	bl	56c604 <_ZNK9Character14getCoverFacingEv>
  56c6a4:	e1a00004 	mov	r0, r4
  56c6a8:	e1a01005 	mov	r1, r5
  56c6ac:	eb001046 	bl	5707cc <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEE>
  56c6b0:	e594355c 	ldr	r3, [r4, #1372]
  56c6b4:	e3530001 	cmp	r3, #1	; 0x1
  56c6b8:	da000001 	ble	56c6c4 <_ZN9Character17updateCoverFacingEv+0x3c>
  56c6bc:	e28dd01c 	add	sp, sp, #28	; 0x1c
  56c6c0:	e8bd8030 	pop	{r4, r5, pc}
  56c6c4:	e1a00004 	mov	r0, r4
  56c6c8:	ebfff98d 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  56c6cc:	e3500000 	cmp	r0, #0	; 0x0
  56c6d0:	0afffff9 	beq	56c6bc <_ZN9Character17updateCoverFacingEv+0x34>
  56c6d4:	e5943000 	ldr	r3, [r4]
  56c6d8:	e1a00004 	mov	r0, r4
  56c6dc:	e1a0e00f 	mov	lr, pc
  56c6e0:	e593f144 	ldr	pc, [r3, #324]
  56c6e4:	e3500000 	cmp	r0, #0	; 0x0
  56c6e8:	0afffff3 	beq	56c6bc <_ZN9Character17updateCoverFacingEv+0x34>
  56c6ec:	ebf8914b 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  56c6f0:	ebffa885 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  56c6f4:	e2505000 	subs	r5, r0, #0	; 0x0
  56c6f8:	1a000010 	bne	56c740 <_ZN9Character17updateCoverFacingEv+0xb8>
  56c6fc:	e594355c 	ldr	r3, [r4, #1372]
  56c700:	e3530001 	cmp	r3, #1	; 0x1
  56c704:	0a000002 	beq	56c714 <_ZN9Character17updateCoverFacingEv+0x8c>
  56c708:	e2833001 	add	r3, r3, #1	; 0x1
  56c70c:	e584355c 	str	r3, [r4, #1372]
  56c710:	eaffffe9 	b	56c6bc <_ZN9Character17updateCoverFacingEv+0x34>
  56c714:	ebfe53a2 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  56c718:	e5d4c558 	ldrb	ip, [r4, #1368]
  56c71c:	e309399a 	movw	r3, #39322	; 0x999a
  56c720:	e1a01005 	mov	r1, r5
  56c724:	e35c0000 	cmp	ip, #0	; 0x0
  56c728:	e1a02004 	mov	r2, r4
  56c72c:	e3433e99 	movt	r3, #16025	; 0x3e99
  56c730:	13a0c005 	movne	ip, #5	; 0x5
  56c734:	03a0c004 	moveq	ip, #4	; 0x4
  56c738:	e58dc000 	str	ip, [sp]
  56c73c:	ebfe56df 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  56c740:	e594355c 	ldr	r3, [r4, #1372]
  56c744:	eaffffef 	b	56c708 <_ZN9Character17updateCoverFacingEv+0x80>

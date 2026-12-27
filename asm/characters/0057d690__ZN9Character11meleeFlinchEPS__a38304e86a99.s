/* _ZN9Character11meleeFlinchEPS_
 * Character::meleeFlinch(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1773
 * Address: 0x0057d690  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1773
 * Status: analysis listing
 */

0057d690 <_ZN9Character11meleeFlinchEPS_>:
  57d690:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  57d694:	e5903884 	ldr	r3, [r0, #2180]
  57d698:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  57d69c:	e1a04000 	mov	r4, r0
  57d6a0:	e3530000 	cmp	r3, #0	; 0x0
  57d6a4:	e1a05001 	mov	r5, r1
  57d6a8:	0a000007 	beq	57d6cc <_ZN9Character11meleeFlinchEPS_+0x3c>
  57d6ac:	e30038b8 	movw	r3, #2232	; 0x8b8
  57d6b0:	e3a01000 	mov	r1, #0	; 0x0
  57d6b4:	e18060d3 	ldrd	r6, [r0, r3]
  57d6b8:	e3a00c01 	mov	r0, #256	; 0x100
  57d6bc:	e0062000 	and	r2, r6, r0
  57d6c0:	e0073001 	and	r3, r7, r1
  57d6c4:	e3520c01 	cmp	r2, #256	; 0x100
  57d6c8:	0a00004c 	beq	57d800 <_ZN9Character11meleeFlinchEPS_+0x170>
  57d6cc:	e5d4377c 	ldrb	r3, [r4, #1916]
  57d6d0:	e3530000 	cmp	r3, #0	; 0x0
  57d6d4:	1a000014 	bne	57d72c <_ZN9Character11meleeFlinchEPS_+0x9c>
  57d6d8:	e1a00004 	mov	r0, r4
  57d6dc:	ebffb588 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57d6e0:	e3500000 	cmp	r0, #0	; 0x0
  57d6e4:	0a000017 	beq	57d748 <_ZN9Character11meleeFlinchEPS_+0xb8>
  57d6e8:	e30038b8 	movw	r3, #2232	; 0x8b8
  57d6ec:	e3a01000 	mov	r1, #0	; 0x0
  57d6f0:	e3a00001 	mov	r0, #1	; 0x1
  57d6f4:	e18460d3 	ldrd	r6, [r4, r3]
  57d6f8:	e0062000 	and	r2, r6, r0
  57d6fc:	e0073001 	and	r3, r7, r1
  57d700:	e1921003 	orrs	r1, r2, r3
  57d704:	0a00000a 	beq	57d734 <_ZN9Character11meleeFlinchEPS_+0xa4>
  57d708:	e3a01000 	mov	r1, #0	; 0x0
  57d70c:	e3e03000 	mvn	r3, #0	; 0x0
  57d710:	e1a00004 	mov	r0, r4
  57d714:	e58d3000 	str	r3, [sp]
  57d718:	e3a0200e 	mov	r2, #14	; 0xe
  57d71c:	e594c000 	ldr	ip, [r4]
  57d720:	e1a03001 	mov	r3, r1
  57d724:	e1a0e00f 	mov	lr, pc
  57d728:	e59cf0d0 	ldr	pc, [ip, #208]
  57d72c:	e28dd01c 	add	sp, sp, #28	; 0x1c
  57d730:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  57d734:	e1a00004 	mov	r0, r4
  57d738:	e3a01f7d 	mov	r1, #500	; 0x1f4
  57d73c:	ebfff2be 	bl	57a23c <_ZN9Character11hasAttackedEj>
  57d740:	e3500000 	cmp	r0, #0	; 0x0
  57d744:	1affffef 	bne	57d708 <_ZN9Character11meleeFlinchEPS_+0x78>
  57d748:	e1a00004 	mov	r0, r4
  57d74c:	ebffb56c 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57d750:	e3500000 	cmp	r0, #0	; 0x0
  57d754:	0a00002c 	beq	57d80c <_ZN9Character11meleeFlinchEPS_+0x17c>
  57d758:	e1a00004 	mov	r0, r4
  57d75c:	eb017496 	bl	5da9bc <_ZN17GameObjectManager9isCritterEP11LevelObject>
  57d760:	e3500000 	cmp	r0, #0	; 0x0
  57d764:	1a000012 	bne	57d7b4 <_ZN9Character11meleeFlinchEPS_+0x124>
  57d768:	e59538d0 	ldr	r3, [r5, #2256]
  57d76c:	e3530006 	cmp	r3, #6	; 0x6
  57d770:	0a000038 	beq	57d858 <_ZN9Character11meleeFlinchEPS_+0x1c8>
  57d774:	ebfc98b8 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57d778:	e1a06000 	mov	r6, r0
  57d77c:	ebfc98b6 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57d780:	e5953000 	ldr	r3, [r5]
  57d784:	e1a07000 	mov	r7, r0
  57d788:	e1a00005 	mov	r0, r5
  57d78c:	e1a0e00f 	mov	lr, pc
  57d790:	e593f164 	ldr	pc, [r3, #356]
  57d794:	e590107c 	ldr	r1, [r0, #124]
  57d798:	e1a00007 	mov	r0, r7
  57d79c:	eb01a59e 	bl	5e6e1c <_ZNK16AnimationManager15getAnimationSetEi>
  57d7a0:	e1a01004 	mov	r1, r4
  57d7a4:	e2842070 	add	r2, r4, #112	; 0x70
  57d7a8:	e1a03000 	mov	r3, r0
  57d7ac:	e1a00006 	mov	r0, r6
  57d7b0:	eb01a0aa 	bl	5e5a60 <_ZNK16AnimationManager16switchAnimationsERK9CharacterRN4Data12AnimationSetERKS4_>
  57d7b4:	e59535f4 	ldr	r3, [r5, #1524]
  57d7b8:	e3530002 	cmp	r3, #2	; 0x2
  57d7bc:	e58435f8 	str	r3, [r4, #1528]
  57d7c0:	0a00001b 	beq	57d834 <_ZN9Character11meleeFlinchEPS_+0x1a4>
  57d7c4:	e5943000 	ldr	r3, [r4]
  57d7c8:	e1a00004 	mov	r0, r4
  57d7cc:	e59458b0 	ldr	r5, [r4, #2224]
  57d7d0:	e1a0e00f 	mov	lr, pc
  57d7d4:	e593f094 	ldr	pc, [r3, #148]
  57d7d8:	e1550000 	cmp	r5, r0
  57d7dc:	ca000014 	bgt	57d834 <_ZN9Character11meleeFlinchEPS_+0x1a4>
  57d7e0:	e59425f8 	ldr	r2, [r4, #1528]
  57d7e4:	e1a00004 	mov	r0, r4
  57d7e8:	e3a01047 	mov	r1, #71	; 0x47
  57d7ec:	e2822078 	add	r2, r2, #120	; 0x78
  57d7f0:	ebffe66d 	bl	5771ac <_ZN9Character9setActionEii>
  57d7f4:	e3a03001 	mov	r3, #1	; 0x1
  57d7f8:	e5c438de 	strb	r3, [r4, #2270]
  57d7fc:	eaffffca 	b	57d72c <_ZN9Character11meleeFlinchEPS_+0x9c>
  57d800:	e3530000 	cmp	r3, #0	; 0x0
  57d804:	1affffb0 	bne	57d6cc <_ZN9Character11meleeFlinchEPS_+0x3c>
  57d808:	eaffffc7 	b	57d72c <_ZN9Character11meleeFlinchEPS_+0x9c>
  57d80c:	e28d600c 	add	r6, sp, #12	; 0xc
  57d810:	e1a01005 	mov	r1, r5
  57d814:	e1a00006 	mov	r0, r6
  57d818:	e5953000 	ldr	r3, [r5]
  57d81c:	e1a0e00f 	mov	lr, pc
  57d820:	e593f06c 	ldr	pc, [r3, #108]
  57d824:	e1a00004 	mov	r0, r4
  57d828:	e1a01006 	mov	r1, r6
  57d82c:	ebffcbd4 	bl	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
  57d830:	eaffffc8 	b	57d758 <_ZN9Character11meleeFlinchEPS_+0xc8>
  57d834:	e3a01046 	mov	r1, #70	; 0x46
  57d838:	e3a0207a 	mov	r2, #122	; 0x7a
  57d83c:	e1a00004 	mov	r0, r4
  57d840:	ebffe659 	bl	5771ac <_ZN9Character9setActionEii>
  57d844:	e1a00004 	mov	r0, r4
  57d848:	ebffff82 	bl	57d658 <_ZN9Character8fallDownEv>
  57d84c:	e3a03000 	mov	r3, #0	; 0x0
  57d850:	e5c438de 	strb	r3, [r4, #2270]
  57d854:	eaffffb4 	b	57d72c <_ZN9Character11meleeFlinchEPS_+0x9c>
  57d858:	ebfc987f 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57d85c:	e1a06000 	mov	r6, r0
  57d860:	ebfc987d 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57d864:	e3a01074 	mov	r1, #116	; 0x74
  57d868:	eaffffcb 	b	57d79c <_ZN9Character11meleeFlinchEPS_+0x10c>

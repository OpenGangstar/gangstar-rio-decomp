/* _ZN9Character4moveEff
 * Character::move(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13160
 * Address: 0x0057b588  Size: 0x334
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 13160
 * Status: analysis listing
 */

0057b588 <_ZN9Character4moveEff>:
  57b588:	e30038b8 	movw	r3, #2232	; 0x8b8
  57b58c:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  57b590:	ed2d8b02 	vstmdb	sp!, {d8}
  57b594:	e1a04000 	mov	r4, r0
  57b598:	ee082a10 	fmsr	s16, r2
  57b59c:	e1a05001 	mov	r5, r1
  57b5a0:	e18000d3 	ldrd	r0, [r0, r3]
  57b5a4:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  57b5a8:	e3a07000 	mov	r7, #0	; 0x0
  57b5ac:	e0002006 	and	r2, r0, r6
  57b5b0:	e24dd014 	sub	sp, sp, #20	; 0x14
  57b5b4:	e3520102 	cmp	r2, #-2147483648	; 0x80000000
  57b5b8:	e0013007 	and	r3, r1, r7
  57b5bc:	0a000027 	beq	57b660 <_ZN9Character4moveEff+0xd8>
  57b5c0:	e3a06000 	mov	r6, #0	; 0x0
  57b5c4:	e3a07001 	mov	r7, #1	; 0x1
  57b5c8:	e0002006 	and	r2, r0, r6
  57b5cc:	e0013007 	and	r3, r1, r7
  57b5d0:	e3520000 	cmp	r2, #0	; 0x0
  57b5d4:	0a00001b 	beq	57b648 <_ZN9Character4moveEff+0xc0>
  57b5d8:	e5d43554 	ldrb	r3, [r4, #1364]
  57b5dc:	e3530000 	cmp	r3, #0	; 0x0
  57b5e0:	1a000021 	bne	57b66c <_ZN9Character4moveEff+0xe4>
  57b5e4:	e5d43623 	ldrb	r3, [r4, #1571]
  57b5e8:	e3530000 	cmp	r3, #0	; 0x0
  57b5ec:	1a000002 	bne	57b5fc <_ZN9Character4moveEff+0x74>
  57b5f0:	e5d43624 	ldrb	r3, [r4, #1572]
  57b5f4:	e3530000 	cmp	r3, #0	; 0x0
  57b5f8:	0a000026 	beq	57b698 <_ZN9Character4moveEff+0x110>
  57b5fc:	eeb58a40 	fcmpzs	s16
  57b600:	eef1fa10 	fmstat
  57b604:	1a00000c 	bne	57b63c <_ZN9Character4moveEff+0xb4>
  57b608:	e59439c0 	ldr	r3, [r4, #2496]
  57b60c:	e30f2ffe 	movw	r2, #65534	; 0xfffe
  57b610:	e34f2f87 	movt	r2, #65415	; 0xff87
  57b614:	e3530000 	cmp	r3, #0	; 0x0
  57b618:	e3e03000 	mvn	r3, #0	; 0x0
  57b61c:	e0017003 	and	r7, r1, r3
  57b620:	e30038b8 	movw	r3, #2232	; 0x8b8
  57b624:	e0006002 	and	r6, r0, r2
  57b628:	e1a00004 	mov	r0, r4
  57b62c:	e18460f3 	strd	r6, [r4, r3]
  57b630:	03a03001 	moveq	r3, #1	; 0x1
  57b634:	05c439b2 	strbeq	r3, [r4, #2482]
  57b638:	eb00130e 	bl	580278 <_ZN9Character13stopSprintingEv>
  57b63c:	e28dd014 	add	sp, sp, #20	; 0x14
  57b640:	ecbd8b02 	vldmia	sp!, {d8}
  57b644:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  57b648:	e3530001 	cmp	r3, #1	; 0x1
  57b64c:	0afffffa 	beq	57b63c <_ZN9Character4moveEff+0xb4>
  57b650:	e5d43554 	ldrb	r3, [r4, #1364]
  57b654:	e3530000 	cmp	r3, #0	; 0x0
  57b658:	0affffe1 	beq	57b5e4 <_ZN9Character4moveEff+0x5c>
  57b65c:	ea000002 	b	57b66c <_ZN9Character4moveEff+0xe4>
  57b660:	e3530000 	cmp	r3, #0	; 0x0
  57b664:	0afffff4 	beq	57b63c <_ZN9Character4moveEff+0xb4>
  57b668:	eaffffd4 	b	57b5c0 <_ZN9Character4moveEff+0x38>
  57b66c:	e5943000 	ldr	r3, [r4]
  57b670:	e1a00004 	mov	r0, r4
  57b674:	e1a0e00f 	mov	lr, pc
  57b678:	e593f144 	ldr	pc, [r3, #324]
  57b67c:	e3500000 	cmp	r0, #0	; 0x0
  57b680:	0affffed 	beq	57b63c <_ZN9Character4moveEff+0xb4>
  57b684:	e1a00004 	mov	r0, r4
  57b688:	e1a01005 	mov	r1, r5
  57b68c:	ee182a10 	fmrs	r2, s16
  57b690:	ebffff0e 	bl	57b2d0 <_ZN9Character11moveCoveredEff>
  57b694:	eaffffe8 	b	57b63c <_ZN9Character4moveEff+0xb4>
  57b698:	e5943778 	ldr	r3, [r4, #1912]
  57b69c:	e3530000 	cmp	r3, #0	; 0x0
  57b6a0:	1affffd5 	bne	57b5fc <_ZN9Character4moveEff+0x74>
  57b6a4:	e5940488 	ldr	r0, [r4, #1160]
  57b6a8:	eb01a97a 	bl	5e5c98 <_ZN16AnimationManager15isFullAnimationEi>
  57b6ac:	e3500000 	cmp	r0, #0	; 0x0
  57b6b0:	0284606c 	addeq	r6, r4, #108	; 0x6c
  57b6b4:	1a000029 	bne	57b760 <_ZN9Character4moveEff+0x1d8>
  57b6b8:	e1a00006 	mov	r0, r6
  57b6bc:	e3a01077 	mov	r1, #119	; 0x77
  57b6c0:	ebfd472e 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57b6c4:	e3500000 	cmp	r0, #0	; 0x0
  57b6c8:	0a000002 	beq	57b6d8 <_ZN9Character4moveEff+0x150>
  57b6cc:	e5d4347e 	ldrb	r3, [r4, #1150]
  57b6d0:	e3530000 	cmp	r3, #0	; 0x0
  57b6d4:	0affffd8 	beq	57b63c <_ZN9Character4moveEff+0xb4>
  57b6d8:	e3a03000 	mov	r3, #0	; 0x0
  57b6dc:	e1a00004 	mov	r0, r4
  57b6e0:	e5c435ec 	strb	r3, [r4, #1516]
  57b6e4:	e5c438de 	strb	r3, [r4, #2270]
  57b6e8:	ebffbd85 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57b6ec:	e3500000 	cmp	r0, #0	; 0x0
  57b6f0:	1a000053 	bne	57b844 <_ZN9Character4moveEff+0x2bc>
  57b6f4:	eeb58a40 	fcmpzs	s16
  57b6f8:	e3e03000 	mvn	r3, #0	; 0x0
  57b6fc:	e3a02000 	mov	r2, #0	; 0x0
  57b700:	e58435fc 	str	r3, [r4, #1532]
  57b704:	e58425f0 	str	r2, [r4, #1520]
  57b708:	e58435f8 	str	r3, [r4, #1528]
  57b70c:	eef1fa10 	fmstat
  57b710:	1a00001f 	bne	57b794 <_ZN9Character4moveEff+0x20c>
  57b714:	e30038b8 	movw	r3, #2232	; 0x8b8
  57b718:	e59429c0 	ldr	r2, [r4, #2496]
  57b71c:	e30f6ffe 	movw	r6, #65534	; 0xfffe
  57b720:	e3e07000 	mvn	r7, #0	; 0x0
  57b724:	e18480d3 	ldrd	r8, [r4, r3]
  57b728:	e3520000 	cmp	r2, #0	; 0x0
  57b72c:	e34f6f87 	movt	r6, #65415	; 0xff87
  57b730:	e0080006 	and	r0, r8, r6
  57b734:	e0091007 	and	r1, r9, r7
  57b738:	e18400f3 	strd	r0, [r4, r3]
  57b73c:	03a03001 	moveq	r3, #1	; 0x1
  57b740:	e1a00004 	mov	r0, r4
  57b744:	05c439b2 	strbeq	r3, [r4, #2482]
  57b748:	eb0012ca 	bl	580278 <_ZN9Character13stopSprintingEv>
  57b74c:	e1a00004 	mov	r0, r4
  57b750:	ee181a10 	fmrs	r1, s16
  57b754:	e5d429b2 	ldrb	r2, [r4, #2482]
  57b758:	ebfffd0e 	bl	57ab98 <_ZN9Character16setMoveAnimationEfb>
  57b75c:	eaffffb6 	b	57b63c <_ZN9Character4moveEff+0xb4>
  57b760:	e284606c 	add	r6, r4, #108	; 0x6c
  57b764:	e3a0108e 	mov	r1, #142	; 0x8e
  57b768:	e1a00006 	mov	r0, r6
  57b76c:	ebfd4703 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57b770:	e3500000 	cmp	r0, #0	; 0x0
  57b774:	0affffcf 	beq	57b6b8 <_ZN9Character4moveEff+0x130>
  57b778:	e59435f4 	ldr	r3, [r4, #1524]
  57b77c:	e3730001 	cmn	r3, #1	; 0x1
  57b780:	0affffcc 	beq	57b6b8 <_ZN9Character4moveEff+0x130>
  57b784:	e5d436eb 	ldrb	r3, [r4, #1771]
  57b788:	e3530000 	cmp	r3, #0	; 0x0
  57b78c:	1affffc9 	bne	57b6b8 <_ZN9Character4moveEff+0x130>
  57b790:	eaffffa9 	b	57b63c <_ZN9Character4moveEff+0xb4>
  57b794:	e30038b8 	movw	r3, #2232	; 0x8b8
  57b798:	e3a06001 	mov	r6, #1	; 0x1
  57b79c:	e3a07000 	mov	r7, #0	; 0x0
  57b7a0:	e18320d4 	ldrd	r2, [r3, r4]
  57b7a4:	e0020006 	and	r0, r2, r6
  57b7a8:	e0031007 	and	r1, r3, r7
  57b7ac:	e3500001 	cmp	r0, #1	; 0x1
  57b7b0:	0a000028 	beq	57b858 <_ZN9Character4moveEff+0x2d0>
  57b7b4:	e59419c0 	ldr	r1, [r4, #2496]
  57b7b8:	e3510000 	cmp	r1, #0	; 0x0
  57b7bc:	0a000009 	beq	57b7e8 <_ZN9Character4moveEff+0x260>
  57b7c0:	ee075a90 	fmsr	s15, r5
  57b7c4:	eeb07ae7 	fabss	s14, s15
  57b7c8:	eddf7a39 	flds	s15, [pc, #228]
  57b7cc:	e30038b8 	movw	r3, #2232	; 0x8b8
  57b7d0:	e18320d4 	ldrd	r2, [r3, r4]
  57b7d4:	eeb47ae7 	fcmpes	s14, s15
  57b7d8:	eef1fa10 	fmstat
  57b7dc:	53a01000 	movpl	r1, #0	; 0x0
  57b7e0:	43a01001 	movmi	r1, #1	; 0x1
  57b7e4:	e5c419b2 	strb	r1, [r4, #2482]
  57b7e8:	e3a01000 	mov	r1, #0	; 0x0
  57b7ec:	e3a00001 	mov	r0, #1	; 0x1
  57b7f0:	e1837001 	orr	r7, r3, r1
  57b7f4:	e30038b8 	movw	r3, #2232	; 0x8b8
  57b7f8:	e1826000 	orr	r6, r2, r0
  57b7fc:	e1a00004 	mov	r0, r4
  57b800:	e18460f3 	strd	r6, [r4, r3]
  57b804:	ebfffeac 	bl	57b2bc <_ZNK9Character16isLockedToTargetEv>
  57b808:	e3500000 	cmp	r0, #0	; 0x0
  57b80c:	1a000014 	bne	57b864 <_ZN9Character4moveEff+0x2dc>
  57b810:	e1a0000d 	mov	r0, sp
  57b814:	e1a01004 	mov	r1, r4
  57b818:	ee183a10 	fmrs	r3, s16
  57b81c:	e1a02005 	mov	r2, r5
  57b820:	ebfffbae 	bl	57a6e0 <_ZN9Character17calculateRotationEff>
  57b824:	e5943024 	ldr	r3, [r4, #36]
  57b828:	e1a0100d 	mov	r1, sp
  57b82c:	e1a0600d 	mov	r6, sp
  57b830:	e1a00003 	mov	r0, r3
  57b834:	e5933000 	ldr	r3, [r3]
  57b838:	e1a0e00f 	mov	lr, pc
  57b83c:	e593f0a0 	ldr	pc, [r3, #160]
  57b840:	eaffffc1 	b	57b74c <_ZN9Character4moveEff+0x1c4>
  57b844:	e59f306c 	ldr	r3, [pc, #108]	; 57b8b8 <_ZN9Character4moveEff+0x330>
  57b848:	e79f3003 	ldr	r3, [pc, r3]
  57b84c:	e5930000 	ldr	r0, [r3]
  57b850:	ebfcf694 	bl	4b92a8 <_ZN6Player14resetMeleeZoomEv>
  57b854:	eaffffa6 	b	57b6f4 <_ZN9Character4moveEff+0x16c>
  57b858:	e3510000 	cmp	r1, #0	; 0x0
  57b85c:	0affffe1 	beq	57b7e8 <_ZN9Character4moveEff+0x260>
  57b860:	eaffffd3 	b	57b7b4 <_ZN9Character4moveEff+0x22c>
  57b864:	e1a00004 	mov	r0, r4
  57b868:	ebffb805 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  57b86c:	e3500000 	cmp	r0, #0	; 0x0
  57b870:	1affffe6 	bne	57b810 <_ZN9Character4moveEff+0x288>
  57b874:	e5943000 	ldr	r3, [r4]
  57b878:	e1a00004 	mov	r0, r4
  57b87c:	e1a0e00f 	mov	lr, pc
  57b880:	e593f164 	ldr	pc, [r3, #356]
  57b884:	ebfb3995 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  57b888:	e3500000 	cmp	r0, #0	; 0x0
  57b88c:	1affffdf 	bne	57b810 <_ZN9Character4moveEff+0x288>
  57b890:	e30d370a 	movw	r3, #55050	; 0xd70a
  57b894:	e1a00004 	mov	r0, r4
  57b898:	e1a01005 	mov	r1, r5
  57b89c:	ee182a10 	fmrs	r2, s16
  57b8a0:	e3433c23 	movt	r3, #15395	; 0x3c23
  57b8a4:	ebfffe44 	bl	57b1bc <_ZN9Character9canRotateEfff>
  57b8a8:	e3500000 	cmp	r0, #0	; 0x0
  57b8ac:	0affffa6 	beq	57b74c <_ZN9Character4moveEff+0x1c4>
  57b8b0:	eaffffd6 	b	57b810 <_ZN9Character4moveEff+0x288>
  57b8b4:	3fc90fdb 	.word	0x3fc90fdb
  57b8b8:	0090d3a4 	.word	0x0090d3a4

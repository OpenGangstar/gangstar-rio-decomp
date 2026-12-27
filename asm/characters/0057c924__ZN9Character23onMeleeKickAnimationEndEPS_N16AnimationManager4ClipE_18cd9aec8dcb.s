/* _ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeKickAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16962
 * Address: 0x0057c924  Size: 0xdc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16962
 * Status: analysis listing
 */

0057c924 <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE>:
  57c924:	e24dd010 	sub	sp, sp, #16	; 0x10
  57c928:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  57c92c:	e24dd008 	sub	sp, sp, #8	; 0x8
  57c930:	e28dc024 	add	ip, sp, #36	; 0x24
  57c934:	e1a04000 	mov	r4, r0
  57c938:	e88c000e 	stm	ip, {r1, r2, r3}
  57c93c:	ebffb8f0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57c940:	e3500000 	cmp	r0, #0	; 0x0
  57c944:	1a000026 	bne	57c9e4 <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE+0xc0>
  57c948:	e59435f0 	ldr	r3, [r4, #1520]
  57c94c:	e3530000 	cmp	r3, #0	; 0x0
  57c950:	c2433001 	subgt	r3, r3, #1	; 0x1
  57c954:	d3e03000 	mvnle	r3, #0	; 0x0
  57c958:	c58435f0 	strgt	r3, [r4, #1520]
  57c95c:	c3a03000 	movgt	r3, #0	; 0x0
  57c960:	e58435f4 	str	r3, [r4, #1524]
  57c964:	e5943960 	ldr	r3, [r4, #2400]
  57c968:	e3530000 	cmp	r3, #0	; 0x0
  57c96c:	0a00000f 	beq	57c9b0 <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE+0x8c>
  57c970:	e593204c 	ldr	r2, [r3, #76]
  57c974:	e3a06002 	mov	r6, #2	; 0x2
  57c978:	e3a07000 	mov	r7, #0	; 0x0
  57c97c:	e1c281d8 	ldrd	r8, [r2, #24]
  57c980:	e0080006 	and	r0, r8, r6
  57c984:	e0091007 	and	r1, r9, r7
  57c988:	e1901001 	orrs	r1, r0, r1
  57c98c:	1a000007 	bne	57c9b0 <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE+0x8c>
  57c990:	e593c000 	ldr	ip, [r3]
  57c994:	e1a00003 	mov	r0, r3
  57c998:	e3a0200e 	mov	r2, #14	; 0xe
  57c99c:	e3e03000 	mvn	r3, #0	; 0x0
  57c9a0:	e58d3000 	str	r3, [sp]
  57c9a4:	e1a03001 	mov	r3, r1
  57c9a8:	e1a0e00f 	mov	lr, pc
  57c9ac:	e59cf0d0 	ldr	pc, [ip, #208]
  57c9b0:	e59fc040 	ldr	ip, [pc, #64]	; 57c9f8 <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE+0xd4>
  57c9b4:	e1a00004 	mov	r0, r4
  57c9b8:	e3a0108e 	mov	r1, #142	; 0x8e
  57c9bc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  57c9c0:	e79fc00c 	ldr	ip, [pc, ip]
  57c9c4:	e3a0307d 	mov	r3, #125	; 0x7d
  57c9c8:	e58dc030 	str	ip, [sp, #48]
  57c9cc:	e3a0c000 	mov	ip, #0	; 0x0
  57c9d0:	e58dc034 	str	ip, [sp, #52]
  57c9d4:	e28dd008 	add	sp, sp, #8	; 0x8
  57c9d8:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  57c9dc:	e28dd010 	add	sp, sp, #16	; 0x10
  57c9e0:	eaffea26 	b	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57c9e4:	e59f3010 	ldr	r3, [pc, #16]	; 57c9fc <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE+0xd8>
  57c9e8:	e79f3003 	ldr	r3, [pc, r3]
  57c9ec:	e5930000 	ldr	r0, [r3]
  57c9f0:	ebfcf22c 	bl	4b92a8 <_ZN6Player14resetMeleeZoomEv>
  57c9f4:	eaffffd3 	b	57c948 <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE+0x24>
  57c9f8:	0090ae24 	.word	0x0090ae24
  57c9fc:	0090c204 	.word	0x0090c204

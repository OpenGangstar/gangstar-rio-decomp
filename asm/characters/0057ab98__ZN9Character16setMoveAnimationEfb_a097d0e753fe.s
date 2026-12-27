/* _ZN9Character16setMoveAnimationEfb
 * Character::setMoveAnimation(float, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27714
 * Address: 0x0057ab98  Size: 0x328
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 27714
 * Status: analysis listing
 */

0057ab98 <_ZN9Character16setMoveAnimationEfb>:
  57ab98:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  57ab9c:	ed2d8b02 	vstmdb	sp!, {d8}
  57aba0:	e1a04000 	mov	r4, r0
  57aba4:	ee081a10 	fmsr	s16, r1
  57aba8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  57abac:	e280006c 	add	r0, r0, #108	; 0x6c
  57abb0:	e3a01094 	mov	r1, #148	; 0x94
  57abb4:	e1a07002 	mov	r7, r2
  57abb8:	ebfd49f0 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  57abbc:	e2506000 	subs	r6, r0, #0	; 0x0
  57abc0:	13a055fe 	movne	r5, #1065353216	; 0x3f800000
  57abc4:	0a000003 	beq	57abd8 <_ZN9Character16setMoveAnimationEfb+0x40>
  57abc8:	e1a00005 	mov	r0, r5
  57abcc:	e28dd00c 	add	sp, sp, #12	; 0xc
  57abd0:	ecbd8b02 	vldmia	sp!, {d8}
  57abd4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  57abd8:	ee181a10 	fmrs	r1, s16
  57abdc:	e1a00004 	mov	r0, r4
  57abe0:	ebffffda 	bl	57ab50 <_ZN9Character14calculateScaleEf>
  57abe4:	e5c4697d 	strb	r6, [r4, #2429]
  57abe8:	e1a05000 	mov	r5, r0
  57abec:	e1a00004 	mov	r0, r4
  57abf0:	ebffbb22 	bl	569880 <_ZNK9Character9isInWaterEv>
  57abf4:	e3500000 	cmp	r0, #0	; 0x0
  57abf8:	1a00003a 	bne	57ace8 <_ZN9Character16setMoveAnimationEfb+0x150>
  57abfc:	e5d4397e 	ldrb	r3, [r4, #2430]
  57ac00:	e3530000 	cmp	r3, #0	; 0x0
  57ac04:	1a000021 	bne	57ac90 <_ZN9Character16setMoveAnimationEfb+0xf8>
  57ac08:	eddf7aaa 	flds	s15, [pc, #680]
  57ac0c:	eeb48ae7 	fcmpes	s16, s15
  57ac10:	eef1fa10 	fmstat
  57ac14:	da000043 	ble	57ad28 <_ZN9Character16setMoveAnimationEfb+0x190>
  57ac18:	e30038b8 	movw	r3, #2232	; 0x8b8
  57ac1c:	e3570000 	cmp	r7, #0	; 0x0
  57ac20:	e3e0670a 	mvn	r6, #2621440	; 0x280000
  57ac24:	e3e07000 	mvn	r7, #0	; 0x0
  57ac28:	e18480d3 	ldrd	r8, [r4, r3]
  57ac2c:	e0080006 	and	r0, r8, r6
  57ac30:	e0091007 	and	r1, r9, r7
  57ac34:	e18400f3 	strd	r0, [r4, r3]
  57ac38:	0a000062 	beq	57adc8 <_ZN9Character16setMoveAnimationEfb+0x230>
  57ac3c:	e59429c0 	ldr	r2, [r4, #2496]
  57ac40:	e3a08601 	mov	r8, #1048576	; 0x100000
  57ac44:	e3a09000 	mov	r9, #0	; 0x0
  57ac48:	e1806008 	orr	r6, r0, r8
  57ac4c:	e3520000 	cmp	r2, #0	; 0x0
  57ac50:	e1817009 	orr	r7, r1, r9
  57ac54:	e18460f3 	strd	r6, [r4, r3]
  57ac58:	1a000064 	bne	57adf0 <_ZN9Character16setMoveAnimationEfb+0x258>
  57ac5c:	e3a01092 	mov	r1, #146	; 0x92
  57ac60:	e59fc254 	ldr	ip, [pc, #596]	; 57aebc <_ZN9Character16setMoveAnimationEfb+0x324>
  57ac64:	e1a00004 	mov	r0, r4
  57ac68:	e594352c 	ldr	r3, [r4, #1324]
  57ac6c:	e1a02005 	mov	r2, r5
  57ac70:	e79fc00c 	ldr	ip, [pc, ip]
  57ac74:	e58dc000 	str	ip, [sp]
  57ac78:	e3a0c000 	mov	ip, #0	; 0x0
  57ac7c:	e58dc004 	str	ip, [sp, #4]
  57ac80:	ebfff17e 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  57ac84:	e3a0307d 	mov	r3, #125	; 0x7d
  57ac88:	e584352c 	str	r3, [r4, #1324]
  57ac8c:	eaffffcd 	b	57abc8 <_ZN9Character16setMoveAnimationEfb+0x30>
  57ac90:	eeb58ac0 	fcmpezs	s16
  57ac94:	eef1fa10 	fmstat
  57ac98:	daffffda 	ble	57ac08 <_ZN9Character16setMoveAnimationEfb+0x70>
  57ac9c:	e30038b8 	movw	r3, #2232	; 0x8b8
  57aca0:	e3a08601 	mov	r8, #1048576	; 0x100000
  57aca4:	e3a09000 	mov	r9, #0	; 0x0
  57aca8:	e3a0609f 	mov	r6, #159	; 0x9f
  57acac:	e184a0d3 	ldrd	sl, [r4, r3]
  57acb0:	e3a055fe 	mov	r5, #1065353216	; 0x3f800000
  57acb4:	e18b1009 	orr	r1, fp, r9
  57acb8:	e18a0008 	orr	r0, sl, r8
  57acbc:	e18400f3 	strd	r0, [r4, r3]
  57acc0:	ebfca365 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57acc4:	e2841070 	add	r1, r4, #112	; 0x70
  57acc8:	e1a03001 	mov	r3, r1
  57accc:	e1a02006 	mov	r2, r6
  57acd0:	e58d6000 	str	r6, [sp]
  57acd4:	eb01ab8d 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  57acd8:	e3a03000 	mov	r3, #0	; 0x0
  57acdc:	e1a01006 	mov	r1, r6
  57ace0:	e5c436ea 	strb	r3, [r4, #1770]
  57ace4:	eaffffdd 	b	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57ace8:	e1a00004 	mov	r0, r4
  57acec:	eb005d76 	bl	5922cc <_ZNK9Character10isInTurretEv>
  57acf0:	e3500000 	cmp	r0, #0	; 0x0
  57acf4:	1affffc0 	bne	57abfc <_ZN9Character16setMoveAnimationEfb+0x64>
  57acf8:	eeb58ac0 	fcmpezs	s16
  57acfc:	eef1fa10 	fmstat
  57ad00:	d3a010a1 	movle	r1, #161	; 0xa1
  57ad04:	d3a055fe 	movle	r5, #1065353216	; 0x3f800000
  57ad08:	daffffd4 	ble	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57ad0c:	e5d4197e 	ldrb	r1, [r4, #2430]
  57ad10:	e3a03001 	mov	r3, #1	; 0x1
  57ad14:	e5c4397d 	strb	r3, [r4, #2429]
  57ad18:	e3510000 	cmp	r1, #0	; 0x0
  57ad1c:	03a010a0 	moveq	r1, #160	; 0xa0
  57ad20:	13a010a2 	movne	r1, #162	; 0xa2
  57ad24:	eaffffcd 	b	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57ad28:	eeb58ac0 	fcmpezs	s16
  57ad2c:	eef1fa10 	fmstat
  57ad30:	da000012 	ble	57ad80 <_ZN9Character16setMoveAnimationEfb+0x1e8>
  57ad34:	e30038b8 	movw	r3, #2232	; 0x8b8
  57ad38:	e3570000 	cmp	r7, #0	; 0x0
  57ad3c:	e3e06605 	mvn	r6, #5242880	; 0x500000
  57ad40:	e3e07000 	mvn	r7, #0	; 0x0
  57ad44:	e18480d3 	ldrd	r8, [r4, r3]
  57ad48:	e0080006 	and	r0, r8, r6
  57ad4c:	e0091007 	and	r1, r9, r7
  57ad50:	e18400f3 	strd	r0, [r4, r3]
  57ad54:	0a000045 	beq	57ae70 <_ZN9Character16setMoveAnimationEfb+0x2d8>
  57ad58:	e59429c0 	ldr	r2, [r4, #2496]
  57ad5c:	e3a08702 	mov	r8, #524288	; 0x80000
  57ad60:	e3a09000 	mov	r9, #0	; 0x0
  57ad64:	e1806008 	orr	r6, r0, r8
  57ad68:	e3520000 	cmp	r2, #0	; 0x0
  57ad6c:	e1817009 	orr	r7, r1, r9
  57ad70:	e18460f3 	strd	r6, [r4, r3]
  57ad74:	1a000035 	bne	57ae50 <_ZN9Character16setMoveAnimationEfb+0x2b8>
  57ad78:	e3a010d4 	mov	r1, #212	; 0xd4
  57ad7c:	eaffffb7 	b	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57ad80:	e30028b8 	movw	r2, #2232	; 0x8b8
  57ad84:	e3530000 	cmp	r3, #0	; 0x0
  57ad88:	e3e0671e 	mvn	r6, #7864320	; 0x780000
  57ad8c:	e3e07000 	mvn	r7, #0	; 0x0
  57ad90:	e18480d2 	ldrd	r8, [r4, r2]
  57ad94:	e0091007 	and	r1, r9, r7
  57ad98:	e0080006 	and	r0, r8, r6
  57ad9c:	e18400f2 	strd	r0, [r4, r2]
  57ada0:	13a01094 	movne	r1, #148	; 0x94
  57ada4:	1a000003 	bne	57adb8 <_ZN9Character16setMoveAnimationEfb+0x220>
  57ada8:	e59439c0 	ldr	r3, [r4, #2496]
  57adac:	e3530000 	cmp	r3, #0	; 0x0
  57adb0:	1a00001e 	bne	57ae30 <_ZN9Character16setMoveAnimationEfb+0x298>
  57adb4:	e3a0104f 	mov	r1, #79	; 0x4f
  57adb8:	e3a03000 	mov	r3, #0	; 0x0
  57adbc:	e3a055fe 	mov	r5, #1065353216	; 0x3f800000
  57adc0:	e5c4397e 	strb	r3, [r4, #2430]
  57adc4:	eaffffa5 	b	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57adc8:	e59429c0 	ldr	r2, [r4, #2496]
  57adcc:	e3a08501 	mov	r8, #4194304	; 0x400000
  57add0:	e3a09000 	mov	r9, #0	; 0x0
  57add4:	e1806008 	orr	r6, r0, r8
  57add8:	e3520000 	cmp	r2, #0	; 0x0
  57addc:	e1817009 	orr	r7, r1, r9
  57ade0:	e18460f3 	strd	r6, [r4, r3]
  57ade4:	1a000009 	bne	57ae10 <_ZN9Character16setMoveAnimationEfb+0x278>
  57ade8:	e3a01007 	mov	r1, #7	; 0x7
  57adec:	eaffff9b 	b	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57adf0:	ebfca319 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57adf4:	e2841070 	add	r1, r4, #112	; 0x70
  57adf8:	e3a02005 	mov	r2, #5	; 0x5
  57adfc:	eb01b014 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57ae00:	e3500000 	cmp	r0, #0	; 0x0
  57ae04:	c3a01005 	movgt	r1, #5	; 0x5
  57ae08:	caffff94 	bgt	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57ae0c:	eaffff92 	b	57ac5c <_ZN9Character16setMoveAnimationEfb+0xc4>
  57ae10:	ebfca311 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57ae14:	e2841070 	add	r1, r4, #112	; 0x70
  57ae18:	e3a02002 	mov	r2, #2	; 0x2
  57ae1c:	eb01b00c 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57ae20:	e3500000 	cmp	r0, #0	; 0x0
  57ae24:	c3a01002 	movgt	r1, #2	; 0x2
  57ae28:	caffff8c 	bgt	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57ae2c:	eaffffed 	b	57ade8 <_ZN9Character16setMoveAnimationEfb+0x250>
  57ae30:	ebfca309 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57ae34:	e2841070 	add	r1, r4, #112	; 0x70
  57ae38:	e3a02004 	mov	r2, #4	; 0x4
  57ae3c:	eb01b004 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57ae40:	e3500000 	cmp	r0, #0	; 0x0
  57ae44:	daffffda 	ble	57adb4 <_ZN9Character16setMoveAnimationEfb+0x21c>
  57ae48:	e3a01004 	mov	r1, #4	; 0x4
  57ae4c:	eaffffd9 	b	57adb8 <_ZN9Character16setMoveAnimationEfb+0x220>
  57ae50:	ebfca301 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57ae54:	e2841070 	add	r1, r4, #112	; 0x70
  57ae58:	e3a02006 	mov	r2, #6	; 0x6
  57ae5c:	eb01affc 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57ae60:	e3500000 	cmp	r0, #0	; 0x0
  57ae64:	c3a01006 	movgt	r1, #6	; 0x6
  57ae68:	caffff7c 	bgt	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57ae6c:	eaffffc1 	b	57ad78 <_ZN9Character16setMoveAnimationEfb+0x1e0>
  57ae70:	e59429c0 	ldr	r2, [r4, #2496]
  57ae74:	e3a08602 	mov	r8, #2097152	; 0x200000
  57ae78:	e3a09000 	mov	r9, #0	; 0x0
  57ae7c:	e1806008 	orr	r6, r0, r8
  57ae80:	e3520000 	cmp	r2, #0	; 0x0
  57ae84:	e1817009 	orr	r7, r1, r9
  57ae88:	e18460f3 	strd	r6, [r4, r3]
  57ae8c:	1a000001 	bne	57ae98 <_ZN9Character16setMoveAnimationEfb+0x300>
  57ae90:	e3a01009 	mov	r1, #9	; 0x9
  57ae94:	eaffff71 	b	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57ae98:	ebfca2ef 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  57ae9c:	e2841070 	add	r1, r4, #112	; 0x70
  57aea0:	e3a02003 	mov	r2, #3	; 0x3
  57aea4:	eb01afea 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  57aea8:	e3500000 	cmp	r0, #0	; 0x0
  57aeac:	c3a01003 	movgt	r1, #3	; 0x3
  57aeb0:	caffff6a 	bgt	57ac60 <_ZN9Character16setMoveAnimationEfb+0xc8>
  57aeb4:	eafffff5 	b	57ae90 <_ZN9Character16setMoveAnimationEfb+0x2f8>
  57aeb8:	3eb33334 	.word	0x3eb33334
  57aebc:	0090cb74 	.word	0x0090cb74

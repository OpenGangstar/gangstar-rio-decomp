/* _ZN9Character11applyDamageEiiP11LevelObjecti
 * Character::applyDamage(int, int, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35179
 * Address: 0x0057baa8  Size: 0x8f4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35179
 * Status: analysis listing
 */

0057baa8 <_ZN9Character11applyDamageEiiP11LevelObjecti>:
  57baa8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  57baac:	ed2d8b02 	vstmdb	sp!, {d8}
  57bab0:	e24dd024 	sub	sp, sp, #36	; 0x24
  57bab4:	e1a08001 	mov	r8, r1
  57bab8:	e1a07002 	mov	r7, r2
  57babc:	e1a06003 	mov	r6, r3
  57bac0:	e1a04000 	mov	r4, r0
  57bac4:	ebffbc88 	bl	56acec <_ZNK9Character8isPlayerEv>
  57bac8:	e59f56ec 	ldr	r5, [pc, #1772]	; 57c1bc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x714>
  57bacc:	e08f5005 	add	r5, pc, r5
  57bad0:	e3500000 	cmp	r0, #0	; 0x0
  57bad4:	1a000004 	bne	57baec <_ZN9Character11applyDamageEiiP11LevelObjecti+0x44>
  57bad8:	e59fa6ec 	ldr	sl, [pc, #1772]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57badc:	e795300a 	ldr	r3, [r5, sl]
  57bae0:	e5933000 	ldr	r3, [r3]
  57bae4:	e1530006 	cmp	r3, r6
  57bae8:	0a00003a 	beq	57bbd8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x130>
  57baec:	e594389c 	ldr	r3, [r4, #2204]
  57baf0:	e3530000 	cmp	r3, #0	; 0x0
  57baf4:	da00003a 	ble	57bbe4 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x13c>
  57baf8:	e3560000 	cmp	r6, #0	; 0x0
  57bafc:	0a000007 	beq	57bb20 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x78>
  57bb00:	e596304c 	ldr	r3, [r6, #76]
  57bb04:	e3a00002 	mov	r0, #2	; 0x2
  57bb08:	e3a01000 	mov	r1, #0	; 0x0
  57bb0c:	e1c3a1d8 	ldrd	sl, [r3, #24]
  57bb10:	e00a2000 	and	r2, sl, r0
  57bb14:	e00b3001 	and	r3, fp, r1
  57bb18:	e1920003 	orrs	r0, r2, r3
  57bb1c:	1a000040 	bne	57bc24 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x17c>
  57bb20:	e3580000 	cmp	r8, #0	; 0x0
  57bb24:	ba000032 	blt	57bbf4 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x14c>
  57bb28:	e5943000 	ldr	r3, [r4]
  57bb2c:	e1a00004 	mov	r0, r4
  57bb30:	e1a01008 	mov	r1, r8
  57bb34:	e3a0a000 	mov	sl, #0	; 0x0
  57bb38:	e58da00c 	str	sl, [sp, #12]
  57bb3c:	e1a0e00f 	mov	lr, pc
  57bb40:	e593f170 	ldr	pc, [r3, #368]
  57bb44:	e1a09000 	mov	r9, r0
  57bb48:	e59f3670 	ldr	r3, [pc, #1648]	; 57c1c0 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x718>
  57bb4c:	e795a003 	ldr	sl, [r5, r3]
  57bb50:	e59a0000 	ldr	r0, [sl]
  57bb54:	e3500000 	cmp	r0, #0	; 0x0
  57bb58:	0a0001ce 	beq	57c298 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x7f0>
  57bb5c:	e2841070 	add	r1, r4, #112	; 0x70
  57bb60:	e3a02040 	mov	r2, #64	; 0x40
  57bb64:	e1a03001 	mov	r3, r1
  57bb68:	e3a0c057 	mov	ip, #87	; 0x57
  57bb6c:	e58dc000 	str	ip, [sp]
  57bb70:	eb01a7e6 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  57bb74:	e357000c 	cmp	r7, #12	; 0xc
  57bb78:	1357000e 	cmpne	r7, #14	; 0xe
  57bb7c:	159d3050 	ldrne	r3, [sp, #80]
  57bb80:	158436fc 	strne	r3, [r4, #1788]
  57bb84:	e3570011 	cmp	r7, #17	; 0x11
  57bb88:	908ff107 	addls	pc, pc, r7, lsl #2
  57bb8c:	ea000039 	b	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57bb90:	ea000080 	b	57bd98 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x2f0>
  57bb94:	ea00007f 	b	57bd98 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x2f0>
  57bb98:	ea0000bf 	b	57be9c <_ZN9Character11applyDamageEiiP11LevelObjecti+0x3f4>
  57bb9c:	ea000110 	b	57bfe4 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x53c>
  57bba0:	ea000125 	b	57c03c <_ZN9Character11applyDamageEiiP11LevelObjecti+0x594>
  57bba4:	ea000196 	b	57c204 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x75c>
  57bba8:	ea0001a1 	b	57c234 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x78c>
  57bbac:	ea00012e 	b	57c06c <_ZN9Character11applyDamageEiiP11LevelObjecti+0x5c4>
  57bbb0:	ea00013a 	b	57c0a0 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x5f8>
  57bbb4:	ea000147 	b	57c0d8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x630>
  57bbb8:	ea00014f 	b	57c0fc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x654>
  57bbbc:	ea000023 	b	57bc50 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1a8>
  57bbc0:	ea000070 	b	57bd88 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x2e0>
  57bbc4:	ea00016b 	b	57c178 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x6d0>
  57bbc8:	ea000181 	b	57c1d4 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x72c>
  57bbcc:	ea000166 	b	57c16c <_ZN9Character11applyDamageEiiP11LevelObjecti+0x6c4>
  57bbd0:	ea0001aa 	b	57c280 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x7d8>
  57bbd4:	ea0000e6 	b	57bf74 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x4cc>
  57bbd8:	e5943008 	ldr	r3, [r4, #8]
  57bbdc:	e3130004 	tst	r3, #4	; 0x4
  57bbe0:	1affffc1 	bne	57baec <_ZN9Character11applyDamageEiiP11LevelObjecti+0x44>
  57bbe4:	e3a00000 	mov	r0, #0	; 0x0
  57bbe8:	e28dd024 	add	sp, sp, #36	; 0x24
  57bbec:	ecbd8b02 	vldmia	sp!, {d8}
  57bbf0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  57bbf4:	e5943000 	ldr	r3, [r4]
  57bbf8:	e3a02001 	mov	r2, #1	; 0x1
  57bbfc:	e1a00004 	mov	r0, r4
  57bc00:	e2681000 	rsb	r1, r8, #0	; 0x0
  57bc04:	e58d200c 	str	r2, [sp, #12]
  57bc08:	e1a0e00f 	mov	lr, pc
  57bc0c:	e593f170 	ldr	pc, [r3, #368]
  57bc10:	e59438b0 	ldr	r3, [r4, #2224]
  57bc14:	e1a09000 	mov	r9, r0
  57bc18:	e0833000 	add	r3, r3, r0
  57bc1c:	e58438b0 	str	r3, [r4, #2224]
  57bc20:	eaffffc8 	b	57bb48 <_ZN9Character11applyDamageEiiP11LevelObjecti+0xa0>
  57bc24:	e1a00006 	mov	r0, r6
  57bc28:	ebffbc2f 	bl	56acec <_ZNK9Character8isPlayerEv>
  57bc2c:	e3500000 	cmp	r0, #0	; 0x0
  57bc30:	1affffba 	bne	57bb20 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x78>
  57bc34:	ebf85226 	bl	3904d4 <_ZN15FactionsManager11getInstanceEv>
  57bc38:	e59418d0 	ldr	r1, [r4, #2256]
  57bc3c:	e59628d0 	ldr	r2, [r6, #2256]
  57bc40:	ebfc3936 	bl	48a120 <_ZN15FactionsManager10isFriendlyEii>
  57bc44:	e3500000 	cmp	r0, #0	; 0x0
  57bc48:	1affffe5 	bne	57bbe4 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x13c>
  57bc4c:	eaffffb3 	b	57bb20 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x78>
  57bc50:	e30038b8 	movw	r3, #2232	; 0x8b8
  57bc54:	e3a00701 	mov	r0, #262144	; 0x40000
  57bc58:	e3a01000 	mov	r1, #0	; 0x0
  57bc5c:	e184a0d3 	ldrd	sl, [r4, r3]
  57bc60:	e00a2000 	and	r2, sl, r0
  57bc64:	e00b3001 	and	r3, fp, r1
  57bc68:	e3520701 	cmp	r2, #262144	; 0x40000
  57bc6c:	1a000045 	bne	57bd88 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x2e0>
  57bc70:	e3530000 	cmp	r3, #0	; 0x0
  57bc74:	1a000043 	bne	57bd88 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x2e0>
  57bc78:	e59fa54c 	ldr	sl, [pc, #1356]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57bc7c:	e3a08000 	mov	r8, #0	; 0x0
  57bc80:	e3560000 	cmp	r6, #0	; 0x0
  57bc84:	059426f8 	ldreq	r2, [r4, #1784]
  57bc88:	0a000001 	beq	57bc94 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1ec>
  57bc8c:	e1a02006 	mov	r2, r6
  57bc90:	e58466f8 	str	r6, [r4, #1784]
  57bc94:	e795300a 	ldr	r3, [r5, sl]
  57bc98:	e5933000 	ldr	r3, [r3]
  57bc9c:	e1530002 	cmp	r3, r2
  57bca0:	0a00002d 	beq	57bd5c <_ZN9Character11applyDamageEiiP11LevelObjecti+0x2b4>
  57bca4:	e1a00003 	mov	r0, r3
  57bca8:	e5933000 	ldr	r3, [r3]
  57bcac:	e58d2014 	str	r2, [sp, #20]
  57bcb0:	e1a0e00f 	mov	lr, pc
  57bcb4:	e593f140 	ldr	pc, [r3, #320]
  57bcb8:	e59d2014 	ldr	r2, [sp, #20]
  57bcbc:	e1520000 	cmp	r2, r0
  57bcc0:	0a000025 	beq	57bd5c <_ZN9Character11applyDamageEiiP11LevelObjecti+0x2b4>
  57bcc4:	e5d429b1 	ldrb	r2, [r4, #2481]
  57bcc8:	e3520000 	cmp	r2, #0	; 0x0
  57bccc:	1a000014 	bne	57bd24 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x27c>
  57bcd0:	e3560000 	cmp	r6, #0	; 0x0
  57bcd4:	13580000 	cmpne	r8, #0	; 0x0
  57bcd8:	da000008 	ble	57bd00 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x258>
  57bcdc:	e596304c 	ldr	r3, [r6, #76]
  57bce0:	e3a0b000 	mov	fp, #0	; 0x0
  57bce4:	e3a0a002 	mov	sl, #2	; 0x2
  57bce8:	e1c301d8 	ldrd	r0, [r3, #24]
  57bcec:	e1cd01f8 	strd	r0, [sp, #24]
  57bcf0:	e000000a 	and	r0, r0, sl
  57bcf4:	e001100b 	and	r1, r1, fp
  57bcf8:	e190b001 	orrs	fp, r0, r1
  57bcfc:	1a00001b 	bne	57bd70 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x2c8>
  57bd00:	e3570005 	cmp	r7, #5	; 0x5
  57bd04:	0a000171 	beq	57c2d0 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x828>
  57bd08:	e59d000c 	ldr	r0, [sp, #12]
  57bd0c:	e3500000 	cmp	r0, #0	; 0x0
  57bd10:	1a000003 	bne	57bd24 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x27c>
  57bd14:	e3590000 	cmp	r9, #0	; 0x0
  57bd18:	a594389c 	ldrge	r3, [r4, #2204]
  57bd1c:	a0699003 	rsbge	r9, r9, r3
  57bd20:	a584989c 	strge	r9, [r4, #2204]
  57bd24:	e5d43739 	ldrb	r3, [r4, #1849]
  57bd28:	e3530000 	cmp	r3, #0	; 0x0
  57bd2c:	03a00001 	moveq	r0, #1	; 0x1
  57bd30:	0affffac 	beq	57bbe8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x140>
  57bd34:	e5943000 	ldr	r3, [r4]
  57bd38:	e1a00004 	mov	r0, r4
  57bd3c:	e1a0e00f 	mov	lr, pc
  57bd40:	e593f094 	ldr	pc, [r3, #148]
  57bd44:	e1a00004 	mov	r0, r4
  57bd48:	e5943000 	ldr	r3, [r4]
  57bd4c:	e1a0e00f 	mov	lr, pc
  57bd50:	e593f090 	ldr	pc, [r3, #144]
  57bd54:	e3a00001 	mov	r0, #1	; 0x1
  57bd58:	eaffffa2 	b	57bbe8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x140>
  57bd5c:	e5d438f5 	ldrb	r3, [r4, #2293]
  57bd60:	e3530000 	cmp	r3, #0	; 0x0
  57bd64:	13a03001 	movne	r3, #1	; 0x1
  57bd68:	15c438f4 	strbne	r3, [r4, #2292]
  57bd6c:	eaffffd4 	b	57bcc4 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x21c>
  57bd70:	e1a00006 	mov	r0, r6
  57bd74:	e1a01008 	mov	r1, r8
  57bd78:	e5963000 	ldr	r3, [r6]
  57bd7c:	e1a0e00f 	mov	lr, pc
  57bd80:	e593f178 	ldr	pc, [r3, #376]
  57bd84:	eaffffdd 	b	57bd00 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x258>
  57bd88:	e594989c 	ldr	r9, [r4, #2204]
  57bd8c:	e3a08000 	mov	r8, #0	; 0x0
  57bd90:	e59fa434 	ldr	sl, [pc, #1076]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57bd94:	eaffffb9 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57bd98:	e1a01009 	mov	r1, r9
  57bd9c:	e5943000 	ldr	r3, [r4]
  57bda0:	e1a00004 	mov	r0, r4
  57bda4:	e1a0e00f 	mov	lr, pc
  57bda8:	e593f16c 	ldr	pc, [r3, #364]
  57bdac:	ee078a90 	fmsr	s15, r8
  57bdb0:	eeb87ae7 	fsitos	s14, s15
  57bdb4:	e2841c06 	add	r1, r4, #1536	; 0x600
  57bdb8:	e2811008 	add	r1, r1, #8	; 0x8
  57bdbc:	edd17a00 	flds	s15, [r1]
  57bdc0:	e3a02001 	mov	r2, #1	; 0x1
  57bdc4:	e1a01006 	mov	r1, r6
  57bdc8:	ee276a27 	fmuls	s12, s14, s15
  57bdcc:	ed9f7bf5 	vldr	d7, [pc, #980]	; 57c1a8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x700>
  57bdd0:	eeb76ac6 	fcvtds	d6, s12
  57bdd4:	ee267b07 	fmuld	d7, d6, d7
  57bdd8:	eefd7bc7 	ftosizd	s15, d7
  57bddc:	ee173a90 	fmrs	r3, s15
  57bde0:	e0639000 	rsb	r9, r3, r0
  57bde4:	e1a00004 	mov	r0, r4
  57bde8:	ebfffede 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  57bdec:	e5943884 	ldr	r3, [r4, #2180]
  57bdf0:	e3530000 	cmp	r3, #0	; 0x0
  57bdf4:	0a000007 	beq	57be18 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x370>
  57bdf8:	e30038b8 	movw	r3, #2232	; 0x8b8
  57bdfc:	e3a00c01 	mov	r0, #256	; 0x100
  57be00:	e3a01000 	mov	r1, #0	; 0x0
  57be04:	e184a0d3 	ldrd	sl, [r4, r3]
  57be08:	e00a2000 	and	r2, sl, r0
  57be0c:	e00b3001 	and	r3, fp, r1
  57be10:	e3520c01 	cmp	r2, #256	; 0x100
  57be14:	0a000143 	beq	57c328 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x880>
  57be18:	e5943000 	ldr	r3, [r4]
  57be1c:	e1a00004 	mov	r0, r4
  57be20:	e3a01014 	mov	r1, #20	; 0x14
  57be24:	e1a0e00f 	mov	lr, pc
  57be28:	e593f0d8 	ldr	pc, [r3, #216]
  57be2c:	e5d4377c 	ldrb	r3, [r4, #1916]
  57be30:	e3530000 	cmp	r3, #0	; 0x0
  57be34:	1affff8f 	bne	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57be38:	e5d43554 	ldrb	r3, [r4, #1364]
  57be3c:	e3530000 	cmp	r3, #0	; 0x0
  57be40:	1affff8c 	bne	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57be44:	e5943884 	ldr	r3, [r4, #2180]
  57be48:	e3530000 	cmp	r3, #0	; 0x0
  57be4c:	0a000007 	beq	57be70 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x3c8>
  57be50:	e30038b8 	movw	r3, #2232	; 0x8b8
  57be54:	e3a00c01 	mov	r0, #256	; 0x100
  57be58:	e3a01000 	mov	r1, #0	; 0x0
  57be5c:	e184a0d3 	ldrd	sl, [r4, r3]
  57be60:	e00a2000 	and	r2, sl, r0
  57be64:	e00b3001 	and	r3, fp, r1
  57be68:	e3520c01 	cmp	r2, #256	; 0x100
  57be6c:	0a000147 	beq	57c390 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x8e8>
  57be70:	e3a01047 	mov	r1, #71	; 0x47
  57be74:	e3a0204b 	mov	r2, #75	; 0x4b
  57be78:	e1a00004 	mov	r0, r4
  57be7c:	e3a08000 	mov	r8, #0	; 0x0
  57be80:	ebffecc9 	bl	5771ac <_ZN9Character9setActionEii>
  57be84:	e1a00004 	mov	r0, r4
  57be88:	ebffbb9d 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57be8c:	e59fa338 	ldr	sl, [pc, #824]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57be90:	e2200001 	eor	r0, r0, #1	; 0x1
  57be94:	e5c408de 	strb	r0, [r4, #2270]
  57be98:	eaffff78 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57be9c:	ee079a90 	fmsr	s15, r9
  57bea0:	eeb87ae7 	fsitos	s14, s15
  57bea4:	e2840c06 	add	r0, r4, #1536	; 0x600
  57bea8:	e5d4377e 	ldrb	r3, [r4, #1918]
  57beac:	e2800004 	add	r0, r0, #4	; 0x4
  57beb0:	edd07a00 	flds	s15, [r0]
  57beb4:	e3530000 	cmp	r3, #0	; 0x0
  57beb8:	ee677a27 	fmuls	s15, s14, s15
  57bebc:	eefd7ae7 	ftosizs	s15, s15
  57bec0:	ee171a90 	fmrs	r1, s15
  57bec4:	e0619009 	rsb	r9, r1, r9
  57bec8:	1a00010e 	bne	57c308 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x860>
  57becc:	e5d438e0 	ldrb	r3, [r4, #2272]
  57bed0:	e3530000 	cmp	r3, #0	; 0x0
  57bed4:	1a000116 	bne	57c334 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x88c>
  57bed8:	e1a00004 	mov	r0, r4
  57bedc:	e1a01006 	mov	r1, r6
  57bee0:	e3a02001 	mov	r2, #1	; 0x1
  57bee4:	ebfffe9f 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  57bee8:	e59438d0 	ldr	r3, [r4, #2256]
  57beec:	e3530006 	cmp	r3, #6	; 0x6
  57bef0:	0affff60 	beq	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57bef4:	e1a00004 	mov	r0, r4
  57bef8:	ebffbb81 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57befc:	e3500000 	cmp	r0, #0	; 0x0
  57bf00:	1affff5c 	bne	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57bf04:	e594289c 	ldr	r2, [r4, #2204]
  57bf08:	e1a00004 	mov	r0, r4
  57bf0c:	e5943000 	ldr	r3, [r4]
  57bf10:	e0692002 	rsb	r2, r9, r2
  57bf14:	ee082a10 	fmsr	s16, r2
  57bf18:	e1a0e00f 	mov	lr, pc
  57bf1c:	e593f090 	ldr	pc, [r3, #144]
  57bf20:	eeb88ac8 	fsitos	s16, s16
  57bf24:	ee070a90 	fmsr	s15, r0
  57bf28:	eeb87ae7 	fsitos	s14, s15
  57bf2c:	eddf7a9f 	flds	s15, [pc, #636]
  57bf30:	ee677a27 	fmuls	s15, s14, s15
  57bf34:	eeb48ae7 	fcmpes	s16, s15
  57bf38:	eef1fa10 	fmstat
  57bf3c:	8affff4d 	bhi	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57bf40:	e5d488df 	ldrb	r8, [r4, #2271]
  57bf44:	e3580000 	cmp	r8, #0	; 0x0
  57bf48:	1affff4a 	bne	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57bf4c:	e1a00004 	mov	r0, r4
  57bf50:	eb0005c5 	bl	57d66c <_ZN9Character8knockOutEv>
  57bf54:	e594389c 	ldr	r3, [r4, #2204]
  57bf58:	e0693003 	rsb	r3, r9, r3
  57bf5c:	e3530000 	cmp	r3, #0	; 0x0
  57bf60:	caffff44 	bgt	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57bf64:	e2893001 	add	r3, r9, #1	; 0x1
  57bf68:	e59fa25c 	ldr	sl, [pc, #604]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57bf6c:	e584389c 	str	r3, [r4, #2204]
  57bf70:	eaffff42 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57bf74:	e3560000 	cmp	r6, #0	; 0x0
  57bf78:	0affff19 	beq	57bbe4 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x13c>
  57bf7c:	e596304c 	ldr	r3, [r6, #76]
  57bf80:	e3a00002 	mov	r0, #2	; 0x2
  57bf84:	e3a01000 	mov	r1, #0	; 0x0
  57bf88:	e1c381d8 	ldrd	r8, [r3, #24]
  57bf8c:	e0082000 	and	r2, r8, r0
  57bf90:	e0093001 	and	r3, r9, r1
  57bf94:	e192a003 	orrs	sl, r2, r3
  57bf98:	0affff11 	beq	57bbe4 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x13c>
  57bf9c:	e594989c 	ldr	r9, [r4, #2204]
  57bfa0:	e5d4277e 	ldrb	r2, [r4, #1918]
  57bfa4:	e59438b0 	ldr	r3, [r4, #2224]
  57bfa8:	e3520000 	cmp	r2, #0	; 0x0
  57bfac:	e1a09089 	lsl	r9, r9, #1
  57bfb0:	e0833009 	add	r3, r3, r9
  57bfb4:	e58438b0 	str	r3, [r4, #2224]
  57bfb8:	1a0000e5 	bne	57c354 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x8ac>
  57bfbc:	e5d438e0 	ldrb	r3, [r4, #2272]
  57bfc0:	e3530000 	cmp	r3, #0	; 0x0
  57bfc4:	1a0000ea 	bne	57c374 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x8cc>
  57bfc8:	e1a00004 	mov	r0, r4
  57bfcc:	e1a01006 	mov	r1, r6
  57bfd0:	e3a02001 	mov	r2, #1	; 0x1
  57bfd4:	e3a08000 	mov	r8, #0	; 0x0
  57bfd8:	ebfffe62 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  57bfdc:	e59fa1e8 	ldr	sl, [pc, #488]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57bfe0:	eaffff29 	b	57bc8c <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1e4>
  57bfe4:	ee079a90 	fmsr	s15, r9
  57bfe8:	eeb87ae7 	fsitos	s14, s15
  57bfec:	e2840c06 	add	r0, r4, #1536	; 0x600
  57bff0:	e5d4377e 	ldrb	r3, [r4, #1918]
  57bff4:	e2800004 	add	r0, r0, #4	; 0x4
  57bff8:	edd07a00 	flds	s15, [r0]
  57bffc:	e3530000 	cmp	r3, #0	; 0x0
  57c000:	ee677a27 	fmuls	s15, s14, s15
  57c004:	eefd7ae7 	ftosizs	s15, s15
  57c008:	ee171a90 	fmrs	r1, s15
  57c00c:	e0619009 	rsb	r9, r1, r9
  57c010:	1a0000bf 	bne	57c314 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x86c>
  57c014:	e5d438e0 	ldrb	r3, [r4, #2272]
  57c018:	e3530000 	cmp	r3, #0	; 0x0
  57c01c:	1a0000c8 	bne	57c344 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x89c>
  57c020:	e1a00004 	mov	r0, r4
  57c024:	e1a01006 	mov	r1, r6
  57c028:	e3a02001 	mov	r2, #1	; 0x1
  57c02c:	e3a08000 	mov	r8, #0	; 0x0
  57c030:	ebfffe4c 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  57c034:	e59fa190 	ldr	sl, [pc, #400]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c038:	eaffff10 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c03c:	ee079a90 	fmsr	s15, r9
  57c040:	eeb87ae7 	fsitos	s14, s15
  57c044:	e2840c06 	add	r0, r4, #1536	; 0x600
  57c048:	e3a08000 	mov	r8, #0	; 0x0
  57c04c:	e2800004 	add	r0, r0, #4	; 0x4
  57c050:	edd07a00 	flds	s15, [r0]
  57c054:	e59fa170 	ldr	sl, [pc, #368]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c058:	ee677a27 	fmuls	s15, s14, s15
  57c05c:	eefd7ae7 	ftosizs	s15, s15
  57c060:	ee171a90 	fmrs	r1, s15
  57c064:	e0619009 	rsb	r9, r1, r9
  57c068:	eaffff04 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c06c:	e1a00004 	mov	r0, r4
  57c070:	e3a01064 	mov	r1, #100	; 0x64
  57c074:	e3a02001 	mov	r2, #1	; 0x1
  57c078:	e3a03000 	mov	r3, #0	; 0x0
  57c07c:	ebfffe0e 	bl	57b8bc <_ZN9Character17getOverTimeDamageEiib>
  57c080:	e2509000 	subs	r9, r0, #0	; 0x0
  57c084:	dafffefb 	ble	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57c088:	e1a00004 	mov	r0, r4
  57c08c:	e3a01034 	mov	r1, #52	; 0x34
  57c090:	eb0012b9 	bl	580b7c <_ZN9Character5shoutEi>
  57c094:	e3a08000 	mov	r8, #0	; 0x0
  57c098:	e59fa12c 	ldr	sl, [pc, #300]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c09c:	eafffef7 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c0a0:	e1a00004 	mov	r0, r4
  57c0a4:	e594989c 	ldr	r9, [r4, #2204]
  57c0a8:	ebffbb0f 	bl	56acec <_ZNK9Character8isPlayerEv>
  57c0ac:	e3500000 	cmp	r0, #0	; 0x0
  57c0b0:	0afffef0 	beq	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57c0b4:	ebf852d9 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  57c0b8:	ebff6a13 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  57c0bc:	e2508000 	subs	r8, r0, #0	; 0x0
  57c0c0:	1afffeec 	bne	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57c0c4:	e59f30f8 	ldr	r3, [pc, #248]	; 57c1c4 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x71c>
  57c0c8:	e59fa0fc 	ldr	sl, [pc, #252]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c0cc:	e7950003 	ldr	r0, [r5, r3]
  57c0d0:	ebfb8a9e 	bl	45eb50 <_ZN18AchievementManager17recordFallToDeathEv>
  57c0d4:	eafffee9 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c0d8:	e1a00004 	mov	r0, r4
  57c0dc:	e3a01ffa 	mov	r1, #1000	; 0x3e8
  57c0e0:	e3a0200a 	mov	r2, #10	; 0xa
  57c0e4:	e3a03000 	mov	r3, #0	; 0x0
  57c0e8:	ebfffdf3 	bl	57b8bc <_ZN9Character17getOverTimeDamageEiib>
  57c0ec:	e3a08000 	mov	r8, #0	; 0x0
  57c0f0:	e59fa0d4 	ldr	sl, [pc, #212]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c0f4:	e1a09000 	mov	r9, r0
  57c0f8:	eafffee0 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c0fc:	e1a01006 	mov	r1, r6
  57c100:	e3a02001 	mov	r2, #1	; 0x1
  57c104:	e1a00004 	mov	r0, r4
  57c108:	ebfffe16 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  57c10c:	e1a00004 	mov	r0, r4
  57c110:	ebffb5db 	bl	569884 <_ZNK9Character13isInDeepWaterEv>
  57c114:	e3500000 	cmp	r0, #0	; 0x0
  57c118:	0afffed6 	beq	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57c11c:	e1a00004 	mov	r0, r4
  57c120:	ebffbaf7 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57c124:	e3500000 	cmp	r0, #0	; 0x0
  57c128:	0a00008c 	beq	57c360 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x8b8>
  57c12c:	e1a00004 	mov	r0, r4
  57c130:	e3a01047 	mov	r1, #71	; 0x47
  57c134:	e3a020dc 	mov	r2, #220	; 0xdc
  57c138:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  57c13c:	eddf7a1c 	flds	s15, [pc, #112]
  57c140:	edcd7a00 	fsts	s15, [sp]
  57c144:	ebffec38 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  57c148:	e1a00004 	mov	r0, r4
  57c14c:	e3a01047 	mov	r1, #71	; 0x47
  57c150:	e3a02001 	mov	r2, #1	; 0x1
  57c154:	e3a08000 	mov	r8, #0	; 0x0
  57c158:	ebffa958 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  57c15c:	e59fa068 	ldr	sl, [pc, #104]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c160:	e3a03001 	mov	r3, #1	; 0x1
  57c164:	e5c438de 	strb	r3, [r4, #2270]
  57c168:	eafffec4 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c16c:	e1a08009 	mov	r8, r9
  57c170:	e59fa054 	ldr	sl, [pc, #84]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c174:	eafffec1 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c178:	e594389c 	ldr	r3, [r4, #2204]
  57c17c:	eddf7a0d 	flds	s15, [pc, #52]
  57c180:	e3a08000 	mov	r8, #0	; 0x0
  57c184:	e59fa040 	ldr	sl, [pc, #64]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c188:	e0030993 	mul	r3, r3, r9
  57c18c:	ee073a10 	fmsr	s14, r3
  57c190:	eeb87ac7 	fsitos	s14, s14
  57c194:	eec77a27 	fdivs	s15, s14, s15
  57c198:	eefd7ae7 	ftosizs	s15, s15
  57c19c:	ee179a90 	fmrs	r9, s15
  57c1a0:	eafffeb6 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c1a4:	e320f000 	nop	{0}
  57c1a8:	47ae147b 	.word	0x47ae147b
  57c1ac:	3f847ae1 	.word	0x3f847ae1
  57c1b0:	3e4ccccd 	.word	0x3e4ccccd
  57c1b4:	42fa0000 	.word	0x42fa0000
  57c1b8:	42c80000 	.word	0x42c80000
  57c1bc:	009099d8 	.word	0x009099d8
  57c1c0:	00004638 	.word	0x00004638
  57c1c4:	00001670 	.word	0x00001670
  57c1c8:	007ba750 	.word	0x007ba750
  57c1cc:	00003748 	.word	0x00003748
  57c1d0:	3c23d70a 	.word	0x3c23d70a
  57c1d4:	e59498b0 	ldr	r9, [r4, #2224]
  57c1d8:	e3590000 	cmp	r9, #0	; 0x0
  57c1dc:	da00004f 	ble	57c320 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x878>
  57c1e0:	e51fa01c 	ldr	sl, [pc, #-28]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c1e4:	e59406f8 	ldr	r0, [r4, #1784]
  57c1e8:	e795300a 	ldr	r3, [r5, sl]
  57c1ec:	e5933000 	ldr	r3, [r3]
  57c1f0:	e1500003 	cmp	r0, r3
  57c1f4:	0a000062 	beq	57c384 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x8dc>
  57c1f8:	e3a08000 	mov	r8, #0	; 0x0
  57c1fc:	e58488b0 	str	r8, [r4, #2224]
  57c200:	eafffe9e 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c204:	e5943000 	ldr	r3, [r4]
  57c208:	e1a01009 	mov	r1, r9
  57c20c:	e1a00004 	mov	r0, r4
  57c210:	e3a08000 	mov	r8, #0	; 0x0
  57c214:	e1a0e00f 	mov	lr, pc
  57c218:	e593f16c 	ldr	pc, [r3, #364]
  57c21c:	e1a00004 	mov	r0, r4
  57c220:	e1a01006 	mov	r1, r6
  57c224:	e3a02001 	mov	r2, #1	; 0x1
  57c228:	ebfffdce 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  57c22c:	e51fa068 	ldr	sl, [pc, #-104]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c230:	eafffe92 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c234:	e5943000 	ldr	r3, [r4]
  57c238:	e1a00004 	mov	r0, r4
  57c23c:	e1a0e00f 	mov	lr, pc
  57c240:	e593f090 	ldr	pc, [r3, #144]
  57c244:	ed5f7a1f 	flds	s15, [pc, #-124]
  57c248:	e3a010c8 	mov	r1, #200	; 0xc8
  57c24c:	e3a03001 	mov	r3, #1	; 0x1
  57c250:	e3a08000 	mov	r8, #0	; 0x0
  57c254:	e51fa090 	ldr	sl, [pc, #-144]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c258:	e0800100 	add	r0, r0, r0, lsl #2
  57c25c:	ee070a10 	fmsr	s14, r0
  57c260:	eeb87ac7 	fsitos	s14, s14
  57c264:	e1a00004 	mov	r0, r4
  57c268:	ee677a27 	fmuls	s15, s14, s15
  57c26c:	eefd7ae7 	ftosizs	s15, s15
  57c270:	ee172a90 	fmrs	r2, s15
  57c274:	ebfffd90 	bl	57b8bc <_ZN9Character17getOverTimeDamageEiib>
  57c278:	e1a09000 	mov	r9, r0
  57c27c:	eafffe7f 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c280:	e1a00004 	mov	r0, r4
  57c284:	e1a01006 	mov	r1, r6
  57c288:	eb005f37 	bl	593f6c <_ZN9Character14turnIntoZombieEPS_>
  57c28c:	e3a08000 	mov	r8, #0	; 0x0
  57c290:	e51fa0cc 	ldr	sl, [pc, #-204]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c294:	eafffe79 	b	57bc80 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d8>
  57c298:	e51f10d8 	ldr	r1, [pc, #-216]	; 57c1c8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x720>
  57c29c:	e3a020c0 	mov	r2, #192	; 0xc0
  57c2a0:	e3a03001 	mov	r3, #1	; 0x1
  57c2a4:	e3a0004c 	mov	r0, #76	; 0x4c
  57c2a8:	e08f1001 	add	r1, pc, r1
  57c2ac:	ebf83ffe 	bl	38c2ac <_Z11CustomAllocjPKcii>
  57c2b0:	e58d0014 	str	r0, [sp, #20]
  57c2b4:	eb01a57f 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  57c2b8:	e59d3014 	ldr	r3, [sp, #20]
  57c2bc:	e1a00003 	mov	r0, r3
  57c2c0:	e58a3000 	str	r3, [sl]
  57c2c4:	eb01a5cc 	bl	5e59fc <_ZN16AnimationManager4initEv>
  57c2c8:	e59a0000 	ldr	r0, [sl]
  57c2cc:	eafffe22 	b	57bb5c <_ZN9Character11applyDamageEiiP11LevelObjecti+0xb4>
  57c2d0:	e5943000 	ldr	r3, [r4]
  57c2d4:	e1a00004 	mov	r0, r4
  57c2d8:	e1a0e00f 	mov	lr, pc
  57c2dc:	e593f094 	ldr	pc, [r3, #148]
  57c2e0:	e1500009 	cmp	r0, r9
  57c2e4:	cafffe87 	bgt	57bd08 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x260>
  57c2e8:	e1a00004 	mov	r0, r4
  57c2ec:	e5943000 	ldr	r3, [r4]
  57c2f0:	e3a01000 	mov	r1, #0	; 0x0
  57c2f4:	e1a0e00f 	mov	lr, pc
  57c2f8:	e593f0dc 	ldr	pc, [r3, #220]
  57c2fc:	e1a00004 	mov	r0, r4
  57c300:	ebffe52c 	bl	5757b8 <_ZN9Character21triggerBloodExplosionEv>
  57c304:	eafffe7f 	b	57bd08 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x260>
  57c308:	e1a00004 	mov	r0, r4
  57c30c:	eb000480 	bl	57d514 <_ZN9Character11meleeKickedEv>
  57c310:	eafffef0 	b	57bed8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x430>
  57c314:	e1a00004 	mov	r0, r4
  57c318:	eb00047d 	bl	57d514 <_ZN9Character11meleeKickedEv>
  57c31c:	eaffff3f 	b	57c020 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x578>
  57c320:	e51fa15c 	ldr	sl, [pc, #-348]	; 57c1cc <_ZN9Character11applyDamageEiiP11LevelObjecti+0x724>
  57c324:	eaffffb3 	b	57c1f8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x750>
  57c328:	e3530000 	cmp	r3, #0	; 0x0
  57c32c:	1afffeb9 	bne	57be18 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x370>
  57c330:	eafffe50 	b	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57c334:	e1a00004 	mov	r0, r4
  57c338:	e1a01006 	mov	r1, r6
  57c33c:	eb0004d3 	bl	57d690 <_ZN9Character11meleeFlinchEPS_>
  57c340:	eafffee4 	b	57bed8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x430>
  57c344:	e1a00004 	mov	r0, r4
  57c348:	e1a01006 	mov	r1, r6
  57c34c:	eb0004cf 	bl	57d690 <_ZN9Character11meleeFlinchEPS_>
  57c350:	eaffff32 	b	57c020 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x578>
  57c354:	e1a00004 	mov	r0, r4
  57c358:	eb00046d 	bl	57d514 <_ZN9Character11meleeKickedEv>
  57c35c:	eaffff19 	b	57bfc8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x520>
  57c360:	e1a00004 	mov	r0, r4
  57c364:	e3a01047 	mov	r1, #71	; 0x47
  57c368:	e3a020dc 	mov	r2, #220	; 0xdc
  57c36c:	ebffeb8e 	bl	5771ac <_ZN9Character9setActionEii>
  57c370:	eaffff74 	b	57c148 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x6a0>
  57c374:	e1a00004 	mov	r0, r4
  57c378:	e1a01006 	mov	r1, r6
  57c37c:	eb0004c3 	bl	57d690 <_ZN9Character11meleeFlinchEPS_>
  57c380:	eaffff10 	b	57bfc8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x520>
  57c384:	ebfcf3bd 	bl	4b9280 <_ZN6Player9meleeZoomEv>
  57c388:	e59498b0 	ldr	r9, [r4, #2224]
  57c38c:	eaffff99 	b	57c1f8 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x750>
  57c390:	e3530000 	cmp	r3, #0	; 0x0
  57c394:	0afffe37 	beq	57bc78 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x1d0>
  57c398:	eafffeb4 	b	57be70 <_ZN9Character11applyDamageEiiP11LevelObjecti+0x3c8>

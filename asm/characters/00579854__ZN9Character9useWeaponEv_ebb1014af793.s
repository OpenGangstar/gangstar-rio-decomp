/* _ZN9Character9useWeaponEv
 * Character::useWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15952
 * Address: 0x00579854  Size: 0x2e0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 15952
 * Status: analysis listing
 */

00579854 <_ZN9Character9useWeaponEv>:
  579854:	e59f32d0 	ldr	r3, [pc, #720]	; 579b2c <_ZN9Character9useWeaponEv+0x2d8>
  579858:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  57985c:	e79f3003 	ldr	r3, [pc, r3]
  579860:	e24dd034 	sub	sp, sp, #52	; 0x34
  579864:	e1a04000 	mov	r4, r0
  579868:	e5933000 	ldr	r3, [r3]
  57986c:	e5d33b70 	ldrb	r3, [r3, #2928]
  579870:	e3530000 	cmp	r3, #0	; 0x0
  579874:	0a000001 	beq	579880 <_ZN9Character9useWeaponEv+0x2c>
  579878:	e28dd034 	add	sp, sp, #52	; 0x34
  57987c:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  579880:	ebffffd1 	bl	5797cc <_ZNK9Character9canAttackEv>
  579884:	e3500000 	cmp	r0, #0	; 0x0
  579888:	0a000014 	beq	5798e0 <_ZN9Character9useWeaponEv+0x8c>
  57988c:	e5943000 	ldr	r3, [r4]
  579890:	e1a00004 	mov	r0, r4
  579894:	e1a0e00f 	mov	lr, pc
  579898:	e593f164 	ldr	pc, [r3, #356]
  57989c:	e1a05000 	mov	r5, r0
  5798a0:	e1a00004 	mov	r0, r4
  5798a4:	ebffc516 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5798a8:	e3500000 	cmp	r0, #0	; 0x0
  5798ac:	1a000035 	bne	579988 <_ZN9Character9useWeaponEv+0x134>
  5798b0:	e5943000 	ldr	r3, [r4]
  5798b4:	e1a00004 	mov	r0, r4
  5798b8:	e1a0e00f 	mov	lr, pc
  5798bc:	e593f184 	ldr	pc, [r3, #388]
  5798c0:	e3500000 	cmp	r0, #0	; 0x0
  5798c4:	0a00000b 	beq	5798f8 <_ZN9Character9useWeaponEv+0xa4>
  5798c8:	e1a01005 	mov	r1, r5
  5798cc:	e1a00004 	mov	r0, r4
  5798d0:	eb0000ed 	bl	579c8c <_ZN9Character5shootEP6Weapon>
  5798d4:	e1a00004 	mov	r0, r4
  5798d8:	eb00664b 	bl	59320c <_ZN9Character14setAimingTimerEv>
  5798dc:	eaffffe5 	b	579878 <_ZN9Character9useWeaponEv+0x24>
  5798e0:	e284006c 	add	r0, r4, #108	; 0x6c
  5798e4:	e3a01077 	mov	r1, #119	; 0x77
  5798e8:	ebfd4ea4 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  5798ec:	e3500000 	cmp	r0, #0	; 0x0
  5798f0:	0affffe0 	beq	579878 <_ZN9Character9useWeaponEv+0x24>
  5798f4:	eaffffe4 	b	57988c <_ZN9Character9useWeaponEv+0x38>
  5798f8:	e5943000 	ldr	r3, [r4]
  5798fc:	e1a00004 	mov	r0, r4
  579900:	e1a0e00f 	mov	lr, pc
  579904:	e593f068 	ldr	pc, [r3, #104]
  579908:	e3500000 	cmp	r0, #0	; 0x0
  57990c:	0affffed 	beq	5798c8 <_ZN9Character9useWeaponEv+0x74>
  579910:	e5943884 	ldr	r3, [r4, #2180]
  579914:	e3530000 	cmp	r3, #0	; 0x0
  579918:	0a000007 	beq	57993c <_ZN9Character9useWeaponEv+0xe8>
  57991c:	e30028b8 	movw	r2, #2232	; 0x8b8
  579920:	e3a06c01 	mov	r6, #256	; 0x100
  579924:	e3a07000 	mov	r7, #0	; 0x0
  579928:	e18480d2 	ldrd	r8, [r4, r2]
  57992c:	e0080006 	and	r0, r8, r6
  579930:	e0091007 	and	r1, r9, r7
  579934:	e3500c01 	cmp	r0, #256	; 0x100
  579938:	0a000075 	beq	579b14 <_ZN9Character9useWeaponEv+0x2c0>
  57993c:	e5d42554 	ldrb	r2, [r4, #1364]
  579940:	e3520000 	cmp	r2, #0	; 0x0
  579944:	1a000042 	bne	579a54 <_ZN9Character9useWeaponEv+0x200>
  579948:	e3530000 	cmp	r3, #0	; 0x0
  57994c:	0a000007 	beq	579970 <_ZN9Character9useWeaponEv+0x11c>
  579950:	e30038b8 	movw	r3, #2232	; 0x8b8
  579954:	e3a00c01 	mov	r0, #256	; 0x100
  579958:	e3a01000 	mov	r1, #0	; 0x0
  57995c:	e18460d3 	ldrd	r6, [r4, r3]
  579960:	e0062000 	and	r2, r6, r0
  579964:	e0073001 	and	r3, r7, r1
  579968:	e3520c01 	cmp	r2, #256	; 0x100
  57996c:	0a000048 	beq	579a94 <_ZN9Character9useWeaponEv+0x240>
  579970:	e5d43ab8 	ldrb	r3, [r4, #2744]
  579974:	e3530000 	cmp	r3, #0	; 0x0
  579978:	0affffd5 	beq	5798d4 <_ZN9Character9useWeaponEv+0x80>
  57997c:	e3a03001 	mov	r3, #1	; 0x1
  579980:	e5c43a07 	strb	r3, [r4, #2567]
  579984:	eaffffd2 	b	5798d4 <_ZN9Character9useWeaponEv+0x80>
  579988:	e5943000 	ldr	r3, [r4]
  57998c:	e1a00004 	mov	r0, r4
  579990:	e1a0e00f 	mov	lr, pc
  579994:	e593f184 	ldr	pc, [r3, #388]
  579998:	e3500000 	cmp	r0, #0	; 0x0
  57999c:	1affffc3 	bne	5798b0 <_ZN9Character9useWeaponEv+0x5c>
  5799a0:	e1a00005 	mov	r0, r5
  5799a4:	ebfb4173 	bl	449f78 <_ZNK6Weapon13hasSpecialHUDEv>
  5799a8:	e3500000 	cmp	r0, #0	; 0x0
  5799ac:	0affffbf 	beq	5798b0 <_ZN9Character9useWeaponEv+0x5c>
  5799b0:	e28d6024 	add	r6, sp, #36	; 0x24
  5799b4:	e1a01004 	mov	r1, r4
  5799b8:	e5943000 	ldr	r3, [r4]
  5799bc:	e1a00006 	mov	r0, r6
  5799c0:	e1a0e00f 	mov	lr, pc
  5799c4:	e593f06c 	ldr	pc, [r3, #108]
  5799c8:	e28d5018 	add	r5, sp, #24	; 0x18
  5799cc:	ebfe1ef4 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5799d0:	e590301c 	ldr	r3, [r0, #28]
  5799d4:	e1a00005 	mov	r0, r5
  5799d8:	e1a01003 	mov	r1, r3
  5799dc:	e5933000 	ldr	r3, [r3]
  5799e0:	e1a0e00f 	mov	lr, pc
  5799e4:	e593f024 	ldr	pc, [r3, #36]
  5799e8:	e1a01006 	mov	r1, r6
  5799ec:	e1a02005 	mov	r2, r5
  5799f0:	e28d000c 	add	r0, sp, #12	; 0xc
  5799f4:	ebf9eb67 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5799f8:	e5d43554 	ldrb	r3, [r4, #1364]
  5799fc:	ed9d7a04 	flds	s14, [sp, #16]
  579a00:	eddd7a05 	flds	s15, [sp, #20]
  579a04:	e3530000 	cmp	r3, #0	; 0x0
  579a08:	eddd6a03 	flds	s13, [sp, #12]
  579a0c:	ee163a90 	fmrs	r3, s13
  579a10:	e58439f4 	str	r3, [r4, #2548]
  579a14:	ee173a10 	fmrs	r3, s14
  579a18:	e58439f8 	str	r3, [r4, #2552]
  579a1c:	ee173a90 	fmrs	r3, s15
  579a20:	e58439fc 	str	r3, [r4, #2556]
  579a24:	e3a03001 	mov	r3, #1	; 0x1
  579a28:	e5c43a07 	strb	r3, [r4, #2567]
  579a2c:	0affffa8 	beq	5798d4 <_ZN9Character9useWeaponEv+0x80>
  579a30:	e5943000 	ldr	r3, [r4]
  579a34:	e1a00004 	mov	r0, r4
  579a38:	e1a0e00f 	mov	lr, pc
  579a3c:	e593f144 	ldr	pc, [r3, #324]
  579a40:	e3500000 	cmp	r0, #0	; 0x0
  579a44:	15943670 	ldrne	r3, [r4, #1648]
  579a48:	13c33040 	bicne	r3, r3, #64	; 0x40
  579a4c:	15843670 	strne	r3, [r4, #1648]
  579a50:	eaffff9f 	b	5798d4 <_ZN9Character9useWeaponEv+0x80>
  579a54:	e5943000 	ldr	r3, [r4]
  579a58:	e1a00004 	mov	r0, r4
  579a5c:	e1a0e00f 	mov	lr, pc
  579a60:	e593f144 	ldr	pc, [r3, #324]
  579a64:	e3500000 	cmp	r0, #0	; 0x0
  579a68:	05943884 	ldreq	r3, [r4, #2180]
  579a6c:	0affffb5 	beq	579948 <_ZN9Character9useWeaponEv+0xf4>
  579a70:	e595309c 	ldr	r3, [r5, #156]
  579a74:	e3530000 	cmp	r3, #0	; 0x0
  579a78:	daffff95 	ble	5798d4 <_ZN9Character9useWeaponEv+0x80>
  579a7c:	e5943670 	ldr	r3, [r4, #1648]
  579a80:	e3a02001 	mov	r2, #1	; 0x1
  579a84:	e5c42a07 	strb	r2, [r4, #2567]
  579a88:	e3c33040 	bic	r3, r3, #64	; 0x40
  579a8c:	e5843670 	str	r3, [r4, #1648]
  579a90:	eaffff8f 	b	5798d4 <_ZN9Character9useWeaponEv+0x80>
  579a94:	e3530000 	cmp	r3, #0	; 0x0
  579a98:	1affffb4 	bne	579970 <_ZN9Character9useWeaponEv+0x11c>
  579a9c:	e1a00004 	mov	r0, r4
  579aa0:	eb006209 	bl	5922cc <_ZNK9Character10isInTurretEv>
  579aa4:	e3500000 	cmp	r0, #0	; 0x0
  579aa8:	0a000002 	beq	579ab8 <_ZN9Character9useWeaponEv+0x264>
  579aac:	e5d43ab8 	ldrb	r3, [r4, #2744]
  579ab0:	e3530000 	cmp	r3, #0	; 0x0
  579ab4:	1affffb0 	bne	57997c <_ZN9Character9useWeaponEv+0x128>
  579ab8:	e284506c 	add	r5, r4, #108	; 0x6c
  579abc:	e3a010b2 	mov	r1, #178	; 0xb2
  579ac0:	e1a00005 	mov	r0, r5
  579ac4:	ebfd4e2d 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  579ac8:	e3500000 	cmp	r0, #0	; 0x0
  579acc:	1affffaa 	bne	57997c <_ZN9Character9useWeaponEv+0x128>
  579ad0:	e1a00005 	mov	r0, r5
  579ad4:	e3a010cd 	mov	r1, #205	; 0xcd
  579ad8:	ebfd4e28 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  579adc:	e2505000 	subs	r5, r0, #0	; 0x0
  579ae0:	1affffa5 	bne	57997c <_ZN9Character9useWeaponEv+0x128>
  579ae4:	e1a00004 	mov	r0, r4
  579ae8:	eb0000fd 	bl	579ee4 <_ZNK9Character15getAimAnimationEv>
  579aec:	e59fc03c 	ldr	ip, [pc, #60]	; 579b30 <_ZN9Character9useWeaponEv+0x2dc>
  579af0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  579af4:	e3a0307d 	mov	r3, #125	; 0x7d
  579af8:	e79fc00c 	ldr	ip, [pc, ip]
  579afc:	e58d5004 	str	r5, [sp, #4]
  579b00:	e58dc000 	str	ip, [sp]
  579b04:	e1a01000 	mov	r1, r0
  579b08:	e1a00004 	mov	r0, r4
  579b0c:	ebfff5db 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  579b10:	eaffff6f 	b	5798d4 <_ZN9Character9useWeaponEv+0x80>
  579b14:	e3510000 	cmp	r1, #0	; 0x0
  579b18:	1affff87 	bne	57993c <_ZN9Character9useWeaponEv+0xe8>
  579b1c:	e5932364 	ldr	r2, [r3, #868]
  579b20:	e3520000 	cmp	r2, #0	; 0x0
  579b24:	1affff67 	bne	5798c8 <_ZN9Character9useWeaponEv+0x74>
  579b28:	eaffff83 	b	57993c <_ZN9Character9useWeaponEv+0xe8>
  579b2c:	0090f390 	.word	0x0090f390
  579b30:	0090dcec 	.word	0x0090dcec

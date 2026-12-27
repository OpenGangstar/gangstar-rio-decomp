/* _ZN9Character10useGrenadeEv
 * Character::useGrenade()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4728
 * Address: 0x00579b34  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 4728
 * Status: analysis listing
 */

00579b34 <_ZN9Character10useGrenadeEv>:
  579b34:	e92d4070 	push	{r4, r5, r6, lr}
  579b38:	e24dd008 	sub	sp, sp, #8	; 0x8
  579b3c:	e1a05000 	mov	r5, r0
  579b40:	ebffff21 	bl	5797cc <_ZNK9Character9canAttackEv>
  579b44:	e59f4130 	ldr	r4, [pc, #304]	; 579c7c <_ZN9Character10useGrenadeEv+0x148>
  579b48:	e08f4004 	add	r4, pc, r4
  579b4c:	e3500000 	cmp	r0, #0	; 0x0
  579b50:	0a000021 	beq	579bdc <_ZN9Character10useGrenadeEv+0xa8>
  579b54:	e5d53554 	ldrb	r3, [r5, #1364]
  579b58:	e3530000 	cmp	r3, #0	; 0x0
  579b5c:	1a00002e 	bne	579c1c <_ZN9Character10useGrenadeEv+0xe8>
  579b60:	e1a00005 	mov	r0, r5
  579b64:	eb000153 	bl	57a0b8 <_ZNK9Character17getShootAnimationEv>
  579b68:	e2506000 	subs	r6, r0, #0	; 0x0
  579b6c:	ba000020 	blt	579bf4 <_ZN9Character10useGrenadeEv+0xc0>
  579b70:	ebfca7b9 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  579b74:	e2851070 	add	r1, r5, #112	; 0x70
  579b78:	e1a02006 	mov	r2, r6
  579b7c:	eb01b4b4 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  579b80:	e3500000 	cmp	r0, #0	; 0x0
  579b84:	da00001a 	ble	579bf4 <_ZN9Character10useGrenadeEv+0xc0>
  579b88:	e1a02006 	mov	r2, r6
  579b8c:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  579b90:	e1a00005 	mov	r0, r5
  579b94:	e3a01096 	mov	r1, #150	; 0x96
  579b98:	eddf7a36 	flds	s15, [pc, #216]
  579b9c:	edcd7a00 	fsts	s15, [sp]
  579ba0:	ebfff5a1 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  579ba4:	e1a00005 	mov	r0, r5
  579ba8:	e3a01096 	mov	r1, #150	; 0x96
  579bac:	e3a02000 	mov	r2, #0	; 0x0
  579bb0:	ebffb2c2 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  579bb4:	e1a00005 	mov	r0, r5
  579bb8:	e3a010a9 	mov	r1, #169	; 0xa9
  579bbc:	e59fc0bc 	ldr	ip, [pc, #188]	; 579c80 <_ZN9Character10useGrenadeEv+0x14c>
  579bc0:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  579bc4:	e3a0307d 	mov	r3, #125	; 0x7d
  579bc8:	e794c00c 	ldr	ip, [r4, ip]
  579bcc:	e58dc000 	str	ip, [sp]
  579bd0:	ebfff6ad 	bl	57768c <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE>
  579bd4:	e28dd008 	add	sp, sp, #8	; 0x8
  579bd8:	e8bd8070 	pop	{r4, r5, r6, pc}
  579bdc:	e285006c 	add	r0, r5, #108	; 0x6c
  579be0:	e3a01077 	mov	r1, #119	; 0x77
  579be4:	ebfd4de5 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  579be8:	e3500000 	cmp	r0, #0	; 0x0
  579bec:	0afffff8 	beq	579bd4 <_ZN9Character10useGrenadeEv+0xa0>
  579bf0:	eaffffd7 	b	579b54 <_ZN9Character10useGrenadeEv+0x20>
  579bf4:	e59fc084 	ldr	ip, [pc, #132]	; 579c80 <_ZN9Character10useGrenadeEv+0x14c>
  579bf8:	e1a00005 	mov	r0, r5
  579bfc:	e3a010a9 	mov	r1, #169	; 0xa9
  579c00:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  579c04:	e3a0307d 	mov	r3, #125	; 0x7d
  579c08:	e3a0e000 	mov	lr, #0	; 0x0
  579c0c:	e794c00c 	ldr	ip, [r4, ip]
  579c10:	e88d5000 	stm	sp, {ip, lr}
  579c14:	ebfff599 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  579c18:	eaffffed 	b	579bd4 <_ZN9Character10useGrenadeEv+0xa0>
  579c1c:	e5953000 	ldr	r3, [r5]
  579c20:	e1a00005 	mov	r0, r5
  579c24:	e1a0e00f 	mov	lr, pc
  579c28:	e593f144 	ldr	pc, [r3, #324]
  579c2c:	e3500000 	cmp	r0, #0	; 0x0
  579c30:	0affffca 	beq	579b60 <_ZN9Character10useGrenadeEv+0x2c>
  579c34:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  579c38:	e3a01096 	mov	r1, #150	; 0x96
  579c3c:	e3a020aa 	mov	r2, #170	; 0xaa
  579c40:	e1a00005 	mov	r0, r5
  579c44:	eddf7a0b 	flds	s15, [pc, #44]
  579c48:	edcd7a00 	fsts	s15, [sp]
  579c4c:	ebfff576 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  579c50:	e3a01096 	mov	r1, #150	; 0x96
  579c54:	e1a00005 	mov	r0, r5
  579c58:	e3a02000 	mov	r2, #0	; 0x0
  579c5c:	ebffb297 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  579c60:	e5d53556 	ldrb	r3, [r5, #1366]
  579c64:	e1a00005 	mov	r0, r5
  579c68:	e3530000 	cmp	r3, #0	; 0x0
  579c6c:	13a01052 	movne	r1, #82	; 0x52
  579c70:	03a01054 	moveq	r1, #84	; 0x54
  579c74:	eaffffd0 	b	579bbc <_ZN9Character10useGrenadeEv+0x88>
  579c78:	42fa0000 	.word	0x42fa0000
  579c7c:	0090b95c 	.word	0x0090b95c
  579c80:	00002340 	.word	0x00002340

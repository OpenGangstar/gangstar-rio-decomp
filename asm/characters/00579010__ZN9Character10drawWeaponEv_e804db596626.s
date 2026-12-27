/* _ZN9Character10drawWeaponEv
 * Character::drawWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20924
 * Address: 0x00579010  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 20924
 * Status: analysis listing
 */

00579010 <_ZN9Character10drawWeaponEv>:
  579010:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  579014:	e24dd00c 	sub	sp, sp, #12	; 0xc
  579018:	e5903000 	ldr	r3, [r0]
  57901c:	e280506c 	add	r5, r0, #108	; 0x6c
  579020:	e1a04000 	mov	r4, r0
  579024:	e1a0e00f 	mov	lr, pc
  579028:	e593f144 	ldr	pc, [r3, #324]
  57902c:	e3a01090 	mov	r1, #144	; 0x90
  579030:	e1a02000 	mov	r2, r0
  579034:	e1a00005 	mov	r0, r5
  579038:	ebfd50cc 	bl	4cd370 <_ZNK17CharacterAnimator18isCurrentAnimationEib>
  57903c:	e3500000 	cmp	r0, #0	; 0x0
  579040:	0a00001a 	beq	5790b0 <_ZN9Character10drawWeaponEv+0xa0>
  579044:	e5943000 	ldr	r3, [r4]
  579048:	e1a00004 	mov	r0, r4
  57904c:	e1a0e00f 	mov	lr, pc
  579050:	e593f144 	ldr	pc, [r3, #324]
  579054:	e1a01000 	mov	r1, r0
  579058:	e1a00005 	mov	r0, r5
  57905c:	ebfd510f 	bl	4cd4a0 <_ZNK17CharacterAnimator16isAnimationEndedEb>
  579060:	e3500000 	cmp	r0, #0	; 0x0
  579064:	1a000011 	bne	5790b0 <_ZN9Character10drawWeaponEv+0xa0>
  579068:	e3e05000 	mvn	r5, #0	; 0x0
  57906c:	e1a00004 	mov	r0, r4
  579070:	e1a01005 	mov	r1, r5
  579074:	ebfff82c 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  579078:	e3500000 	cmp	r0, #0	; 0x0
  57907c:	0a000009 	beq	5790a8 <_ZN9Character10drawWeaponEv+0x98>
  579080:	e59fc15c 	ldr	ip, [pc, #348]	; 5791e4 <_ZN9Character10drawWeaponEv+0x1d4>
  579084:	e1a00004 	mov	r0, r4
  579088:	e1a01005 	mov	r1, r5
  57908c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  579090:	e3a0307d 	mov	r3, #125	; 0x7d
  579094:	e79fc00c 	ldr	ip, [pc, ip]
  579098:	e58dc000 	str	ip, [sp]
  57909c:	e3a0c000 	mov	ip, #0	; 0x0
  5790a0:	e58dc004 	str	ip, [sp, #4]
  5790a4:	ebfff875 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5790a8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5790ac:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5790b0:	e1a00005 	mov	r0, r5
  5790b4:	e3a01077 	mov	r1, #119	; 0x77
  5790b8:	ebfd50b0 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  5790bc:	e3500000 	cmp	r0, #0	; 0x0
  5790c0:	1a000026 	bne	579160 <_ZN9Character10drawWeaponEv+0x150>
  5790c4:	e5943884 	ldr	r3, [r4, #2180]
  5790c8:	e3530000 	cmp	r3, #0	; 0x0
  5790cc:	0a000007 	beq	5790f0 <_ZN9Character10drawWeaponEv+0xe0>
  5790d0:	e30038b8 	movw	r3, #2232	; 0x8b8
  5790d4:	e3a00c01 	mov	r0, #256	; 0x100
  5790d8:	e3a01000 	mov	r1, #0	; 0x0
  5790dc:	e18460d3 	ldrd	r6, [r4, r3]
  5790e0:	e0062000 	and	r2, r6, r0
  5790e4:	e0073001 	and	r3, r7, r1
  5790e8:	e3520c01 	cmp	r2, #256	; 0x100
  5790ec:	0a00001f 	beq	579170 <_ZN9Character10drawWeaponEv+0x160>
  5790f0:	e5d4361f 	ldrb	r3, [r4, #1567]
  5790f4:	e3530000 	cmp	r3, #0	; 0x0
  5790f8:	1a00001e 	bne	579178 <_ZN9Character10drawWeaponEv+0x168>
  5790fc:	e30038b8 	movw	r3, #2232	; 0x8b8
  579100:	e3a06102 	mov	r6, #-2147483648	; 0x80000000
  579104:	e3a07000 	mov	r7, #0	; 0x0
  579108:	e18400d3 	ldrd	r0, [r4, r3]
  57910c:	e0002006 	and	r2, r0, r6
  579110:	e0013007 	and	r3, r1, r7
  579114:	e3520102 	cmp	r2, #-2147483648	; 0x80000000
  579118:	0a000023 	beq	5791ac <_ZN9Character10drawWeaponEv+0x19c>
  57911c:	e3a06000 	mov	r6, #0	; 0x0
  579120:	e3a07001 	mov	r7, #1	; 0x1
  579124:	e0002006 	and	r2, r0, r6
  579128:	e0013007 	and	r3, r1, r7
  57912c:	e3520000 	cmp	r2, #0	; 0x0
  579130:	1a000001 	bne	57913c <_ZN9Character10drawWeaponEv+0x12c>
  579134:	e3530001 	cmp	r3, #1	; 0x1
  579138:	0affffca 	beq	579068 <_ZN9Character10drawWeaponEv+0x58>
  57913c:	e1a00004 	mov	r0, r4
  579140:	e3a01000 	mov	r1, #0	; 0x0
  579144:	eb001bd6 	bl	5800a4 <_ZNK9Character8canMeleeEP11LevelObject>
  579148:	e3500000 	cmp	r0, #0	; 0x0
  57914c:	1a000019 	bne	5791b8 <_ZN9Character10drawWeaponEv+0x1a8>
  579150:	e1a00004 	mov	r0, r4
  579154:	eb000362 	bl	579ee4 <_ZNK9Character15getAimAnimationEv>
  579158:	e1a05000 	mov	r5, r0
  57915c:	eaffffc2 	b	57906c <_ZN9Character10drawWeaponEv+0x5c>
  579160:	e5d4347e 	ldrb	r3, [r4, #1150]
  579164:	e3530000 	cmp	r3, #0	; 0x0
  579168:	0affffbe 	beq	579068 <_ZN9Character10drawWeaponEv+0x58>
  57916c:	eaffffd4 	b	5790c4 <_ZN9Character10drawWeaponEv+0xb4>
  579170:	e3530000 	cmp	r3, #0	; 0x0
  579174:	1affffdd 	bne	5790f0 <_ZN9Character10drawWeaponEv+0xe0>
  579178:	ebf85f29 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  57917c:	e5943000 	ldr	r3, [r4]
  579180:	e1a05000 	mov	r5, r0
  579184:	e1a00004 	mov	r0, r4
  579188:	e1a0e00f 	mov	lr, pc
  57918c:	e593f164 	ldr	pc, [r3, #356]
  579190:	e1a01004 	mov	r1, r4
  579194:	e1a02000 	mov	r2, r0
  579198:	e1a00005 	mov	r0, r5
  57919c:	ebfb4dcb 	bl	44c8d0 <_ZN13WeaponManager14isWeaponUsableER9CharacterP6Weapon>
  5791a0:	e3500000 	cmp	r0, #0	; 0x0
  5791a4:	0affffaf 	beq	579068 <_ZN9Character10drawWeaponEv+0x58>
  5791a8:	eaffffe8 	b	579150 <_ZN9Character10drawWeaponEv+0x140>
  5791ac:	e3530000 	cmp	r3, #0	; 0x0
  5791b0:	1affffd9 	bne	57911c <_ZN9Character10drawWeaponEv+0x10c>
  5791b4:	eaffffab 	b	579068 <_ZN9Character10drawWeaponEv+0x58>
  5791b8:	e1a00004 	mov	r0, r4
  5791bc:	ebffc6d0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  5791c0:	e3500000 	cmp	r0, #0	; 0x0
  5791c4:	0a000004 	beq	5791dc <_ZN9Character10drawWeaponEv+0x1cc>
  5791c8:	e59f3018 	ldr	r3, [pc, #24]	; 5791e8 <_ZN9Character10drawWeaponEv+0x1d8>
  5791cc:	e79f3003 	ldr	r3, [pc, r3]
  5791d0:	e5d33000 	ldrb	r3, [r3]
  5791d4:	e3530000 	cmp	r3, #0	; 0x0
  5791d8:	1affffdc 	bne	579150 <_ZN9Character10drawWeaponEv+0x140>
  5791dc:	e3a0508e 	mov	r5, #142	; 0x8e
  5791e0:	eaffffa1 	b	57906c <_ZN9Character10drawWeaponEv+0x5c>
  5791e4:	0090e750 	.word	0x0090e750
  5791e8:	0090fa40 	.word	0x0090fa40

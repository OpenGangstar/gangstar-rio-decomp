/* _ZN6Player16updateLockTargetEv
 * Player::updateLockTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18380
 * Address: 0x004afc10  Size: 0x2fc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 18380
 * Status: analysis listing
 */

004afc10 <_ZN6Player16updateLockTargetEv>:
  4afc10:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4afc14:	e5d059b4 	ldrb	r5, [r0, #2484]
  4afc18:	e1a04000 	mov	r4, r0
  4afc1c:	e3550000 	cmp	r5, #0	; 0x0
  4afc20:	1a000048 	bne	4afd48 <_ZN6Player16updateLockTargetEv+0x138>
  4afc24:	e59039c0 	ldr	r3, [r0, #2496]
  4afc28:	e3530000 	cmp	r3, #0	; 0x0
  4afc2c:	0a000032 	beq	4afcfc <_ZN6Player16updateLockTargetEv+0xec>
  4afc30:	e1a00004 	mov	r0, r4
  4afc34:	eb033e8a 	bl	57f664 <_ZN9Character19getAttackableTargetEv>
  4afc38:	e3500000 	cmp	r0, #0	; 0x0
  4afc3c:	e5840964 	str	r0, [r4, #2404]
  4afc40:	0a000007 	beq	4afc64 <_ZN6Player16updateLockTargetEv+0x54>
  4afc44:	ebfc762a 	bl	3cd4f4 <_ZN11LevelObject17isVisibleOnScreenEv>
  4afc48:	e3500000 	cmp	r0, #0	; 0x0
  4afc4c:	0a000004 	beq	4afc64 <_ZN6Player16updateLockTargetEv+0x54>
  4afc50:	e1a00004 	mov	r0, r4
  4afc54:	e5941964 	ldr	r1, [r4, #2404]
  4afc58:	eb033b31 	bl	57e924 <_ZN9Character12canSeeTargetEP11LevelObject>
  4afc5c:	e3500000 	cmp	r0, #0	; 0x0
  4afc60:	1a0000a3 	bne	4afef4 <_ZN6Player16updateLockTargetEv+0x2e4>
  4afc64:	e5d43b70 	ldrb	r3, [r4, #2928]
  4afc68:	e3530000 	cmp	r3, #0	; 0x0
  4afc6c:	0a00003e 	beq	4afd6c <_ZN6Player16updateLockTargetEv+0x15c>
  4afc70:	e5d459b4 	ldrb	r5, [r4, #2484]
  4afc74:	e3550000 	cmp	r5, #0	; 0x0
  4afc78:	13a05000 	movne	r5, #0	; 0x0
  4afc7c:	15c459b4 	strbne	r5, [r4, #2484]
  4afc80:	15c459b3 	strbne	r5, [r4, #2483]
  4afc84:	1a000005 	bne	4afca0 <_ZN6Player16updateLockTargetEv+0x90>
  4afc88:	e5d439b3 	ldrb	r3, [r4, #2483]
  4afc8c:	e3530000 	cmp	r3, #0	; 0x0
  4afc90:	15c459b3 	strbne	r5, [r4, #2483]
  4afc94:	13a03001 	movne	r3, #1	; 0x1
  4afc98:	15c439b4 	strbne	r3, [r4, #2484]
  4afc9c:	11a05003 	movne	r5, r3
  4afca0:	e3550000 	cmp	r5, #0	; 0x0
  4afca4:	e3a03000 	mov	r3, #0	; 0x0
  4afca8:	e5c43b70 	strb	r3, [r4, #2928]
  4afcac:	0a000031 	beq	4afd78 <_ZN6Player16updateLockTargetEv+0x168>
  4afcb0:	e5943960 	ldr	r3, [r4, #2400]
  4afcb4:	e3530000 	cmp	r3, #0	; 0x0
  4afcb8:	0a000005 	beq	4afcd4 <_ZN6Player16updateLockTargetEv+0xc4>
  4afcbc:	e1a00003 	mov	r0, r3
  4afcc0:	e5933000 	ldr	r3, [r3]
  4afcc4:	e1a0e00f 	mov	lr, pc
  4afcc8:	e593f098 	ldr	pc, [r3, #152]
  4afccc:	e3500000 	cmp	r0, #0	; 0x0
  4afcd0:	0a000040 	beq	4afdd8 <_ZN6Player16updateLockTargetEv+0x1c8>
  4afcd4:	e1a00004 	mov	r0, r4
  4afcd8:	ebffff8a 	bl	4afb08 <_ZN6Player12delockTargetEv>
  4afcdc:	ebfb6b85 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4afce0:	e59030bc 	ldr	r3, [r0, #188]
  4afce4:	e5d3306a 	ldrb	r3, [r3, #106]
  4afce8:	e3530000 	cmp	r3, #0	; 0x0
  4afcec:	1a00005b 	bne	4afe60 <_ZN6Player16updateLockTargetEv+0x250>
  4afcf0:	e1a00004 	mov	r0, r4
  4afcf4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4afcf8:	ea032947 	b	57a21c <_ZN9Character11leaveCombatEv>
  4afcfc:	e5903884 	ldr	r3, [r0, #2180]
  4afd00:	e3530000 	cmp	r3, #0	; 0x0
  4afd04:	0a000007 	beq	4afd28 <_ZN6Player16updateLockTargetEv+0x118>
  4afd08:	e30038b8 	movw	r3, #2232	; 0x8b8
  4afd0c:	e3a01000 	mov	r1, #0	; 0x0
  4afd10:	e18060d3 	ldrd	r6, [r0, r3]
  4afd14:	e3a00c01 	mov	r0, #256	; 0x100
  4afd18:	e0062000 	and	r2, r6, r0
  4afd1c:	e0073001 	and	r3, r7, r1
  4afd20:	e3520c01 	cmp	r2, #256	; 0x100
  4afd24:	0a00006f 	beq	4afee8 <_ZN6Player16updateLockTargetEv+0x2d8>
  4afd28:	e5d43554 	ldrb	r3, [r4, #1364]
  4afd2c:	e3530000 	cmp	r3, #0	; 0x0
  4afd30:	0a000004 	beq	4afd48 <_ZN6Player16updateLockTargetEv+0x138>
  4afd34:	ebfb6b6f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4afd38:	e59030bc 	ldr	r3, [r0, #188]
  4afd3c:	e5d3306a 	ldrb	r3, [r3, #106]
  4afd40:	e3530000 	cmp	r3, #0	; 0x0
  4afd44:	1affffb9 	bne	4afc30 <_ZN6Player16updateLockTargetEv+0x20>
  4afd48:	e5d439b3 	ldrb	r3, [r4, #2483]
  4afd4c:	e3530000 	cmp	r3, #0	; 0x0
  4afd50:	0a000002 	beq	4afd60 <_ZN6Player16updateLockTargetEv+0x150>
  4afd54:	e5d435ec 	ldrb	r3, [r4, #1516]
  4afd58:	e3530000 	cmp	r3, #0	; 0x0
  4afd5c:	0a000042 	beq	4afe6c <_ZN6Player16updateLockTargetEv+0x25c>
  4afd60:	e5d43b70 	ldrb	r3, [r4, #2928]
  4afd64:	e3530000 	cmp	r3, #0	; 0x0
  4afd68:	1affffb0 	bne	4afc30 <_ZN6Player16updateLockTargetEv+0x20>
  4afd6c:	e5d459b4 	ldrb	r5, [r4, #2484]
  4afd70:	e3550000 	cmp	r5, #0	; 0x0
  4afd74:	1affffcd 	bne	4afcb0 <_ZN6Player16updateLockTargetEv+0xa0>
  4afd78:	e5d439b3 	ldrb	r3, [r4, #2483]
  4afd7c:	e3530000 	cmp	r3, #0	; 0x0
  4afd80:	1affffca 	bne	4afcb0 <_ZN6Player16updateLockTargetEv+0xa0>
  4afd84:	e59439c0 	ldr	r3, [r4, #2496]
  4afd88:	e3530000 	cmp	r3, #0	; 0x0
  4afd8c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4afd90:	ebfb6b58 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4afd94:	e59030bc 	ldr	r3, [r0, #188]
  4afd98:	e5d3306a 	ldrb	r3, [r3, #106]
  4afd9c:	e3530000 	cmp	r3, #0	; 0x0
  4afda0:	1a00002e 	bne	4afe60 <_ZN6Player16updateLockTargetEv+0x250>
  4afda4:	e1a00004 	mov	r0, r4
  4afda8:	eb038932 	bl	592278 <_ZNK9Character20isCombatTimerExpiredEv>
  4afdac:	e3500000 	cmp	r0, #0	; 0x0
  4afdb0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4afdb4:	e58459c0 	str	r5, [r4, #2496]
  4afdb8:	e1a00004 	mov	r0, r4
  4afdbc:	eb038942 	bl	5922cc <_ZNK9Character10isInTurretEv>
  4afdc0:	e3500000 	cmp	r0, #0	; 0x0
  4afdc4:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4afdc8:	e1a00004 	mov	r0, r4
  4afdcc:	e1a01005 	mov	r1, r5
  4afdd0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4afdd4:	ea032504 	b	5791ec <_ZN9Character11lowerWeaponEb>
  4afdd8:	e5d439b3 	ldrb	r3, [r4, #2483]
  4afddc:	e3530000 	cmp	r3, #0	; 0x0
  4afde0:	1a00002a 	bne	4afe90 <_ZN6Player16updateLockTargetEv+0x280>
  4afde4:	e59439c0 	ldr	r3, [r4, #2496]
  4afde8:	e3530000 	cmp	r3, #0	; 0x0
  4afdec:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4afdf0:	e1a00004 	mov	r0, r4
  4afdf4:	e5941960 	ldr	r1, [r4, #2400]
  4afdf8:	eb02e5cf 	bl	56953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>
  4afdfc:	e3500000 	cmp	r0, #0	; 0x0
  4afe00:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4afe04:	e5943000 	ldr	r3, [r4]
  4afe08:	e1a00004 	mov	r0, r4
  4afe0c:	e1a0e00f 	mov	lr, pc
  4afe10:	e593f164 	ldr	pc, [r3, #356]
  4afe14:	ebfe6831 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  4afe18:	e3500000 	cmp	r0, #0	; 0x0
  4afe1c:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4afe20:	e5943000 	ldr	r3, [r4]
  4afe24:	e1a00004 	mov	r0, r4
  4afe28:	e1a0e00f 	mov	lr, pc
  4afe2c:	e593f144 	ldr	pc, [r3, #324]
  4afe30:	e3500000 	cmp	r0, #0	; 0x0
  4afe34:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4afe38:	e284006c 	add	r0, r4, #108	; 0x6c
  4afe3c:	e3a010a3 	mov	r1, #163	; 0xa3
  4afe40:	eb00754e 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  4afe44:	e3500000 	cmp	r0, #0	; 0x0
  4afe48:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4afe4c:	e5d4397e 	ldrb	r3, [r4, #2430]
  4afe50:	e3530000 	cmp	r3, #0	; 0x0
  4afe54:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  4afe58:	e1a00004 	mov	r0, r4
  4afe5c:	eb03246b 	bl	579010 <_ZN9Character10drawWeaponEv>
  4afe60:	e1a00004 	mov	r0, r4
  4afe64:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4afe68:	ea038ce7 	b	59320c <_ZN9Character14setAimingTimerEv>
  4afe6c:	e284006c 	add	r0, r4, #108	; 0x6c
  4afe70:	e3a01077 	mov	r1, #119	; 0x77
  4afe74:	eb007541 	bl	4cd380 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  4afe78:	e3500000 	cmp	r0, #0	; 0x0
  4afe7c:	0affff6b 	beq	4afc30 <_ZN6Player16updateLockTargetEv+0x20>
  4afe80:	e5d4347e 	ldrb	r3, [r4, #1150]
  4afe84:	e3530000 	cmp	r3, #0	; 0x0
  4afe88:	1affff68 	bne	4afc30 <_ZN6Player16updateLockTargetEv+0x20>
  4afe8c:	eaffffb3 	b	4afd60 <_ZN6Player16updateLockTargetEv+0x150>
  4afe90:	e5940960 	ldr	r0, [r4, #2400]
  4afe94:	ebfc7596 	bl	3cd4f4 <_ZN11LevelObject17isVisibleOnScreenEv>
  4afe98:	e3500000 	cmp	r0, #0	; 0x0
  4afe9c:	1a000004 	bne	4afeb4 <_ZN6Player16updateLockTargetEv+0x2a4>
  4afea0:	e59f3060 	ldr	r3, [pc, #96]	; 4aff08 <_ZN6Player16updateLockTargetEv+0x2f8>
  4afea4:	e79f3003 	ldr	r3, [pc, r3]
  4afea8:	e5d33000 	ldrb	r3, [r3]
  4afeac:	e3530000 	cmp	r3, #0	; 0x0
  4afeb0:	0affff87 	beq	4afcd4 <_ZN6Player16updateLockTargetEv+0xc4>
  4afeb4:	e5943000 	ldr	r3, [r4]
  4afeb8:	e1a00004 	mov	r0, r4
  4afebc:	e1a0e00f 	mov	lr, pc
  4afec0:	e593f164 	ldr	pc, [r3, #356]
  4afec4:	ebfe6805 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  4afec8:	e3500000 	cmp	r0, #0	; 0x0
  4afecc:	0affffc4 	beq	4afde4 <_ZN6Player16updateLockTargetEv+0x1d4>
  4afed0:	e1a00004 	mov	r0, r4
  4afed4:	e5941960 	ldr	r1, [r4, #2400]
  4afed8:	eb02e597 	bl	56953c <_ZNK9Character14isInMeleeRangeEP11LevelObject>
  4afedc:	e3500000 	cmp	r0, #0	; 0x0
  4afee0:	1affffbf 	bne	4afde4 <_ZN6Player16updateLockTargetEv+0x1d4>
  4afee4:	eaffff7a 	b	4afcd4 <_ZN6Player16updateLockTargetEv+0xc4>
  4afee8:	e3530000 	cmp	r3, #0	; 0x0
  4afeec:	1affff8d 	bne	4afd28 <_ZN6Player16updateLockTargetEv+0x118>
  4afef0:	eaffff8f 	b	4afd34 <_ZN6Player16updateLockTargetEv+0x124>
  4afef4:	e1a00004 	mov	r0, r4
  4afef8:	e5941964 	ldr	r1, [r4, #2404]
  4afefc:	e3a02000 	mov	r2, #0	; 0x0
  4aff00:	ebffff2a 	bl	4afbb0 <_ZN6Player10lockTargetEP11LevelObjectb>
  4aff04:	eaffff56 	b	4afc64 <_ZN6Player16updateLockTargetEv+0x54>
  4aff08:	009d8d68 	.word	0x009d8d68

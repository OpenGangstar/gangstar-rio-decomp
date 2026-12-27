/* _ZN9Character28onMonitoredAnimationInteruptEPS_
 * Character::onMonitoredAnimationInterupt(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27906
 * Address: 0x00563a90  Size: 0x3a8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 27906
 * Status: analysis listing
 */

00563a90 <_ZN9Character28onMonitoredAnimationInteruptEPS_>:
  563a90:	e92d4070 	push	{r4, r5, r6, lr}
  563a94:	e1a04000 	mov	r4, r0
  563a98:	e24dd008 	sub	sp, sp, #8	; 0x8
  563a9c:	eb000b0c 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  563aa0:	e5943494 	ldr	r3, [r4, #1172]
  563aa4:	e3530047 	cmp	r3, #71	; 0x47
  563aa8:	0a000066 	beq	563c48 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x1b8>
  563aac:	da000012 	ble	563afc <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x6c>
  563ab0:	e3530096 	cmp	r3, #150	; 0x96
  563ab4:	0a000076 	beq	563c94 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x204>
  563ab8:	e35300d3 	cmp	r3, #211	; 0xd3
  563abc:	0a000014 	beq	563b14 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x84>
  563ac0:	e3530077 	cmp	r3, #119	; 0x77
  563ac4:	1a000010 	bne	563b0c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x7c>
  563ac8:	e5943000 	ldr	r3, [r4]
  563acc:	e1a00004 	mov	r0, r4
  563ad0:	e1a0e00f 	mov	lr, pc
  563ad4:	e593f164 	ldr	pc, [r3, #356]
  563ad8:	e3500000 	cmp	r0, #0	; 0x0
  563adc:	0a00000a 	beq	563b0c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x7c>
  563ae0:	e1a00004 	mov	r0, r4
  563ae4:	e5943000 	ldr	r3, [r4]
  563ae8:	e1a0e00f 	mov	lr, pc
  563aec:	e593f164 	ldr	pc, [r3, #356]
  563af0:	e28dd008 	add	sp, sp, #8	; 0x8
  563af4:	e8bd4070 	pop	{r4, r5, r6, lr}
  563af8:	eafb9cd7 	b	44ae5c <_ZN6Weapon13cleanupWeaponEv>
  563afc:	e3530043 	cmp	r3, #67	; 0x43
  563b00:	0a000039 	beq	563bec <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x15c>
  563b04:	e3530046 	cmp	r3, #70	; 0x46
  563b08:	0a00000d 	beq	563b44 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0xb4>
  563b0c:	e28dd008 	add	sp, sp, #8	; 0x8
  563b10:	e8bd8070 	pop	{r4, r5, r6, pc}
  563b14:	e284506c 	add	r5, r4, #108	; 0x6c
  563b18:	e3a010af 	mov	r1, #175	; 0xaf
  563b1c:	e1a00005 	mov	r0, r5
  563b20:	e5946488 	ldr	r6, [r4, #1160]
  563b24:	ebfdac4a 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  563b28:	e1560000 	cmp	r6, r0
  563b2c:	1a00007a 	bne	563d1c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x28c>
  563b30:	e1a00004 	mov	r0, r4
  563b34:	e5943000 	ldr	r3, [r4]
  563b38:	e1a0e00f 	mov	lr, pc
  563b3c:	e593f1fc 	ldr	pc, [r3, #508]
  563b40:	eafffff1 	b	563b0c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x7c>
  563b44:	e5943888 	ldr	r3, [r4, #2184]
  563b48:	e3530000 	cmp	r3, #0	; 0x0
  563b4c:	0a0000a4 	beq	563de4 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x354>
  563b50:	e284506c 	add	r5, r4, #108	; 0x6c
  563b54:	e3a0101f 	mov	r1, #31	; 0x1f
  563b58:	e1a00005 	mov	r0, r5
  563b5c:	e5946488 	ldr	r6, [r4, #1160]
  563b60:	ebfdac3b 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  563b64:	e1560000 	cmp	r6, r0
  563b68:	0a00008d 	beq	563da4 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x314>
  563b6c:	e1a00005 	mov	r0, r5
  563b70:	e3a01019 	mov	r1, #25	; 0x19
  563b74:	e5946488 	ldr	r6, [r4, #1160]
  563b78:	ebfdac35 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  563b7c:	e1560000 	cmp	r6, r0
  563b80:	0a000087 	beq	563da4 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x314>
  563b84:	e1a00005 	mov	r0, r5
  563b88:	e3a0101a 	mov	r1, #26	; 0x1a
  563b8c:	e5946488 	ldr	r6, [r4, #1160]
  563b90:	ebfdac2f 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  563b94:	e1560000 	cmp	r6, r0
  563b98:	0a000081 	beq	563da4 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x314>
  563b9c:	e1a00005 	mov	r0, r5
  563ba0:	e3a01022 	mov	r1, #34	; 0x22
  563ba4:	e5946488 	ldr	r6, [r4, #1160]
  563ba8:	ebfdac29 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  563bac:	e1560000 	cmp	r6, r0
  563bb0:	0a00007b 	beq	563da4 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x314>
  563bb4:	e1a00005 	mov	r0, r5
  563bb8:	e3a01025 	mov	r1, #37	; 0x25
  563bbc:	e5945488 	ldr	r5, [r4, #1160]
  563bc0:	ebfdac23 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  563bc4:	e1550000 	cmp	r5, r0
  563bc8:	0a000075 	beq	563da4 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x314>
  563bcc:	e1a00004 	mov	r0, r4
  563bd0:	eb0056dc 	bl	579748 <_ZN9Character12stopShootingEv>
  563bd4:	e30d170a 	movw	r1, #55050	; 0xd70a
  563bd8:	e1a00004 	mov	r0, r4
  563bdc:	e3431c23 	movt	r1, #15395	; 0x3c23
  563be0:	e28dd008 	add	sp, sp, #8	; 0x8
  563be4:	e8bd4070 	pop	{r4, r5, r6, lr}
  563be8:	ea002c74 	b	56edc0 <_ZN9Character7setMassEf>
  563bec:	e1a00004 	mov	r0, r4
  563bf0:	e30c5ccd 	movw	r5, #52429	; 0xcccd
  563bf4:	eb002c75 	bl	56edd0 <_ZN9Character9resetMassEv>
  563bf8:	e1a00004 	mov	r0, r4
  563bfc:	eb002fc4 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  563c00:	e5943000 	ldr	r3, [r4]
  563c04:	e1a00004 	mov	r0, r4
  563c08:	e3435fec 	movt	r5, #16364	; 0x3fec
  563c0c:	e1a0e00f 	mov	lr, pc
  563c10:	e593f08c 	ldr	pc, [r3, #140]
  563c14:	e1a01005 	mov	r1, r5
  563c18:	e5903078 	ldr	r3, [r0, #120]
  563c1c:	e5930024 	ldr	r0, [r3, #36]
  563c20:	eb10106d 	bl	967ddc <_ZN13b2CircleShape7SetZMaxEf>
  563c24:	e5943000 	ldr	r3, [r4]
  563c28:	e1a00004 	mov	r0, r4
  563c2c:	e1a0e00f 	mov	lr, pc
  563c30:	e593f08c 	ldr	pc, [r3, #140]
  563c34:	e3a03000 	mov	r3, #0	; 0x0
  563c38:	e58050ac 	str	r5, [r0, #172]
  563c3c:	e584388c 	str	r3, [r4, #2188]
  563c40:	e5843888 	str	r3, [r4, #2184]
  563c44:	eaffffb0 	b	563b0c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x7c>
  563c48:	e284006c 	add	r0, r4, #108	; 0x6c
  563c4c:	e3a010dc 	mov	r1, #220	; 0xdc
  563c50:	e5945488 	ldr	r5, [r4, #1160]
  563c54:	ebfdabfe 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  563c58:	e3a01000 	mov	r1, #0	; 0x0
  563c5c:	e3a0200e 	mov	r2, #14	; 0xe
  563c60:	e1550000 	cmp	r5, r0
  563c64:	e1a00004 	mov	r0, r4
  563c68:	03a03000 	moveq	r3, #0	; 0x0
  563c6c:	05c438de 	strbeq	r3, [r4, #2270]
  563c70:	05843888 	streq	r3, [r4, #2184]
  563c74:	0584388c 	streq	r3, [r4, #2188]
  563c78:	e3e03000 	mvn	r3, #0	; 0x0
  563c7c:	e58d3000 	str	r3, [sp]
  563c80:	e1a03001 	mov	r3, r1
  563c84:	e594c000 	ldr	ip, [r4]
  563c88:	e1a0e00f 	mov	lr, pc
  563c8c:	e59cf0d0 	ldr	pc, [ip, #208]
  563c90:	eaffff9d 	b	563b0c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x7c>
  563c94:	e5d43554 	ldrb	r3, [r4, #1364]
  563c98:	e3530000 	cmp	r3, #0	; 0x0
  563c9c:	0affff9a 	beq	563b0c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x7c>
  563ca0:	e1a00004 	mov	r0, r4
  563ca4:	eb001c16 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  563ca8:	e3500000 	cmp	r0, #0	; 0x0
  563cac:	1a000021 	bne	563d38 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x2a8>
  563cb0:	e5943000 	ldr	r3, [r4]
  563cb4:	e1a00004 	mov	r0, r4
  563cb8:	e1a0e00f 	mov	lr, pc
  563cbc:	e593f164 	ldr	pc, [r3, #356]
  563cc0:	e3500000 	cmp	r0, #0	; 0x0
  563cc4:	0affff90 	beq	563b0c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x7c>
  563cc8:	e5943000 	ldr	r3, [r4]
  563ccc:	e1a00004 	mov	r0, r4
  563cd0:	e1a0e00f 	mov	lr, pc
  563cd4:	e593f164 	ldr	pc, [r3, #356]
  563cd8:	ebfb980f 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  563cdc:	e350001c 	cmp	r0, #28	; 0x1c
  563ce0:	1a000043 	bne	563df4 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x364>
  563ce4:	e5943000 	ldr	r3, [r4]
  563ce8:	e1a00004 	mov	r0, r4
  563cec:	e1a0e00f 	mov	lr, pc
  563cf0:	e593f164 	ldr	pc, [r3, #356]
  563cf4:	e5941700 	ldr	r1, [r4, #1792]
  563cf8:	ebfb9717 	bl	44995c <_ZN6Weapon6reloadEP11WeaponInfos>
  563cfc:	e5943000 	ldr	r3, [r4]
  563d00:	e1a00004 	mov	r0, r4
  563d04:	e1a0e00f 	mov	lr, pc
  563d08:	e593f164 	ldr	pc, [r3, #356]
  563d0c:	e5941700 	ldr	r1, [r4, #1792]
  563d10:	e28dd008 	add	sp, sp, #8	; 0x8
  563d14:	e8bd4070 	pop	{r4, r5, r6, lr}
  563d18:	eafb9755 	b	449a74 <_ZN6Weapon16reloadProjectileEP11WeaponInfos>
  563d1c:	e1a00005 	mov	r0, r5
  563d20:	e3a010b0 	mov	r1, #176	; 0xb0
  563d24:	e5945488 	ldr	r5, [r4, #1160]
  563d28:	ebfdabc9 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  563d2c:	e1550000 	cmp	r5, r0
  563d30:	1affff75 	bne	563b0c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x7c>
  563d34:	eaffff7d 	b	563b30 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0xa0>
  563d38:	e284006c 	add	r0, r4, #108	; 0x6c
  563d3c:	e3a010aa 	mov	r1, #170	; 0xaa
  563d40:	e5945488 	ldr	r5, [r4, #1160]
  563d44:	ebfdabc2 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  563d48:	e1550000 	cmp	r5, r0
  563d4c:	1affff6e 	bne	563b0c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x7c>
  563d50:	e59f30d8 	ldr	r3, [pc, #216]	; 563e30 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x3a0>
  563d54:	e3a02001 	mov	r2, #1	; 0x1
  563d58:	e1a00004 	mov	r0, r4
  563d5c:	e79f5003 	ldr	r5, [pc, r3]
  563d60:	e59f30cc 	ldr	r3, [pc, #204]	; 563e34 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x3a4>
  563d64:	e5956000 	ldr	r6, [r5]
  563d68:	e79f3003 	ldr	r3, [pc, r3]
  563d6c:	e5c32000 	strb	r2, [r3]
  563d70:	e5962000 	ldr	r2, [r6]
  563d74:	e5943000 	ldr	r3, [r4]
  563d78:	e5924120 	ldr	r4, [r2, #288]
  563d7c:	e1a0e00f 	mov	lr, pc
  563d80:	e593f164 	ldr	pc, [r3, #356]
  563d84:	ebfb97e4 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  563d88:	e1a01000 	mov	r1, r0
  563d8c:	e1a00006 	mov	r0, r6
  563d90:	e12fff34 	blx	r4
  563d94:	e5950000 	ldr	r0, [r5]
  563d98:	e28dd008 	add	sp, sp, #8	; 0x8
  563d9c:	e8bd4070 	pop	{r4, r5, r6, lr}
  563da0:	ea00591d 	b	57a21c <_ZN9Character11leaveCombatEv>
  563da4:	e5943000 	ldr	r3, [r4]
  563da8:	e1a00004 	mov	r0, r4
  563dac:	e1a0e00f 	mov	lr, pc
  563db0:	e593f08c 	ldr	pc, [r3, #140]
  563db4:	e30c5ccd 	movw	r5, #52429	; 0xcccd
  563db8:	e3435dcc 	movt	r5, #15820	; 0x3dcc
  563dbc:	e1a01005 	mov	r1, r5
  563dc0:	e5903078 	ldr	r3, [r0, #120]
  563dc4:	e5930024 	ldr	r0, [r3, #36]
  563dc8:	eb101003 	bl	967ddc <_ZN13b2CircleShape7SetZMaxEf>
  563dcc:	e5943000 	ldr	r3, [r4]
  563dd0:	e1a00004 	mov	r0, r4
  563dd4:	e1a0e00f 	mov	lr, pc
  563dd8:	e593f08c 	ldr	pc, [r3, #140]
  563ddc:	e58050ac 	str	r5, [r0, #172]
  563de0:	eaffff79 	b	563bcc <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x13c>
  563de4:	e594388c 	ldr	r3, [r4, #2188]
  563de8:	e3530000 	cmp	r3, #0	; 0x0
  563dec:	1affff57 	bne	563b50 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0xc0>
  563df0:	eaffff75 	b	563bcc <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x13c>
  563df4:	e5943000 	ldr	r3, [r4]
  563df8:	e1a00004 	mov	r0, r4
  563dfc:	e1a0e00f 	mov	lr, pc
  563e00:	e593f164 	ldr	pc, [r3, #356]
  563e04:	ebfb97c4 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  563e08:	e350001d 	cmp	r0, #29	; 0x1d
  563e0c:	0affffb4 	beq	563ce4 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x254>
  563e10:	e5943000 	ldr	r3, [r4]
  563e14:	e1a00004 	mov	r0, r4
  563e18:	e1a0e00f 	mov	lr, pc
  563e1c:	e593f164 	ldr	pc, [r3, #356]
  563e20:	ebfb97bd 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  563e24:	e350001e 	cmp	r0, #30	; 0x1e
  563e28:	1affff37 	bne	563b0c <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x7c>
  563e2c:	eaffffac 	b	563ce4 <_ZN9Character28onMonitoredAnimationInteruptEPS_+0x254>
  563e30:	00924e90 	.word	0x00924e90
  563e34:	00923a80 	.word	0x00923a80

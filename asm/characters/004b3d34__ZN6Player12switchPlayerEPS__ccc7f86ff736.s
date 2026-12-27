/* _ZN6Player12switchPlayerEPS_
 * Player::switchPlayer(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27086
 * Address: 0x004b3d34  Size: 0x35c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 27086
 * Status: analysis listing
 */

004b3d34 <_ZN6Player12switchPlayerEPS_>:
  4b3d34:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4b3d38:	e59f532c 	ldr	r5, [pc, #812]	; 4b406c <_ZN6Player12switchPlayerEPS_+0x338>
  4b3d3c:	e59f832c 	ldr	r8, [pc, #812]	; 4b4070 <_ZN6Player12switchPlayerEPS_+0x33c>
  4b3d40:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4b3d44:	e08f5005 	add	r5, pc, r5
  4b3d48:	e1a04000 	mov	r4, r0
  4b3d4c:	e7956008 	ldr	r6, [r5, r8]
  4b3d50:	e5963000 	ldr	r3, [r6]
  4b3d54:	e1530000 	cmp	r3, r0
  4b3d58:	0a0000bb 	beq	4b404c <_ZN6Player12switchPlayerEPS_+0x318>
  4b3d5c:	e3530000 	cmp	r3, #0	; 0x0
  4b3d60:	0a00008d 	beq	4b3f9c <_ZN6Player12switchPlayerEPS_+0x268>
  4b3d64:	e1a00003 	mov	r0, r3
  4b3d68:	e5933000 	ldr	r3, [r3]
  4b3d6c:	e1a0e00f 	mov	lr, pc
  4b3d70:	e593f100 	ldr	pc, [r3, #256]
  4b3d74:	e5963000 	ldr	r3, [r6]
  4b3d78:	e59f72f4 	ldr	r7, [pc, #756]	; 4b4074 <_ZN6Player12switchPlayerEPS_+0x340>
  4b3d7c:	e1a00003 	mov	r0, r3
  4b3d80:	e5933000 	ldr	r3, [r3]
  4b3d84:	e1a0e00f 	mov	lr, pc
  4b3d88:	e593f0c4 	ldr	pc, [r3, #196]
  4b3d8c:	e7950007 	ldr	r0, [r5, r7]
  4b3d90:	e5961000 	ldr	r1, [r6]
  4b3d94:	e3a02000 	mov	r2, #0	; 0x0
  4b3d98:	eb04a7ae 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  4b3d9c:	e5963000 	ldr	r3, [r6]
  4b3da0:	e1a00003 	mov	r0, r3
  4b3da4:	e5933000 	ldr	r3, [r3]
  4b3da8:	e1a0e00f 	mov	lr, pc
  4b3dac:	e593f140 	ldr	pc, [r3, #320]
  4b3db0:	e3500000 	cmp	r0, #0	; 0x0
  4b3db4:	0a000016 	beq	4b3e14 <_ZN6Player12switchPlayerEPS_+0xe0>
  4b3db8:	e5963000 	ldr	r3, [r6]
  4b3dbc:	e28da00c 	add	sl, sp, #12	; 0xc
  4b3dc0:	e1a00003 	mov	r0, r3
  4b3dc4:	e5933000 	ldr	r3, [r3]
  4b3dc8:	e1a0e00f 	mov	lr, pc
  4b3dcc:	e593f140 	ldr	pc, [r3, #320]
  4b3dd0:	e1a03000 	mov	r3, r0
  4b3dd4:	e1a01000 	mov	r1, r0
  4b3dd8:	e1a0000a 	mov	r0, sl
  4b3ddc:	e5933000 	ldr	r3, [r3]
  4b3de0:	e1a0e00f 	mov	lr, pc
  4b3de4:	e593f06c 	ldr	pc, [r3, #108]
  4b3de8:	e5963000 	ldr	r3, [r6]
  4b3dec:	e1a00003 	mov	r0, r3
  4b3df0:	e5933000 	ldr	r3, [r3]
  4b3df4:	e1a0e00f 	mov	lr, pc
  4b3df8:	e593f1e0 	ldr	pc, [r3, #480]
  4b3dfc:	e5963000 	ldr	r3, [r6]
  4b3e00:	e1a0100a 	mov	r1, sl
  4b3e04:	e1a00003 	mov	r0, r3
  4b3e08:	e5933000 	ldr	r3, [r3]
  4b3e0c:	e1a0e00f 	mov	lr, pc
  4b3e10:	e593f07c 	ldr	pc, [r3, #124]
  4b3e14:	e7956008 	ldr	r6, [r5, r8]
  4b3e18:	e3a0a000 	mov	sl, #0	; 0x0
  4b3e1c:	e1a0100a 	mov	r1, sl
  4b3e20:	e1a0200a 	mov	r2, sl
  4b3e24:	e5963000 	ldr	r3, [r6]
  4b3e28:	e5c3a6b0 	strb	sl, [r3, #1712]
  4b3e2c:	e5963000 	ldr	r3, [r6]
  4b3e30:	e5930670 	ldr	r0, [r3, #1648]
  4b3e34:	e3c00010 	bic	r0, r0, #16	; 0x10
  4b3e38:	e5830670 	str	r0, [r3, #1648]
  4b3e3c:	e5960000 	ldr	r0, [r6]
  4b3e40:	eb031ec8 	bl	57b968 <_ZN9Character11setAttackedEP11LevelObjectb>
  4b3e44:	e5963000 	ldr	r3, [r6]
  4b3e48:	e3e02000 	mvn	r2, #0	; 0x0
  4b3e4c:	e5c3a8de 	strb	sl, [r3, #2270]
  4b3e50:	e5963000 	ldr	r3, [r6]
  4b3e54:	e58325f8 	str	r2, [r3, #1528]
  4b3e58:	e5963000 	ldr	r3, [r6]
  4b3e5c:	e1a00003 	mov	r0, r3
  4b3e60:	e5933000 	ldr	r3, [r3]
  4b3e64:	e1a0e00f 	mov	lr, pc
  4b3e68:	e593f17c 	ldr	pc, [r3, #380]
  4b3e6c:	e59f3204 	ldr	r3, [pc, #516]	; 4b4078 <_ZN6Player12switchPlayerEPS_+0x344>
  4b3e70:	e7953003 	ldr	r3, [r5, r3]
  4b3e74:	e5931000 	ldr	r1, [r3]
  4b3e78:	ebfe6a07 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  4b3e7c:	ebfb73e8 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b3e80:	e5963000 	ldr	r3, [r6]
  4b3e84:	e3a02001 	mov	r2, #1	; 0x1
  4b3e88:	e5931700 	ldr	r1, [r3, #1792]
  4b3e8c:	ebfe5e24 	bl	44b724 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  4b3e90:	e7953008 	ldr	r3, [r5, r8]
  4b3e94:	e1a00004 	mov	r0, r4
  4b3e98:	e5834000 	str	r4, [r3]
  4b3e9c:	e5943000 	ldr	r3, [r4]
  4b3ea0:	e1a0e00f 	mov	lr, pc
  4b3ea4:	e593f0c8 	ldr	pc, [r3, #200]
  4b3ea8:	e1a00004 	mov	r0, r4
  4b3eac:	e5943000 	ldr	r3, [r4]
  4b3eb0:	e1a0e00f 	mov	lr, pc
  4b3eb4:	e593f0fc 	ldr	pc, [r3, #252]
  4b3eb8:	e5943000 	ldr	r3, [r4]
  4b3ebc:	e1a00004 	mov	r0, r4
  4b3ec0:	e1a0e00f 	mov	lr, pc
  4b3ec4:	e593f17c 	ldr	pc, [r3, #380]
  4b3ec8:	e59f31ac 	ldr	r3, [pc, #428]	; 4b407c <_ZN6Player12switchPlayerEPS_+0x348>
  4b3ecc:	e7953003 	ldr	r3, [r5, r3]
  4b3ed0:	e5931000 	ldr	r1, [r3]
  4b3ed4:	ebfe69f0 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  4b3ed8:	e3a01000 	mov	r1, #0	; 0x0
  4b3edc:	e3e03000 	mvn	r3, #0	; 0x0
  4b3ee0:	e1a00004 	mov	r0, r4
  4b3ee4:	e5843c14 	str	r3, [r4, #3092]
  4b3ee8:	e1a02001 	mov	r2, r1
  4b3eec:	ebfffe93 	bl	4b3940 <_ZN6Player13switchContextENS_8eContextEb>
  4b3ef0:	e5946884 	ldr	r6, [r4, #2180]
  4b3ef4:	e3560000 	cmp	r6, #0	; 0x0
  4b3ef8:	0a000029 	beq	4b3fa4 <_ZN6Player12switchPlayerEPS_+0x270>
  4b3efc:	e1a01006 	mov	r1, r6
  4b3f00:	e5943000 	ldr	r3, [r4]
  4b3f04:	e1a00004 	mov	r0, r4
  4b3f08:	e59f8170 	ldr	r8, [pc, #368]	; 4b4080 <_ZN6Player12switchPlayerEPS_+0x34c>
  4b3f0c:	e1a0e00f 	mov	lr, pc
  4b3f10:	e593f088 	ldr	pc, [r3, #136]
  4b3f14:	e1a01004 	mov	r1, r4
  4b3f18:	e3a03001 	mov	r3, #1	; 0x1
  4b3f1c:	e7950007 	ldr	r0, [r5, r7]
  4b3f20:	e5c436b0 	strb	r3, [r4, #1712]
  4b3f24:	eb04a5b8 	bl	5dd60c <_ZN17GameObjectManager6RemoveEP11LevelObject>
  4b3f28:	e7952008 	ldr	r2, [r5, r8]
  4b3f2c:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b3f30:	e3403001 	movt	r3, #1	; 0x1
  4b3f34:	e5922000 	ldr	r2, [r2]
  4b3f38:	e7920003 	ldr	r0, [r2, r3]
  4b3f3c:	ebfe2a2b 	bl	43e7f0 <_ZN15CControlManager13resetToPlayerEv>
  4b3f40:	ebfb5aec 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b3f44:	e59030c8 	ldr	r3, [r0, #200]
  4b3f48:	e3530000 	cmp	r3, #0	; 0x0
  4b3f4c:	15834084 	strne	r4, [r3, #132]
  4b3f50:	e59f312c 	ldr	r3, [pc, #300]	; 4b4084 <_ZN6Player12switchPlayerEPS_+0x350>
  4b3f54:	e7955003 	ldr	r5, [r5, r3]
  4b3f58:	e5956000 	ldr	r6, [r5]
  4b3f5c:	e3560000 	cmp	r6, #0	; 0x0
  4b3f60:	0a00002c 	beq	4b4018 <_ZN6Player12switchPlayerEPS_+0x2e4>
  4b3f64:	e5943000 	ldr	r3, [r4]
  4b3f68:	e1a00004 	mov	r0, r4
  4b3f6c:	e1a0e00f 	mov	lr, pc
  4b3f70:	e593f164 	ldr	pc, [r3, #356]
  4b3f74:	e1a01004 	mov	r1, r4
  4b3f78:	e1a02000 	mov	r2, r0
  4b3f7c:	e1a00006 	mov	r0, r6
  4b3f80:	eb04c6ef 	bl	5e5b44 <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  4b3f84:	ebfb73a6 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b3f88:	e5941700 	ldr	r1, [r4, #1792]
  4b3f8c:	e3a02000 	mov	r2, #0	; 0x0
  4b3f90:	ebfe5de3 	bl	44b724 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  4b3f94:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4b3f98:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4b3f9c:	e59f70d0 	ldr	r7, [pc, #208]	; 4b4074 <_ZN6Player12switchPlayerEPS_+0x340>
  4b3fa0:	eaffffba 	b	4b3e90 <_ZN6Player12switchPlayerEPS_+0x15c>
  4b3fa4:	e59f80d4 	ldr	r8, [pc, #212]	; 4b4080 <_ZN6Player12switchPlayerEPS_+0x34c>
  4b3fa8:	e1a00004 	mov	r0, r4
  4b3fac:	e3a01001 	mov	r1, #1	; 0x1
  4b3fb0:	eb02fe1e 	bl	573830 <_ZN9Character15reparentToWorldEb>
  4b3fb4:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b3fb8:	e7950008 	ldr	r0, [r5, r8]
  4b3fbc:	e3403001 	movt	r3, #1	; 0x1
  4b3fc0:	e1a02006 	mov	r2, r6
  4b3fc4:	e3a01001 	mov	r1, #1	; 0x1
  4b3fc8:	e5900000 	ldr	r0, [r0]
  4b3fcc:	e7900003 	ldr	r0, [r0, r3]
  4b3fd0:	ebfe2870 	bl	43e198 <_ZN15CControlManager11exitVehicleEbb>
  4b3fd4:	e59fc0ac 	ldr	ip, [pc, #172]	; 4b4088 <_ZN6Player12switchPlayerEPS_+0x354>
  4b3fd8:	e3a0104f 	mov	r1, #79	; 0x4f
  4b3fdc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4b3fe0:	e3a0307d 	mov	r3, #125	; 0x7d
  4b3fe4:	e1a00004 	mov	r0, r4
  4b3fe8:	e795a00c 	ldr	sl, [r5, ip]
  4b3fec:	e58d6004 	str	r6, [sp, #4]
  4b3ff0:	e58da000 	str	sl, [sp]
  4b3ff4:	eb030ca1 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  4b3ff8:	e1a00004 	mov	r0, r4
  4b3ffc:	e3a01059 	mov	r1, #89	; 0x59
  4b4000:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4b4004:	e3a0307d 	mov	r3, #125	; 0x7d
  4b4008:	e58da000 	str	sl, [sp]
  4b400c:	e58d6004 	str	r6, [sp, #4]
  4b4010:	eb030c9a 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  4b4014:	eaffffbe 	b	4b3f14 <_ZN6Player12switchPlayerEPS_+0x1e0>
  4b4018:	e59f106c 	ldr	r1, [pc, #108]	; 4b408c <_ZN6Player12switchPlayerEPS_+0x358>
  4b401c:	e3a020c0 	mov	r2, #192	; 0xc0
  4b4020:	e3a03001 	mov	r3, #1	; 0x1
  4b4024:	e3a0004c 	mov	r0, #76	; 0x4c
  4b4028:	e08f1001 	add	r1, pc, r1
  4b402c:	ebfb609e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b4030:	e1a06000 	mov	r6, r0
  4b4034:	eb04c61f 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  4b4038:	e1a00006 	mov	r0, r6
  4b403c:	e5856000 	str	r6, [r5]
  4b4040:	eb04c66d 	bl	5e59fc <_ZN16AnimationManager4initEv>
  4b4044:	e5956000 	ldr	r6, [r5]
  4b4048:	eaffffc5 	b	4b3f64 <_ZN6Player12switchPlayerEPS_+0x230>
  4b404c:	e5933000 	ldr	r3, [r3]
  4b4050:	e1a0e00f 	mov	lr, pc
  4b4054:	e593f17c 	ldr	pc, [r3, #380]
  4b4058:	e59f301c 	ldr	r3, [pc, #28]	; 4b407c <_ZN6Player12switchPlayerEPS_+0x348>
  4b405c:	e7953003 	ldr	r3, [r5, r3]
  4b4060:	e5931000 	ldr	r1, [r3]
  4b4064:	ebfe698c 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  4b4068:	eaffffc9 	b	4b3f94 <_ZN6Player12switchPlayerEPS_+0x260>
  4b406c:	009d1760 	.word	0x009d1760
  4b4070:	00003748 	.word	0x00003748
  4b4074:	00003600 	.word	0x00003600
  4b4078:	00000f28 	.word	0x00000f28
  4b407c:	00002d50 	.word	0x00002d50
  4b4080:	000047e0 	.word	0x000047e0
  4b4084:	00004638 	.word	0x00004638
  4b4088:	00002340 	.word	0x00002340
  4b408c:	008829d0 	.word	0x008829d0

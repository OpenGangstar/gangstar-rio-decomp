/* _ZN6Player7RespawnEib
 * Player::Respawn(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25199
 * Address: 0x004b49a0  Size: 0x440
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 25199
 * Status: analysis listing
 */

004b49a0 <_ZN6Player7RespawnEib>:
  4b49a0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4b49a4:	ed2d8b02 	vstmdb	sp!, {d8}
  4b49a8:	e3520000 	cmp	r2, #0	; 0x0
  4b49ac:	e59f5404 	ldr	r5, [pc, #1028]	; 4b4db8 <_ZN6Player7RespawnEib+0x418>
  4b49b0:	e24dd020 	sub	sp, sp, #32	; 0x20
  4b49b4:	e1a04000 	mov	r4, r0
  4b49b8:	e1a07001 	mov	r7, r1
  4b49bc:	e08f5005 	add	r5, pc, r5
  4b49c0:	1a0000ca 	bne	4b4cf0 <_ZN6Player7RespawnEib+0x350>
  4b49c4:	e1a00004 	mov	r0, r4
  4b49c8:	e3a01001 	mov	r1, #1	; 0x1
  4b49cc:	e5943000 	ldr	r3, [r4]
  4b49d0:	e3a06000 	mov	r6, #0	; 0x0
  4b49d4:	e1a0e00f 	mov	lr, pc
  4b49d8:	e593f120 	ldr	pc, [r3, #288]
  4b49dc:	e3a01001 	mov	r1, #1	; 0x1
  4b49e0:	e1a00004 	mov	r0, r4
  4b49e4:	e3e03000 	mvn	r3, #0	; 0x0
  4b49e8:	e5843bac 	str	r3, [r4, #2988]
  4b49ec:	e5943000 	ldr	r3, [r4]
  4b49f0:	e1a0e00f 	mov	lr, pc
  4b49f4:	e593f150 	ldr	pc, [r3, #336]
  4b49f8:	e3a00002 	mov	r0, #2	; 0x2
  4b49fc:	ebfc0e3a 	bl	3b82ec <_ZN9GS3DStuff14SwitchLocationEi>
  4b4a00:	e1a00004 	mov	r0, r4
  4b4a04:	eb02ec42 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  4b4a08:	e1a00004 	mov	r0, r4
  4b4a0c:	eb02fcd0 	bl	573d54 <_ZN9Character4initEv>
  4b4a10:	e5943000 	ldr	r3, [r4]
  4b4a14:	e1a00004 	mov	r0, r4
  4b4a18:	e1a0e00f 	mov	lr, pc
  4b4a1c:	e593f17c 	ldr	pc, [r3, #380]
  4b4a20:	e59f3394 	ldr	r3, [pc, #916]	; 4b4dbc <_ZN6Player7RespawnEib+0x41c>
  4b4a24:	e7953003 	ldr	r3, [r5, r3]
  4b4a28:	e5931000 	ldr	r1, [r3]
  4b4a2c:	ebfe671a 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  4b4a30:	e59fc388 	ldr	ip, [pc, #904]	; 4b4dc0 <_ZN6Player7RespawnEib+0x420>
  4b4a34:	e3a0104f 	mov	r1, #79	; 0x4f
  4b4a38:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4b4a3c:	e3a0307d 	mov	r3, #125	; 0x7d
  4b4a40:	e1a00004 	mov	r0, r4
  4b4a44:	e795800c 	ldr	r8, [r5, ip]
  4b4a48:	e58d6004 	str	r6, [sp, #4]
  4b4a4c:	e58d8000 	str	r8, [sp]
  4b4a50:	eb030a0a 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  4b4a54:	e1a03006 	mov	r3, r6
  4b4a58:	e3a01059 	mov	r1, #89	; 0x59
  4b4a5c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  4b4a60:	e1a00004 	mov	r0, r4
  4b4a64:	e58d8000 	str	r8, [sp]
  4b4a68:	e58d6004 	str	r6, [sp, #4]
  4b4a6c:	eb030a03 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  4b4a70:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b4a74:	e5c46b6e 	strb	r6, [r4, #2926]
  4b4a78:	e5c46b6f 	strb	r6, [r4, #2927]
  4b4a7c:	e3a00000 	mov	r0, #0	; 0x0
  4b4a80:	e3a01000 	mov	r1, #0	; 0x0
  4b4a84:	e18400f3 	strd	r0, [r4, r3]
  4b4a88:	e5c46af1 	strb	r6, [r4, #2801]
  4b4a8c:	e1a00004 	mov	r0, r4
  4b4a90:	e5c46af2 	strb	r6, [r4, #2802]
  4b4a94:	ebffec1b 	bl	4afb08 <_ZN6Player12delockTargetEv>
  4b4a98:	e59f3324 	ldr	r3, [pc, #804]	; 4b4dc4 <_ZN6Player7RespawnEib+0x424>
  4b4a9c:	e5c468de 	strb	r6, [r4, #2270]
  4b4aa0:	e58469c0 	str	r6, [r4, #2496]
  4b4aa4:	e7956003 	ldr	r6, [r5, r3]
  4b4aa8:	e5968000 	ldr	r8, [r6]
  4b4aac:	e3580000 	cmp	r8, #0	; 0x0
  4b4ab0:	0a0000a9 	beq	4b4d5c <_ZN6Player7RespawnEib+0x3bc>
  4b4ab4:	e3a01000 	mov	r1, #0	; 0x0
  4b4ab8:	e1a00008 	mov	r0, r8
  4b4abc:	ebfe72a0 	bl	451544 <_ZN18WantedLevelManager16forceWantedLevelEi>
  4b4ac0:	e5942898 	ldr	r2, [r4, #2200]
  4b4ac4:	e5943000 	ldr	r3, [r4]
  4b4ac8:	e1a00004 	mov	r0, r4
  4b4acc:	e5842894 	str	r2, [r4, #2196]
  4b4ad0:	e1a0e00f 	mov	lr, pc
  4b4ad4:	e593f090 	ldr	pc, [r3, #144]
  4b4ad8:	e1a01000 	mov	r1, r0
  4b4adc:	e1a00004 	mov	r0, r4
  4b4ae0:	eb037d40 	bl	593fe8 <_ZN9Character9setHealthEi>
  4b4ae4:	e1a00004 	mov	r0, r4
  4b4ae8:	e3a01001 	mov	r1, #1	; 0x1
  4b4aec:	eb02fb4f 	bl	573830 <_ZN9Character15reparentToWorldEb>
  4b4af0:	e5943884 	ldr	r3, [r4, #2180]
  4b4af4:	e3530000 	cmp	r3, #0	; 0x0
  4b4af8:	0a000003 	beq	4b4b0c <_ZN6Player7RespawnEib+0x16c>
  4b4afc:	e5943000 	ldr	r3, [r4]
  4b4b00:	e1a00004 	mov	r0, r4
  4b4b04:	e1a0e00f 	mov	lr, pc
  4b4b08:	e593f1e0 	ldr	pc, [r3, #480]
  4b4b0c:	e59f32b4 	ldr	r3, [pc, #692]	; 4b4dc8 <_ZN6Player7RespawnEib+0x428>
  4b4b10:	e3a01000 	mov	r1, #0	; 0x0
  4b4b14:	e7953003 	ldr	r3, [r5, r3]
  4b4b18:	e5930000 	ldr	r0, [r3]
  4b4b1c:	ebfff465 	bl	4b1cb8 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  4b4b20:	e59f32a4 	ldr	r3, [pc, #676]	; 4b4dcc <_ZN6Player7RespawnEib+0x42c>
  4b4b24:	e7956003 	ldr	r6, [r5, r3]
  4b4b28:	e596a000 	ldr	sl, [r6]
  4b4b2c:	e35a0000 	cmp	sl, #0	; 0x0
  4b4b30:	0a000093 	beq	4b4d84 <_ZN6Player7RespawnEib+0x3e4>
  4b4b34:	e1a0000a 	mov	r0, sl
  4b4b38:	eb023ada 	bl	5436a8 <_ZN12SoundManager9stopRadioEv>
  4b4b3c:	e594000c 	ldr	r0, [r4, #12]
  4b4b40:	e3a01002 	mov	r1, #2	; 0x2
  4b4b44:	eb04a440 	bl	5ddc4c <_ZN17GameObjectManager13getObjectListEi>
  4b4b48:	e5906008 	ldr	r6, [r0, #8]
  4b4b4c:	e3560000 	cmp	r6, #0	; 0x0
  4b4b50:	0a000017 	beq	4b4bb4 <_ZN6Player7RespawnEib+0x214>
  4b4b54:	e5963030 	ldr	r3, [r6, #48]
  4b4b58:	e3530000 	cmp	r3, #0	; 0x0
  4b4b5c:	0a000014 	beq	4b4bb4 <_ZN6Player7RespawnEib+0x214>
  4b4b60:	e3a08000 	mov	r8, #0	; 0x0
  4b4b64:	eebf8a00 	fconsts	s16, #240
  4b4b68:	e28d9014 	add	r9, sp, #20	; 0x14
  4b4b6c:	e28da008 	add	sl, sp, #8	; 0x8
  4b4b70:	ea000002 	b	4b4b80 <_ZN6Player7RespawnEib+0x1e0>
  4b4b74:	e5963030 	ldr	r3, [r6, #48]
  4b4b78:	e3530000 	cmp	r3, #0	; 0x0
  4b4b7c:	0a000005 	beq	4b4b98 <_ZN6Player7RespawnEib+0x1f8>
  4b4b80:	e5963050 	ldr	r3, [r6, #80]
  4b4b84:	e1530007 	cmp	r3, r7
  4b4b88:	0a00003a 	beq	4b4c78 <_ZN6Player7RespawnEib+0x2d8>
  4b4b8c:	e5966014 	ldr	r6, [r6, #20]
  4b4b90:	e3560000 	cmp	r6, #0	; 0x0
  4b4b94:	1afffff6 	bne	4b4b74 <_ZN6Player7RespawnEib+0x1d4>
  4b4b98:	e3580000 	cmp	r8, #0	; 0x0
  4b4b9c:	0a000004 	beq	4b4bb4 <_ZN6Player7RespawnEib+0x214>
  4b4ba0:	e1a01008 	mov	r1, r8
  4b4ba4:	e5943000 	ldr	r3, [r4]
  4b4ba8:	e1a00004 	mov	r0, r4
  4b4bac:	e1a0e00f 	mov	lr, pc
  4b4bb0:	e593f088 	ldr	pc, [r3, #136]
  4b4bb4:	e5943000 	ldr	r3, [r4]
  4b4bb8:	e1a00004 	mov	r0, r4
  4b4bbc:	e1a0e00f 	mov	lr, pc
  4b4bc0:	e593f164 	ldr	pc, [r3, #356]
  4b4bc4:	e3a06001 	mov	r6, #1	; 0x1
  4b4bc8:	ebfe5519 	bl	44a034 <_ZN6Weapon4showEv>
  4b4bcc:	e1a00004 	mov	r0, r4
  4b4bd0:	eb0003ee 	bl	4b5b90 <_ZN6Player17clearPhotoTargetsEv>
  4b4bd4:	e5943670 	ldr	r3, [r4, #1648]
  4b4bd8:	e5c466b0 	strb	r6, [r4, #1712]
  4b4bdc:	e3833c02 	orr	r3, r3, #512	; 0x200
  4b4be0:	e5843670 	str	r3, [r4, #1648]
  4b4be4:	ebfb57c3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b4be8:	ebfdbee0 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  4b4bec:	eb01326c 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4b4bf0:	e3a01000 	mov	r1, #0	; 0x0
  4b4bf4:	eb0135af 	bl	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  4b4bf8:	e59f31d0 	ldr	r3, [pc, #464]	; 4b4dd0 <_ZN6Player7RespawnEib+0x430>
  4b4bfc:	e3a02000 	mov	r2, #0	; 0x0
  4b4c00:	e7953003 	ldr	r3, [r5, r3]
  4b4c04:	e5832000 	str	r2, [r3]
  4b4c08:	e5c46622 	strb	r6, [r4, #1570]
  4b4c0c:	e5c46621 	strb	r6, [r4, #1569]
  4b4c10:	ebfb57b8 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b4c14:	ebfdbd8e 	bl	424254 <_ZNK11CHudManager12isInDriveHudEv>
  4b4c18:	e3500000 	cmp	r0, #0	; 0x0
  4b4c1c:	0a000037 	beq	4b4d00 <_ZN6Player7RespawnEib+0x360>
  4b4c20:	e59f01ac 	ldr	r0, [pc, #428]	; 4b4dd4 <_ZN6Player7RespawnEib+0x434>
  4b4c24:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b4c28:	e3403001 	movt	r3, #1	; 0x1
  4b4c2c:	e3a01000 	mov	r1, #0	; 0x0
  4b4c30:	e1a02001 	mov	r2, r1
  4b4c34:	e7950000 	ldr	r0, [r5, r0]
  4b4c38:	e5900000 	ldr	r0, [r0]
  4b4c3c:	e7900003 	ldr	r0, [r0, r3]
  4b4c40:	ebfe2554 	bl	43e198 <_ZN15CControlManager11exitVehicleEbb>
  4b4c44:	e5943000 	ldr	r3, [r4]
  4b4c48:	e1a00004 	mov	r0, r4
  4b4c4c:	e3a01000 	mov	r1, #0	; 0x0
  4b4c50:	e1a0e00f 	mov	lr, pc
  4b4c54:	e593f0e0 	ldr	pc, [r3, #224]
  4b4c58:	e59438a8 	ldr	r3, [r4, #2216]
  4b4c5c:	e3530000 	cmp	r3, #0	; 0x0
  4b4c60:	da000001 	ble	4b4c6c <_ZN6Player7RespawnEib+0x2cc>
  4b4c64:	e1a00004 	mov	r0, r4
  4b4c68:	eb0301de 	bl	5753e8 <_ZN9Character22triggerShieldParticlesEv>
  4b4c6c:	e28dd020 	add	sp, sp, #32	; 0x20
  4b4c70:	ecbd8b02 	vldmia	sp!, {d8}
  4b4c74:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4b4c78:	e1a00009 	mov	r0, r9
  4b4c7c:	e1a01004 	mov	r1, r4
  4b4c80:	e5943000 	ldr	r3, [r4]
  4b4c84:	e1a0e00f 	mov	lr, pc
  4b4c88:	e593f06c 	ldr	pc, [r3, #108]
  4b4c8c:	e5963000 	ldr	r3, [r6]
  4b4c90:	e1a01006 	mov	r1, r6
  4b4c94:	e1a0000a 	mov	r0, sl
  4b4c98:	e1a0e00f 	mov	lr, pc
  4b4c9c:	e593f06c 	ldr	pc, [r3, #108]
  4b4ca0:	ed9d7a06 	flds	s14, [sp, #24]
  4b4ca4:	eddd7a03 	flds	s15, [sp, #12]
  4b4ca8:	ee777a67 	fsubs	s15, s14, s15
  4b4cac:	eddd6a05 	flds	s13, [sp, #20]
  4b4cb0:	ed9d7a02 	flds	s14, [sp, #8]
  4b4cb4:	e3580000 	cmp	r8, #0	; 0x0
  4b4cb8:	ee677aa7 	fmuls	s15, s15, s15
  4b4cbc:	ee367ac7 	fsubs	s14, s13, s14
  4b4cc0:	eddd6a07 	flds	s13, [sp, #28]
  4b4cc4:	ee477a07 	fmacs	s15, s14, s14
  4b4cc8:	ed9d7a04 	flds	s14, [sp, #16]
  4b4ccc:	ee367ac7 	fsubs	s14, s13, s14
  4b4cd0:	ee477a07 	fmacs	s15, s14, s14
  4b4cd4:	0a000002 	beq	4b4ce4 <_ZN6Player7RespawnEib+0x344>
  4b4cd8:	eeb48ae7 	fcmpes	s16, s15
  4b4cdc:	eef1fa10 	fmstat
  4b4ce0:	daffffa9 	ble	4b4b8c <_ZN6Player7RespawnEib+0x1ec>
  4b4ce4:	e1a08006 	mov	r8, r6
  4b4ce8:	eeb08a67 	fcpys	s16, s15
  4b4cec:	eaffffa6 	b	4b4b8c <_ZN6Player7RespawnEib+0x1ec>
  4b4cf0:	ebfb704b 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4b4cf4:	e5941700 	ldr	r1, [r4, #1792]
  4b4cf8:	ebfe5ac3 	bl	44b80c <_ZN13WeaponManager16initCarryingListER11WeaponInfos>
  4b4cfc:	eaffff30 	b	4b49c4 <_ZN6Player7RespawnEib+0x24>
  4b4d00:	ebfb577c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b4d04:	ebfdbd58 	bl	42426c <_ZNK11CHudManager10isInFlyHudEv>
  4b4d08:	e3500000 	cmp	r0, #0	; 0x0
  4b4d0c:	1affffc3 	bne	4b4c20 <_ZN6Player7RespawnEib+0x280>
  4b4d10:	ebfb5778 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b4d14:	ebfdbd5a 	bl	424284 <_ZNK11CHudManager13isInSniperHudEv>
  4b4d18:	e3500000 	cmp	r0, #0	; 0x0
  4b4d1c:	0a000009 	beq	4b4d48 <_ZN6Player7RespawnEib+0x3a8>
  4b4d20:	e59f00ac 	ldr	r0, [pc, #172]	; 4b4dd4 <_ZN6Player7RespawnEib+0x434>
  4b4d24:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b4d28:	e3403001 	movt	r3, #1	; 0x1
  4b4d2c:	e3a01000 	mov	r1, #0	; 0x0
  4b4d30:	e3a02001 	mov	r2, #1	; 0x1
  4b4d34:	e7950000 	ldr	r0, [r5, r0]
  4b4d38:	e5900000 	ldr	r0, [r0]
  4b4d3c:	e7900003 	ldr	r0, [r0, r3]
  4b4d40:	ebfe2567 	bl	43e2e4 <_ZN15CControlManager11exitSnipingEbb>
  4b4d44:	eaffffbe 	b	4b4c44 <_ZN6Player7RespawnEib+0x2a4>
  4b4d48:	ebfb576a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b4d4c:	ebfdbd52 	bl	42429c <_ZNK11CHudManager13isInCameraHudEv>
  4b4d50:	e3500000 	cmp	r0, #0	; 0x0
  4b4d54:	0affffba 	beq	4b4c44 <_ZN6Player7RespawnEib+0x2a4>
  4b4d58:	eafffff0 	b	4b4d20 <_ZN6Player7RespawnEib+0x380>
  4b4d5c:	e59f1074 	ldr	r1, [pc, #116]	; 4b4dd8 <_ZN6Player7RespawnEib+0x438>
  4b4d60:	e3a02085 	mov	r2, #133	; 0x85
  4b4d64:	e3a03001 	mov	r3, #1	; 0x1
  4b4d68:	e3a00080 	mov	r0, #128	; 0x80
  4b4d6c:	e08f1001 	add	r1, pc, r1
  4b4d70:	ebfb5d4d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b4d74:	e1a08000 	mov	r8, r0
  4b4d78:	ebfe7044 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  4b4d7c:	e5868000 	str	r8, [r6]
  4b4d80:	eaffff4b 	b	4b4ab4 <_ZN6Player7RespawnEib+0x114>
  4b4d84:	eb116e53 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  4b4d88:	e59f104c 	ldr	r1, [pc, #76]	; 4b4ddc <_ZN6Player7RespawnEib+0x43c>
  4b4d8c:	e30021df 	movw	r2, #479	; 0x1df
  4b4d90:	e3a03001 	mov	r3, #1	; 0x1
  4b4d94:	e08f1001 	add	r1, pc, r1
  4b4d98:	e1a08000 	mov	r8, r0
  4b4d9c:	e3a00f56 	mov	r0, #344	; 0x158
  4b4da0:	ebfb5d41 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4b4da4:	e1a01008 	mov	r1, r8
  4b4da8:	e1a0a000 	mov	sl, r0
  4b4dac:	eb022e17 	bl	540610 <_ZN12SoundManagerC1ERN3vox9VoxEngineE>
  4b4db0:	e586a000 	str	sl, [r6]
  4b4db4:	eaffff5e 	b	4b4b34 <_ZN6Player7RespawnEib+0x194>
  4b4db8:	009d0ae8 	.word	0x009d0ae8
  4b4dbc:	00002d50 	.word	0x00002d50
  4b4dc0:	00002340 	.word	0x00002340
  4b4dc4:	00002c54 	.word	0x00002c54
  4b4dc8:	00003748 	.word	0x00003748
  4b4dcc:	00001ad4 	.word	0x00001ad4
  4b4dd0:	00003ca0 	.word	0x00003ca0
  4b4dd4:	000047e0 	.word	0x000047e0
  4b4dd8:	008751f8 	.word	0x008751f8
  4b4ddc:	008751a4 	.word	0x008751a4

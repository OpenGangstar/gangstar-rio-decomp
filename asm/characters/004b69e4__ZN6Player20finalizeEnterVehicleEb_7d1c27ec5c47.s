/* _ZN6Player20finalizeEnterVehicleEb
 * Player::finalizeEnterVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28489
 * Address: 0x004b69e4  Size: 0x2e4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player; source candidate from embedded path
 * Source file candidate: Player.cpp
 * Section: .text
 * Alias symbol indices: 28489
 * Status: analysis listing
 */

004b69e4 <_ZN6Player20finalizeEnterVehicleEb>:
  4b69e4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4b69e8:	e1a05000 	mov	r5, r0
  4b69ec:	e24dd018 	sub	sp, sp, #24	; 0x18
  4b69f0:	e1a06001 	mov	r6, r1
  4b69f4:	eb03340a 	bl	583a24 <_ZN9Character20finalizeEnterVehicleEb>
  4b69f8:	e1a00005 	mov	r0, r5
  4b69fc:	eb02d0c0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4b6a00:	e59f42a4 	ldr	r4, [pc, #676]	; 4b6cac <_ZN6Player20finalizeEnterVehicleEb+0x2c8>
  4b6a04:	e08f4004 	add	r4, pc, r4
  4b6a08:	e3500000 	cmp	r0, #0	; 0x0
  4b6a0c:	1a000008 	bne	4b6a34 <_ZN6Player20finalizeEnterVehicleEb+0x50>
  4b6a10:	e59f2298 	ldr	r2, [pc, #664]	; 4b6cb0 <_ZN6Player20finalizeEnterVehicleEb+0x2cc>
  4b6a14:	e3a03000 	mov	r3, #0	; 0x0
  4b6a18:	e7941002 	ldr	r1, [r4, r2]
  4b6a1c:	e59f2290 	ldr	r2, [pc, #656]	; 4b6cb4 <_ZN6Player20finalizeEnterVehicleEb+0x2d0>
  4b6a20:	e5c13000 	strb	r3, [r1]
  4b6a24:	e7942002 	ldr	r2, [r4, r2]
  4b6a28:	e5c23000 	strb	r3, [r2]
  4b6a2c:	e28dd018 	add	sp, sp, #24	; 0x18
  4b6a30:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4b6a34:	e59f227c 	ldr	r2, [pc, #636]	; 4b6cb8 <_ZN6Player20finalizeEnterVehicleEb+0x2d4>
  4b6a38:	e3073af4 	movw	r3, #31476	; 0x7af4
  4b6a3c:	e3403001 	movt	r3, #1	; 0x1
  4b6a40:	e5958884 	ldr	r8, [r5, #2180]
  4b6a44:	e7942002 	ldr	r2, [r4, r2]
  4b6a48:	e5922000 	ldr	r2, [r2]
  4b6a4c:	e7927003 	ldr	r7, [r2, r3]
  4b6a50:	ebfb6872 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4b6a54:	eb027fac 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4b6a58:	e1a02008 	mov	r2, r8
  4b6a5c:	e1a01005 	mov	r1, r5
  4b6a60:	e58d6000 	str	r6, [sp]
  4b6a64:	e2203001 	eor	r3, r0, #1	; 0x1
  4b6a68:	e1a00007 	mov	r0, r7
  4b6a6c:	e6ef3073 	uxtb	r3, r3
  4b6a70:	ebfe1d87 	bl	43e094 <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehiclebb>
  4b6a74:	e5953884 	ldr	r3, [r5, #2180]
  4b6a78:	e3530000 	cmp	r3, #0	; 0x0
  4b6a7c:	0a000002 	beq	4b6a8c <_ZN6Player20finalizeEnterVehicleEb+0xa8>
  4b6a80:	e5d331a8 	ldrb	r3, [r3, #424]
  4b6a84:	e3530000 	cmp	r3, #0	; 0x0
  4b6a88:	0a000035 	beq	4b6b64 <_ZN6Player20finalizeEnterVehicleEb+0x180>
  4b6a8c:	ebfb5019 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b6a90:	e59f3224 	ldr	r3, [pc, #548]	; 4b6cbc <_ZN6Player20finalizeEnterVehicleEb+0x2d8>
  4b6a94:	e7943003 	ldr	r3, [r4, r3]
  4b6a98:	e5d33000 	ldrb	r3, [r3]
  4b6a9c:	e3530000 	cmp	r3, #0	; 0x0
  4b6aa0:	e59030a4 	ldr	r3, [r0, #164]
  4b6aa4:	e59320c0 	ldr	r2, [r3, #192]
  4b6aa8:	13c22001 	bicne	r2, r2, #1	; 0x1
  4b6aac:	03822001 	orreq	r2, r2, #1	; 0x1
  4b6ab0:	e58320c0 	str	r2, [r3, #192]
  4b6ab4:	ebfb500f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b6ab8:	e5953884 	ldr	r3, [r5, #2180]
  4b6abc:	e59020c8 	ldr	r2, [r0, #200]
  4b6ac0:	e3520000 	cmp	r2, #0	; 0x0
  4b6ac4:	15823084 	strne	r3, [r2, #132]
  4b6ac8:	15953884 	ldrne	r3, [r5, #2180]
  4b6acc:	e5933364 	ldr	r3, [r3, #868]
  4b6ad0:	e3530000 	cmp	r3, #0	; 0x0
  4b6ad4:	0a000054 	beq	4b6c2c <_ZN6Player20finalizeEnterVehicleEb+0x248>
  4b6ad8:	ebfb5006 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b6adc:	e5953884 	ldr	r3, [r5, #2180]
  4b6ae0:	e5931364 	ldr	r1, [r3, #868]
  4b6ae4:	ebfdb203 	bl	4232f8 <_ZN11CHudManager12setHUDWeaponEP6Weapon>
  4b6ae8:	ebfb5002 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4b6aec:	e3a01001 	mov	r1, #1	; 0x1
  4b6af0:	ebfdb204 	bl	423308 <_ZN11CHudManager18lockWeaponSelectorEb>
  4b6af4:	e5953884 	ldr	r3, [r5, #2180]
  4b6af8:	e3a02001 	mov	r2, #1	; 0x1
  4b6afc:	e3a00502 	mov	r0, #8388608	; 0x800000
  4b6b00:	e3a01000 	mov	r1, #0	; 0x0
  4b6b04:	e5c327d9 	strb	r2, [r3, #2009]
  4b6b08:	e30038b8 	movw	r3, #2232	; 0x8b8
  4b6b0c:	e18560d3 	ldrd	r6, [r5, r3]
  4b6b10:	e0062000 	and	r2, r6, r0
  4b6b14:	e0073001 	and	r3, r7, r1
  4b6b18:	e3520502 	cmp	r2, #8388608	; 0x800000
  4b6b1c:	0a000013 	beq	4b6b70 <_ZN6Player20finalizeEnterVehicleEb+0x18c>
  4b6b20:	e59f3198 	ldr	r3, [pc, #408]	; 4b6cc0 <_ZN6Player20finalizeEnterVehicleEb+0x2dc>
  4b6b24:	e3a02001 	mov	r2, #1	; 0x1
  4b6b28:	e7943003 	ldr	r3, [r4, r3]
  4b6b2c:	e5c32000 	strb	r2, [r3]
  4b6b30:	ebfde9e3 	bl	4312c4 <_ZN10GPSManager11getInstanceEv>
  4b6b34:	e28d600c 	add	r6, sp, #12	; 0xc
  4b6b38:	e1a01005 	mov	r1, r5
  4b6b3c:	e5953000 	ldr	r3, [r5]
  4b6b40:	e1a07000 	mov	r7, r0
  4b6b44:	e1a00006 	mov	r0, r6
  4b6b48:	e1a0e00f 	mov	lr, pc
  4b6b4c:	e593f06c 	ldr	pc, [r3, #108]
  4b6b50:	e1a00007 	mov	r0, r7
  4b6b54:	e1a01006 	mov	r1, r6
  4b6b58:	e3a02001 	mov	r2, #1	; 0x1
  4b6b5c:	ebfdea69 	bl	431508 <_ZN10GPSManager6updateERKN6glitch4core8vector3dIfEEb>
  4b6b60:	eaffffaa 	b	4b6a10 <_ZN6Player20finalizeEnterVehicleEb+0x2c>
  4b6b64:	ebff496f 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4b6b68:	ebff4b7f 	bl	48996c <_ZN10EnvZoneMgr17StopAmbientSoundsEv>
  4b6b6c:	eaffffc6 	b	4b6a8c <_ZN6Player20finalizeEnterVehicleEb+0xa8>
  4b6b70:	e3530000 	cmp	r3, #0	; 0x0
  4b6b74:	1affffe9 	bne	4b6b20 <_ZN6Player20finalizeEnterVehicleEb+0x13c>
  4b6b78:	e5953884 	ldr	r3, [r5, #2180]
  4b6b7c:	e5930050 	ldr	r0, [r3, #80]
  4b6b80:	e59f313c 	ldr	r3, [pc, #316]	; 4b6cc4 <_ZN6Player20finalizeEnterVehicleEb+0x2e0>
  4b6b84:	e7942003 	ldr	r2, [r4, r3]
  4b6b88:	e1a03300 	lsl	r3, r0, #6
  4b6b8c:	e0433180 	sub	r3, r3, r0, lsl #3
  4b6b90:	e5922010 	ldr	r2, [r2, #16]
  4b6b94:	e0823003 	add	r3, r2, r3
  4b6b98:	e5933010 	ldr	r3, [r3, #16]
  4b6b9c:	e3530006 	cmp	r3, #6	; 0x6
  4b6ba0:	0a000033 	beq	4b6c74 <_ZN6Player20finalizeEnterVehicleEb+0x290>
  4b6ba4:	e3530007 	cmp	r3, #7	; 0x7
  4b6ba8:	0a00002a 	beq	4b6c58 <_ZN6Player20finalizeEnterVehicleEb+0x274>
  4b6bac:	eb048f88 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  4b6bb0:	e3500000 	cmp	r0, #0	; 0x0
  4b6bb4:	1a000020 	bne	4b6c3c <_ZN6Player20finalizeEnterVehicleEb+0x258>
  4b6bb8:	e5953884 	ldr	r3, [r5, #2180]
  4b6bbc:	e30011eb 	movw	r1, #491	; 0x1eb
  4b6bc0:	e5932050 	ldr	r2, [r3, #80]
  4b6bc4:	e1520001 	cmp	r2, r1
  4b6bc8:	0a000030 	beq	4b6c90 <_ZN6Player20finalizeEnterVehicleEb+0x2ac>
  4b6bcc:	e3520f7b 	cmp	r2, #492	; 0x1ec
  4b6bd0:	0a00002e 	beq	4b6c90 <_ZN6Player20finalizeEnterVehicleEb+0x2ac>
  4b6bd4:	e5932518 	ldr	r2, [r3, #1304]
  4b6bd8:	e3c22202 	bic	r2, r2, #536870912	; 0x20000000
  4b6bdc:	e5832518 	str	r2, [r3, #1304]
  4b6be0:	e5956884 	ldr	r6, [r5, #2180]
  4b6be4:	e1a00006 	mov	r0, r6
  4b6be8:	e5963000 	ldr	r3, [r6]
  4b6bec:	e1a0e00f 	mov	lr, pc
  4b6bf0:	e593f1c0 	ldr	pc, [r3, #448]
  4b6bf4:	e3a02000 	mov	r2, #0	; 0x0
  4b6bf8:	e1a01000 	mov	r1, r0
  4b6bfc:	e1a00006 	mov	r0, r6
  4b6c00:	eb05d985 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  4b6c04:	e5953884 	ldr	r3, [r5, #2180]
  4b6c08:	e1a00003 	mov	r0, r3
  4b6c0c:	e5933000 	ldr	r3, [r3]
  4b6c10:	e1a0e00f 	mov	lr, pc
  4b6c14:	e593f118 	ldr	pc, [r3, #280]
  4b6c18:	e59f30a0 	ldr	r3, [pc, #160]	; 4b6cc0 <_ZN6Player20finalizeEnterVehicleEb+0x2dc>
  4b6c1c:	e3a02000 	mov	r2, #0	; 0x0
  4b6c20:	e7943003 	ldr	r3, [r4, r3]
  4b6c24:	e5c32000 	strb	r2, [r3]
  4b6c28:	eaffffc0 	b	4b6b30 <_ZN6Player20finalizeEnterVehicleEb+0x14c>
  4b6c2c:	e1a00005 	mov	r0, r5
  4b6c30:	e5951bac 	ldr	r1, [r5, #2988]
  4b6c34:	ebfff5ca 	bl	4b4364 <_ZN6Player13setNextWeaponEi>
  4b6c38:	eaffffad 	b	4b6af4 <_ZN6Player20finalizeEnterVehicleEb+0x110>
  4b6c3c:	e5953000 	ldr	r3, [r5]
  4b6c40:	e1a00005 	mov	r0, r5
  4b6c44:	e3a01023 	mov	r1, #35	; 0x23
  4b6c48:	e1a0e00f 	mov	lr, pc
  4b6c4c:	e593f0d8 	ldr	pc, [r3, #216]
  4b6c50:	e5953884 	ldr	r3, [r5, #2180]
  4b6c54:	eaffffde 	b	4b6bd4 <_ZN6Player20finalizeEnterVehicleEb+0x1f0>
  4b6c58:	e5953000 	ldr	r3, [r5]
  4b6c5c:	e1a00005 	mov	r0, r5
  4b6c60:	e3a01022 	mov	r1, #34	; 0x22
  4b6c64:	e1a0e00f 	mov	lr, pc
  4b6c68:	e593f0d8 	ldr	pc, [r3, #216]
  4b6c6c:	e5953884 	ldr	r3, [r5, #2180]
  4b6c70:	eaffffd7 	b	4b6bd4 <_ZN6Player20finalizeEnterVehicleEb+0x1f0>
  4b6c74:	e5953000 	ldr	r3, [r5]
  4b6c78:	e1a00005 	mov	r0, r5
  4b6c7c:	e3a01021 	mov	r1, #33	; 0x21
  4b6c80:	e1a0e00f 	mov	lr, pc
  4b6c84:	e593f0d8 	ldr	pc, [r3, #216]
  4b6c88:	e5953884 	ldr	r3, [r5, #2180]
  4b6c8c:	eaffffd0 	b	4b6bd4 <_ZN6Player20finalizeEnterVehicleEb+0x1f0>
  4b6c90:	e5953000 	ldr	r3, [r5]
  4b6c94:	e1a00005 	mov	r0, r5
  4b6c98:	e3a01024 	mov	r1, #36	; 0x24
  4b6c9c:	e1a0e00f 	mov	lr, pc
  4b6ca0:	e593f0d8 	ldr	pc, [r3, #216]
  4b6ca4:	e5953884 	ldr	r3, [r5, #2180]
  4b6ca8:	eaffffc9 	b	4b6bd4 <_ZN6Player20finalizeEnterVehicleEb+0x1f0>
  4b6cac:	009ceaa0 	.word	0x009ceaa0
  4b6cb0:	00003ba8 	.word	0x00003ba8
  4b6cb4:	0000195c 	.word	0x0000195c
  4b6cb8:	000047e0 	.word	0x000047e0
  4b6cbc:	000005b8 	.word	0x000005b8
  4b6cc0:	000042f4 	.word	0x000042f4
  4b6cc4:	00003600 	.word	0x00003600

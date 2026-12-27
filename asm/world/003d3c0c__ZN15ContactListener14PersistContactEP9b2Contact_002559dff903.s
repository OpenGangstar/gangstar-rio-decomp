/* _ZN15ContactListener14PersistContactEP9b2Contact
 * ContactListener::PersistContact(b2Contact*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9275
 * Address: 0x003d3c0c  Size: 0x7e0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9275
 * Status: analysis listing
 */

003d3c0c <_ZN15ContactListener14PersistContactEP9b2Contact>:
  3d3c0c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d3c10:	ed2d8b02 	vstmdb	sp!, {d8}
  3d3c14:	e1a04001 	mov	r4, r1
  3d3c18:	e24ddf55 	sub	sp, sp, #340	; 0x154
  3d3c1c:	e2811038 	add	r1, r1, #56	; 0x38
  3d3c20:	e5943030 	ldr	r3, [r4, #48]
  3d3c24:	e28da080 	add	sl, sp, #128	; 0x80
  3d3c28:	e594c034 	ldr	ip, [r4, #52]
  3d3c2c:	e1a0b000 	mov	fp, r0
  3d3c30:	e1a0000a 	mov	r0, sl
  3d3c34:	e59f5798 	ldr	r5, [pc, #1944]	; 3d43d4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x7c8>
  3d3c38:	e5932020 	ldr	r2, [r3, #32]
  3d3c3c:	e5933024 	ldr	r3, [r3, #36]
  3d3c40:	e08f5005 	add	r5, pc, r5
  3d3c44:	e59ce020 	ldr	lr, [ip, #32]
  3d3c48:	e282200c 	add	r2, r2, #12	; 0xc
  3d3c4c:	e5933008 	ldr	r3, [r3, #8]
  3d3c50:	e28ee00c 	add	lr, lr, #12	; 0xc
  3d3c54:	e58de000 	str	lr, [sp]
  3d3c58:	e59cc024 	ldr	ip, [ip, #36]
  3d3c5c:	eddc7a02 	flds	s15, [ip, #8]
  3d3c60:	edcd7a01 	fsts	s15, [sp, #4]
  3d3c64:	eb164585 	bl	965280 <_ZN15b2WorldManifold10InitializeEPK10b2ManifoldRK11b2TransformfS5_f>
  3d3c68:	e5942030 	ldr	r2, [r4, #48]
  3d3c6c:	e5943034 	ldr	r3, [r4, #52]
  3d3c70:	e5920020 	ldr	r0, [r2, #32]
  3d3c74:	e5931020 	ldr	r1, [r3, #32]
  3d3c78:	e59060a4 	ldr	r6, [r0, #164]
  3d3c7c:	e59170a4 	ldr	r7, [r1, #164]
  3d3c80:	e3560000 	cmp	r6, #0	; 0x0
  3d3c84:	e5d2103a 	ldrb	r1, [r2, #58]
  3d3c88:	01a08006 	moveq	r8, r6
  3d3c8c:	15968000 	ldrne	r8, [r6]
  3d3c90:	e3570000 	cmp	r7, #0	; 0x0
  3d3c94:	01a09007 	moveq	r9, r7
  3d3c98:	15979000 	ldrne	r9, [r7]
  3d3c9c:	e3510000 	cmp	r1, #0	; 0x0
  3d3ca0:	0a000013 	beq	3d3cf4 <_ZN15ContactListener14PersistContactEP9b2Contact+0xe8>
  3d3ca4:	e5920024 	ldr	r0, [r2, #36]
  3d3ca8:	e5900004 	ldr	r0, [r0, #4]
  3d3cac:	e3500000 	cmp	r0, #0	; 0x0
  3d3cb0:	1a00000f 	bne	3d3cf4 <_ZN15ContactListener14PersistContactEP9b2Contact+0xe8>
  3d3cb4:	e59f071c 	ldr	r0, [pc, #1820]	; 3d43d8 <_ZN15ContactListener14PersistContactEP9b2Contact+0x7cc>
  3d3cb8:	e598c050 	ldr	ip, [r8, #80]
  3d3cbc:	e7950000 	ldr	r0, [r5, r0]
  3d3cc0:	e1a0c30c 	lsl	ip, ip, #6
  3d3cc4:	e58dc034 	str	ip, [sp, #52]
  3d3cc8:	e5900010 	ldr	r0, [r0, #16]
  3d3ccc:	e58d0028 	str	r0, [sp, #40]
  3d3cd0:	e5980050 	ldr	r0, [r8, #80]
  3d3cd4:	e04c0180 	sub	r0, ip, r0, lsl #3
  3d3cd8:	e59dc028 	ldr	ip, [sp, #40]
  3d3cdc:	e58d0034 	str	r0, [sp, #52]
  3d3ce0:	e08cc000 	add	ip, ip, r0
  3d3ce4:	e58dc028 	str	ip, [sp, #40]
  3d3ce8:	e59c0010 	ldr	r0, [ip, #16]
  3d3cec:	e3500007 	cmp	r0, #7	; 0x7
  3d3cf0:	0a000058 	beq	3d3e58 <_ZN15ContactListener14PersistContactEP9b2Contact+0x24c>
  3d3cf4:	e5d3003a 	ldrb	r0, [r3, #58]
  3d3cf8:	e3500000 	cmp	r0, #0	; 0x0
  3d3cfc:	1a000037 	bne	3d3de0 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1d4>
  3d3d00:	e1a0000b 	mov	r0, fp
  3d3d04:	e1a01004 	mov	r1, r4
  3d3d08:	e1a0200a 	mov	r2, sl
  3d3d0c:	e88d03c0 	stm	sp, {r6, r7, r8, r9}
  3d3d10:	ebfffbca 	bl	3d2c40 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_>
  3d3d14:	e5943030 	ldr	r3, [r4, #48]
  3d3d18:	e1a0200a 	mov	r2, sl
  3d3d1c:	e1a01004 	mov	r1, r4
  3d3d20:	e1a0000b 	mov	r0, fp
  3d3d24:	e58d7000 	str	r7, [sp]
  3d3d28:	e98d0240 	stmib	sp, {r6, r9}
  3d3d2c:	e58d800c 	str	r8, [sp, #12]
  3d3d30:	ebfffbc2 	bl	3d2c40 <_ZN15ContactListener25checkForClimbingAndHurdleEP9b2ContactR6b2Vec2P9b2FixtureP13Box2DUserInfoS7_P11LevelObjectS9_>
  3d3d34:	ebfef3b9 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3d3d38:	eb060af3 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  3d3d3c:	e3500000 	cmp	r0, #0	; 0x0
  3d3d40:	0a00004f 	beq	3d3e84 <_ZN15ContactListener14PersistContactEP9b2Contact+0x278>
  3d3d44:	e3560000 	cmp	r6, #0	; 0x0
  3d3d48:	1a0000b9 	bne	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d3d4c:	e5943030 	ldr	r3, [r4, #48]
  3d3d50:	e5d3303a 	ldrb	r3, [r3, #58]
  3d3d54:	e3530000 	cmp	r3, #0	; 0x0
  3d3d58:	1a000019 	bne	3d3dc4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1b8>
  3d3d5c:	e3580000 	cmp	r8, #0	; 0x0
  3d3d60:	0a000017 	beq	3d3dc4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1b8>
  3d3d64:	e598304c 	ldr	r3, [r8, #76]
  3d3d68:	e5d33020 	ldrb	r3, [r3, #32]
  3d3d6c:	e3530000 	cmp	r3, #0	; 0x0
  3d3d70:	0a000013 	beq	3d3dc4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1b8>
  3d3d74:	e5943034 	ldr	r3, [r4, #52]
  3d3d78:	e5d3303a 	ldrb	r3, [r3, #58]
  3d3d7c:	e3530000 	cmp	r3, #0	; 0x0
  3d3d80:	1a000013 	bne	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3d84:	e3590000 	cmp	r9, #0	; 0x0
  3d3d88:	0a000011 	beq	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3d8c:	e599304c 	ldr	r3, [r9, #76]
  3d3d90:	e5d32020 	ldrb	r2, [r3, #32]
  3d3d94:	e3520000 	cmp	r2, #0	; 0x0
  3d3d98:	1a0000ac 	bne	3d4050 <_ZN15ContactListener14PersistContactEP9b2Contact+0x444>
  3d3d9c:	e1c3a1d8 	ldrd	sl, [r3, #24]
  3d3da0:	e3a06002 	mov	r6, #2	; 0x2
  3d3da4:	e3a07000 	mov	r7, #0	; 0x0
  3d3da8:	e00a0006 	and	r0, sl, r6
  3d3dac:	e00b1007 	and	r1, fp, r7
  3d3db0:	e190c001 	orrs	ip, r0, r1
  3d3db4:	0a000075 	beq	3d3f90 <_ZN15ContactListener14PersistContactEP9b2Contact+0x384>
  3d3db8:	e1a00008 	mov	r0, r8
  3d3dbc:	e3a01002 	mov	r1, #2	; 0x2
  3d3dc0:	eb094daf 	bl	627484 <_ZN7Vehicle16persistCollisionEiPS_>
  3d3dc4:	e5943034 	ldr	r3, [r4, #52]
  3d3dc8:	e5d3303a 	ldrb	r3, [r3, #58]
  3d3dcc:	e3530000 	cmp	r3, #0	; 0x0
  3d3dd0:	0a00006b 	beq	3d3f84 <_ZN15ContactListener14PersistContactEP9b2Contact+0x378>
  3d3dd4:	e28ddf55 	add	sp, sp, #340	; 0x154
  3d3dd8:	ecbd8b02 	vldmia	sp!, {d8}
  3d3ddc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d3de0:	e5930024 	ldr	r0, [r3, #36]
  3d3de4:	e5900004 	ldr	r0, [r0, #4]
  3d3de8:	e3500000 	cmp	r0, #0	; 0x0
  3d3dec:	1affffc3 	bne	3d3d00 <_ZN15ContactListener14PersistContactEP9b2Contact+0xf4>
  3d3df0:	e59f05e0 	ldr	r0, [pc, #1504]	; 3d43d8 <_ZN15ContactListener14PersistContactEP9b2Contact+0x7cc>
  3d3df4:	e599c050 	ldr	ip, [r9, #80]
  3d3df8:	e7950000 	ldr	r0, [r5, r0]
  3d3dfc:	e1a0c30c 	lsl	ip, ip, #6
  3d3e00:	e58dc034 	str	ip, [sp, #52]
  3d3e04:	e5900010 	ldr	r0, [r0, #16]
  3d3e08:	e58d0028 	str	r0, [sp, #40]
  3d3e0c:	e5990050 	ldr	r0, [r9, #80]
  3d3e10:	e04c0180 	sub	r0, ip, r0, lsl #3
  3d3e14:	e59dc028 	ldr	ip, [sp, #40]
  3d3e18:	e58d0034 	str	r0, [sp, #52]
  3d3e1c:	e08cc000 	add	ip, ip, r0
  3d3e20:	e58dc028 	str	ip, [sp, #40]
  3d3e24:	e59c0010 	ldr	r0, [ip, #16]
  3d3e28:	e3500007 	cmp	r0, #7	; 0x7
  3d3e2c:	1affffb3 	bne	3d3d00 <_ZN15ContactListener14PersistContactEP9b2Contact+0xf4>
  3d3e30:	e3510000 	cmp	r1, #0	; 0x0
  3d3e34:	1affffe6 	bne	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3e38:	e592c024 	ldr	ip, [r2, #36]
  3d3e3c:	e28d3088 	add	r3, sp, #136	; 0x88
  3d3e40:	e1a00009 	mov	r0, r9
  3d3e44:	e1a01008 	mov	r1, r8
  3d3e48:	e893000c 	ldm	r3, {r2, r3}
  3d3e4c:	e58dc000 	str	ip, [sp]
  3d3e50:	eb045148 	bl	4e8378 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape>
  3d3e54:	eaffffde 	b	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3e58:	e5d3203a 	ldrb	r2, [r3, #58]
  3d3e5c:	e3520000 	cmp	r2, #0	; 0x0
  3d3e60:	1affffdb 	bne	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3e64:	e593c024 	ldr	ip, [r3, #36]
  3d3e68:	e28d3088 	add	r3, sp, #136	; 0x88
  3d3e6c:	e1a00008 	mov	r0, r8
  3d3e70:	e1a01009 	mov	r1, r9
  3d3e74:	e893000c 	ldm	r3, {r2, r3}
  3d3e78:	e58dc000 	str	ip, [sp]
  3d3e7c:	eb04513d 	bl	4e8378 <_ZN10Helicopter20handleRotorCollisionEP11LevelObject6b2Vec2P7b2Shape>
  3d3e80:	eaffffd3 	b	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3e84:	e3560000 	cmp	r6, #0	; 0x0
  3d3e88:	0affffaf 	beq	3d3d4c <_ZN15ContactListener14PersistContactEP9b2Contact+0x140>
  3d3e8c:	e596a000 	ldr	sl, [r6]
  3d3e90:	e3570000 	cmp	r7, #0	; 0x0
  3d3e94:	135a0000 	cmpne	sl, #0	; 0x0
  3d3e98:	e1a0300a 	mov	r3, sl
  3d3e9c:	0a00002d 	beq	3d3f58 <_ZN15ContactListener14PersistContactEP9b2Contact+0x34c>
  3d3ea0:	e597b000 	ldr	fp, [r7]
  3d3ea4:	e35b0000 	cmp	fp, #0	; 0x0
  3d3ea8:	0a00002a 	beq	3d3f58 <_ZN15ContactListener14PersistContactEP9b2Contact+0x34c>
  3d3eac:	e59a004c 	ldr	r0, [sl, #76]
  3d3eb0:	e58d0034 	str	r0, [sp, #52]
  3d3eb4:	e5941034 	ldr	r1, [r4, #52]
  3d3eb8:	e594c030 	ldr	ip, [r4, #48]
  3d3ebc:	e58d1038 	str	r1, [sp, #56]
  3d3ec0:	e3a01000 	mov	r1, #0	; 0x0
  3d3ec4:	e1c021d8 	ldrd	r2, [r0, #24]
  3d3ec8:	e3a00002 	mov	r0, #2	; 0x2
  3d3ecc:	e0022000 	and	r2, r2, r0
  3d3ed0:	e0033001 	and	r3, r3, r1
  3d3ed4:	e1922003 	orrs	r2, r2, r3
  3d3ed8:	059b204c 	ldreq	r2, [fp, #76]
  3d3edc:	0a000043 	beq	3d3ff0 <_ZN15ContactListener14PersistContactEP9b2Contact+0x3e4>
  3d3ee0:	e59b204c 	ldr	r2, [fp, #76]
  3d3ee4:	e5d27020 	ldrb	r7, [r2, #32]
  3d3ee8:	e3570000 	cmp	r7, #0	; 0x0
  3d3eec:	0a00003f 	beq	3d3ff0 <_ZN15ContactListener14PersistContactEP9b2Contact+0x3e4>
  3d3ef0:	ed9d7a20 	flds	s14, [sp, #128]
  3d3ef4:	eddd7a21 	flds	s15, [sp, #132]
  3d3ef8:	eeb17a47 	fnegs	s14, s14
  3d3efc:	e59d3038 	ldr	r3, [sp, #56]
  3d3f00:	e1a0700b 	mov	r7, fp
  3d3f04:	eef17a67 	fnegs	s15, s15
  3d3f08:	ed8d7a20 	fsts	s14, [sp, #128]
  3d3f0c:	edcd7a21 	fsts	s15, [sp, #132]
  3d3f10:	e3530000 	cmp	r3, #0	; 0x0
  3d3f14:	0a00000d 	beq	3d3f50 <_ZN15ContactListener14PersistContactEP9b2Contact+0x344>
  3d3f18:	e5933024 	ldr	r3, [r3, #36]
  3d3f1c:	e5933004 	ldr	r3, [r3, #4]
  3d3f20:	e3530000 	cmp	r3, #0	; 0x0
  3d3f24:	1a000009 	bne	3d3f50 <_ZN15ContactListener14PersistContactEP9b2Contact+0x344>
  3d3f28:	e597309c 	ldr	r3, [r7, #156]
  3d3f2c:	e3530000 	cmp	r3, #0	; 0x0
  3d3f30:	0a000006 	beq	3d3f50 <_ZN15ContactListener14PersistContactEP9b2Contact+0x344>
  3d3f34:	e59737d0 	ldr	r3, [r7, #2000]
  3d3f38:	e3530000 	cmp	r3, #0	; 0x0
  3d3f3c:	da00004a 	ble	3d406c <_ZN15ContactListener14PersistContactEP9b2Contact+0x460>
  3d3f40:	e59737dc 	ldr	r3, [r7, #2012]
  3d3f44:	e5933000 	ldr	r3, [r3]
  3d3f48:	e3530000 	cmp	r3, #0	; 0x0
  3d3f4c:	0a000046 	beq	3d406c <_ZN15ContactListener14PersistContactEP9b2Contact+0x460>
  3d3f50:	e596a000 	ldr	sl, [r6]
  3d3f54:	e1a0300a 	mov	r3, sl
  3d3f58:	e59f247c 	ldr	r2, [pc, #1148]	; 3d43dc <_ZN15ContactListener14PersistContactEP9b2Contact+0x7d0>
  3d3f5c:	e7952002 	ldr	r2, [r5, r2]
  3d3f60:	e5922000 	ldr	r2, [r2]
  3d3f64:	e1520003 	cmp	r2, r3
  3d3f68:	1affff77 	bne	3d3d4c <_ZN15ContactListener14PersistContactEP9b2Contact+0x140>
  3d3f6c:	e59f346c 	ldr	r3, [pc, #1132]	; 3d43e0 <_ZN15ContactListener14PersistContactEP9b2Contact+0x7d4>
  3d3f70:	e08f3003 	add	r3, pc, r3
  3d3f74:	e5932000 	ldr	r2, [r3]
  3d3f78:	e2822001 	add	r2, r2, #1	; 0x1
  3d3f7c:	e5832000 	str	r2, [r3]
  3d3f80:	eaffff71 	b	3d3d4c <_ZN15ContactListener14PersistContactEP9b2Contact+0x140>
  3d3f84:	e3590000 	cmp	r9, #0	; 0x0
  3d3f88:	0affff91 	beq	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3f8c:	e599304c 	ldr	r3, [r9, #76]
  3d3f90:	e5d33020 	ldrb	r3, [r3, #32]
  3d3f94:	e3530000 	cmp	r3, #0	; 0x0
  3d3f98:	0affff8d 	beq	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3f9c:	e5943030 	ldr	r3, [r4, #48]
  3d3fa0:	e5d3303a 	ldrb	r3, [r3, #58]
  3d3fa4:	e3530000 	cmp	r3, #0	; 0x0
  3d3fa8:	1affff89 	bne	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3fac:	e3580000 	cmp	r8, #0	; 0x0
  3d3fb0:	0affff87 	beq	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3fb4:	e598304c 	ldr	r3, [r8, #76]
  3d3fb8:	e5d32020 	ldrb	r2, [r3, #32]
  3d3fbc:	e3520000 	cmp	r2, #0	; 0x0
  3d3fc0:	1a00001d 	bne	3d403c <_ZN15ContactListener14PersistContactEP9b2Contact+0x430>
  3d3fc4:	e1c361d8 	ldrd	r6, [r3, #24]
  3d3fc8:	e3a04002 	mov	r4, #2	; 0x2
  3d3fcc:	e3a05000 	mov	r5, #0	; 0x0
  3d3fd0:	e0060004 	and	r0, r6, r4
  3d3fd4:	e0071005 	and	r1, r7, r5
  3d3fd8:	e1903001 	orrs	r3, r0, r1
  3d3fdc:	0affff7c 	beq	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3fe0:	e1a00009 	mov	r0, r9
  3d3fe4:	e3a01002 	mov	r1, #2	; 0x2
  3d3fe8:	eb094d25 	bl	627484 <_ZN7Vehicle16persistCollisionEiPS_>
  3d3fec:	eaffff78 	b	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d3ff0:	e1c201d8 	ldrd	r0, [r2, #24]
  3d3ff4:	e1a02000 	mov	r2, r0
  3d3ff8:	e1a03001 	mov	r3, r1
  3d3ffc:	e3a00002 	mov	r0, #2	; 0x2
  3d4000:	e3a01000 	mov	r1, #0	; 0x0
  3d4004:	e0022000 	and	r2, r2, r0
  3d4008:	e0033001 	and	r3, r3, r1
  3d400c:	e1921003 	orrs	r1, r2, r3
  3d4010:	0affffcf 	beq	3d3f54 <_ZN15ContactListener14PersistContactEP9b2Contact+0x348>
  3d4014:	e59d1034 	ldr	r1, [sp, #52]
  3d4018:	e5d13020 	ldrb	r3, [r1, #32]
  3d401c:	e3530000 	cmp	r3, #0	; 0x0
  3d4020:	0affffcb 	beq	3d3f54 <_ZN15ContactListener14PersistContactEP9b2Contact+0x348>
  3d4024:	e1a0700a 	mov	r7, sl
  3d4028:	e1a0300c 	mov	r3, ip
  3d402c:	e1a0a00b 	mov	sl, fp
  3d4030:	eaffffb6 	b	3d3f10 <_ZN15ContactListener14PersistContactEP9b2Contact+0x304>
  3d4034:	e5963000 	ldr	r3, [r6]
  3d4038:	eaffffc6 	b	3d3f58 <_ZN15ContactListener14PersistContactEP9b2Contact+0x34c>
  3d403c:	e1a00009 	mov	r0, r9
  3d4040:	e1a02008 	mov	r2, r8
  3d4044:	e3a01001 	mov	r1, #1	; 0x1
  3d4048:	eb094d0d 	bl	627484 <_ZN7Vehicle16persistCollisionEiPS_>
  3d404c:	eaffff60 	b	3d3dd4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c8>
  3d4050:	e1a00008 	mov	r0, r8
  3d4054:	e3a01001 	mov	r1, #1	; 0x1
  3d4058:	e1a02009 	mov	r2, r9
  3d405c:	eb094d08 	bl	627484 <_ZN7Vehicle16persistCollisionEiPS_>
  3d4060:	e5943034 	ldr	r3, [r4, #52]
  3d4064:	e5d3303a 	ldrb	r3, [r3, #58]
  3d4068:	eaffff57 	b	3d3dcc <_ZN15ContactListener14PersistContactEP9b2Contact+0x1c0>
  3d406c:	e1a00007 	mov	r0, r7
  3d4070:	eb09547f 	bl	629274 <_ZNK7Vehicle9isInWaterEv>
  3d4074:	e3500000 	cmp	r0, #0	; 0x0
  3d4078:	1affffb4 	bne	3d3f50 <_ZN15ContactListener14PersistContactEP9b2Contact+0x344>
  3d407c:	e5da3623 	ldrb	r3, [sl, #1571]
  3d4080:	e3530000 	cmp	r3, #0	; 0x0
  3d4084:	1affffea 	bne	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d4088:	e5da3624 	ldrb	r3, [sl, #1572]
  3d408c:	e3530000 	cmp	r3, #0	; 0x0
  3d4090:	1affffe7 	bne	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d4094:	e59a3000 	ldr	r3, [sl]
  3d4098:	e1a0000a 	mov	r0, sl
  3d409c:	e1a0e00f 	mov	lr, pc
  3d40a0:	e593f144 	ldr	pc, [r3, #324]
  3d40a4:	e3500000 	cmp	r0, #0	; 0x0
  3d40a8:	1affffe1 	bne	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d40ac:	e5da366a 	ldrb	r3, [sl, #1642]
  3d40b0:	e3530000 	cmp	r3, #0	; 0x0
  3d40b4:	1affffde 	bne	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d40b8:	e59a3778 	ldr	r3, [sl, #1912]
  3d40bc:	e3530000 	cmp	r3, #0	; 0x0
  3d40c0:	1affffdb 	bne	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d40c4:	e30038b8 	movw	r3, #2232	; 0x8b8
  3d40c8:	e18a00d3 	ldrd	r0, [sl, r3]
  3d40cc:	e1cd01f8 	strd	r0, [sp, #24]
  3d40d0:	e3a00001 	mov	r0, #1	; 0x1
  3d40d4:	e1cd21d8 	ldrd	r2, [sp, #24]
  3d40d8:	e3a01000 	mov	r1, #0	; 0x0
  3d40dc:	e0022000 	and	r2, r2, r0
  3d40e0:	e0033001 	and	r3, r3, r1
  3d40e4:	e3520001 	cmp	r2, #1	; 0x1
  3d40e8:	e1cd22f8 	strd	r2, [sp, #40]
  3d40ec:	1affffd0 	bne	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d40f0:	e3530000 	cmp	r3, #0	; 0x0
  3d40f4:	1affffce 	bne	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d40f8:	e28dbd05 	add	fp, sp, #320	; 0x140
  3d40fc:	e1a0100a 	mov	r1, sl
  3d4100:	e59a3000 	ldr	r3, [sl]
  3d4104:	e1a0000b 	mov	r0, fp
  3d4108:	e1a0e00f 	mov	lr, pc
  3d410c:	e593f078 	ldr	pc, [r3, #120]
  3d4110:	e1a0000b 	mov	r0, fp
  3d4114:	eb0081af 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d4118:	e28d0f4d 	add	r0, sp, #308	; 0x134
  3d411c:	eddd7a21 	flds	s15, [sp, #132]
  3d4120:	ed9f8aa9 	flds	s16, [pc, #676]
  3d4124:	edcd7a4e 	fsts	s15, [sp, #312]
  3d4128:	ed8d8a4f 	fsts	s16, [sp, #316]
  3d412c:	eddd7a20 	flds	s15, [sp, #128]
  3d4130:	edcd7a4d 	fsts	s15, [sp, #308]
  3d4134:	eb0081a7 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d4138:	ed9d7a51 	flds	s14, [sp, #324]
  3d413c:	eddd7a4e 	flds	s15, [sp, #312]
  3d4140:	ee677a27 	fmuls	s15, s14, s15
  3d4144:	eddd6a50 	flds	s13, [sp, #320]
  3d4148:	ed9d7a4d 	flds	s14, [sp, #308]
  3d414c:	ee467a87 	fmacs	s15, s13, s14
  3d4150:	ed9d7a4f 	flds	s14, [sp, #316]
  3d4154:	eddd6a52 	flds	s13, [sp, #328]
  3d4158:	ee467a87 	fmacs	s15, s13, s14
  3d415c:	ed9f7a9b 	flds	s14, [pc, #620]
  3d4160:	eef47ac7 	fcmpes	s15, s14
  3d4164:	eef1fa10 	fmstat
  3d4168:	8affffb1 	bhi	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d416c:	e59f3270 	ldr	r3, [pc, #624]	; 3d43e4 <_ZN15ContactListener14PersistContactEP9b2Contact+0x7d8>
  3d4170:	e28dbf47 	add	fp, sp, #284	; 0x11c
  3d4174:	e1a0000b 	mov	r0, fp
  3d4178:	e28dcf41 	add	ip, sp, #260	; 0x104
  3d417c:	e1a0100a 	mov	r1, sl
  3d4180:	e58dc034 	str	ip, [sp, #52]
  3d4184:	e58d304c 	str	r3, [sp, #76]
  3d4188:	e59a3000 	ldr	r3, [sl]
  3d418c:	e1a0e00f 	mov	lr, pc
  3d4190:	e593f06c 	ldr	pc, [r3, #108]
  3d4194:	e59dc04c 	ldr	ip, [sp, #76]
  3d4198:	e1a0100b 	mov	r1, fp
  3d419c:	e28d2e11 	add	r2, sp, #272	; 0x110
  3d41a0:	e59d0034 	ldr	r0, [sp, #52]
  3d41a4:	e28de0f8 	add	lr, sp, #248	; 0xf8
  3d41a8:	e795b00c 	ldr	fp, [r5, ip]
  3d41ac:	e28d30ec 	add	r3, sp, #236	; 0xec
  3d41b0:	eddb7a00 	flds	s15, [fp]
  3d41b4:	e58de038 	str	lr, [sp, #56]
  3d41b8:	edcd7a46 	fsts	s15, [sp, #280]
  3d41bc:	e58d303c 	str	r3, [sp, #60]
  3d41c0:	ed8d8a44 	fsts	s16, [sp, #272]
  3d41c4:	ed8d8a45 	fsts	s16, [sp, #276]
  3d41c8:	eb008172 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d41cc:	e28def4a 	add	lr, sp, #296	; 0x128
  3d41d0:	e59a3000 	ldr	r3, [sl]
  3d41d4:	e1a0100a 	mov	r1, sl
  3d41d8:	e58de040 	str	lr, [sp, #64]
  3d41dc:	e59d0038 	ldr	r0, [sp, #56]
  3d41e0:	e1a0e00f 	mov	lr, pc
  3d41e4:	e593f078 	ldr	pc, [r3, #120]
  3d41e8:	e3002000 	movw	r2, #0	; 0x0
  3d41ec:	e59d1038 	ldr	r1, [sp, #56]
  3d41f0:	e34421f0 	movt	r2, #16880	; 0x41f0
  3d41f4:	e59d003c 	ldr	r0, [sp, #60]
  3d41f8:	eb00818f 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d41fc:	e59d203c 	ldr	r2, [sp, #60]
  3d4200:	e59d1034 	ldr	r1, [sp, #52]
  3d4204:	e28d30d4 	add	r3, sp, #212	; 0xd4
  3d4208:	e59d0040 	ldr	r0, [sp, #64]
  3d420c:	e58d3034 	str	r3, [sp, #52]
  3d4210:	eb008196 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d4214:	e59a3000 	ldr	r3, [sl]
  3d4218:	e28dc0c8 	add	ip, sp, #200	; 0xc8
  3d421c:	e59d0034 	ldr	r0, [sp, #52]
  3d4220:	e1a0100a 	mov	r1, sl
  3d4224:	e58dc038 	str	ip, [sp, #56]
  3d4228:	e1a0e00f 	mov	lr, pc
  3d422c:	e593f078 	ldr	pc, [r3, #120]
  3d4230:	e59f31b0 	ldr	r3, [pc, #432]	; 3d43e8 <_ZN15ContactListener14PersistContactEP9b2Contact+0x7dc>
  3d4234:	e59d1034 	ldr	r1, [sp, #52]
  3d4238:	e28720a0 	add	r2, r7, #160	; 0xa0
  3d423c:	e59d0038 	ldr	r0, [sp, #56]
  3d4240:	e28dcf53 	add	ip, sp, #332	; 0x14c
  3d4244:	e7953003 	ldr	r3, [r5, r3]
  3d4248:	e28de0e0 	add	lr, sp, #224	; 0xe0
  3d424c:	e58d2034 	str	r2, [sp, #52]
  3d4250:	e58dc044 	str	ip, [sp, #68]
  3d4254:	e5932000 	ldr	r2, [r3]
  3d4258:	e58de03c 	str	lr, [sp, #60]
  3d425c:	e28de0bc 	add	lr, sp, #188	; 0xbc
  3d4260:	e58de048 	str	lr, [sp, #72]
  3d4264:	eb008174 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3d4268:	e59d1040 	ldr	r1, [sp, #64]
  3d426c:	e59d2038 	ldr	r2, [sp, #56]
  3d4270:	e59d003c 	ldr	r0, [sp, #60]
  3d4274:	eb008147 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d4278:	e59dc02c 	ldr	ip, [sp, #44]
  3d427c:	e59d3048 	ldr	r3, [sp, #72]
  3d4280:	e28d1068 	add	r1, sp, #104	; 0x68
  3d4284:	e59d2044 	ldr	r2, [sp, #68]
  3d4288:	eddd7a4a 	flds	s15, [sp, #296]
  3d428c:	e59d0034 	ldr	r0, [sp, #52]
  3d4290:	edcd7a1a 	fsts	s15, [sp, #104]
  3d4294:	e58dc000 	str	ip, [sp]
  3d4298:	eddd7a4b 	flds	s15, [sp, #300]
  3d429c:	ed8d8a53 	fsts	s16, [sp, #332]
  3d42a0:	edcd7a1b 	fsts	s15, [sp, #108]
  3d42a4:	ed8d8a2f 	fsts	s16, [sp, #188]
  3d42a8:	eddd7a4c 	flds	s15, [sp, #304]
  3d42ac:	ed8d8a30 	fsts	s16, [sp, #192]
  3d42b0:	edcd7a1c 	fsts	s15, [sp, #112]
  3d42b4:	ed8d8a31 	fsts	s16, [sp, #196]
  3d42b8:	eddd7a38 	flds	s15, [sp, #224]
  3d42bc:	edcd7a1d 	fsts	s15, [sp, #116]
  3d42c0:	eddd7a39 	flds	s15, [sp, #228]
  3d42c4:	edcd7a1e 	fsts	s15, [sp, #120]
  3d42c8:	eddd7a3a 	flds	s15, [sp, #232]
  3d42cc:	edcd7a1f 	fsts	s15, [sp, #124]
  3d42d0:	eb00401a 	bl	3e4340 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_>
  3d42d4:	eddb7a00 	flds	s15, [fp]
  3d42d8:	eef17a67 	fnegs	s15, s15
  3d42dc:	e59d103c 	ldr	r1, [sp, #60]
  3d42e0:	e28d20b0 	add	r2, sp, #176	; 0xb0
  3d42e4:	ed8d8a2d 	fsts	s16, [sp, #180]
  3d42e8:	ed8d8a2c 	fsts	s16, [sp, #176]
  3d42ec:	edcd7a2e 	fsts	s15, [sp, #184]
  3d42f0:	e1a0c000 	mov	ip, r0
  3d42f4:	e28d00a4 	add	r0, sp, #164	; 0xa4
  3d42f8:	e58dc024 	str	ip, [sp, #36]
  3d42fc:	eb008125 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d4300:	e59de02c 	ldr	lr, [sp, #44]
  3d4304:	e28d1050 	add	r1, sp, #80	; 0x50
  3d4308:	e59d2044 	ldr	r2, [sp, #68]
  3d430c:	eddd6a29 	flds	s13, [sp, #164]
  3d4310:	e59d3048 	ldr	r3, [sp, #72]
  3d4314:	ed9d7a2a 	flds	s14, [sp, #168]
  3d4318:	e59d0034 	ldr	r0, [sp, #52]
  3d431c:	eddd7a2b 	flds	s15, [sp, #172]
  3d4320:	ed9d6a38 	flds	s12, [sp, #224]
  3d4324:	edcd6a17 	fsts	s13, [sp, #92]
  3d4328:	ed8d6a14 	fsts	s12, [sp, #80]
  3d432c:	ed8d7a18 	fsts	s14, [sp, #96]
  3d4330:	ed9d6a39 	flds	s12, [sp, #228]
  3d4334:	edcd7a19 	fsts	s15, [sp, #100]
  3d4338:	ed8d6a15 	fsts	s12, [sp, #84]
  3d433c:	e58de000 	str	lr, [sp]
  3d4340:	ed9d6a3a 	flds	s12, [sp, #232]
  3d4344:	edcd6a4a 	fsts	s13, [sp, #296]
  3d4348:	ed8d6a16 	fsts	s12, [sp, #88]
  3d434c:	ed8d7a4b 	fsts	s14, [sp, #300]
  3d4350:	edcd7a4c 	fsts	s15, [sp, #304]
  3d4354:	eb003ff9 	bl	3e4340 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_>
  3d4358:	e30b1c20 	movw	r1, #48160	; 0xbc20
  3d435c:	e3441cbe 	movt	r1, #19646	; 0x4cbe
  3d4360:	e1a0b000 	mov	fp, r0
  3d4364:	e1a0000a 	mov	r0, sl
  3d4368:	eb06b127 	bl	58080c <_ZN9Character8canClimbEf>
  3d436c:	e59dc024 	ldr	ip, [sp, #36]
  3d4370:	e3500000 	cmp	r0, #0	; 0x0
  3d4374:	0affff2e 	beq	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d4378:	e35c0000 	cmp	ip, #0	; 0x0
  3d437c:	1affff2c 	bne	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d4380:	e35b0000 	cmp	fp, #0	; 0x0
  3d4384:	0affff2a 	beq	3d4034 <_ZN15ContactListener14PersistContactEP9b2Contact+0x428>
  3d4388:	e59d104c 	ldr	r1, [sp, #76]
  3d438c:	e1a0000a 	mov	r0, sl
  3d4390:	e28d2098 	add	r2, sp, #152	; 0x98
  3d4394:	eddd7a21 	flds	s15, [sp, #132]
  3d4398:	edcd7a27 	fsts	s15, [sp, #156]
  3d439c:	eddd7a20 	flds	s15, [sp, #128]
  3d43a0:	e7953001 	ldr	r3, [r5, r1]
  3d43a4:	edcd7a26 	fsts	s15, [sp, #152]
  3d43a8:	eddf7a07 	flds	s15, [pc, #28]
  3d43ac:	edcd7a28 	fsts	s15, [sp, #160]
  3d43b0:	e5931000 	ldr	r1, [r3]
  3d43b4:	eb06b18d 	bl	5809f0 <_ZN9Character5climbEfN6glitch4core8vector3dIfEE>
  3d43b8:	e3a03001 	mov	r3, #1	; 0x1
  3d43bc:	e58a776c 	str	r7, [sl, #1900]
  3d43c0:	e5ca3aaf 	strb	r3, [sl, #2735]
  3d43c4:	e5963000 	ldr	r3, [r6]
  3d43c8:	eafffee2 	b	3d3f58 <_ZN15ContactListener14PersistContactEP9b2Contact+0x34c>
  3d43cc:	00000000 	.word	0x00000000
  3d43d0:	bf5db22d 	.word	0xbf5db22d
  3d43d4:	00ab1864 	.word	0x00ab1864
  3d43d8:	00003600 	.word	0x00003600
  3d43dc:	00003748 	.word	0x00003748
  3d43e0:	00aca294 	.word	0x00aca294
  3d43e4:	000012e4 	.word	0x000012e4
  3d43e8:	00003d60 	.word	0x00003d60

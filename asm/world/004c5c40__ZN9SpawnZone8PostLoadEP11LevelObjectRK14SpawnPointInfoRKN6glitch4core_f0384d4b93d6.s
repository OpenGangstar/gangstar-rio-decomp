/* _ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC
 * SpawnZone::PostLoad(LevelObject*, SpawnPointInfo const&, glitch::core::vector3d<float> const&, int, int, NPC*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30224
 * Address: 0x004c5c40  Size: 0x3b8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30224
 * Status: analysis listing
 */

004c5c40 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC>:
  4c5c40:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c5c44:	e1a04001 	mov	r4, r1
  4c5c48:	e1a07000 	mov	r7, r0
  4c5c4c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  4c5c50:	e282a010 	add	sl, r2, #16	; 0x10
  4c5c54:	e1a00001 	mov	r0, r1
  4c5c58:	e1a06003 	mov	r6, r3
  4c5c5c:	e5971088 	ldr	r1, [r7, #136]
  4c5c60:	e5943000 	ldr	r3, [r4]
  4c5c64:	e28d8004 	add	r8, sp, #4	; 0x4
  4c5c68:	e59db058 	ldr	fp, [sp, #88]
  4c5c6c:	e1a0e00f 	mov	lr, pc
  4c5c70:	e593f048 	ldr	pc, [r3, #72]
  4c5c74:	e1a00004 	mov	r0, r4
  4c5c78:	e1a01006 	mov	r1, r6
  4c5c7c:	e5943000 	ldr	r3, [r4]
  4c5c80:	e1a0e00f 	mov	lr, pc
  4c5c84:	e593f07c 	ldr	pc, [r3, #124]
  4c5c88:	e89a000f 	ldm	sl, {r0, r1, r2, r3}
  4c5c8c:	e597c088 	ldr	ip, [r7, #136]
  4c5c90:	e59f5350 	ldr	r5, [pc, #848]	; 4c5fe8 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x3a8>
  4c5c94:	e35c0002 	cmp	ip, #2	; 0x2
  4c5c98:	e08f5005 	add	r5, pc, r5
  4c5c9c:	e888000f 	stm	r8, {r0, r1, r2, r3}
  4c5ca0:	0a000008 	beq	4c5cc8 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x88>
  4c5ca4:	eddd7a01 	flds	s15, [sp, #4]
  4c5ca8:	eef17a67 	fnegs	s15, s15
  4c5cac:	ed9d7a02 	flds	s14, [sp, #8]
  4c5cb0:	edcd7a01 	fsts	s15, [sp, #4]
  4c5cb4:	eeb17a47 	fnegs	s14, s14
  4c5cb8:	eddd7a03 	flds	s15, [sp, #12]
  4c5cbc:	eef17a67 	fnegs	s15, s15
  4c5cc0:	ed8d7a02 	fsts	s14, [sp, #8]
  4c5cc4:	edcd7a03 	fsts	s15, [sp, #12]
  4c5cc8:	e1a00004 	mov	r0, r4
  4c5ccc:	e5943000 	ldr	r3, [r4]
  4c5cd0:	e1a0e00f 	mov	lr, pc
  4c5cd4:	e593f040 	ldr	pc, [r3, #64]
  4c5cd8:	e1a01008 	mov	r1, r8
  4c5cdc:	e1a00004 	mov	r0, r4
  4c5ce0:	e5943000 	ldr	r3, [r4]
  4c5ce4:	e1a0e00f 	mov	lr, pc
  4c5ce8:	e593f084 	ldr	pc, [r3, #132]
  4c5cec:	e28d8014 	add	r8, sp, #20	; 0x14
  4c5cf0:	e1a00004 	mov	r0, r4
  4c5cf4:	e1a01006 	mov	r1, r6
  4c5cf8:	e5943000 	ldr	r3, [r4]
  4c5cfc:	e1a0e00f 	mov	lr, pc
  4c5d00:	e593f07c 	ldr	pc, [r3, #124]
  4c5d04:	e1a01004 	mov	r1, r4
  4c5d08:	e1a00008 	mov	r0, r8
  4c5d0c:	e5943000 	ldr	r3, [r4]
  4c5d10:	e594902c 	ldr	r9, [r4, #44]
  4c5d14:	e1a0e00f 	mov	lr, pc
  4c5d18:	e593f06c 	ldr	pc, [r3, #108]
  4c5d1c:	e5943000 	ldr	r3, [r4]
  4c5d20:	e1a00004 	mov	r0, r4
  4c5d24:	e1a0e00f 	mov	lr, pc
  4c5d28:	e593f0bc 	ldr	pc, [r3, #188]
  4c5d2c:	e1a01008 	mov	r1, r8
  4c5d30:	e1a03000 	mov	r3, r0
  4c5d34:	edd07a02 	flds	s15, [r0, #8]
  4c5d38:	ed937a05 	flds	s14, [r3, #20]
  4c5d3c:	ee777a67 	fsubs	s15, s14, s15
  4c5d40:	e1a00009 	mov	r0, r9
  4c5d44:	ee172a90 	fmrs	r2, s15
  4c5d48:	ebfc4490 	bl	3d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>
  4c5d4c:	e594302c 	ldr	r3, [r4, #44]
  4c5d50:	e1dd25b0 	ldrh	r2, [sp, #80]
  4c5d54:	e1a00004 	mov	r0, r4
  4c5d58:	e1a01006 	mov	r1, r6
  4c5d5c:	e5933094 	ldr	r3, [r3, #148]
  4c5d60:	e1c325b8 	strh	r2, [r3, #88]
  4c5d64:	e594302c 	ldr	r3, [r4, #44]
  4c5d68:	e1dd25b4 	ldrh	r2, [sp, #84]
  4c5d6c:	e5933094 	ldr	r3, [r3, #148]
  4c5d70:	e1c325ba 	strh	r2, [r3, #90]
  4c5d74:	e5943000 	ldr	r3, [r4]
  4c5d78:	e1a0e00f 	mov	lr, pc
  4c5d7c:	e593f07c 	ldr	pc, [r3, #124]
  4c5d80:	e5943000 	ldr	r3, [r4]
  4c5d84:	e1a00004 	mov	r0, r4
  4c5d88:	e1a0e00f 	mov	lr, pc
  4c5d8c:	e593f000 	ldr	pc, [r3]
  4c5d90:	e3500000 	cmp	r0, #0	; 0x0
  4c5d94:	0a00000a 	beq	4c5dc4 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x184>
  4c5d98:	e59f224c 	ldr	r2, [pc, #588]	; 4c5fec <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x3ac>
  4c5d9c:	e7953002 	ldr	r3, [r5, r2]
  4c5da0:	e1500003 	cmp	r0, r3
  4c5da4:	1a000003 	bne	4c5db8 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x178>
  4c5da8:	ea00001a 	b	4c5e18 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x1d8>
  4c5dac:	e7953002 	ldr	r3, [r5, r2]
  4c5db0:	e1500003 	cmp	r0, r3
  4c5db4:	0a000017 	beq	4c5e18 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x1d8>
  4c5db8:	e5900004 	ldr	r0, [r0, #4]
  4c5dbc:	e3500000 	cmp	r0, #0	; 0x0
  4c5dc0:	1afffff9 	bne	4c5dac <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x16c>
  4c5dc4:	e59f3224 	ldr	r3, [pc, #548]	; 4c5ff0 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x3b0>
  4c5dc8:	e7953003 	ldr	r3, [r5, r3]
  4c5dcc:	e283200c 	add	r2, r3, #12	; 0xc
  4c5dd0:	e5931008 	ldr	r1, [r3, #8]
  4c5dd4:	e3510000 	cmp	r1, #0	; 0x0
  4c5dd8:	b3a01000 	movlt	r1, #0	; 0x0
  4c5ddc:	b5831008 	strlt	r1, [r3, #8]
  4c5de0:	e5945030 	ldr	r5, [r4, #48]
  4c5de4:	e245500c 	sub	r5, r5, #12	; 0xc
  4c5de8:	e5953008 	ldr	r3, [r5, #8]
  4c5dec:	e3530000 	cmp	r3, #0	; 0x0
  4c5df0:	b3a03000 	movlt	r3, #0	; 0x0
  4c5df4:	b5853008 	strlt	r3, [r5, #8]
  4c5df8:	b5945030 	ldrlt	r5, [r4, #48]
  4c5dfc:	e242300c 	sub	r3, r2, #12	; 0xc
  4c5e00:	e5842030 	str	r2, [r4, #48]
  4c5e04:	b245500c 	sublt	r5, r5, #12	; 0xc
  4c5e08:	e1550003 	cmp	r5, r3
  4c5e0c:	1a00006c 	bne	4c5fc4 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x384>
  4c5e10:	e28dd02c 	add	sp, sp, #44	; 0x2c
  4c5e14:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c5e18:	e59430e0 	ldr	r3, [r4, #224]
  4c5e1c:	e3530000 	cmp	r3, #0	; 0x0
  4c5e20:	0a00000a 	beq	4c5e50 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x210>
  4c5e24:	e1a00003 	mov	r0, r3
  4c5e28:	e1a0100a 	mov	r1, sl
  4c5e2c:	e5933000 	ldr	r3, [r3]
  4c5e30:	e1a0e00f 	mov	lr, pc
  4c5e34:	e593f0a0 	ldr	pc, [r3, #160]
  4c5e38:	e59430e0 	ldr	r3, [r4, #224]
  4c5e3c:	e1a01006 	mov	r1, r6
  4c5e40:	e1a00003 	mov	r0, r3
  4c5e44:	e5933000 	ldr	r3, [r3]
  4c5e48:	e1a0e00f 	mov	lr, pc
  4c5e4c:	e593f0a8 	ldr	pc, [r3, #168]
  4c5e50:	e5976088 	ldr	r6, [r7, #136]
  4c5e54:	e3560001 	cmp	r6, #1	; 0x1
  4c5e58:	1affffd9 	bne	4c5dc4 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x184>
  4c5e5c:	e1a00004 	mov	r0, r4
  4c5e60:	eb058b10 	bl	628aa8 <_ZN7Vehicle8setSpeedEv>
  4c5e64:	e1a01006 	mov	r1, r6
  4c5e68:	e5940024 	ldr	r0, [r4, #36]
  4c5e6c:	eb074ba3 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4c5e70:	e35b0000 	cmp	fp, #0	; 0x0
  4c5e74:	0a000006 	beq	4c5e94 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x254>
  4c5e78:	e59f0174 	ldr	r0, [pc, #372]	; 4c5ff4 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x3b4>
  4c5e7c:	e1a0300b 	mov	r3, fp
  4c5e80:	e1a01004 	mov	r1, r4
  4c5e84:	e3e02000 	mvn	r2, #0	; 0x0
  4c5e88:	e7950000 	ldr	r0, [r5, r0]
  4c5e8c:	eb046117 	bl	5de2f0 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC>
  4c5e90:	eaffffcb 	b	4c5dc4 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x184>
  4c5e94:	e5943288 	ldr	r3, [r4, #648]
  4c5e98:	e5942284 	ldr	r2, [r4, #644]
  4c5e9c:	e0621003 	rsb	r1, r2, r3
  4c5ea0:	e1b01141 	asrs	r1, r1, #2
  4c5ea4:	01a0600b 	moveq	r6, fp
  4c5ea8:	1a00003f 	bne	4c5fac <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x36c>
  4c5eac:	e1520003 	cmp	r2, r3
  4c5eb0:	01a08006 	moveq	r8, r6
  4c5eb4:	0a00000c 	beq	4c5eec <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x2ac>
  4c5eb8:	e2821004 	add	r1, r2, #4	; 0x4
  4c5ebc:	e3a08000 	mov	r8, #0	; 0x0
  4c5ec0:	e0613003 	rsb	r3, r1, r3
  4c5ec4:	e3c31003 	bic	r1, r3, #3	; 0x3
  4c5ec8:	e2811004 	add	r1, r1, #4	; 0x4
  4c5ecc:	e0863008 	add	r3, r6, r8
  4c5ed0:	e3530000 	cmp	r3, #0	; 0x0
  4c5ed4:	17923008 	ldrne	r3, [r2, r8]
  4c5ed8:	17863008 	strne	r3, [r6, r8]
  4c5edc:	e2888004 	add	r8, r8, #4	; 0x4
  4c5ee0:	e1580001 	cmp	r8, r1
  4c5ee4:	1afffff8 	bne	4c5ecc <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x28c>
  4c5ee8:	e0868008 	add	r8, r6, r8
  4c5eec:	e1560008 	cmp	r6, r8
  4c5ef0:	e58d6024 	str	r6, [sp, #36]
  4c5ef4:	0a000018 	beq	4c5f5c <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x31c>
  4c5ef8:	e2863004 	add	r3, r6, #4	; 0x4
  4c5efc:	e58d3020 	str	r3, [sp, #32]
  4c5f00:	e1530008 	cmp	r3, r8
  4c5f04:	0a000014 	beq	4c5f5c <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x31c>
  4c5f08:	e28d9020 	add	r9, sp, #32	; 0x20
  4c5f0c:	e28da024 	add	sl, sp, #36	; 0x24
  4c5f10:	ebff736d 	bl	4a2ccc <_ZTv0_n12_N19CCustomSceneManagerD1Ev+0x10>
  4c5f14:	e1a0100a 	mov	r1, sl
  4c5f18:	e1a07000 	mov	r7, r0
  4c5f1c:	e1a00009 	mov	r0, r9
  4c5f20:	ebfd006c 	bl	4060d8 <_ZN9__gnu_cxxmiIPiSt6vectorIi13GameAllocatorIiEEEENS_17__normal_iteratorIT_T0_E15difference_typeERKS9_SC_>
  4c5f24:	e2801001 	add	r1, r0, #1	; 0x1
  4c5f28:	e1a00007 	mov	r0, r7
  4c5f2c:	ebfaedb6 	bl	38160c <__aeabi_idivmod>
  4c5f30:	e59d2020 	ldr	r2, [sp, #32]
  4c5f34:	e59d3024 	ldr	r3, [sp, #36]
  4c5f38:	e5920000 	ldr	r0, [r2]
  4c5f3c:	e793c101 	ldr	ip, [r3, r1, lsl #2]
  4c5f40:	e582c000 	str	ip, [r2]
  4c5f44:	e7830101 	str	r0, [r3, r1, lsl #2]
  4c5f48:	e59d3020 	ldr	r3, [sp, #32]
  4c5f4c:	e2833004 	add	r3, r3, #4	; 0x4
  4c5f50:	e58d3020 	str	r3, [sp, #32]
  4c5f54:	e1530008 	cmp	r3, r8
  4c5f58:	1affffec 	bne	4c5f10 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x2d0>
  4c5f5c:	e0668008 	rsb	r8, r6, r8
  4c5f60:	e1b08148 	asrs	r8, r8, #2
  4c5f64:	0a00000a 	beq	4c5f94 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x354>
  4c5f68:	e3a03000 	mov	r3, #0	; 0x0
  4c5f6c:	e1a07003 	mov	r7, r3
  4c5f70:	ea000001 	b	4c5f7c <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x33c>
  4c5f74:	e1570008 	cmp	r7, r8
  4c5f78:	0a000005 	beq	4c5f94 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x354>
  4c5f7c:	e7960103 	ldr	r0, [r6, r3, lsl #2]
  4c5f80:	e2877001 	add	r7, r7, #1	; 0x1
  4c5f84:	ebfff0e8 	bl	4c232c <_ZN10SpawnPoint14getSpawnObjectEN8Metatype4EnumE>
  4c5f88:	e1a03007 	mov	r3, r7
  4c5f8c:	e250b000 	subs	fp, r0, #0	; 0x0
  4c5f90:	0afffff7 	beq	4c5f74 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x334>
  4c5f94:	e3560000 	cmp	r6, #0	; 0x0
  4c5f98:	0affffb6 	beq	4c5e78 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x238>
  4c5f9c:	e1a00006 	mov	r0, r6
  4c5fa0:	e3a01000 	mov	r1, #0	; 0x0
  4c5fa4:	ebfb18f5 	bl	38c380 <_Z10CustomFreePvi>
  4c5fa8:	eaffffb2 	b	4c5e78 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x238>
  4c5fac:	e1a00101 	lsl	r0, r1, #2
  4c5fb0:	ebfb18ec 	bl	38c368 <_Z11CustomAllocj>
  4c5fb4:	e5943288 	ldr	r3, [r4, #648]
  4c5fb8:	e5942284 	ldr	r2, [r4, #644]
  4c5fbc:	e1a06000 	mov	r6, r0
  4c5fc0:	eaffffb9 	b	4c5eac <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x26c>
  4c5fc4:	e2850008 	add	r0, r5, #8	; 0x8
  4c5fc8:	e3e01000 	mvn	r1, #0	; 0x0
  4c5fcc:	eb1ef7c3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c5fd0:	e3500000 	cmp	r0, #0	; 0x0
  4c5fd4:	caffff8d 	bgt	4c5e10 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x1d0>
  4c5fd8:	e1a00005 	mov	r0, r5
  4c5fdc:	e3a01000 	mov	r1, #0	; 0x0
  4c5fe0:	ebfb18e6 	bl	38c380 <_Z10CustomFreePvi>
  4c5fe4:	eaffff89 	b	4c5e10 <_ZN9SpawnZone8PostLoadEP11LevelObjectRK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiiP3NPC+0x1d0>
  4c5fe8:	009bf80c 	.word	0x009bf80c
  4c5fec:	000020dc 	.word	0x000020dc
  4c5ff0:	000041b8 	.word	0x000041b8
  4c5ff4:	00003600 	.word	0x00003600

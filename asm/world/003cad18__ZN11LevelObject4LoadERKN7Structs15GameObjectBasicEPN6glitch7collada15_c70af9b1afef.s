/* _ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE
 * LevelObject::Load(Structs::GameObjectBasic const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20542
 * Address: 0x003cad18  Size: 0x6c0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 20542
 * Status: analysis listing
 */

003cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>:
  3cad18:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3cad1c:	e1a04000 	mov	r4, r0
  3cad20:	e5910004 	ldr	r0, [r1, #4]
  3cad24:	e24dd060 	sub	sp, sp, #96	; 0x60
  3cad28:	e5943030 	ldr	r3, [r4, #48]
  3cad2c:	e1a05001 	mov	r5, r1
  3cad30:	e59f6300 	ldr	r6, [pc, #768]	; 3cb038 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x320>
  3cad34:	e1530000 	cmp	r3, r0
  3cad38:	e08f6006 	add	r6, pc, r6
  3cad3c:	0a00000a 	beq	3cad6c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x54>
  3cad40:	e28d700c 	add	r7, sp, #12	; 0xc
  3cad44:	e28d205c 	add	r2, sp, #92	; 0x5c
  3cad48:	e1a01007 	mov	r1, r7
  3cad4c:	e240000c 	sub	r0, r0, #12	; 0xc
  3cad50:	eb00e8d2 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3cad54:	e1a01007 	mov	r1, r7
  3cad58:	e1a08000 	mov	r8, r0
  3cad5c:	e5940030 	ldr	r0, [r4, #48]
  3cad60:	e240000c 	sub	r0, r0, #12	; 0xc
  3cad64:	eb00e8bd 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3cad68:	e5848030 	str	r8, [r4, #48]
  3cad6c:	e595101c 	ldr	r1, [r5, #28]
  3cad70:	e1a00004 	mov	r0, r4
  3cad74:	ebffffd0 	bl	3cacbc <_ZN11LevelObject15setFrameActionsEi>
  3cad78:	e1a00004 	mov	r0, r4
  3cad7c:	e595102c 	ldr	r1, [r5, #44]
  3cad80:	ebffffc7 	bl	3caca4 <_ZN11LevelObject10setMapIconEi>
  3cad84:	e5953018 	ldr	r3, [r5, #24]
  3cad88:	e5941030 	ldr	r1, [r4, #48]
  3cad8c:	e594000c 	ldr	r0, [r4, #12]
  3cad90:	e5843008 	str	r3, [r4, #8]
  3cad94:	eb0843db 	bl	5dbd08 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc>
  3cad98:	e1a01000 	mov	r1, r0
  3cad9c:	e1a00004 	mov	r0, r4
  3cada0:	eb0002fb 	bl	3cb994 <_ZN11LevelObject11setMetatypeEi>
  3cada4:	e2851028 	add	r1, r5, #40	; 0x28
  3cada8:	e594000c 	ldr	r0, [r4, #12]
  3cadac:	eb08499d 	bl	5dd428 <_ZNK17GameObjectManager21GetLodProfileFromNameERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3cadb0:	e5c4003c 	strb	r0, [r4, #60]
  3cadb4:	e5950030 	ldr	r0, [r5, #48]
  3cadb8:	eb02885a 	bl	46cf28 <_Z18GetFactoryFromNamePKc>
  3cadbc:	e1a07000 	mov	r7, r0
  3cadc0:	ebfeff0b 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cadc4:	e1570000 	cmp	r7, r0
  3cadc8:	0a0000a6 	beq	3cb068 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x350>
  3cadcc:	e28d8058 	add	r8, sp, #88	; 0x58
  3cadd0:	e594100c 	ldr	r1, [r4, #12]
  3cadd4:	e5942050 	ldr	r2, [r4, #80]
  3cadd8:	e1a03005 	mov	r3, r5
  3caddc:	e1a00008 	mov	r0, r8
  3cade0:	e58d7000 	str	r7, [sp]
  3cade4:	eb083a62 	bl	5d9774 <_ZN17GameObjectManager17setupAndConstructEiRKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  3cade8:	e1a01008 	mov	r1, r8
  3cadec:	e2840024 	add	r0, r4, #36	; 0x24
  3cadf0:	eb00adf7 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  3cadf4:	e59d3058 	ldr	r3, [sp, #88]
  3cadf8:	e3530000 	cmp	r3, #0	; 0x0
  3cadfc:	0a000003 	beq	3cae10 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0xf8>
  3cae00:	e5932000 	ldr	r2, [r3]
  3cae04:	e512000c 	ldr	r0, [r2, #-12]
  3cae08:	e0830000 	add	r0, r3, r0
  3cae0c:	ebfef9f2 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3cae10:	edd56a11 	flds	s13, [r5, #68]
  3cae14:	ed957a12 	flds	s14, [r5, #72]
  3cae18:	edd57a10 	flds	s15, [r5, #64]
  3cae1c:	eef86ae6 	fsitos	s13, s13
  3cae20:	e5943000 	ldr	r3, [r4]
  3cae24:	e1a00004 	mov	r0, r4
  3cae28:	e28d104c 	add	r1, sp, #76	; 0x4c
  3cae2c:	e593307c 	ldr	r3, [r3, #124]
  3cae30:	eeb87ac7 	fsitos	s14, s14
  3cae34:	edcd6a14 	fsts	s13, [sp, #80]
  3cae38:	eef87ae7 	fsitos	s15, s15
  3cae3c:	ed8d7a15 	fsts	s14, [sp, #84]
  3cae40:	edcd7a13 	fsts	s15, [sp, #76]
  3cae44:	e12fff33 	blx	r3
  3cae48:	ed953a16 	flds	s6, [r5, #88]
  3cae4c:	ed954a17 	flds	s8, [r5, #92]
  3cae50:	eeb83bc3 	fsitod	d3, s6
  3cae54:	ed9f7b75 	vldr	d7, [pc, #468]	; 3cb030 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x318>
  3cae58:	ed956a15 	flds	s12, [r5, #84]
  3cae5c:	ed955a14 	flds	s10, [r5, #80]
  3cae60:	e5943000 	ldr	r3, [r4]
  3cae64:	e1a00004 	mov	r0, r4
  3cae68:	e28d1030 	add	r1, sp, #48	; 0x30
  3cae6c:	e5933084 	ldr	r3, [r3, #132]
  3cae70:	eeb84bc4 	fsitod	d4, s8
  3cae74:	ee833b07 	fdivd	d3, d3, d7
  3cae78:	ee844b07 	fdivd	d4, d4, d7
  3cae7c:	eeb86bc6 	fsitod	d6, s12
  3cae80:	eeb85bc5 	fsitod	d5, s10
  3cae84:	ee866b07 	fdivd	d6, d6, d7
  3cae88:	ee855b07 	fdivd	d5, d5, d7
  3cae8c:	eeb77bc3 	fcvtsd	s14, d3
  3cae90:	eef77bc4 	fcvtsd	s15, d4
  3cae94:	ed8d7a0d 	fsts	s14, [sp, #52]
  3cae98:	edcd7a0e 	fsts	s15, [sp, #56]
  3cae9c:	eeb77bc5 	fcvtsd	s14, d5
  3caea0:	eef77bc6 	fcvtsd	s15, d6
  3caea4:	ed8d7a0f 	fsts	s14, [sp, #60]
  3caea8:	edcd7a0c 	fsts	s15, [sp, #48]
  3caeac:	e12fff33 	blx	r3
  3caeb0:	e5940024 	ldr	r0, [r4, #36]
  3caeb4:	e3500000 	cmp	r0, #0	; 0x0
  3caeb8:	0a00001a 	beq	3caf28 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x210>
  3caebc:	eef77a00 	fconsts	s15, #112
  3caec0:	e5903000 	ldr	r3, [r0]
  3caec4:	e28d1040 	add	r1, sp, #64	; 0x40
  3caec8:	e5933098 	ldr	r3, [r3, #152]
  3caecc:	edcd7a12 	fsts	s15, [sp, #72]
  3caed0:	edcd7a10 	fsts	s15, [sp, #64]
  3caed4:	edcd7a11 	fsts	s15, [sp, #68]
  3caed8:	e12fff33 	blx	r3
  3caedc:	e5943024 	ldr	r3, [r4, #36]
  3caee0:	e3530000 	cmp	r3, #0	; 0x0
  3caee4:	0a00003c 	beq	3cafdc <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x2c4>
  3caee8:	e5941008 	ldr	r1, [r4, #8]
  3caeec:	e1a00003 	mov	r0, r3
  3caef0:	e5933000 	ldr	r3, [r3]
  3caef4:	e2011003 	and	r1, r1, #3	; 0x3
  3caef8:	e3510003 	cmp	r1, #3	; 0x3
  3caefc:	13a01000 	movne	r1, #0	; 0x0
  3caf00:	03a01001 	moveq	r1, #1	; 0x1
  3caf04:	e1a0e00f 	mov	lr, pc
  3caf08:	e593f054 	ldr	pc, [r3, #84]
  3caf0c:	e5940024 	ldr	r0, [r4, #36]
  3caf10:	e3500000 	cmp	r0, #0	; 0x0
  3caf14:	0a00003a 	beq	3cb004 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x2ec>
  3caf18:	e3a01000 	mov	r1, #0	; 0x0
  3caf1c:	eb0b3777 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  3caf20:	e1a00004 	mov	r0, r4
  3caf24:	eb0004b5 	bl	3cc200 <_ZN11LevelObject11setLodNodesEv>
  3caf28:	e594204c 	ldr	r2, [r4, #76]
  3caf2c:	e1a00004 	mov	r0, r4
  3caf30:	e59f5104 	ldr	r5, [pc, #260]	; 3cb03c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x324>
  3caf34:	e5943000 	ldr	r3, [r4]
  3caf38:	e5921010 	ldr	r1, [r2, #16]
  3caf3c:	e1a0e00f 	mov	lr, pc
  3caf40:	e593f048 	ldr	pc, [r3, #72]
  3caf44:	e7968005 	ldr	r8, [r6, r5]
  3caf48:	e598a000 	ldr	sl, [r8]
  3caf4c:	e21aa001 	ands	sl, sl, #1	; 0x1
  3caf50:	0a000005 	beq	3caf6c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x254>
  3caf54:	e59f40e4 	ldr	r4, [pc, #228]	; 3cb040 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x328>
  3caf58:	e7963004 	ldr	r3, [r6, r4]
  3caf5c:	e1570003 	cmp	r7, r3
  3caf60:	0a000015 	beq	3cafbc <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x2a4>
  3caf64:	e28dd060 	add	sp, sp, #96	; 0x60
  3caf68:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3caf6c:	e1a00008 	mov	r0, r8
  3caf70:	ebfe97d0 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3caf74:	e3500000 	cmp	r0, #0	; 0x0
  3caf78:	0afffff5 	beq	3caf54 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x23c>
  3caf7c:	e59f40bc 	ldr	r4, [pc, #188]	; 3cb040 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x328>
  3caf80:	e1a0100a 	mov	r1, sl
  3caf84:	e796a004 	ldr	sl, [r6, r4]
  3caf88:	e1a0000a 	mov	r0, sl
  3caf8c:	eb028618 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  3caf90:	e1a00008 	mov	r0, r8
  3caf94:	ebfe9875 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3caf98:	e59f30c0 	ldr	r3, [pc, #192]	; 3cb060 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x348>
  3caf9c:	e1a0000a 	mov	r0, sl
  3cafa0:	e7961003 	ldr	r1, [r6, r3]
  3cafa4:	e59f30b8 	ldr	r3, [pc, #184]	; 3cb064 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x34c>
  3cafa8:	e7962003 	ldr	r2, [r6, r3]
  3cafac:	ebfe969b 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  3cafb0:	e7963004 	ldr	r3, [r6, r4]
  3cafb4:	e1570003 	cmp	r7, r3
  3cafb8:	1affffe9 	bne	3caf64 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x24c>
  3cafbc:	e7965005 	ldr	r5, [r6, r5]
  3cafc0:	e5958000 	ldr	r8, [r5]
  3cafc4:	e2188001 	ands	r8, r8, #1	; 0x1
  3cafc8:	0a0000c6 	beq	3cb2e8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x5d0>
  3cafcc:	e7963004 	ldr	r3, [r6, r4]
  3cafd0:	e3a02000 	mov	r2, #0	; 0x0
  3cafd4:	e5c32005 	strb	r2, [r3, #5]
  3cafd8:	eaffffe1 	b	3caf64 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x24c>
  3cafdc:	e59f0060 	ldr	r0, [pc, #96]	; 3cb044 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x32c>
  3cafe0:	e3a010a6 	mov	r1, #166	; 0xa6
  3cafe4:	e59f205c 	ldr	r2, [pc, #92]	; 3cb048 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x330>
  3cafe8:	e59f305c 	ldr	r3, [pc, #92]	; 3cb04c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x334>
  3cafec:	e08f0000 	add	r0, pc, r0
  3caff0:	e08f2002 	add	r2, pc, r2
  3caff4:	e08f3003 	add	r3, pc, r3
  3caff8:	ebfe98e0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3caffc:	e5943024 	ldr	r3, [r4, #36]
  3cb000:	eaffffb8 	b	3caee8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x1d0>
  3cb004:	e59f0044 	ldr	r0, [pc, #68]	; 3cb050 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x338>
  3cb008:	e3a010a6 	mov	r1, #166	; 0xa6
  3cb00c:	e59f2040 	ldr	r2, [pc, #64]	; 3cb054 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x33c>
  3cb010:	e59f3040 	ldr	r3, [pc, #64]	; 3cb058 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x340>
  3cb014:	e08f0000 	add	r0, pc, r0
  3cb018:	e08f2002 	add	r2, pc, r2
  3cb01c:	e08f3003 	add	r3, pc, r3
  3cb020:	ebfe98d6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3cb024:	e5940024 	ldr	r0, [r4, #36]
  3cb028:	eaffffba 	b	3caf18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x200>
  3cb02c:	e320f000 	nop	{0}
  3cb030:	ffc00000 	.word	0xffc00000
  3cb034:	41dfffff 	.word	0x41dfffff
  3cb038:	00aba76c 	.word	0x00aba76c
  3cb03c:	00000f54 	.word	0x00000f54
  3cb040:	00004470 	.word	0x00004470
  3cb044:	0095eda8 	.word	0x0095eda8
  3cb048:	00963e10 	.word	0x00963e10
  3cb04c:	0095eddc 	.word	0x0095eddc
  3cb050:	0095ed80 	.word	0x0095ed80
  3cb054:	00963de8 	.word	0x00963de8
  3cb058:	0095edb4 	.word	0x0095edb4
  3cb05c:	00a5e548 	.word	0x00a5e548
  3cb060:	000045e4 	.word	0x000045e4
  3cb064:	00001838 	.word	0x00001838
  3cb068:	ebfefe61 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb06c:	e3a08000 	mov	r8, #0	; 0x0
  3cb070:	e285a030 	add	sl, r5, #48	; 0x30
  3cb074:	e5c08005 	strb	r8, [r0, #5]
  3cb078:	ebfefe5d 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb07c:	e51fc028 	ldr	ip, [pc, #-40]	; 3cb05c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x344>
  3cb080:	e28de00c 	add	lr, sp, #12	; 0xc
  3cb084:	e08fc00c 	add	ip, pc, ip
  3cb088:	e5c08005 	strb	r8, [r0, #5]
  3cb08c:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  3cb090:	e5958030 	ldr	r8, [r5, #48]
  3cb094:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  3cb098:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  3cb09c:	e59cc000 	ldr	ip, [ip]
  3cb0a0:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  3cb0a4:	e1a00008 	mov	r0, r8
  3cb0a8:	e59d100c 	ldr	r1, [sp, #12]
  3cb0ac:	e58ec000 	str	ip, [lr]
  3cb0b0:	ebfe9891 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3cb0b4:	e2509000 	subs	r9, r0, #0	; 0x0
  3cb0b8:	0a00000a 	beq	3cb0e8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x3d0>
  3cb0bc:	e1a0000a 	mov	r0, sl
  3cb0c0:	e1a01009 	mov	r1, r9
  3cb0c4:	eb00b3f6 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3cb0c8:	e3500000 	cmp	r0, #0	; 0x0
  3cb0cc:	1a00009e 	bne	3cb34c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x634>
  3cb0d0:	ebfefe47 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb0d4:	e3a03001 	mov	r3, #1	; 0x1
  3cb0d8:	e5c03005 	strb	r3, [r0, #5]
  3cb0dc:	ebfefe44 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb0e0:	e5958030 	ldr	r8, [r5, #48]
  3cb0e4:	e1a07000 	mov	r7, r0
  3cb0e8:	e1a00008 	mov	r0, r8
  3cb0ec:	e59d1010 	ldr	r1, [sp, #16]
  3cb0f0:	ebfe9881 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3cb0f4:	e2509000 	subs	r9, r0, #0	; 0x0
  3cb0f8:	0a00000a 	beq	3cb128 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x410>
  3cb0fc:	e1a0000a 	mov	r0, sl
  3cb100:	e1a01009 	mov	r1, r9
  3cb104:	eb00b3e6 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3cb108:	e3500000 	cmp	r0, #0	; 0x0
  3cb10c:	1a000098 	bne	3cb374 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x65c>
  3cb110:	ebfefe37 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb114:	e3a03001 	mov	r3, #1	; 0x1
  3cb118:	e5c03005 	strb	r3, [r0, #5]
  3cb11c:	ebfefe34 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb120:	e5958030 	ldr	r8, [r5, #48]
  3cb124:	e1a07000 	mov	r7, r0
  3cb128:	e1a00008 	mov	r0, r8
  3cb12c:	e59d1014 	ldr	r1, [sp, #20]
  3cb130:	ebfe9871 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3cb134:	e2509000 	subs	r9, r0, #0	; 0x0
  3cb138:	0a00000a 	beq	3cb168 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x450>
  3cb13c:	e1a0000a 	mov	r0, sl
  3cb140:	e1a01009 	mov	r1, r9
  3cb144:	eb00b3d6 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3cb148:	e3500000 	cmp	r0, #0	; 0x0
  3cb14c:	1a000083 	bne	3cb360 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x648>
  3cb150:	ebfefe27 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb154:	e3a03001 	mov	r3, #1	; 0x1
  3cb158:	e5c03005 	strb	r3, [r0, #5]
  3cb15c:	ebfefe24 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb160:	e5958030 	ldr	r8, [r5, #48]
  3cb164:	e1a07000 	mov	r7, r0
  3cb168:	e1a00008 	mov	r0, r8
  3cb16c:	e59d1018 	ldr	r1, [sp, #24]
  3cb170:	ebfe9861 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3cb174:	e2509000 	subs	r9, r0, #0	; 0x0
  3cb178:	0a00000a 	beq	3cb1a8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x490>
  3cb17c:	e1a0000a 	mov	r0, sl
  3cb180:	e1a01009 	mov	r1, r9
  3cb184:	eb00b3c6 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3cb188:	e3500000 	cmp	r0, #0	; 0x0
  3cb18c:	1a00008c 	bne	3cb3c4 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x6ac>
  3cb190:	ebfefe17 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb194:	e3a03001 	mov	r3, #1	; 0x1
  3cb198:	e5c03005 	strb	r3, [r0, #5]
  3cb19c:	ebfefe14 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb1a0:	e5958030 	ldr	r8, [r5, #48]
  3cb1a4:	e1a07000 	mov	r7, r0
  3cb1a8:	e1a00008 	mov	r0, r8
  3cb1ac:	e59d101c 	ldr	r1, [sp, #28]
  3cb1b0:	ebfe9851 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3cb1b4:	e2509000 	subs	r9, r0, #0	; 0x0
  3cb1b8:	0a00000a 	beq	3cb1e8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x4d0>
  3cb1bc:	e1a0000a 	mov	r0, sl
  3cb1c0:	e1a01009 	mov	r1, r9
  3cb1c4:	eb00b3b6 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3cb1c8:	e3500000 	cmp	r0, #0	; 0x0
  3cb1cc:	1a000077 	bne	3cb3b0 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x698>
  3cb1d0:	ebfefe07 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb1d4:	e3a03001 	mov	r3, #1	; 0x1
  3cb1d8:	e5c03005 	strb	r3, [r0, #5]
  3cb1dc:	ebfefe04 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb1e0:	e5958030 	ldr	r8, [r5, #48]
  3cb1e4:	e1a07000 	mov	r7, r0
  3cb1e8:	e1a00008 	mov	r0, r8
  3cb1ec:	e59d1020 	ldr	r1, [sp, #32]
  3cb1f0:	ebfe9841 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3cb1f4:	e2509000 	subs	r9, r0, #0	; 0x0
  3cb1f8:	0a00000a 	beq	3cb228 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x510>
  3cb1fc:	e1a0000a 	mov	r0, sl
  3cb200:	e1a01009 	mov	r1, r9
  3cb204:	eb00b3a6 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3cb208:	e3500000 	cmp	r0, #0	; 0x0
  3cb20c:	1a000062 	bne	3cb39c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x684>
  3cb210:	ebfefdf7 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb214:	e3a03001 	mov	r3, #1	; 0x1
  3cb218:	e5c03005 	strb	r3, [r0, #5]
  3cb21c:	ebfefdf4 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb220:	e5958030 	ldr	r8, [r5, #48]
  3cb224:	e1a07000 	mov	r7, r0
  3cb228:	e1a00008 	mov	r0, r8
  3cb22c:	e59d1024 	ldr	r1, [sp, #36]
  3cb230:	ebfe9831 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3cb234:	e2509000 	subs	r9, r0, #0	; 0x0
  3cb238:	0a00000a 	beq	3cb268 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x550>
  3cb23c:	e1a0000a 	mov	r0, sl
  3cb240:	e1a01009 	mov	r1, r9
  3cb244:	eb00b396 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3cb248:	e3500000 	cmp	r0, #0	; 0x0
  3cb24c:	1a00004d 	bne	3cb388 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x670>
  3cb250:	ebfefde7 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb254:	e3a03001 	mov	r3, #1	; 0x1
  3cb258:	e5c03005 	strb	r3, [r0, #5]
  3cb25c:	ebfefde4 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb260:	e5958030 	ldr	r8, [r5, #48]
  3cb264:	e1a07000 	mov	r7, r0
  3cb268:	e1a00008 	mov	r0, r8
  3cb26c:	e59d1028 	ldr	r1, [sp, #40]
  3cb270:	ebfe9821 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3cb274:	e2509000 	subs	r9, r0, #0	; 0x0
  3cb278:	0a00000a 	beq	3cb2a8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x590>
  3cb27c:	e1a0000a 	mov	r0, sl
  3cb280:	e1a01009 	mov	r1, r9
  3cb284:	eb00b386 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3cb288:	e3500000 	cmp	r0, #0	; 0x0
  3cb28c:	1a000029 	bne	3cb338 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x620>
  3cb290:	ebfefdd7 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb294:	e3a03001 	mov	r3, #1	; 0x1
  3cb298:	e5c03005 	strb	r3, [r0, #5]
  3cb29c:	ebfefdd4 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb2a0:	e5958030 	ldr	r8, [r5, #48]
  3cb2a4:	e1a07000 	mov	r7, r0
  3cb2a8:	e1a00008 	mov	r0, r8
  3cb2ac:	e59d102c 	ldr	r1, [sp, #44]
  3cb2b0:	ebfe9811 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3cb2b4:	e2508000 	subs	r8, r0, #0	; 0x0
  3cb2b8:	0afffec3 	beq	3cadcc <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0xb4>
  3cb2bc:	e1a0000a 	mov	r0, sl
  3cb2c0:	e1a01008 	mov	r1, r8
  3cb2c4:	eb00b376 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  3cb2c8:	e3500000 	cmp	r0, #0	; 0x0
  3cb2cc:	1a000015 	bne	3cb328 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x610>
  3cb2d0:	ebfefdc7 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb2d4:	e3a03001 	mov	r3, #1	; 0x1
  3cb2d8:	e5c03005 	strb	r3, [r0, #5]
  3cb2dc:	ebfefdc4 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3cb2e0:	e1a07000 	mov	r7, r0
  3cb2e4:	eafffeb8 	b	3cadcc <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0xb4>
  3cb2e8:	e1a00005 	mov	r0, r5
  3cb2ec:	ebfe96f1 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3cb2f0:	e3500000 	cmp	r0, #0	; 0x0
  3cb2f4:	0affff34 	beq	3cafcc <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x2b4>
  3cb2f8:	e1a01008 	mov	r1, r8
  3cb2fc:	e1a00007 	mov	r0, r7
  3cb300:	eb02853b 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  3cb304:	e1a00005 	mov	r0, r5
  3cb308:	ebfe9798 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3cb30c:	e51f32b4 	ldr	r3, [pc, #-692]	; 3cb060 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x348>
  3cb310:	e1a00007 	mov	r0, r7
  3cb314:	e7961003 	ldr	r1, [r6, r3]
  3cb318:	e51f32bc 	ldr	r3, [pc, #-700]	; 3cb064 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x34c>
  3cb31c:	e7962003 	ldr	r2, [r6, r3]
  3cb320:	ebfe95be 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  3cb324:	eaffff28 	b	3cafcc <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x2b4>
  3cb328:	e15830d1 	ldrsb	r3, [r8, #-1]
  3cb32c:	e353002f 	cmp	r3, #47	; 0x2f
  3cb330:	1afffea5 	bne	3cadcc <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0xb4>
  3cb334:	eaffffe5 	b	3cb2d0 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x5b8>
  3cb338:	e15930d1 	ldrsb	r3, [r9, #-1]
  3cb33c:	e353002f 	cmp	r3, #47	; 0x2f
  3cb340:	0affffd2 	beq	3cb290 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x578>
  3cb344:	e5958030 	ldr	r8, [r5, #48]
  3cb348:	eaffffd6 	b	3cb2a8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x590>
  3cb34c:	e15930d1 	ldrsb	r3, [r9, #-1]
  3cb350:	e353002f 	cmp	r3, #47	; 0x2f
  3cb354:	0affff5d 	beq	3cb0d0 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x3b8>
  3cb358:	e5958030 	ldr	r8, [r5, #48]
  3cb35c:	eaffff61 	b	3cb0e8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x3d0>
  3cb360:	e15930d1 	ldrsb	r3, [r9, #-1]
  3cb364:	e353002f 	cmp	r3, #47	; 0x2f
  3cb368:	0affff78 	beq	3cb150 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x438>
  3cb36c:	e5958030 	ldr	r8, [r5, #48]
  3cb370:	eaffff7c 	b	3cb168 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x450>
  3cb374:	e15930d1 	ldrsb	r3, [r9, #-1]
  3cb378:	e353002f 	cmp	r3, #47	; 0x2f
  3cb37c:	0affff63 	beq	3cb110 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x3f8>
  3cb380:	e5958030 	ldr	r8, [r5, #48]
  3cb384:	eaffff67 	b	3cb128 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x410>
  3cb388:	e15930d1 	ldrsb	r3, [r9, #-1]
  3cb38c:	e353002f 	cmp	r3, #47	; 0x2f
  3cb390:	0affffae 	beq	3cb250 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x538>
  3cb394:	e5958030 	ldr	r8, [r5, #48]
  3cb398:	eaffffb2 	b	3cb268 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x550>
  3cb39c:	e15930d1 	ldrsb	r3, [r9, #-1]
  3cb3a0:	e353002f 	cmp	r3, #47	; 0x2f
  3cb3a4:	0affff99 	beq	3cb210 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x4f8>
  3cb3a8:	e5958030 	ldr	r8, [r5, #48]
  3cb3ac:	eaffff9d 	b	3cb228 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x510>
  3cb3b0:	e15930d1 	ldrsb	r3, [r9, #-1]
  3cb3b4:	e353002f 	cmp	r3, #47	; 0x2f
  3cb3b8:	0affff84 	beq	3cb1d0 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x4b8>
  3cb3bc:	e5958030 	ldr	r8, [r5, #48]
  3cb3c0:	eaffff88 	b	3cb1e8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x4d0>
  3cb3c4:	e15930d1 	ldrsb	r3, [r9, #-1]
  3cb3c8:	e353002f 	cmp	r3, #47	; 0x2f
  3cb3cc:	0affff6f 	beq	3cb190 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x478>
  3cb3d0:	e5958030 	ldr	r8, [r5, #48]
  3cb3d4:	eaffff73 	b	3cb1a8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x490>

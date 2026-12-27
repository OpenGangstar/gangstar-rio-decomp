/* _ZN10VehicleTabC2EP7VehiclePKcS3_
 * VehicleTab::VehicleTab(Vehicle*, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31756
 * Address: 0x0062bcec  Size: 0x78c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleTab
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31756
 * Status: analysis listing
 */

0062bcec <_ZN10VehicleTabC2EP7VehiclePKcS3_>:
  62bcec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  62bcf0:	e59f5690 	ldr	r5, [pc, #1680]	; 62c388 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x69c>
  62bcf4:	e59fe690 	ldr	lr, [pc, #1680]	; 62c38c <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6a0>
  62bcf8:	e1a09002 	mov	r9, r2
  62bcfc:	e59f268c 	ldr	r2, [pc, #1676]	; 62c390 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6a4>
  62bd00:	e08f5005 	add	r5, pc, r5
  62bd04:	e1a08003 	mov	r8, r3
  62bd08:	e1a0a001 	mov	sl, r1
  62bd0c:	e795300e 	ldr	r3, [r5, lr]
  62bd10:	e307cabc 	movw	ip, #31420	; 0x7abc
  62bd14:	e7951002 	ldr	r1, [r5, r2]
  62bd18:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  62bd1c:	e340c001 	movt	ip, #1	; 0x1
  62bd20:	e1a04000 	mov	r4, r0
  62bd24:	e5932000 	ldr	r2, [r3]
  62bd28:	e28d7044 	add	r7, sp, #68	; 0x44
  62bd2c:	e5913000 	ldr	r3, [r1]
  62bd30:	e58de010 	str	lr, [sp, #16]
  62bd34:	e58d2084 	str	r2, [sp, #132]
  62bd38:	e793600c 	ldr	r6, [r3, ip]
  62bd3c:	eb0b8b1c 	bl	90e9b4 <_ZN3glf8debugger9TweakableC2Ev>
  62bd40:	e59f264c 	ldr	r2, [pc, #1612]	; 62c394 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6a8>
  62bd44:	e1a0100a 	mov	r1, sl
  62bd48:	e59f3648 	ldr	r3, [pc, #1608]	; 62c398 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6ac>
  62bd4c:	e28d0030 	add	r0, sp, #48	; 0x30
  62bd50:	e5846054 	str	r6, [r4, #84]
  62bd54:	e7956002 	ldr	r6, [r5, r2]
  62bd58:	e3a02000 	mov	r2, #0	; 0x0
  62bd5c:	e7953003 	ldr	r3, [r5, r3]
  62bd60:	e5842060 	str	r2, [r4, #96]
  62bd64:	e286600c 	add	r6, r6, #12	; 0xc
  62bd68:	e2833008 	add	r3, r3, #8	; 0x8
  62bd6c:	e584a058 	str	sl, [r4, #88]
  62bd70:	e5843000 	str	r3, [r4]
  62bd74:	e584605c 	str	r6, [r4, #92]
  62bd78:	ebf687a8 	bl	3cdc20 <_ZNK11LevelObject11getIdStringEv>
  62bd7c:	e59f1618 	ldr	r1, [pc, #1560]	; 62c39c <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6b0>
  62bd80:	e59d3030 	ldr	r3, [sp, #48]
  62bd84:	e1a02009 	mov	r2, r9
  62bd88:	e1a00007 	mov	r0, r7
  62bd8c:	e08f1001 	add	r1, pc, r1
  62bd90:	e58d8000 	str	r8, [sp]
  62bd94:	ebf5151c 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  62bd98:	e59f3600 	ldr	r3, [pc, #1536]	; 62c3a0 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6b4>
  62bd9c:	e59d8030 	ldr	r8, [sp, #48]
  62bda0:	e7953003 	ldr	r3, [r5, r3]
  62bda4:	e248800c 	sub	r8, r8, #12	; 0xc
  62bda8:	e1580003 	cmp	r8, r3
  62bdac:	1a00015b 	bne	62c320 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x634>
  62bdb0:	e1a00007 	mov	r0, r7
  62bdb4:	e284805c 	add	r8, r4, #92	; 0x5c
  62bdb8:	ebf511e9 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  62bdbc:	e1a01007 	mov	r1, r7
  62bdc0:	e1a02000 	mov	r2, r0
  62bdc4:	e2840040 	add	r0, r4, #64	; 0x40
  62bdc8:	eb190fee 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  62bdcc:	e59f15d0 	ldr	r1, [pc, #1488]	; 62c3a4 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6b8>
  62bdd0:	e3a02008 	mov	r2, #8	; 0x8
  62bdd4:	e1a00008 	mov	r0, r8
  62bdd8:	e08f1001 	add	r1, pc, r1
  62bddc:	eb190fe9 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  62bde0:	e5943058 	ldr	r3, [r4, #88]
  62bde4:	e5930050 	ldr	r0, [r3, #80]
  62bde8:	ebfebb05 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  62bdec:	e3500000 	cmp	r0, #0	; 0x0
  62bdf0:	1a0000d6 	bne	62c150 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x464>
  62bdf4:	e5942058 	ldr	r2, [r4, #88]
  62bdf8:	e1a00004 	mov	r0, r4
  62bdfc:	e59f15a4 	ldr	r1, [pc, #1444]	; 62c3a8 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6bc>
  62be00:	e2843004 	add	r3, r4, #4	; 0x4
  62be04:	e2822e7f 	add	r2, r2, #2032	; 0x7f0
  62be08:	e58d3008 	str	r3, [sp, #8]
  62be0c:	e08f1001 	add	r1, pc, r1
  62be10:	e59f7594 	ldr	r7, [pc, #1428]	; 62c3ac <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6c0>
  62be14:	ebf57ede 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62be18:	e5942058 	ldr	r2, [r4, #88]
  62be1c:	e59f158c 	ldr	r1, [pc, #1420]	; 62c3b0 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6c4>
  62be20:	e1a00004 	mov	r0, r4
  62be24:	e2822e7e 	add	r2, r2, #2016	; 0x7e0
  62be28:	e08f7007 	add	r7, pc, r7
  62be2c:	e08f1001 	add	r1, pc, r1
  62be30:	e282200d 	add	r2, r2, #13	; 0xd
  62be34:	ebf57ed6 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62be38:	e5942058 	ldr	r2, [r4, #88]
  62be3c:	e59f1570 	ldr	r1, [pc, #1392]	; 62c3b4 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6c8>
  62be40:	e1a00004 	mov	r0, r4
  62be44:	e2822e7e 	add	r2, r2, #2016	; 0x7e0
  62be48:	e284c060 	add	ip, r4, #96	; 0x60
  62be4c:	e08f1001 	add	r1, pc, r1
  62be50:	e282200c 	add	r2, r2, #12	; 0xc
  62be54:	e58dc00c 	str	ip, [sp, #12]
  62be58:	ebf57ecd 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62be5c:	e5942058 	ldr	r2, [r4, #88]
  62be60:	e1a00004 	mov	r0, r4
  62be64:	e59f154c 	ldr	r1, [pc, #1356]	; 62c3b8 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6cc>
  62be68:	e28d902c 	add	r9, sp, #44	; 0x2c
  62be6c:	e2822e7e 	add	r2, r2, #2016	; 0x7e0
  62be70:	e28db01c 	add	fp, sp, #28	; 0x1c
  62be74:	e08f1001 	add	r1, pc, r1
  62be78:	e282200e 	add	r2, r2, #14	; 0xe
  62be7c:	ebf57ec4 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62be80:	e5942058 	ldr	r2, [r4, #88]
  62be84:	e59f1530 	ldr	r1, [pc, #1328]	; 62c3bc <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6d0>
  62be88:	e1a00004 	mov	r0, r4
  62be8c:	e2822e7e 	add	r2, r2, #2016	; 0x7e0
  62be90:	e246a00c 	sub	sl, r6, #12	; 0xc
  62be94:	e08f1001 	add	r1, pc, r1
  62be98:	e282200f 	add	r2, r2, #15	; 0xf
  62be9c:	ebf57ebc 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62bea0:	e59f1518 	ldr	r1, [pc, #1304]	; 62c3c0 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6d4>
  62bea4:	e1a00004 	mov	r0, r4
  62bea8:	e1a02008 	mov	r2, r8
  62beac:	e08f1001 	add	r1, pc, r1
  62beb0:	ebf57e84 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62beb4:	e59f1508 	ldr	r1, [pc, #1288]	; 62c3c4 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6d8>
  62beb8:	e1a00004 	mov	r0, r4
  62bebc:	e1a02008 	mov	r2, r8
  62bec0:	e08f1001 	add	r1, pc, r1
  62bec4:	ebf57e7f 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62bec8:	e59f14f8 	ldr	r1, [pc, #1272]	; 62c3c8 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6dc>
  62becc:	e1a02008 	mov	r2, r8
  62bed0:	e1a00004 	mov	r0, r4
  62bed4:	e08f1001 	add	r1, pc, r1
  62bed8:	ebf57e7a 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62bedc:	e1a01007 	mov	r1, r7
  62bee0:	e1a00004 	mov	r0, r4
  62bee4:	ebf57da4 	bl	38b57c <_ZN3glf8debugger9Tweakable20RegisterVariableNameEPKc>
  62bee8:	e28d2040 	add	r2, sp, #64	; 0x40
  62beec:	e1a01007 	mov	r1, r7
  62bef0:	e1a00009 	mov	r0, r9
  62bef4:	eb190a88 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  62bef8:	e59d3008 	ldr	r3, [sp, #8]
  62befc:	e1a01009 	mov	r1, r9
  62bf00:	e1a00003 	mov	r0, r3
  62bf04:	ebf7249d 	bl	3f5180 <_ZNSt3mapISsN3glf8debugger9Tweakable7MappingESt4lessISsESaISt4pairIKSsS3_EEEixERS7_>
  62bf08:	e59dc00c 	ldr	ip, [sp, #12]
  62bf0c:	e58d6024 	str	r6, [sp, #36]
  62bf10:	e3a03001 	mov	r3, #1	; 0x1
  62bf14:	e58d6028 	str	r6, [sp, #40]
  62bf18:	e28b1008 	add	r1, fp, #8	; 0x8
  62bf1c:	e58dc020 	str	ip, [sp, #32]
  62bf20:	e58d301c 	str	r3, [sp, #28]
  62bf24:	e1a07000 	mov	r7, r0
  62bf28:	e2800008 	add	r0, r0, #8	; 0x8
  62bf2c:	e5873000 	str	r3, [r7]
  62bf30:	e59d3020 	ldr	r3, [sp, #32]
  62bf34:	e5873004 	str	r3, [r7, #4]
  62bf38:	eb190dcf 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  62bf3c:	e287000c 	add	r0, r7, #12	; 0xc
  62bf40:	e28b100c 	add	r1, fp, #12	; 0xc
  62bf44:	eb190dcc 	bl	c6f67c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37540>
  62bf48:	e59d6028 	ldr	r6, [sp, #40]
  62bf4c:	e246600c 	sub	r6, r6, #12	; 0xc
  62bf50:	e156000a 	cmp	r6, sl
  62bf54:	1a0000e8 	bne	62c2fc <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x610>
  62bf58:	e59d6024 	ldr	r6, [sp, #36]
  62bf5c:	e246600c 	sub	r6, r6, #12	; 0xc
  62bf60:	e15a0006 	cmp	sl, r6
  62bf64:	1a0000fe 	bne	62c364 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x678>
  62bf68:	e59d602c 	ldr	r6, [sp, #44]
  62bf6c:	e246600c 	sub	r6, r6, #12	; 0xc
  62bf70:	e15a0006 	cmp	sl, r6
  62bf74:	1a0000f1 	bne	62c340 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x654>
  62bf78:	e59f144c 	ldr	r1, [pc, #1100]	; 62c3cc <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6e0>
  62bf7c:	e1a00004 	mov	r0, r4
  62bf80:	e59f2448 	ldr	r2, [pc, #1096]	; 62c3d0 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6e4>
  62bf84:	e08f1001 	add	r1, pc, r1
  62bf88:	e08f2002 	add	r2, pc, r2
  62bf8c:	eb000c33 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62bf90:	e5943058 	ldr	r3, [r4, #88]
  62bf94:	e59305cc 	ldr	r0, [r3, #1484]
  62bf98:	e3500000 	cmp	r0, #0	; 0x0
  62bf9c:	0a00001b 	beq	62c010 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x324>
  62bfa0:	ebf904c2 	bl	46d2b0 <_ZN16CCarMorphingMesh14getFrontWeightEv>
  62bfa4:	e59fa428 	ldr	sl, [pc, #1064]	; 62c3d4 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6e8>
  62bfa8:	e1a02004 	mov	r2, r4
  62bfac:	e59f6424 	ldr	r6, [pc, #1060]	; 62c3d8 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6ec>
  62bfb0:	e08fa00a 	add	sl, pc, sl
  62bfb4:	e59f7420 	ldr	r7, [pc, #1056]	; 62c3dc <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6f0>
  62bfb8:	e08f6006 	add	r6, pc, r6
  62bfbc:	e1a0100a 	mov	r1, sl
  62bfc0:	e08f7007 	add	r7, pc, r7
  62bfc4:	e5a20068 	str	r0, [r2, #104]!
  62bfc8:	e1a00004 	mov	r0, r4
  62bfcc:	ebf57e0a 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62bfd0:	e1a0100a 	mov	r1, sl
  62bfd4:	e1a02006 	mov	r2, r6
  62bfd8:	e1a00004 	mov	r0, r4
  62bfdc:	eb000c1f 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62bfe0:	e5943058 	ldr	r3, [r4, #88]
  62bfe4:	e59305cc 	ldr	r0, [r3, #1484]
  62bfe8:	ebf904b3 	bl	46d2bc <_ZN16CCarMorphingMesh13getBackWeightEv>
  62bfec:	e1a02004 	mov	r2, r4
  62bff0:	e1a01007 	mov	r1, r7
  62bff4:	e5a2006c 	str	r0, [r2, #108]!
  62bff8:	e1a00004 	mov	r0, r4
  62bffc:	ebf57dfe 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62c000:	e1a00004 	mov	r0, r4
  62c004:	e1a01007 	mov	r1, r7
  62c008:	e1a02006 	mov	r2, r6
  62c00c:	eb000c13 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62c010:	e59f13c8 	ldr	r1, [pc, #968]	; 62c3e0 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6f4>
  62c014:	e1a00004 	mov	r0, r4
  62c018:	e1a02008 	mov	r2, r8
  62c01c:	e08f1001 	add	r1, pc, r1
  62c020:	ebf57e28 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c024:	e59f13b8 	ldr	r1, [pc, #952]	; 62c3e4 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6f8>
  62c028:	e1a00004 	mov	r0, r4
  62c02c:	e1a02008 	mov	r2, r8
  62c030:	e08f1001 	add	r1, pc, r1
  62c034:	ebf57e23 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c038:	e1a02004 	mov	r2, r4
  62c03c:	e59f13a4 	ldr	r1, [pc, #932]	; 62c3e8 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x6fc>
  62c040:	e3a03000 	mov	r3, #0	; 0x0
  62c044:	e1a00004 	mov	r0, r4
  62c048:	e5e23064 	strb	r3, [r2, #100]!
  62c04c:	e08f1001 	add	r1, pc, r1
  62c050:	ebf57e4f 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c054:	e59f1390 	ldr	r1, [pc, #912]	; 62c3ec <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x700>
  62c058:	e1a00004 	mov	r0, r4
  62c05c:	e1a02008 	mov	r2, r8
  62c060:	e08f1001 	add	r1, pc, r1
  62c064:	ebf57e17 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c068:	e59f1380 	ldr	r1, [pc, #896]	; 62c3f0 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x704>
  62c06c:	e1a00004 	mov	r0, r4
  62c070:	e1a02008 	mov	r2, r8
  62c074:	e08f1001 	add	r1, pc, r1
  62c078:	ebf57e12 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c07c:	e59f1370 	ldr	r1, [pc, #880]	; 62c3f4 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x708>
  62c080:	e1a00004 	mov	r0, r4
  62c084:	e1a02008 	mov	r2, r8
  62c088:	e08f1001 	add	r1, pc, r1
  62c08c:	ebf57e0d 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c090:	e59f1360 	ldr	r1, [pc, #864]	; 62c3f8 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x70c>
  62c094:	e1a00004 	mov	r0, r4
  62c098:	e1a02008 	mov	r2, r8
  62c09c:	e08f1001 	add	r1, pc, r1
  62c0a0:	ebf57e08 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c0a4:	e59f1350 	ldr	r1, [pc, #848]	; 62c3fc <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x710>
  62c0a8:	e1a00004 	mov	r0, r4
  62c0ac:	e1a02008 	mov	r2, r8
  62c0b0:	e08f1001 	add	r1, pc, r1
  62c0b4:	ebf57e03 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c0b8:	e59f1340 	ldr	r1, [pc, #832]	; 62c400 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x714>
  62c0bc:	e1a00004 	mov	r0, r4
  62c0c0:	e1a02008 	mov	r2, r8
  62c0c4:	e08f1001 	add	r1, pc, r1
  62c0c8:	ebf57dfe 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c0cc:	e5943058 	ldr	r3, [r4, #88]
  62c0d0:	e1a02004 	mov	r2, r4
  62c0d4:	e59f1328 	ldr	r1, [pc, #808]	; 62c404 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x718>
  62c0d8:	e1a00004 	mov	r0, r4
  62c0dc:	e5933008 	ldr	r3, [r3, #8]
  62c0e0:	e08f1001 	add	r1, pc, r1
  62c0e4:	e7e033d3 	ubfx	r3, r3, #7, #1
  62c0e8:	e5e23065 	strb	r3, [r2, #101]!
  62c0ec:	ebf57e28 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c0f0:	e5940058 	ldr	r0, [r4, #88]
  62c0f4:	ebf67e48 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  62c0f8:	e3500000 	cmp	r0, #0	; 0x0
  62c0fc:	1a00000d 	bne	62c138 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x44c>
  62c100:	e59f1300 	ldr	r1, [pc, #768]	; 62c408 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x71c>
  62c104:	e1a02008 	mov	r2, r8
  62c108:	e1a00004 	mov	r0, r4
  62c10c:	e08f1001 	add	r1, pc, r1
  62c110:	ebf57dec 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c114:	e59d1010 	ldr	r1, [sp, #16]
  62c118:	e1a00004 	mov	r0, r4
  62c11c:	e59d2084 	ldr	r2, [sp, #132]
  62c120:	e7953001 	ldr	r3, [r5, r1]
  62c124:	e5933000 	ldr	r3, [r3]
  62c128:	e1520003 	cmp	r2, r3
  62c12c:	1a000071 	bne	62c2f8 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x60c>
  62c130:	e28dd08c 	add	sp, sp, #140	; 0x8c
  62c134:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  62c138:	e59f12cc 	ldr	r1, [pc, #716]	; 62c40c <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x720>
  62c13c:	e1a02008 	mov	r2, r8
  62c140:	e1a00004 	mov	r0, r4
  62c144:	e08f1001 	add	r1, pc, r1
  62c148:	ebf57dde 	bl	38b8c8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSs>
  62c14c:	eafffff0 	b	62c114 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x428>
  62c150:	e59f12b8 	ldr	r1, [pc, #696]	; 62c410 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x724>
  62c154:	e1a00004 	mov	r0, r4
  62c158:	e59fa2b4 	ldr	sl, [pc, #692]	; 62c414 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x728>
  62c15c:	e08f1001 	add	r1, pc, r1
  62c160:	e59f92b0 	ldr	r9, [pc, #688]	; 62c418 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x72c>
  62c164:	ebf57ead 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  62c168:	e59f32ac 	ldr	r3, [pc, #684]	; 62c41c <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x730>
  62c16c:	e59f12ac 	ldr	r1, [pc, #684]	; 62c420 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x734>
  62c170:	e1a00004 	mov	r0, r4
  62c174:	e08fa00a 	add	sl, pc, sl
  62c178:	e59f72a4 	ldr	r7, [pc, #676]	; 62c424 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x738>
  62c17c:	e7952003 	ldr	r2, [r5, r3]
  62c180:	e08f1001 	add	r1, pc, r1
  62c184:	ebf57e02 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c188:	e59f3298 	ldr	r3, [pc, #664]	; 62c428 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x73c>
  62c18c:	e59f1298 	ldr	r1, [pc, #664]	; 62c42c <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x740>
  62c190:	e1a00004 	mov	r0, r4
  62c194:	e08f9009 	add	r9, pc, r9
  62c198:	e08f7007 	add	r7, pc, r7
  62c19c:	e7952003 	ldr	r2, [r5, r3]
  62c1a0:	e08f1001 	add	r1, pc, r1
  62c1a4:	ebf57dfa 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c1a8:	e59f3280 	ldr	r3, [pc, #640]	; 62c430 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x744>
  62c1ac:	e59f1280 	ldr	r1, [pc, #640]	; 62c434 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x748>
  62c1b0:	e1a00004 	mov	r0, r4
  62c1b4:	e59fb27c 	ldr	fp, [pc, #636]	; 62c438 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x74c>
  62c1b8:	e7952003 	ldr	r2, [r5, r3]
  62c1bc:	e08f1001 	add	r1, pc, r1
  62c1c0:	ebf57df3 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c1c4:	e59f1270 	ldr	r1, [pc, #624]	; 62c43c <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x750>
  62c1c8:	e59f3270 	ldr	r3, [pc, #624]	; 62c440 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x754>
  62c1cc:	e1a00004 	mov	r0, r4
  62c1d0:	e08fb00b 	add	fp, pc, fp
  62c1d4:	e58d1014 	str	r1, [sp, #20]
  62c1d8:	e59f1264 	ldr	r1, [pc, #612]	; 62c444 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x758>
  62c1dc:	e7952003 	ldr	r2, [r5, r3]
  62c1e0:	e08f1001 	add	r1, pc, r1
  62c1e4:	ebf57dea 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c1e8:	e59f3258 	ldr	r3, [pc, #600]	; 62c448 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x75c>
  62c1ec:	e59d2014 	ldr	r2, [sp, #20]
  62c1f0:	e1a00004 	mov	r0, r4
  62c1f4:	e1a0100a 	mov	r1, sl
  62c1f8:	e08f2002 	add	r2, pc, r2
  62c1fc:	e58d2014 	str	r2, [sp, #20]
  62c200:	e7952003 	ldr	r2, [r5, r3]
  62c204:	ebf57d7c 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62c208:	e59f223c 	ldr	r2, [pc, #572]	; 62c44c <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x760>
  62c20c:	e1a0100a 	mov	r1, sl
  62c210:	e1a00004 	mov	r0, r4
  62c214:	e08f2002 	add	r2, pc, r2
  62c218:	eb000b90 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62c21c:	e59f122c 	ldr	r1, [pc, #556]	; 62c450 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x764>
  62c220:	e1a00004 	mov	r0, r4
  62c224:	e08f1001 	add	r1, pc, r1
  62c228:	ebf57e7c 	bl	38bc20 <_ZN6glitch8debugger10CTweakable9pushGroupEPKc>
  62c22c:	e59f3220 	ldr	r3, [pc, #544]	; 62c454 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x768>
  62c230:	e59f1220 	ldr	r1, [pc, #544]	; 62c458 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x76c>
  62c234:	e1a00004 	mov	r0, r4
  62c238:	e7952003 	ldr	r2, [r5, r3]
  62c23c:	e08f1001 	add	r1, pc, r1
  62c240:	ebf57dd3 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c244:	e59f3210 	ldr	r3, [pc, #528]	; 62c45c <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x770>
  62c248:	e59f1210 	ldr	r1, [pc, #528]	; 62c460 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x774>
  62c24c:	e1a00004 	mov	r0, r4
  62c250:	e7952003 	ldr	r2, [r5, r3]
  62c254:	e08f1001 	add	r1, pc, r1
  62c258:	ebf57dcd 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c25c:	e59f3200 	ldr	r3, [pc, #512]	; 62c464 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x778>
  62c260:	e59f1200 	ldr	r1, [pc, #512]	; 62c468 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x77c>
  62c264:	e1a00004 	mov	r0, r4
  62c268:	e7952003 	ldr	r2, [r5, r3]
  62c26c:	e08f1001 	add	r1, pc, r1
  62c270:	ebf57dc7 	bl	38b994 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  62c274:	e59f31f0 	ldr	r3, [pc, #496]	; 62c46c <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x780>
  62c278:	e1a00004 	mov	r0, r4
  62c27c:	e1a01009 	mov	r1, r9
  62c280:	e7952003 	ldr	r2, [r5, r3]
  62c284:	ebf57d5c 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62c288:	e1a01009 	mov	r1, r9
  62c28c:	e1a00004 	mov	r0, r4
  62c290:	e1a02007 	mov	r2, r7
  62c294:	eb000b71 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62c298:	e59f31d0 	ldr	r3, [pc, #464]	; 62c470 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x784>
  62c29c:	e1a00004 	mov	r0, r4
  62c2a0:	e1a0100b 	mov	r1, fp
  62c2a4:	e7952003 	ldr	r2, [r5, r3]
  62c2a8:	ebf57d53 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62c2ac:	e1a00004 	mov	r0, r4
  62c2b0:	e1a0100b 	mov	r1, fp
  62c2b4:	e1a02007 	mov	r2, r7
  62c2b8:	eb000b68 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62c2bc:	e59f31b0 	ldr	r3, [pc, #432]	; 62c474 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x788>
  62c2c0:	e1a00004 	mov	r0, r4
  62c2c4:	e59d1014 	ldr	r1, [sp, #20]
  62c2c8:	e7952003 	ldr	r2, [r5, r3]
  62c2cc:	ebf57d4a 	bl	38b7fc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  62c2d0:	e1a00004 	mov	r0, r4
  62c2d4:	e59d1014 	ldr	r1, [sp, #20]
  62c2d8:	e1a02007 	mov	r2, r7
  62c2dc:	eb000b5f 	bl	62f060 <_ZN10VehicleTabD0Ev+0xc90>
  62c2e0:	e594303c 	ldr	r3, [r4, #60]
  62c2e4:	e593301c 	ldr	r3, [r3, #28]
  62c2e8:	e584303c 	str	r3, [r4, #60]
  62c2ec:	e593301c 	ldr	r3, [r3, #28]
  62c2f0:	e584303c 	str	r3, [r4, #60]
  62c2f4:	eafffebe 	b	62bdf4 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x108>
  62c2f8:	ebf511cb 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  62c2fc:	e2860008 	add	r0, r6, #8	; 0x8
  62c300:	e3e01000 	mvn	r1, #0	; 0x0
  62c304:	eb195ef5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62c308:	e3500000 	cmp	r0, #0	; 0x0
  62c30c:	caffff11 	bgt	62bf58 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x26c>
  62c310:	e1a00006 	mov	r0, r6
  62c314:	e28d103c 	add	r1, sp, #60	; 0x3c
  62c318:	eb190715 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  62c31c:	eaffff0d 	b	62bf58 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x26c>
  62c320:	e2880008 	add	r0, r8, #8	; 0x8
  62c324:	e3e01000 	mvn	r1, #0	; 0x0
  62c328:	eb195eec 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62c32c:	e3500000 	cmp	r0, #0	; 0x0
  62c330:	cafffe9e 	bgt	62bdb0 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0xc4>
  62c334:	e1a00008 	mov	r0, r8
  62c338:	ebf5806f 	bl	38c4fc <_Z10GlitchFreePv>
  62c33c:	eafffe9b 	b	62bdb0 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0xc4>
  62c340:	e2860008 	add	r0, r6, #8	; 0x8
  62c344:	e3e01000 	mvn	r1, #0	; 0x0
  62c348:	eb195ee4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62c34c:	e3500000 	cmp	r0, #0	; 0x0
  62c350:	caffff08 	bgt	62bf78 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x28c>
  62c354:	e1a00006 	mov	r0, r6
  62c358:	e28d1034 	add	r1, sp, #52	; 0x34
  62c35c:	eb190704 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  62c360:	eaffff04 	b	62bf78 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x28c>
  62c364:	e2860008 	add	r0, r6, #8	; 0x8
  62c368:	e3e01000 	mvn	r1, #0	; 0x0
  62c36c:	eb195edb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  62c370:	e3500000 	cmp	r0, #0	; 0x0
  62c374:	cafffefb 	bgt	62bf68 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x27c>
  62c378:	e1a00006 	mov	r0, r6
  62c37c:	e28d1038 	add	r1, sp, #56	; 0x38
  62c380:	eb1906fb 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  62c384:	eafffef7 	b	62bf68 <_ZN10VehicleTabC2EP7VehiclePKcS3_+0x27c>
  62c388:	008597a4 	.word	0x008597a4
  62c38c:	00004038 	.word	0x00004038
  62c390:	000047e0 	.word	0x000047e0
  62c394:	00004b4c 	.word	0x00004b4c
  62c398:	00002ba4 	.word	0x00002ba4
  62c39c:	00738350 	.word	0x00738350
  62c3a0:	00002a74 	.word	0x00002a74
  62c3a4:	00702a60 	.word	0x00702a60
  62c3a8:	007297a4 	.word	0x007297a4
  62c3ac:	007297ec 	.word	0x007297ec
  62c3b0:	00729794 	.word	0x00729794
  62c3b4:	00729780 	.word	0x00729780
  62c3b8:	00722bd4 	.word	0x00722bd4
  62c3bc:	00729748 	.word	0x00729748
  62c3c0:	0072973c 	.word	0x0072973c
  62c3c4:	00729738 	.word	0x00729738
  62c3c8:	00729734 	.word	0x00729734
  62c3cc:	00729690 	.word	0x00729690
  62c3d0:	007229b4 	.word	0x007229b4
  62c3d4:	00729674 	.word	0x00729674
  62c3d8:	00722e48 	.word	0x00722e48
  62c3dc:	00729674 	.word	0x00729674
  62c3e0:	00729624 	.word	0x00729624
  62c3e4:	0072961c 	.word	0x0072961c
  62c3e8:	00722c00 	.word	0x00722c00
  62c3ec:	007295f8 	.word	0x007295f8
  62c3f0:	007295f8 	.word	0x007295f8
  62c3f4:	007295f4 	.word	0x007295f4
  62c3f8:	007295f4 	.word	0x007295f4
  62c3fc:	007295e8 	.word	0x007295e8
  62c400:	007229fc 	.word	0x007229fc
  62c404:	006ff6b4 	.word	0x006ff6b4
  62c408:	007229e0 	.word	0x007229e0
  62c40c:	0071bc18 	.word	0x0071bc18
  62c410:	00729398 	.word	0x00729398
  62c414:	007293d4 	.word	0x007293d4
  62c418:	007293e0 	.word	0x007293e0
  62c41c:	000027b0 	.word	0x000027b0
  62c420:	0072937c 	.word	0x0072937c
  62c424:	00722f54 	.word	0x00722f54
  62c428:	00003960 	.word	0x00003960
  62c42c:	00729368 	.word	0x00729368
  62c430:	00002810 	.word	0x00002810
  62c434:	00729360 	.word	0x00729360
  62c438:	007293b8 	.word	0x007293b8
  62c43c:	007293a4 	.word	0x007293a4
  62c440:	000043c0 	.word	0x000043c0
  62c444:	0072934c 	.word	0x0072934c
  62c448:	000042f8 	.word	0x000042f8
  62c44c:	00729344 	.word	0x00729344
  62c450:	00729344 	.word	0x00729344
  62c454:	00000fd8 	.word	0x00000fd8
  62c458:	00717e6c 	.word	0x00717e6c
  62c45c:	00002098 	.word	0x00002098
  62c460:	00722748 	.word	0x00722748
  62c464:	00003354 	.word	0x00003354
  62c468:	00735690 	.word	0x00735690
  62c46c:	00002528 	.word	0x00002528
  62c470:	00003680 	.word	0x00003680
  62c474:	000010e8 	.word	0x000010e8

/* _ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb
 * SSegmentExt::CreateWallCollisionsList(glitch::scene::ISceneNode*, glitch::scene::IMesh*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16571
 * Address: 0x0052bdf4  Size: 0x1a90
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16571
 * Status: analysis listing
 */

0052bdf4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb>:
  52bdf4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  52bdf8:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  52bdfc:	e1a09000 	mov	r9, r0
  52be00:	ed9f8a8d 	flds	s16, [pc, #564]
  52be04:	e24ddf43 	sub	sp, sp, #268	; 0x10c
  52be08:	e1a00002 	mov	r0, r2
  52be0c:	e1a08002 	mov	r8, r2
  52be10:	e5922000 	ldr	r2, [r2]
  52be14:	e1a0a001 	mov	sl, r1
  52be18:	e1a05003 	mov	r5, r3
  52be1c:	e1a0e00f 	mov	lr, pc
  52be20:	e592f010 	ldr	pc, [r2, #16]
  52be24:	e3a04000 	mov	r4, #0	; 0x0
  52be28:	e59a3000 	ldr	r3, [sl]
  52be2c:	e59fb210 	ldr	fp, [pc, #528]	; 52c044 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x250>
  52be30:	e08fb00b 	add	fp, pc, fp
  52be34:	e1a06000 	mov	r6, r0
  52be38:	e1a0000a 	mov	r0, sl
  52be3c:	e1a0e00f 	mov	lr, pc
  52be40:	e593f050 	ldr	pc, [r3, #80]
  52be44:	e3a02041 	mov	r2, #65	; 0x41
  52be48:	e5cd4090 	strb	r4, [sp, #144]
  52be4c:	e1a01000 	mov	r1, r0
  52be50:	e28d0050 	add	r0, sp, #80	; 0x50
  52be54:	ebf91456 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  52be58:	ed9d7a21 	flds	s14, [sp, #132]
  52be5c:	eddd6a20 	flds	s13, [sp, #128]
  52be60:	eddf7a76 	flds	s15, [pc, #472]
  52be64:	ee877a27 	fdivs	s14, s14, s15
  52be68:	e59f11d8 	ldr	r1, [pc, #472]	; 52c048 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x254>
  52be6c:	e5cd4090 	strb	r4, [sp, #144]
  52be70:	e3a03001 	mov	r3, #1	; 0x1
  52be74:	e599c01c 	ldr	ip, [r9, #28]
  52be78:	e3a00014 	mov	r0, #20	; 0x14
  52be7c:	e08f1001 	add	r1, pc, r1
  52be80:	e3a02052 	mov	r2, #82	; 0x52
  52be84:	eec67aa7 	fdivs	s15, s13, s15
  52be88:	ed8c7a02 	fsts	s14, [ip, #8]
  52be8c:	edcc7a01 	fsts	s15, [ip, #4]
  52be90:	e599c01c 	ldr	ip, [r9, #28]
  52be94:	ed8c8a03 	fsts	s16, [ip, #12]
  52be98:	ebf98103 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52be9c:	e3560001 	cmp	r6, #1	; 0x1
  52bea0:	ed808a02 	fsts	s16, [r0, #8]
  52bea4:	ed808a01 	fsts	s16, [r0, #4]
  52bea8:	e5804000 	str	r4, [r0]
  52beac:	e580400c 	str	r4, [r0, #12]
  52beb0:	e5804010 	str	r4, [r0, #16]
  52beb4:	e599301c 	ldr	r3, [r9, #28]
  52beb8:	e583002c 	str	r0, [r3, #44]
  52bebc:	ca0005ee 	bgt	52d67c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1888>
  52bec0:	e3550000 	cmp	r5, #0	; 0x0
  52bec4:	1a000472 	bne	52d094 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x12a0>
  52bec8:	e3560001 	cmp	r6, #1	; 0x1
  52becc:	e58d50dc 	str	r5, [sp, #220]
  52bed0:	e58d50e0 	str	r5, [sp, #224]
  52bed4:	e58d50e4 	str	r5, [sp, #228]
  52bed8:	1a00042b 	bne	52cf8c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1198>
  52bedc:	e1a02005 	mov	r2, r5
  52bee0:	e5983000 	ldr	r3, [r8]
  52bee4:	e28d0f41 	add	r0, sp, #260	; 0x104
  52bee8:	e1a01008 	mov	r1, r8
  52beec:	e1a0e00f 	mov	lr, pc
  52bef0:	e593f014 	ldr	pc, [r3, #20]
  52bef4:	e59d4104 	ldr	r4, [sp, #260]
  52bef8:	e3540000 	cmp	r4, #0	; 0x0
  52befc:	0a000656 	beq	52d85c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1a68>
  52bf00:	e5942014 	ldr	r2, [r4, #20]
  52bf04:	e2840004 	add	r0, r4, #4	; 0x4
  52bf08:	e3a01001 	mov	r1, #1	; 0x1
  52bf0c:	e58d203c 	str	r2, [sp, #60]
  52bf10:	ebf96b58 	bl	386c78 <__aeabi_uwrite8+0x648>
  52bf14:	e3500000 	cmp	r0, #0	; 0x0
  52bf18:	0a000646 	beq	52d838 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1a44>
  52bf1c:	e5983000 	ldr	r3, [r8]
  52bf20:	e28d0c01 	add	r0, sp, #256	; 0x100
  52bf24:	e1a01008 	mov	r1, r8
  52bf28:	e3a02000 	mov	r2, #0	; 0x0
  52bf2c:	e1a0e00f 	mov	lr, pc
  52bf30:	e593f014 	ldr	pc, [r3, #20]
  52bf34:	e59d4100 	ldr	r4, [sp, #256]
  52bf38:	e3540000 	cmp	r4, #0	; 0x0
  52bf3c:	0a000633 	beq	52d810 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1a1c>
  52bf40:	e594300c 	ldr	r3, [r4, #12]
  52bf44:	e58d4038 	str	r4, [sp, #56]
  52bf48:	e3530000 	cmp	r3, #0	; 0x0
  52bf4c:	0a000626 	beq	52d7ec <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x19f8>
  52bf50:	e594000c 	ldr	r0, [r4, #12]
  52bf54:	e3a01001 	mov	r1, #1	; 0x1
  52bf58:	eb08544c 	bl	741090 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  52bf5c:	e5943010 	ldr	r3, [r4, #16]
  52bf60:	e59d4100 	ldr	r4, [sp, #256]
  52bf64:	e3540000 	cmp	r4, #0	; 0x0
  52bf68:	e0803003 	add	r3, r0, r3
  52bf6c:	e58d3034 	str	r3, [sp, #52]
  52bf70:	0a000613 	beq	52d7c4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x19d0>
  52bf74:	e5943008 	ldr	r3, [r4, #8]
  52bf78:	e3530000 	cmp	r3, #0	; 0x0
  52bf7c:	e58d302c 	str	r3, [sp, #44]
  52bf80:	0a000604 	beq	52d798 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x19a4>
  52bf84:	e59d402c 	ldr	r4, [sp, #44]
  52bf88:	e2845014 	add	r5, r4, #20	; 0x14
  52bf8c:	e5943014 	ldr	r3, [r4, #20]
  52bf90:	e58d5030 	str	r5, [sp, #48]
  52bf94:	e3530000 	cmp	r3, #0	; 0x0
  52bf98:	0a0005f5 	beq	52d774 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1980>
  52bf9c:	e59dc02c 	ldr	ip, [sp, #44]
  52bfa0:	e3a01001 	mov	r1, #1	; 0x1
  52bfa4:	ed9f8a24 	flds	s16, [pc, #144]
  52bfa8:	e59c0014 	ldr	r0, [ip, #20]
  52bfac:	eb085437 	bl	741090 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  52bfb0:	e59d2030 	ldr	r2, [sp, #48]
  52bfb4:	e5923004 	ldr	r3, [r2, #4]
  52bfb8:	e59f208c 	ldr	r2, [pc, #140]	; 52c04c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x258>
  52bfbc:	e58d9020 	str	r9, [sp, #32]
  52bfc0:	e08f2002 	add	r2, pc, r2
  52bfc4:	e58d2040 	str	r2, [sp, #64]
  52bfc8:	e59f2080 	ldr	r2, [pc, #128]	; 52c050 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x25c>
  52bfcc:	e58da01c 	str	sl, [sp, #28]
  52bfd0:	e08f2002 	add	r2, pc, r2
  52bfd4:	e58d2044 	str	r2, [sp, #68]
  52bfd8:	e3a02000 	mov	r2, #0	; 0x0
  52bfdc:	e58d20fc 	str	r2, [sp, #252]
  52bfe0:	e59f206c 	ldr	r2, [pc, #108]	; 52c054 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x260>
  52bfe4:	e58d8028 	str	r8, [sp, #40]
  52bfe8:	e08f2002 	add	r2, pc, r2
  52bfec:	e58d2048 	str	r2, [sp, #72]
  52bff0:	e59f2060 	ldr	r2, [pc, #96]	; 52c058 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x264>
  52bff4:	e08f2002 	add	r2, pc, r2
  52bff8:	e58d204c 	str	r2, [sp, #76]
  52bffc:	e0803003 	add	r3, r0, r3
  52c000:	e58d3024 	str	r3, [sp, #36]
  52c004:	e59d10fc 	ldr	r1, [sp, #252]
  52c008:	e59d003c 	ldr	r0, [sp, #60]
  52c00c:	e1500001 	cmp	r0, r1
  52c010:	da0003bf 	ble	52cf14 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1120>
  52c014:	e59d00dc 	ldr	r0, [sp, #220]
  52c018:	e59dc0e0 	ldr	ip, [sp, #224]
  52c01c:	e060c00c 	rsb	ip, r0, ip
  52c020:	e1b0c14c 	asrs	ip, ip, #2
  52c024:	0a00002e 	beq	52c0e4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2f0>
  52c028:	e5903000 	ldr	r3, [r0]
  52c02c:	e1510003 	cmp	r1, r3
  52c030:	13a03000 	movne	r3, #0	; 0x0
  52c034:	1a000027 	bne	52c0d8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2e4>
  52c038:	ea000312 	b	52cc88 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe94>
  52c03c:	00000000 	.word	0x00000000
  52c040:	42c80000 	.word	0x42c80000
  52c044:	00959674 	.word	0x00959674
  52c048:	0081a094 	.word	0x0081a094
  52c04c:	007fddd4 	.word	0x007fddd4
  52c050:	0081b478 	.word	0x0081b478
  52c054:	007fdde8 	.word	0x007fdde8
  52c058:	007fdda0 	.word	0x007fdda0
  52c05c:	007fdab0 	.word	0x007fdab0
  52c060:	0081b1b4 	.word	0x0081b1b4
  52c064:	007fdae4 	.word	0x007fdae4
  52c068:	007fcfa0 	.word	0x007fcfa0
  52c06c:	0081a650 	.word	0x0081a650
  52c070:	007fcfd4 	.word	0x007fcfd4
  52c074:	007fcf78 	.word	0x007fcf78
  52c078:	0081a67c 	.word	0x0081a67c
  52c07c:	007fcfac 	.word	0x007fcfac
  52c080:	007fcf50 	.word	0x007fcf50
  52c084:	0081a600 	.word	0x0081a600
  52c088:	007fcf84 	.word	0x007fcf84
  52c08c:	007fcf28 	.word	0x007fcf28
  52c090:	0081a684 	.word	0x0081a684
  52c094:	007fcf5c 	.word	0x007fcf5c
  52c098:	007fcf00 	.word	0x007fcf00
  52c09c:	0081a604 	.word	0x0081a604
  52c0a0:	007fcf34 	.word	0x007fcf34
  52c0a4:	0081a578 	.word	0x0081a578
  52c0a8:	007fcefc 	.word	0x007fcefc
  52c0ac:	007fcdd4 	.word	0x007fcdd4
  52c0b0:	0081a4d8 	.word	0x0081a4d8
  52c0b4:	007fce08 	.word	0x007fce08
  52c0b8:	00818f74 	.word	0x00818f74
  52c0bc:	007fcd38 	.word	0x007fcd38
  52c0c0:	0081a3e8 	.word	0x0081a3e8
  52c0c4:	007fcd6c 	.word	0x007fcd6c
  52c0c8:	007fcd14 	.word	0x007fcd14
  52c0cc:	e7902103 	ldr	r2, [r0, r3, lsl #2]
  52c0d0:	e1510002 	cmp	r1, r2
  52c0d4:	0a0002eb 	beq	52cc88 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe94>
  52c0d8:	e2833001 	add	r3, r3, #1	; 0x1
  52c0dc:	e153000c 	cmp	r3, ip
  52c0e0:	1afffff9 	bne	52c0cc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2d8>
  52c0e4:	e59d3034 	ldr	r3, [sp, #52]
  52c0e8:	eddd1a18 	flds	s3, [sp, #96]
  52c0ec:	e59d4034 	ldr	r4, [sp, #52]
  52c0f0:	ed9d2a14 	flds	s4, [sp, #80]
  52c0f4:	e59d5030 	ldr	r5, [sp, #48]
  52c0f8:	e0832081 	add	r2, r3, r1, lsl #1
  52c0fc:	e1a03081 	lsl	r3, r1, #1
  52c100:	eddd2a1c 	flds	s5, [sp, #112]
  52c104:	e1d2c0b2 	ldrh	ip, [r2, #2]
  52c108:	ed9d3a20 	flds	s6, [sp, #128]
  52c10c:	e19430b3 	ldrh	r3, [r4, r3]
  52c110:	eddd3a19 	flds	s7, [sp, #100]
  52c114:	e1d2e0b4 	ldrh	lr, [r2, #4]
  52c118:	ed8d8a34 	fsts	s16, [sp, #208]
  52c11c:	ed8d8a35 	fsts	s16, [sp, #212]
  52c120:	ed8d8a36 	fsts	s16, [sp, #216]
  52c124:	ed8d8a31 	fsts	s16, [sp, #196]
  52c128:	ed8d8a32 	fsts	s16, [sp, #200]
  52c12c:	ed8d8a33 	fsts	s16, [sp, #204]
  52c130:	ed8d8a2e 	fsts	s16, [sp, #184]
  52c134:	ed8d8a2f 	fsts	s16, [sp, #188]
  52c138:	ed8d8a30 	fsts	s16, [sp, #192]
  52c13c:	e1d540be 	ldrh	r4, [r5, #14]
  52c140:	ed9d4a15 	flds	s8, [sp, #84]
  52c144:	e59d5024 	ldr	r5, [sp, #36]
  52c148:	eddd4a1d 	flds	s9, [sp, #116]
  52c14c:	ed9d5a21 	flds	s10, [sp, #132]
  52c150:	eddd5a1a 	flds	s11, [sp, #104]
  52c154:	e0040394 	mul	r4, r4, r3
  52c158:	ed9d6a16 	flds	s12, [sp, #88]
  52c15c:	eddd6a1e 	flds	s13, [sp, #120]
  52c160:	ed9d7a22 	flds	s14, [sp, #136]
  52c164:	e59d1028 	ldr	r1, [sp, #40]
  52c168:	e28d00f8 	add	r0, sp, #248	; 0xf8
  52c16c:	e3a02000 	mov	r2, #0	; 0x0
  52c170:	e0853004 	add	r3, r5, r4
  52c174:	edd37a01 	flds	s15, [r3, #4]
  52c178:	ee617aa7 	fmuls	s15, s3, s15
  52c17c:	edd30a00 	flds	s1, [r3]
  52c180:	ed931a02 	flds	s2, [r3, #8]
  52c184:	ee427a20 	fmacs	s15, s4, s1
  52c188:	ee427a81 	fmacs	s15, s5, s2
  52c18c:	ee777a83 	fadds	s15, s15, s6
  52c190:	edcd7a34 	fsts	s15, [sp, #208]
  52c194:	edd37a01 	flds	s15, [r3, #4]
  52c198:	ee637aa7 	fmuls	s15, s7, s15
  52c19c:	edd30a00 	flds	s1, [r3]
  52c1a0:	ed931a02 	flds	s2, [r3, #8]
  52c1a4:	e59d5024 	ldr	r5, [sp, #36]
  52c1a8:	ee447a20 	fmacs	s15, s8, s1
  52c1ac:	ee447a81 	fmacs	s15, s9, s2
  52c1b0:	ee777a85 	fadds	s15, s15, s10
  52c1b4:	edcd7a35 	fsts	s15, [sp, #212]
  52c1b8:	edd37a01 	flds	s15, [r3, #4]
  52c1bc:	ee657aa7 	fmuls	s15, s11, s15
  52c1c0:	edd30a00 	flds	s1, [r3]
  52c1c4:	ed931a02 	flds	s2, [r3, #8]
  52c1c8:	e59d3030 	ldr	r3, [sp, #48]
  52c1cc:	ee467a20 	fmacs	s15, s12, s1
  52c1d0:	ee467a81 	fmacs	s15, s13, s2
  52c1d4:	ee777a87 	fadds	s15, s15, s14
  52c1d8:	edcd7a36 	fsts	s15, [sp, #216]
  52c1dc:	e1d340be 	ldrh	r4, [r3, #14]
  52c1e0:	e5913000 	ldr	r3, [r1]
  52c1e4:	e0040c94 	mul	r4, r4, ip
  52c1e8:	e085c004 	add	ip, r5, r4
  52c1ec:	eddc7a01 	flds	s15, [ip, #4]
  52c1f0:	ee617aa7 	fmuls	s15, s3, s15
  52c1f4:	eddc0a00 	flds	s1, [ip]
  52c1f8:	ed9c1a02 	flds	s2, [ip, #8]
  52c1fc:	e59d4030 	ldr	r4, [sp, #48]
  52c200:	e59d5024 	ldr	r5, [sp, #36]
  52c204:	ee427a20 	fmacs	s15, s4, s1
  52c208:	ee427a81 	fmacs	s15, s5, s2
  52c20c:	ee737a27 	fadds	s15, s6, s15
  52c210:	edcd7a31 	fsts	s15, [sp, #196]
  52c214:	eddc7a01 	flds	s15, [ip, #4]
  52c218:	ee637aa7 	fmuls	s15, s7, s15
  52c21c:	eddc0a00 	flds	s1, [ip]
  52c220:	ed9c1a02 	flds	s2, [ip, #8]
  52c224:	ee447a20 	fmacs	s15, s8, s1
  52c228:	ee447a81 	fmacs	s15, s9, s2
  52c22c:	ee757a27 	fadds	s15, s10, s15
  52c230:	edcd7a32 	fsts	s15, [sp, #200]
  52c234:	eddc7a01 	flds	s15, [ip, #4]
  52c238:	ee657aa7 	fmuls	s15, s11, s15
  52c23c:	eddc0a00 	flds	s1, [ip]
  52c240:	ed9c1a02 	flds	s2, [ip, #8]
  52c244:	ee467a20 	fmacs	s15, s12, s1
  52c248:	ee467a81 	fmacs	s15, s13, s2
  52c24c:	ee777a27 	fadds	s15, s14, s15
  52c250:	edcd7a33 	fsts	s15, [sp, #204]
  52c254:	e1d4c0be 	ldrh	ip, [r4, #14]
  52c258:	e00e0e9c 	mul	lr, ip, lr
  52c25c:	e085c00e 	add	ip, r5, lr
  52c260:	eddc7a01 	flds	s15, [ip, #4]
  52c264:	ee617aa7 	fmuls	s15, s3, s15
  52c268:	ed9c1a00 	flds	s2, [ip]
  52c26c:	eddc1a02 	flds	s3, [ip, #8]
  52c270:	ee427a01 	fmacs	s15, s4, s2
  52c274:	ee427aa1 	fmacs	s15, s5, s3
  52c278:	ee737a27 	fadds	s15, s6, s15
  52c27c:	edcd7a2e 	fsts	s15, [sp, #184]
  52c280:	eddc7a01 	flds	s15, [ip, #4]
  52c284:	ee637aa7 	fmuls	s15, s7, s15
  52c288:	ed9c3a00 	flds	s6, [ip]
  52c28c:	eddc3a02 	flds	s7, [ip, #8]
  52c290:	ee447a03 	fmacs	s15, s8, s6
  52c294:	ee447aa3 	fmacs	s15, s9, s7
  52c298:	ee757a27 	fadds	s15, s10, s15
  52c29c:	edcd7a2f 	fsts	s15, [sp, #188]
  52c2a0:	eddc7a01 	flds	s15, [ip, #4]
  52c2a4:	ee657aa7 	fmuls	s15, s11, s15
  52c2a8:	ed9c5a00 	flds	s10, [ip]
  52c2ac:	eddc5a02 	flds	s11, [ip, #8]
  52c2b0:	ee467a05 	fmacs	s15, s12, s10
  52c2b4:	ee467aa5 	fmacs	s15, s13, s11
  52c2b8:	ee777a27 	fadds	s15, s14, s15
  52c2bc:	edcd7a30 	fsts	s15, [sp, #192]
  52c2c0:	e1a0e00f 	mov	lr, pc
  52c2c4:	e593f014 	ldr	pc, [r3, #20]
  52c2c8:	e59d40f8 	ldr	r4, [sp, #248]
  52c2cc:	e3540000 	cmp	r4, #0	; 0x0
  52c2d0:	1a000008 	bne	52c2f8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x504>
  52c2d4:	e51f0280 	ldr	r0, [pc, #-640]	; 52c05c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x268>
  52c2d8:	e3a010a6 	mov	r1, #166	; 0xa6
  52c2dc:	e51f2284 	ldr	r2, [pc, #-644]	; 52c060 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x26c>
  52c2e0:	e51f3284 	ldr	r3, [pc, #-644]	; 52c064 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x270>
  52c2e4:	e08f0000 	add	r0, pc, r0
  52c2e8:	e08f2002 	add	r2, pc, r2
  52c2ec:	e08f3003 	add	r3, pc, r3
  52c2f0:	ebf91422 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52c2f4:	e59d40f8 	ldr	r4, [sp, #248]
  52c2f8:	e2840004 	add	r0, r4, #4	; 0x4
  52c2fc:	e3a01001 	mov	r1, #1	; 0x1
  52c300:	e5947014 	ldr	r7, [r4, #20]
  52c304:	ebf96a5b 	bl	386c78 <__aeabi_uwrite8+0x648>
  52c308:	e3500000 	cmp	r0, #0	; 0x0
  52c30c:	0a0002ab 	beq	52cdc0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xfcc>
  52c310:	e59d4028 	ldr	r4, [sp, #40]
  52c314:	e28d00ec 	add	r0, sp, #236	; 0xec
  52c318:	e3a02000 	mov	r2, #0	; 0x0
  52c31c:	e1a01004 	mov	r1, r4
  52c320:	e5943000 	ldr	r3, [r4]
  52c324:	e1a0e00f 	mov	lr, pc
  52c328:	e593f014 	ldr	pc, [r3, #20]
  52c32c:	e59d80ec 	ldr	r8, [sp, #236]
  52c330:	e3580000 	cmp	r8, #0	; 0x0
  52c334:	0a0002b4 	beq	52ce0c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1018>
  52c338:	e598000c 	ldr	r0, [r8, #12]
  52c33c:	e3500000 	cmp	r0, #0	; 0x0
  52c340:	0a0002a7 	beq	52cde4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xff0>
  52c344:	e3a01001 	mov	r1, #1	; 0x1
  52c348:	eb085350 	bl	741090 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  52c34c:	e59d50ec 	ldr	r5, [sp, #236]
  52c350:	e5986010 	ldr	r6, [r8, #16]
  52c354:	e3550000 	cmp	r5, #0	; 0x0
  52c358:	e0806006 	add	r6, r0, r6
  52c35c:	0a0002c8 	beq	52ce84 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1090>
  52c360:	e5954008 	ldr	r4, [r5, #8]
  52c364:	e3540000 	cmp	r4, #0	; 0x0
  52c368:	0a0002bb 	beq	52ce5c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1068>
  52c36c:	e5940014 	ldr	r0, [r4, #20]
  52c370:	e2845014 	add	r5, r4, #20	; 0x14
  52c374:	e3500000 	cmp	r0, #0	; 0x0
  52c378:	0a0002ad 	beq	52ce34 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1040>
  52c37c:	e3a01001 	mov	r1, #1	; 0x1
  52c380:	eb085342 	bl	741090 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  52c384:	e59d30fc 	ldr	r3, [sp, #252]
  52c388:	e5954004 	ldr	r4, [r5, #4]
  52c38c:	e1570003 	cmp	r7, r3
  52c390:	e58d30e8 	str	r3, [sp, #232]
  52c394:	e0804004 	add	r4, r0, r4
  52c398:	da000217 	ble	52cbfc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe08>
  52c39c:	e28da094 	add	sl, sp, #148	; 0x94
  52c3a0:	e28d90ac 	add	r9, sp, #172	; 0xac
  52c3a4:	e28db0a0 	add	fp, sp, #160	; 0xa0
  52c3a8:	e28d00b8 	add	r0, sp, #184	; 0xb8
  52c3ac:	e28d20d0 	add	r2, sp, #208	; 0xd0
  52c3b0:	e28dc0c4 	add	ip, sp, #196	; 0xc4
  52c3b4:	e58d0010 	str	r0, [sp, #16]
  52c3b8:	e58d2014 	str	r2, [sp, #20]
  52c3bc:	e58dc018 	str	ip, [sp, #24]
  52c3c0:	e59d00dc 	ldr	r0, [sp, #220]
  52c3c4:	e59dc0e0 	ldr	ip, [sp, #224]
  52c3c8:	e060c00c 	rsb	ip, r0, ip
  52c3cc:	e1b0c14c 	asrs	ip, ip, #2
  52c3d0:	0a00000a 	beq	52c400 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x60c>
  52c3d4:	e5902000 	ldr	r2, [r0]
  52c3d8:	e1530002 	cmp	r3, r2
  52c3dc:	13a02000 	movne	r2, #0	; 0x0
  52c3e0:	1a000003 	bne	52c3f4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x600>
  52c3e4:	ea000200 	b	52cbec <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xdf8>
  52c3e8:	e7901102 	ldr	r1, [r0, r2, lsl #2]
  52c3ec:	e1530001 	cmp	r3, r1
  52c3f0:	0a0001fd 	beq	52cbec <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xdf8>
  52c3f4:	e2822001 	add	r2, r2, #1	; 0x1
  52c3f8:	e152000c 	cmp	r2, ip
  52c3fc:	1afffff9 	bne	52c3e8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x5f4>
  52c400:	e0861083 	add	r1, r6, r3, lsl #1
  52c404:	e1a02083 	lsl	r2, r3, #1
  52c408:	eddd6a18 	flds	s13, [sp, #96]
  52c40c:	ed9d1a14 	flds	s2, [sp, #80]
  52c410:	e1d100b2 	ldrh	r0, [r1, #2]
  52c414:	eddd1a1c 	flds	s3, [sp, #112]
  52c418:	e19620b2 	ldrh	r2, [r6, r2]
  52c41c:	ed9d2a20 	flds	s4, [sp, #128]
  52c420:	e1d110b4 	ldrh	r1, [r1, #4]
  52c424:	ed8d8a2b 	fsts	s16, [sp, #172]
  52c428:	ed8d8a2c 	fsts	s16, [sp, #176]
  52c42c:	ed8d8a2d 	fsts	s16, [sp, #180]
  52c430:	ed8d8a28 	fsts	s16, [sp, #160]
  52c434:	ed8d8a29 	fsts	s16, [sp, #164]
  52c438:	ed8d8a2a 	fsts	s16, [sp, #168]
  52c43c:	ed8d8a25 	fsts	s16, [sp, #148]
  52c440:	ed8d8a26 	fsts	s16, [sp, #152]
  52c444:	ed8d8a27 	fsts	s16, [sp, #156]
  52c448:	e1d530be 	ldrh	r3, [r5, #14]
  52c44c:	ed9d7a19 	flds	s14, [sp, #100]
  52c450:	eddd2a15 	flds	s5, [sp, #84]
  52c454:	ed9d3a1d 	flds	s6, [sp, #116]
  52c458:	eddd3a21 	flds	s7, [sp, #132]
  52c45c:	ed9d4a16 	flds	s8, [sp, #88]
  52c460:	e0020293 	mul	r2, r3, r2
  52c464:	eddd4a1e 	flds	s9, [sp, #120]
  52c468:	ed9d5a22 	flds	s10, [sp, #136]
  52c46c:	e0843002 	add	r3, r4, r2
  52c470:	edd37a01 	flds	s15, [r3, #4]
  52c474:	ee266aa7 	fmuls	s12, s13, s15
  52c478:	edd30a00 	flds	s1, [r3]
  52c47c:	edd35a02 	flds	s11, [r3, #8]
  52c480:	eddd7a1a 	flds	s15, [sp, #104]
  52c484:	ee016a20 	fmacs	s12, s2, s1
  52c488:	ee016aa5 	fmacs	s12, s3, s11
  52c48c:	ee769a02 	fadds	s19, s12, s4
  52c490:	edcd9a2b 	fsts	s19, [sp, #172]
  52c494:	ed936a01 	flds	s12, [r3, #4]
  52c498:	ee276a06 	fmuls	s12, s14, s12
  52c49c:	edd30a00 	flds	s1, [r3]
  52c4a0:	edd35a02 	flds	s11, [r3, #8]
  52c4a4:	ee026aa0 	fmacs	s12, s5, s1
  52c4a8:	ee036a25 	fmacs	s12, s6, s11
  52c4ac:	ee768a23 	fadds	s17, s12, s7
  52c4b0:	edcd8a2c 	fsts	s17, [sp, #176]
  52c4b4:	ed936a01 	flds	s12, [r3, #4]
  52c4b8:	ee276a86 	fmuls	s12, s15, s12
  52c4bc:	edd30a00 	flds	s1, [r3]
  52c4c0:	edd35a02 	flds	s11, [r3, #8]
  52c4c4:	ee046a20 	fmacs	s12, s8, s1
  52c4c8:	ee046aa5 	fmacs	s12, s9, s11
  52c4cc:	ee369a05 	fadds	s18, s12, s10
  52c4d0:	ed8d9a2d 	fsts	s18, [sp, #180]
  52c4d4:	e1d530be 	ldrh	r3, [r5, #14]
  52c4d8:	e0000093 	mul	r0, r3, r0
  52c4dc:	e0843000 	add	r3, r4, r0
  52c4e0:	ed936a01 	flds	s12, [r3, #4]
  52c4e4:	ee266a86 	fmuls	s12, s13, s12
  52c4e8:	edd30a00 	flds	s1, [r3]
  52c4ec:	edd35a02 	flds	s11, [r3, #8]
  52c4f0:	ee016a20 	fmacs	s12, s2, s1
  52c4f4:	ee016aa5 	fmacs	s12, s3, s11
  52c4f8:	ee725a06 	fadds	s11, s4, s12
  52c4fc:	edcd5a28 	fsts	s11, [sp, #160]
  52c500:	ed936a01 	flds	s12, [r3, #4]
  52c504:	ee276a06 	fmuls	s12, s14, s12
  52c508:	ed930a00 	flds	s0, [r3]
  52c50c:	edd30a02 	flds	s1, [r3, #8]
  52c510:	ee026a80 	fmacs	s12, s5, s0
  52c514:	ee036a20 	fmacs	s12, s6, s1
  52c518:	ee730a86 	fadds	s1, s7, s12
  52c51c:	edcd0a29 	fsts	s1, [sp, #164]
  52c520:	ed936a01 	flds	s12, [r3, #4]
  52c524:	ee276a86 	fmuls	s12, s15, s12
  52c528:	ed93aa00 	flds	s20, [r3]
  52c52c:	ed930a02 	flds	s0, [r3, #8]
  52c530:	ee046a0a 	fmacs	s12, s8, s20
  52c534:	ee046a80 	fmacs	s12, s9, s0
  52c538:	ee350a06 	fadds	s0, s10, s12
  52c53c:	ed9d6a34 	flds	s12, [sp, #208]
  52c540:	ed8d0a2a 	fsts	s0, [sp, #168]
  52c544:	e1d530be 	ldrh	r3, [r5, #14]
  52c548:	eeb46a65 	fcmps	s12, s11
  52c54c:	e0010193 	mul	r1, r3, r1
  52c550:	eef1fa10 	fmstat
  52c554:	e0843001 	add	r3, r4, r1
  52c558:	ed936a01 	flds	s12, [r3, #4]
  52c55c:	ee666a86 	fmuls	s13, s13, s12
  52c560:	ed93aa00 	flds	s20, [r3]
  52c564:	ed936a02 	flds	s12, [r3, #8]
  52c568:	ee416a0a 	fmacs	s13, s2, s20
  52c56c:	ee416a86 	fmacs	s13, s3, s12
  52c570:	ee726a26 	fadds	s13, s4, s13
  52c574:	edcd6a25 	fsts	s13, [sp, #148]
  52c578:	edd36a01 	flds	s13, [r3, #4]
  52c57c:	ee277a26 	fmuls	s14, s14, s13
  52c580:	ed936a00 	flds	s12, [r3]
  52c584:	edd36a02 	flds	s13, [r3, #8]
  52c588:	ee027a86 	fmacs	s14, s5, s12
  52c58c:	ee037a26 	fmacs	s14, s6, s13
  52c590:	ee337a87 	fadds	s14, s7, s14
  52c594:	ed8d7a26 	fsts	s14, [sp, #152]
  52c598:	ed937a01 	flds	s14, [r3, #4]
  52c59c:	ee677a87 	fmuls	s15, s15, s14
  52c5a0:	edd36a00 	flds	s13, [r3]
  52c5a4:	ed937a02 	flds	s14, [r3, #8]
  52c5a8:	ee447a26 	fmacs	s15, s8, s13
  52c5ac:	ee447a87 	fmacs	s15, s9, s14
  52c5b0:	ee757a27 	fadds	s15, s10, s15
  52c5b4:	edcd7a27 	fsts	s15, [sp, #156]
  52c5b8:	1a0001c6 	bne	52ccd8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xee4>
  52c5bc:	eddd7a35 	flds	s15, [sp, #212]
  52c5c0:	eef47a60 	fcmps	s15, s1
  52c5c4:	eef1fa10 	fmstat
  52c5c8:	1a0001c2 	bne	52ccd8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xee4>
  52c5cc:	eddd7a36 	flds	s15, [sp, #216]
  52c5d0:	eef47a40 	fcmps	s15, s0
  52c5d4:	eef1fa10 	fmstat
  52c5d8:	1a0001be 	bne	52ccd8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xee4>
  52c5dc:	eddd7a31 	flds	s15, [sp, #196]
  52c5e0:	eef47a69 	fcmps	s15, s19
  52c5e4:	eef1fa10 	fmstat
  52c5e8:	1a000018 	bne	52c650 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x85c>
  52c5ec:	ed9d7a32 	flds	s14, [sp, #200]
  52c5f0:	eeb47a68 	fcmps	s14, s17
  52c5f4:	eef1fa10 	fmstat
  52c5f8:	1a000014 	bne	52c650 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x85c>
  52c5fc:	ed9d7a33 	flds	s14, [sp, #204]
  52c600:	eeb47a49 	fcmps	s14, s18
  52c604:	eef1fa10 	fmstat
  52c608:	1a000010 	bne	52c650 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x85c>
  52c60c:	e59dc014 	ldr	ip, [sp, #20]
  52c610:	e1a01009 	mov	r1, r9
  52c614:	e59d0020 	ldr	r0, [sp, #32]
  52c618:	e1a0200b 	mov	r2, fp
  52c61c:	e1a0300a 	mov	r3, sl
  52c620:	e58dc000 	str	ip, [sp]
  52c624:	e59dc018 	ldr	ip, [sp, #24]
  52c628:	e58dc004 	str	ip, [sp, #4]
  52c62c:	e59dc010 	ldr	ip, [sp, #16]
  52c630:	e58dc008 	str	ip, [sp, #8]
  52c634:	e59dc01c 	ldr	ip, [sp, #28]
  52c638:	e58dc00c 	str	ip, [sp, #12]
  52c63c:	eb000542 	bl	52db4c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE>
  52c640:	e3500000 	cmp	r0, #0	; 0x0
  52c644:	1a00019b 	bne	52ccb8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xec4>
  52c648:	eddd7a31 	flds	s15, [sp, #196]
  52c64c:	eddd5a28 	flds	s11, [sp, #160]
  52c650:	eef47a65 	fcmps	s15, s11
  52c654:	eef1fa10 	fmstat
  52c658:	1a0001a2 	bne	52cce8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xef4>
  52c65c:	eddd7a29 	flds	s15, [sp, #164]
  52c660:	ed9d7a32 	flds	s14, [sp, #200]
  52c664:	eeb47a67 	fcmps	s14, s15
  52c668:	eef1fa10 	fmstat
  52c66c:	1a00019d 	bne	52cce8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xef4>
  52c670:	eddd7a2a 	flds	s15, [sp, #168]
  52c674:	ed9d7a33 	flds	s14, [sp, #204]
  52c678:	eeb47a67 	fcmps	s14, s15
  52c67c:	eef1fa10 	fmstat
  52c680:	1a000198 	bne	52cce8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xef4>
  52c684:	eddd7a2e 	flds	s15, [sp, #184]
  52c688:	ed9d7a2b 	flds	s14, [sp, #172]
  52c68c:	eef47a47 	fcmps	s15, s14
  52c690:	eef1fa10 	fmstat
  52c694:	1a00001a 	bne	52c704 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x910>
  52c698:	ed9d7a2c 	flds	s14, [sp, #176]
  52c69c:	eddd6a2f 	flds	s13, [sp, #188]
  52c6a0:	eef46a47 	fcmps	s13, s14
  52c6a4:	eef1fa10 	fmstat
  52c6a8:	1a000015 	bne	52c704 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x910>
  52c6ac:	ed9d7a2d 	flds	s14, [sp, #180]
  52c6b0:	eddd6a30 	flds	s13, [sp, #192]
  52c6b4:	eef46a47 	fcmps	s13, s14
  52c6b8:	eef1fa10 	fmstat
  52c6bc:	1a000010 	bne	52c704 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x910>
  52c6c0:	e59dc018 	ldr	ip, [sp, #24]
  52c6c4:	e1a01009 	mov	r1, r9
  52c6c8:	e59d0020 	ldr	r0, [sp, #32]
  52c6cc:	e1a0200b 	mov	r2, fp
  52c6d0:	e1a0300a 	mov	r3, sl
  52c6d4:	e58dc000 	str	ip, [sp]
  52c6d8:	e59dc010 	ldr	ip, [sp, #16]
  52c6dc:	e58dc004 	str	ip, [sp, #4]
  52c6e0:	e59dc014 	ldr	ip, [sp, #20]
  52c6e4:	e58dc008 	str	ip, [sp, #8]
  52c6e8:	e59dc01c 	ldr	ip, [sp, #28]
  52c6ec:	e58dc00c 	str	ip, [sp, #12]
  52c6f0:	eb000515 	bl	52db4c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE>
  52c6f4:	e3500000 	cmp	r0, #0	; 0x0
  52c6f8:	1a00016e 	bne	52ccb8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xec4>
  52c6fc:	eddd7a2e 	flds	s15, [sp, #184]
  52c700:	eddd5a28 	flds	s11, [sp, #160]
  52c704:	eef45a67 	fcmps	s11, s15
  52c708:	eef1fa10 	fmstat
  52c70c:	1a000027 	bne	52c7b0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x9bc>
  52c710:	eddd7a29 	flds	s15, [sp, #164]
  52c714:	ed9d7a2f 	flds	s14, [sp, #188]
  52c718:	eeb47a67 	fcmps	s14, s15
  52c71c:	eef1fa10 	fmstat
  52c720:	1a000022 	bne	52c7b0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x9bc>
  52c724:	eddd7a2a 	flds	s15, [sp, #168]
  52c728:	ed9d7a30 	flds	s14, [sp, #192]
  52c72c:	eeb47a67 	fcmps	s14, s15
  52c730:	eef1fa10 	fmstat
  52c734:	1a00001d 	bne	52c7b0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x9bc>
  52c738:	ed9d7a34 	flds	s14, [sp, #208]
  52c73c:	eddd7a2b 	flds	s15, [sp, #172]
  52c740:	eeb47a67 	fcmps	s14, s15
  52c744:	eef1fa10 	fmstat
  52c748:	1a000019 	bne	52c7b4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x9c0>
  52c74c:	eddd7a2c 	flds	s15, [sp, #176]
  52c750:	eddd6a35 	flds	s13, [sp, #212]
  52c754:	eef46a67 	fcmps	s13, s15
  52c758:	eef1fa10 	fmstat
  52c75c:	1a000014 	bne	52c7b4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x9c0>
  52c760:	eddd7a2d 	flds	s15, [sp, #180]
  52c764:	eddd6a36 	flds	s13, [sp, #216]
  52c768:	eef46a67 	fcmps	s13, s15
  52c76c:	eef1fa10 	fmstat
  52c770:	1a00000f 	bne	52c7b4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x9c0>
  52c774:	e59dc010 	ldr	ip, [sp, #16]
  52c778:	e1a01009 	mov	r1, r9
  52c77c:	e59d0020 	ldr	r0, [sp, #32]
  52c780:	e1a0200b 	mov	r2, fp
  52c784:	e1a0300a 	mov	r3, sl
  52c788:	e58dc000 	str	ip, [sp]
  52c78c:	e59dc014 	ldr	ip, [sp, #20]
  52c790:	e58dc004 	str	ip, [sp, #4]
  52c794:	e59dc018 	ldr	ip, [sp, #24]
  52c798:	e58dc008 	str	ip, [sp, #8]
  52c79c:	e59dc01c 	ldr	ip, [sp, #28]
  52c7a0:	e58dc00c 	str	ip, [sp, #12]
  52c7a4:	eb0004e8 	bl	52db4c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE>
  52c7a8:	e3500000 	cmp	r0, #0	; 0x0
  52c7ac:	1a000141 	bne	52ccb8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xec4>
  52c7b0:	ed9d7a34 	flds	s14, [sp, #208]
  52c7b4:	eddd7a25 	flds	s15, [sp, #148]
  52c7b8:	eeb47a67 	fcmps	s14, s15
  52c7bc:	eef1fa10 	fmstat
  52c7c0:	1a00014a 	bne	52ccf0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xefc>
  52c7c4:	ed9d7a26 	flds	s14, [sp, #152]
  52c7c8:	eddd6a35 	flds	s13, [sp, #212]
  52c7cc:	eef46a47 	fcmps	s13, s14
  52c7d0:	eef1fa10 	fmstat
  52c7d4:	1a000145 	bne	52ccf0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xefc>
  52c7d8:	ed9d7a27 	flds	s14, [sp, #156]
  52c7dc:	eddd6a36 	flds	s13, [sp, #216]
  52c7e0:	eef46a47 	fcmps	s13, s14
  52c7e4:	eef1fa10 	fmstat
  52c7e8:	1a000140 	bne	52ccf0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xefc>
  52c7ec:	ed9d7a31 	flds	s14, [sp, #196]
  52c7f0:	eddd6a28 	flds	s13, [sp, #160]
  52c7f4:	eeb47a66 	fcmps	s14, s13
  52c7f8:	eef1fa10 	fmstat
  52c7fc:	1a00001a 	bne	52c86c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xa78>
  52c800:	eddd6a29 	flds	s13, [sp, #164]
  52c804:	ed9d6a32 	flds	s12, [sp, #200]
  52c808:	eeb46a66 	fcmps	s12, s13
  52c80c:	eef1fa10 	fmstat
  52c810:	1a000015 	bne	52c86c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xa78>
  52c814:	eddd6a2a 	flds	s13, [sp, #168]
  52c818:	ed9d6a33 	flds	s12, [sp, #204]
  52c81c:	eeb46a66 	fcmps	s12, s13
  52c820:	eef1fa10 	fmstat
  52c824:	1a000010 	bne	52c86c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xa78>
  52c828:	e59dc014 	ldr	ip, [sp, #20]
  52c82c:	e1a0100b 	mov	r1, fp
  52c830:	e59d0020 	ldr	r0, [sp, #32]
  52c834:	e1a0200a 	mov	r2, sl
  52c838:	e1a03009 	mov	r3, r9
  52c83c:	e58dc000 	str	ip, [sp]
  52c840:	e59dc018 	ldr	ip, [sp, #24]
  52c844:	e58dc004 	str	ip, [sp, #4]
  52c848:	e59dc010 	ldr	ip, [sp, #16]
  52c84c:	e58dc008 	str	ip, [sp, #8]
  52c850:	e59dc01c 	ldr	ip, [sp, #28]
  52c854:	e58dc00c 	str	ip, [sp, #12]
  52c858:	eb0004bb 	bl	52db4c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE>
  52c85c:	e3500000 	cmp	r0, #0	; 0x0
  52c860:	1a000114 	bne	52ccb8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xec4>
  52c864:	ed9d7a31 	flds	s14, [sp, #196]
  52c868:	eddd7a25 	flds	s15, [sp, #148]
  52c86c:	eef47a47 	fcmps	s15, s14
  52c870:	eef1fa10 	fmstat
  52c874:	1a000121 	bne	52cd00 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf0c>
  52c878:	ed9d7a26 	flds	s14, [sp, #152]
  52c87c:	eddd6a32 	flds	s13, [sp, #200]
  52c880:	eef46a47 	fcmps	s13, s14
  52c884:	eef1fa10 	fmstat
  52c888:	1a00011c 	bne	52cd00 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf0c>
  52c88c:	ed9d7a27 	flds	s14, [sp, #156]
  52c890:	eddd6a33 	flds	s13, [sp, #204]
  52c894:	eef46a47 	fcmps	s13, s14
  52c898:	eef1fa10 	fmstat
  52c89c:	1a000117 	bne	52cd00 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf0c>
  52c8a0:	ed9d7a2e 	flds	s14, [sp, #184]
  52c8a4:	eddd6a28 	flds	s13, [sp, #160]
  52c8a8:	eeb47a66 	fcmps	s14, s13
  52c8ac:	eef1fa10 	fmstat
  52c8b0:	1a00001a 	bne	52c920 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xb2c>
  52c8b4:	eddd6a29 	flds	s13, [sp, #164]
  52c8b8:	ed9d6a2f 	flds	s12, [sp, #188]
  52c8bc:	eeb46a66 	fcmps	s12, s13
  52c8c0:	eef1fa10 	fmstat
  52c8c4:	1a000015 	bne	52c920 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xb2c>
  52c8c8:	eddd6a2a 	flds	s13, [sp, #168]
  52c8cc:	ed9d6a30 	flds	s12, [sp, #192]
  52c8d0:	eeb46a66 	fcmps	s12, s13
  52c8d4:	eef1fa10 	fmstat
  52c8d8:	1a000010 	bne	52c920 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xb2c>
  52c8dc:	e59dc018 	ldr	ip, [sp, #24]
  52c8e0:	e1a0100b 	mov	r1, fp
  52c8e4:	e59d0020 	ldr	r0, [sp, #32]
  52c8e8:	e1a0200a 	mov	r2, sl
  52c8ec:	e1a03009 	mov	r3, r9
  52c8f0:	e58dc000 	str	ip, [sp]
  52c8f4:	e59dc010 	ldr	ip, [sp, #16]
  52c8f8:	e58dc004 	str	ip, [sp, #4]
  52c8fc:	e59dc014 	ldr	ip, [sp, #20]
  52c900:	e58dc008 	str	ip, [sp, #8]
  52c904:	e59dc01c 	ldr	ip, [sp, #28]
  52c908:	e58dc00c 	str	ip, [sp, #12]
  52c90c:	eb00048e 	bl	52db4c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE>
  52c910:	e3500000 	cmp	r0, #0	; 0x0
  52c914:	1a0000e7 	bne	52ccb8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xec4>
  52c918:	ed9d7a2e 	flds	s14, [sp, #184]
  52c91c:	eddd7a25 	flds	s15, [sp, #148]
  52c920:	eef47a47 	fcmps	s15, s14
  52c924:	eef1fa10 	fmstat
  52c928:	1a000027 	bne	52c9cc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xbd8>
  52c92c:	eddd7a26 	flds	s15, [sp, #152]
  52c930:	ed9d7a2f 	flds	s14, [sp, #188]
  52c934:	eeb47a67 	fcmps	s14, s15
  52c938:	eef1fa10 	fmstat
  52c93c:	1a000022 	bne	52c9cc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xbd8>
  52c940:	eddd7a27 	flds	s15, [sp, #156]
  52c944:	ed9d7a30 	flds	s14, [sp, #192]
  52c948:	eeb47a67 	fcmps	s14, s15
  52c94c:	eef1fa10 	fmstat
  52c950:	1a00001d 	bne	52c9cc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xbd8>
  52c954:	ed9d7a34 	flds	s14, [sp, #208]
  52c958:	eddd7a28 	flds	s15, [sp, #160]
  52c95c:	eeb47a67 	fcmps	s14, s15
  52c960:	eef1fa10 	fmstat
  52c964:	1a000019 	bne	52c9d0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xbdc>
  52c968:	eddd7a29 	flds	s15, [sp, #164]
  52c96c:	eddd6a35 	flds	s13, [sp, #212]
  52c970:	eef46a67 	fcmps	s13, s15
  52c974:	eef1fa10 	fmstat
  52c978:	1a000014 	bne	52c9d0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xbdc>
  52c97c:	eddd7a2a 	flds	s15, [sp, #168]
  52c980:	eddd6a36 	flds	s13, [sp, #216]
  52c984:	eef46a67 	fcmps	s13, s15
  52c988:	eef1fa10 	fmstat
  52c98c:	1a00000f 	bne	52c9d0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xbdc>
  52c990:	e59dc010 	ldr	ip, [sp, #16]
  52c994:	e1a0100b 	mov	r1, fp
  52c998:	e59d0020 	ldr	r0, [sp, #32]
  52c99c:	e1a0200a 	mov	r2, sl
  52c9a0:	e1a03009 	mov	r3, r9
  52c9a4:	e58dc000 	str	ip, [sp]
  52c9a8:	e59dc014 	ldr	ip, [sp, #20]
  52c9ac:	e58dc004 	str	ip, [sp, #4]
  52c9b0:	e59dc018 	ldr	ip, [sp, #24]
  52c9b4:	e58dc008 	str	ip, [sp, #8]
  52c9b8:	e59dc01c 	ldr	ip, [sp, #28]
  52c9bc:	e58dc00c 	str	ip, [sp, #12]
  52c9c0:	eb000461 	bl	52db4c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE>
  52c9c4:	e3500000 	cmp	r0, #0	; 0x0
  52c9c8:	1a0000ba 	bne	52ccb8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xec4>
  52c9cc:	ed9d7a34 	flds	s14, [sp, #208]
  52c9d0:	eddd7a2b 	flds	s15, [sp, #172]
  52c9d4:	eef47a47 	fcmps	s15, s14
  52c9d8:	eef1fa10 	fmstat
  52c9dc:	1a0000c9 	bne	52cd08 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf14>
  52c9e0:	ed9d7a2c 	flds	s14, [sp, #176]
  52c9e4:	eddd6a35 	flds	s13, [sp, #212]
  52c9e8:	eef46a47 	fcmps	s13, s14
  52c9ec:	eef1fa10 	fmstat
  52c9f0:	1a0000c4 	bne	52cd08 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf14>
  52c9f4:	ed9d7a2d 	flds	s14, [sp, #180]
  52c9f8:	eddd6a36 	flds	s13, [sp, #216]
  52c9fc:	eef46a47 	fcmps	s13, s14
  52ca00:	eef1fa10 	fmstat
  52ca04:	1a0000bf 	bne	52cd08 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf14>
  52ca08:	ed9d7a31 	flds	s14, [sp, #196]
  52ca0c:	eddd6a25 	flds	s13, [sp, #148]
  52ca10:	eeb47a66 	fcmps	s14, s13
  52ca14:	eef1fa10 	fmstat
  52ca18:	1a00001a 	bne	52ca88 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xc94>
  52ca1c:	eddd6a26 	flds	s13, [sp, #152]
  52ca20:	ed9d6a32 	flds	s12, [sp, #200]
  52ca24:	eeb46a66 	fcmps	s12, s13
  52ca28:	eef1fa10 	fmstat
  52ca2c:	1a000015 	bne	52ca88 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xc94>
  52ca30:	eddd6a27 	flds	s13, [sp, #156]
  52ca34:	ed9d6a33 	flds	s12, [sp, #204]
  52ca38:	eeb46a66 	fcmps	s12, s13
  52ca3c:	eef1fa10 	fmstat
  52ca40:	1a000010 	bne	52ca88 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xc94>
  52ca44:	e59dc014 	ldr	ip, [sp, #20]
  52ca48:	e1a0100a 	mov	r1, sl
  52ca4c:	e59d0020 	ldr	r0, [sp, #32]
  52ca50:	e1a02009 	mov	r2, r9
  52ca54:	e1a0300b 	mov	r3, fp
  52ca58:	e58dc000 	str	ip, [sp]
  52ca5c:	e59dc018 	ldr	ip, [sp, #24]
  52ca60:	e58dc004 	str	ip, [sp, #4]
  52ca64:	e59dc010 	ldr	ip, [sp, #16]
  52ca68:	e58dc008 	str	ip, [sp, #8]
  52ca6c:	e59dc01c 	ldr	ip, [sp, #28]
  52ca70:	e58dc00c 	str	ip, [sp, #12]
  52ca74:	eb000434 	bl	52db4c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE>
  52ca78:	e3500000 	cmp	r0, #0	; 0x0
  52ca7c:	1a00008d 	bne	52ccb8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xec4>
  52ca80:	ed9d7a31 	flds	s14, [sp, #196]
  52ca84:	eddd7a2b 	flds	s15, [sp, #172]
  52ca88:	eef47a47 	fcmps	s15, s14
  52ca8c:	eef1fa10 	fmstat
  52ca90:	1a0000a0 	bne	52cd18 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf24>
  52ca94:	ed9d7a2c 	flds	s14, [sp, #176]
  52ca98:	eddd6a32 	flds	s13, [sp, #200]
  52ca9c:	eef46a47 	fcmps	s13, s14
  52caa0:	eef1fa10 	fmstat
  52caa4:	1a00009b 	bne	52cd18 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf24>
  52caa8:	ed9d7a2d 	flds	s14, [sp, #180]
  52caac:	eddd6a33 	flds	s13, [sp, #204]
  52cab0:	eef46a47 	fcmps	s13, s14
  52cab4:	eef1fa10 	fmstat
  52cab8:	1a000096 	bne	52cd18 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf24>
  52cabc:	ed9d7a2e 	flds	s14, [sp, #184]
  52cac0:	eddd6a25 	flds	s13, [sp, #148]
  52cac4:	eeb47a66 	fcmps	s14, s13
  52cac8:	eef1fa10 	fmstat
  52cacc:	1a00001a 	bne	52cb3c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xd48>
  52cad0:	eddd6a26 	flds	s13, [sp, #152]
  52cad4:	ed9d6a2f 	flds	s12, [sp, #188]
  52cad8:	eeb46a66 	fcmps	s12, s13
  52cadc:	eef1fa10 	fmstat
  52cae0:	1a000015 	bne	52cb3c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xd48>
  52cae4:	eddd6a27 	flds	s13, [sp, #156]
  52cae8:	ed9d6a30 	flds	s12, [sp, #192]
  52caec:	eeb46a66 	fcmps	s12, s13
  52caf0:	eef1fa10 	fmstat
  52caf4:	1a000010 	bne	52cb3c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xd48>
  52caf8:	e59dc018 	ldr	ip, [sp, #24]
  52cafc:	e1a0100a 	mov	r1, sl
  52cb00:	e59d0020 	ldr	r0, [sp, #32]
  52cb04:	e1a02009 	mov	r2, r9
  52cb08:	e1a0300b 	mov	r3, fp
  52cb0c:	e58dc000 	str	ip, [sp]
  52cb10:	e59dc010 	ldr	ip, [sp, #16]
  52cb14:	e58dc004 	str	ip, [sp, #4]
  52cb18:	e59dc014 	ldr	ip, [sp, #20]
  52cb1c:	e58dc008 	str	ip, [sp, #8]
  52cb20:	e59dc01c 	ldr	ip, [sp, #28]
  52cb24:	e58dc00c 	str	ip, [sp, #12]
  52cb28:	eb000407 	bl	52db4c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE>
  52cb2c:	e3500000 	cmp	r0, #0	; 0x0
  52cb30:	1a000060 	bne	52ccb8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xec4>
  52cb34:	ed9d7a2e 	flds	s14, [sp, #184]
  52cb38:	eddd7a2b 	flds	s15, [sp, #172]
  52cb3c:	eef47a47 	fcmps	s15, s14
  52cb40:	eef1fa10 	fmstat
  52cb44:	1a000027 	bne	52cbe8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xdf4>
  52cb48:	eddd7a2c 	flds	s15, [sp, #176]
  52cb4c:	ed9d7a2f 	flds	s14, [sp, #188]
  52cb50:	eeb47a67 	fcmps	s14, s15
  52cb54:	eef1fa10 	fmstat
  52cb58:	1a000022 	bne	52cbe8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xdf4>
  52cb5c:	eddd7a2d 	flds	s15, [sp, #180]
  52cb60:	ed9d7a30 	flds	s14, [sp, #192]
  52cb64:	eeb47a67 	fcmps	s14, s15
  52cb68:	eef1fa10 	fmstat
  52cb6c:	1a00001d 	bne	52cbe8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xdf4>
  52cb70:	eddd7a25 	flds	s15, [sp, #148]
  52cb74:	ed9d7a34 	flds	s14, [sp, #208]
  52cb78:	eeb47a67 	fcmps	s14, s15
  52cb7c:	eef1fa10 	fmstat
  52cb80:	1a000018 	bne	52cbe8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xdf4>
  52cb84:	eddd7a26 	flds	s15, [sp, #152]
  52cb88:	ed9d7a35 	flds	s14, [sp, #212]
  52cb8c:	eeb47a67 	fcmps	s14, s15
  52cb90:	eef1fa10 	fmstat
  52cb94:	1a000013 	bne	52cbe8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xdf4>
  52cb98:	eddd7a27 	flds	s15, [sp, #156]
  52cb9c:	ed9d7a36 	flds	s14, [sp, #216]
  52cba0:	eeb47a67 	fcmps	s14, s15
  52cba4:	eef1fa10 	fmstat
  52cba8:	1a00000e 	bne	52cbe8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xdf4>
  52cbac:	e59dc010 	ldr	ip, [sp, #16]
  52cbb0:	e1a0100a 	mov	r1, sl
  52cbb4:	e59d0020 	ldr	r0, [sp, #32]
  52cbb8:	e1a02009 	mov	r2, r9
  52cbbc:	e1a0300b 	mov	r3, fp
  52cbc0:	e58dc000 	str	ip, [sp]
  52cbc4:	e59dc014 	ldr	ip, [sp, #20]
  52cbc8:	e58dc004 	str	ip, [sp, #4]
  52cbcc:	e59dc018 	ldr	ip, [sp, #24]
  52cbd0:	e58dc008 	str	ip, [sp, #8]
  52cbd4:	e59dc01c 	ldr	ip, [sp, #28]
  52cbd8:	e58dc00c 	str	ip, [sp, #12]
  52cbdc:	eb0003da 	bl	52db4c <_ZN11SSegmentExt13FindWallOrderERN6glitch4core8vector3dIfEES4_S4_S4_S4_S4_PNS0_5scene10ISceneNodeE>
  52cbe0:	e3500000 	cmp	r0, #0	; 0x0
  52cbe4:	1a000033 	bne	52ccb8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xec4>
  52cbe8:	e59d30e8 	ldr	r3, [sp, #232]
  52cbec:	e2833003 	add	r3, r3, #3	; 0x3
  52cbf0:	e58d30e8 	str	r3, [sp, #232]
  52cbf4:	e1570003 	cmp	r7, r3
  52cbf8:	cafffdf0 	bgt	52c3c0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x5cc>
  52cbfc:	e3540000 	cmp	r4, #0	; 0x0
  52cc00:	0a00000a 	beq	52cc30 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe3c>
  52cc04:	e5954000 	ldr	r4, [r5]
  52cc08:	e3540000 	cmp	r4, #0	; 0x0
  52cc0c:	0a0000ab 	beq	52cec0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x10cc>
  52cc10:	e5d4201b 	ldrb	r2, [r4, #27]
  52cc14:	e202301f 	and	r3, r2, #31	; 0x1f
  52cc18:	e3530001 	cmp	r3, #1	; 0x1
  52cc1c:	9a00003f 	bls	52cd20 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf2c>
  52cc20:	e2433001 	sub	r3, r3, #1	; 0x1
  52cc24:	e3c2201f 	bic	r2, r2, #31	; 0x1f
  52cc28:	e1833002 	orr	r3, r3, r2
  52cc2c:	e5c4301b 	strb	r3, [r4, #27]
  52cc30:	e3560000 	cmp	r6, #0	; 0x0
  52cc34:	0a00000a 	beq	52cc64 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe70>
  52cc38:	e598400c 	ldr	r4, [r8, #12]
  52cc3c:	e3540000 	cmp	r4, #0	; 0x0
  52cc40:	0a0000ac 	beq	52cef8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1104>
  52cc44:	e5d4201b 	ldrb	r2, [r4, #27]
  52cc48:	e202301f 	and	r3, r2, #31	; 0x1f
  52cc4c:	e3530001 	cmp	r3, #1	; 0x1
  52cc50:	9a000046 	bls	52cd70 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf7c>
  52cc54:	e2433001 	sub	r3, r3, #1	; 0x1
  52cc58:	e3c2201f 	bic	r2, r2, #31	; 0x1f
  52cc5c:	e1833002 	orr	r3, r3, r2
  52cc60:	e5c4301b 	strb	r3, [r4, #27]
  52cc64:	e59d40ec 	ldr	r4, [sp, #236]
  52cc68:	e3540000 	cmp	r4, #0	; 0x0
  52cc6c:	0a000004 	beq	52cc84 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe90>
  52cc70:	e2840004 	add	r0, r4, #4	; 0x4
  52cc74:	e3a01001 	mov	r1, #1	; 0x1
  52cc78:	ebf967fe 	bl	386c78 <__aeabi_uwrite8+0x648>
  52cc7c:	e3500000 	cmp	r0, #0	; 0x0
  52cc80:	0a000003 	beq	52cc94 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xea0>
  52cc84:	e59d10fc 	ldr	r1, [sp, #252]
  52cc88:	e2811003 	add	r1, r1, #3	; 0x3
  52cc8c:	e58d10fc 	str	r1, [sp, #252]
  52cc90:	eafffcdb 	b	52c004 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x210>
  52cc94:	e1a00004 	mov	r0, r4
  52cc98:	e5943000 	ldr	r3, [r4]
  52cc9c:	e1a0e00f 	mov	lr, pc
  52cca0:	e593f008 	ldr	pc, [r3, #8]
  52cca4:	e1a00004 	mov	r0, r4
  52cca8:	e5943000 	ldr	r3, [r4]
  52ccac:	e1a0e00f 	mov	lr, pc
  52ccb0:	e593f004 	ldr	pc, [r3, #4]
  52ccb4:	eafffff2 	b	52cc84 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe90>
  52ccb8:	e28d70dc 	add	r7, sp, #220	; 0xdc
  52ccbc:	e28d10e8 	add	r1, sp, #232	; 0xe8
  52ccc0:	e1a00007 	mov	r0, r7
  52ccc4:	ebfb23cc 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  52ccc8:	e1a00007 	mov	r0, r7
  52cccc:	e28d10fc 	add	r1, sp, #252	; 0xfc
  52ccd0:	ebfb23c9 	bl	3f5bfc <_ZNSt6vectorIi13GameAllocatorIiEE9push_backERKi>
  52ccd4:	eaffffc8 	b	52cbfc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe08>
  52ccd8:	eddd7a31 	flds	s15, [sp, #196]
  52ccdc:	eef47a65 	fcmps	s15, s11
  52cce0:	eef1fa10 	fmstat
  52cce4:	0afffe5c 	beq	52c65c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x868>
  52cce8:	eddd7a2e 	flds	s15, [sp, #184]
  52ccec:	eafffe84 	b	52c704 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x910>
  52ccf0:	ed9d7a31 	flds	s14, [sp, #196]
  52ccf4:	eef47a47 	fcmps	s15, s14
  52ccf8:	eef1fa10 	fmstat
  52ccfc:	0afffedd 	beq	52c878 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xa84>
  52cd00:	ed9d7a2e 	flds	s14, [sp, #184]
  52cd04:	eaffff05 	b	52c920 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xb2c>
  52cd08:	ed9d7a31 	flds	s14, [sp, #196]
  52cd0c:	eef47a47 	fcmps	s15, s14
  52cd10:	eef1fa10 	fmstat
  52cd14:	0affff5e 	beq	52ca94 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xca0>
  52cd18:	ed9d7a2e 	flds	s14, [sp, #184]
  52cd1c:	eaffff86 	b	52cb3c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xd48>
  52cd20:	e5d4301a 	ldrb	r3, [r4, #26]
  52cd24:	e3130040 	tst	r3, #64	; 0x40
  52cd28:	1a00006d 	bne	52cee4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x10f0>
  52cd2c:	e1a022a2 	lsr	r2, r2, #5
  52cd30:	e3520002 	cmp	r2, #2	; 0x2
  52cd34:	9a00000a 	bls	52cd64 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf70>
  52cd38:	e5d42019 	ldrb	r2, [r4, #25]
  52cd3c:	e3520004 	cmp	r2, #4	; 0x4
  52cd40:	0a000007 	beq	52cd64 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf70>
  52cd44:	e5941008 	ldr	r1, [r4, #8]
  52cd48:	e3130010 	tst	r3, #16	; 0x10
  52cd4c:	13a02000 	movne	r2, #0	; 0x0
  52cd50:	03a02004 	moveq	r2, #4	; 0x4
  52cd54:	e3510000 	cmp	r1, #0	; 0x0
  52cd58:	13833002 	orrne	r3, r3, #2	; 0x2
  52cd5c:	e1833002 	orr	r3, r3, r2
  52cd60:	e5c4301a 	strb	r3, [r4, #26]
  52cd64:	e3a03000 	mov	r3, #0	; 0x0
  52cd68:	e5c4301b 	strb	r3, [r4, #27]
  52cd6c:	eaffffaf 	b	52cc30 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe3c>
  52cd70:	e5d4301a 	ldrb	r3, [r4, #26]
  52cd74:	e3130040 	tst	r3, #64	; 0x40
  52cd78:	1a00004b 	bne	52ceac <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x10b8>
  52cd7c:	e1a022a2 	lsr	r2, r2, #5
  52cd80:	e3520002 	cmp	r2, #2	; 0x2
  52cd84:	9a00000a 	bls	52cdb4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xfc0>
  52cd88:	e5d42019 	ldrb	r2, [r4, #25]
  52cd8c:	e3520004 	cmp	r2, #4	; 0x4
  52cd90:	0a000007 	beq	52cdb4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xfc0>
  52cd94:	e5941008 	ldr	r1, [r4, #8]
  52cd98:	e3130010 	tst	r3, #16	; 0x10
  52cd9c:	13a02000 	movne	r2, #0	; 0x0
  52cda0:	03a02004 	moveq	r2, #4	; 0x4
  52cda4:	e3510000 	cmp	r1, #0	; 0x0
  52cda8:	13833002 	orrne	r3, r3, #2	; 0x2
  52cdac:	e1833002 	orr	r3, r3, r2
  52cdb0:	e5c4301a 	strb	r3, [r4, #26]
  52cdb4:	e3a03000 	mov	r3, #0	; 0x0
  52cdb8:	e5c4301b 	strb	r3, [r4, #27]
  52cdbc:	eaffffa8 	b	52cc64 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe70>
  52cdc0:	e1a00004 	mov	r0, r4
  52cdc4:	e5943000 	ldr	r3, [r4]
  52cdc8:	e1a0e00f 	mov	lr, pc
  52cdcc:	e593f008 	ldr	pc, [r3, #8]
  52cdd0:	e1a00004 	mov	r0, r4
  52cdd4:	e5943000 	ldr	r3, [r4]
  52cdd8:	e1a0e00f 	mov	lr, pc
  52cddc:	e593f004 	ldr	pc, [r3, #4]
  52cde0:	eafffd4a 	b	52c310 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x51c>
  52cde4:	e51f0d84 	ldr	r0, [pc, #-3460]	; 52c068 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x274>
  52cde8:	e3a010a6 	mov	r1, #166	; 0xa6
  52cdec:	e51f2d88 	ldr	r2, [pc, #-3464]	; 52c06c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x278>
  52cdf0:	e51f3d88 	ldr	r3, [pc, #-3464]	; 52c070 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x27c>
  52cdf4:	e08f0000 	add	r0, pc, r0
  52cdf8:	e08f2002 	add	r2, pc, r2
  52cdfc:	e08f3003 	add	r3, pc, r3
  52ce00:	ebf9115e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52ce04:	e598000c 	ldr	r0, [r8, #12]
  52ce08:	eafffd4d 	b	52c344 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x550>
  52ce0c:	e51f0da0 	ldr	r0, [pc, #-3488]	; 52c074 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x280>
  52ce10:	e3a010a6 	mov	r1, #166	; 0xa6
  52ce14:	e51f2da4 	ldr	r2, [pc, #-3492]	; 52c078 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x284>
  52ce18:	e51f3da4 	ldr	r3, [pc, #-3492]	; 52c07c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x288>
  52ce1c:	e08f0000 	add	r0, pc, r0
  52ce20:	e08f2002 	add	r2, pc, r2
  52ce24:	e08f3003 	add	r3, pc, r3
  52ce28:	ebf91154 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52ce2c:	e59d80ec 	ldr	r8, [sp, #236]
  52ce30:	eafffd40 	b	52c338 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x544>
  52ce34:	e51f0dbc 	ldr	r0, [pc, #-3516]	; 52c080 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x28c>
  52ce38:	e3a010a6 	mov	r1, #166	; 0xa6
  52ce3c:	e51f2dc0 	ldr	r2, [pc, #-3520]	; 52c084 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x290>
  52ce40:	e51f3dc0 	ldr	r3, [pc, #-3520]	; 52c088 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x294>
  52ce44:	e08f0000 	add	r0, pc, r0
  52ce48:	e08f2002 	add	r2, pc, r2
  52ce4c:	e08f3003 	add	r3, pc, r3
  52ce50:	ebf9114a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52ce54:	e5940014 	ldr	r0, [r4, #20]
  52ce58:	eafffd47 	b	52c37c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x588>
  52ce5c:	e51f0dd8 	ldr	r0, [pc, #-3544]	; 52c08c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x298>
  52ce60:	e3a010a6 	mov	r1, #166	; 0xa6
  52ce64:	e51f2ddc 	ldr	r2, [pc, #-3548]	; 52c090 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x29c>
  52ce68:	e51f3ddc 	ldr	r3, [pc, #-3548]	; 52c094 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2a0>
  52ce6c:	e08f0000 	add	r0, pc, r0
  52ce70:	e08f2002 	add	r2, pc, r2
  52ce74:	e08f3003 	add	r3, pc, r3
  52ce78:	ebf91140 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52ce7c:	e5954008 	ldr	r4, [r5, #8]
  52ce80:	eafffd39 	b	52c36c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x578>
  52ce84:	e51f0df4 	ldr	r0, [pc, #-3572]	; 52c098 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2a4>
  52ce88:	e3a010a6 	mov	r1, #166	; 0xa6
  52ce8c:	e51f2df8 	ldr	r2, [pc, #-3576]	; 52c09c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2a8>
  52ce90:	e51f3df8 	ldr	r3, [pc, #-3576]	; 52c0a0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2ac>
  52ce94:	e08f0000 	add	r0, pc, r0
  52ce98:	e08f2002 	add	r2, pc, r2
  52ce9c:	e08f3003 	add	r3, pc, r3
  52cea0:	ebf91136 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52cea4:	e59d50ec 	ldr	r5, [sp, #236]
  52cea8:	eafffd2c 	b	52c360 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x56c>
  52ceac:	e5943000 	ldr	r3, [r4]
  52ceb0:	e1a00004 	mov	r0, r4
  52ceb4:	e1a0e00f 	mov	lr, pc
  52ceb8:	e593f01c 	ldr	pc, [r3, #28]
  52cebc:	eaffffbc 	b	52cdb4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xfc0>
  52cec0:	e51f2e24 	ldr	r2, [pc, #-3620]	; 52c0a4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2b0>
  52cec4:	e3a010a6 	mov	r1, #166	; 0xa6
  52cec8:	e51f3e28 	ldr	r3, [pc, #-3624]	; 52c0a8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2b4>
  52cecc:	e59d004c 	ldr	r0, [sp, #76]
  52ced0:	e08f2002 	add	r2, pc, r2
  52ced4:	e08f3003 	add	r3, pc, r3
  52ced8:	ebf91128 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52cedc:	e5954000 	ldr	r4, [r5]
  52cee0:	eaffff4a 	b	52cc10 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe1c>
  52cee4:	e5943000 	ldr	r3, [r4]
  52cee8:	e1a00004 	mov	r0, r4
  52ceec:	e1a0e00f 	mov	lr, pc
  52cef0:	e593f01c 	ldr	pc, [r3, #28]
  52cef4:	eaffff9a 	b	52cd64 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xf70>
  52cef8:	e59d0040 	ldr	r0, [sp, #64]
  52cefc:	e3a010a6 	mov	r1, #166	; 0xa6
  52cf00:	e59d2044 	ldr	r2, [sp, #68]
  52cf04:	e59d3048 	ldr	r3, [sp, #72]
  52cf08:	ebf9111c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52cf0c:	e598400c 	ldr	r4, [r8, #12]
  52cf10:	eaffff4b 	b	52cc44 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0xe50>
  52cf14:	e59d2024 	ldr	r2, [sp, #36]
  52cf18:	e59da01c 	ldr	sl, [sp, #28]
  52cf1c:	e3520000 	cmp	r2, #0	; 0x0
  52cf20:	e59d8028 	ldr	r8, [sp, #40]
  52cf24:	0a000006 	beq	52cf44 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1150>
  52cf28:	e59d402c 	ldr	r4, [sp, #44]
  52cf2c:	e5943014 	ldr	r3, [r4, #20]
  52cf30:	e3530000 	cmp	r3, #0	; 0x0
  52cf34:	0a000044 	beq	52d04c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1258>
  52cf38:	e59d502c 	ldr	r5, [sp, #44]
  52cf3c:	e5950014 	ldr	r0, [r5, #20]
  52cf40:	ebf971b5 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  52cf44:	e59dc034 	ldr	ip, [sp, #52]
  52cf48:	e35c0000 	cmp	ip, #0	; 0x0
  52cf4c:	0a000006 	beq	52cf6c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1178>
  52cf50:	e59d0038 	ldr	r0, [sp, #56]
  52cf54:	e590300c 	ldr	r3, [r0, #12]
  52cf58:	e3530000 	cmp	r3, #0	; 0x0
  52cf5c:	0a000043 	beq	52d070 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x127c>
  52cf60:	e59d2038 	ldr	r2, [sp, #56]
  52cf64:	e592000c 	ldr	r0, [r2, #12]
  52cf68:	ebf971ab 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  52cf6c:	e59d4100 	ldr	r4, [sp, #256]
  52cf70:	e3540000 	cmp	r4, #0	; 0x0
  52cf74:	0a000004 	beq	52cf8c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1198>
  52cf78:	e2840004 	add	r0, r4, #4	; 0x4
  52cf7c:	e3a01001 	mov	r1, #1	; 0x1
  52cf80:	ebf9673c 	bl	386c78 <__aeabi_uwrite8+0x648>
  52cf84:	e3500000 	cmp	r0, #0	; 0x0
  52cf88:	0a000065 	beq	52d124 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1330>
  52cf8c:	e1a01008 	mov	r1, r8
  52cf90:	e5983000 	ldr	r3, [r8]
  52cf94:	e28d00f4 	add	r0, sp, #244	; 0xf4
  52cf98:	e3a02000 	mov	r2, #0	; 0x0
  52cf9c:	e1a0e00f 	mov	lr, pc
  52cfa0:	e593f014 	ldr	pc, [r3, #20]
  52cfa4:	e59d40f4 	ldr	r4, [sp, #244]
  52cfa8:	e3540000 	cmp	r4, #0	; 0x0
  52cfac:	1a000008 	bne	52cfd4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x11e0>
  52cfb0:	e51f0f0c 	ldr	r0, [pc, #-3852]	; 52c0ac <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2b8>
  52cfb4:	e3a010a6 	mov	r1, #166	; 0xa6
  52cfb8:	e51f2f10 	ldr	r2, [pc, #-3856]	; 52c0b0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2bc>
  52cfbc:	e51f3f10 	ldr	r3, [pc, #-3856]	; 52c0b4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2c0>
  52cfc0:	e08f0000 	add	r0, pc, r0
  52cfc4:	e08f2002 	add	r2, pc, r2
  52cfc8:	e08f3003 	add	r3, pc, r3
  52cfcc:	ebf910eb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52cfd0:	e59d40f4 	ldr	r4, [sp, #244]
  52cfd4:	e5940014 	ldr	r0, [r4, #20]
  52cfd8:	e3a01003 	mov	r1, #3	; 0x3
  52cfdc:	ebf95122 	bl	38146c <__aeabi_uidiv>
  52cfe0:	e1a05000 	mov	r5, r0
  52cfe4:	e1a00004 	mov	r0, r4
  52cfe8:	ebf9717b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52cfec:	e59d00dc 	ldr	r0, [sp, #220]
  52cff0:	e59d40e0 	ldr	r4, [sp, #224]
  52cff4:	e0604004 	rsb	r4, r0, r4
  52cff8:	e1a04144 	asr	r4, r4, #2
  52cffc:	e1550004 	cmp	r5, r4
  52d000:	0a00000a 	beq	52d030 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x123c>
  52d004:	e59a3000 	ldr	r3, [sl]
  52d008:	e1a0000a 	mov	r0, sl
  52d00c:	e1a0e00f 	mov	lr, pc
  52d010:	e593f068 	ldr	pc, [r3, #104]
  52d014:	e1a01004 	mov	r1, r4
  52d018:	e1a02005 	mov	r2, r5
  52d01c:	e1a03000 	mov	r3, r0
  52d020:	e51f0f70 	ldr	r0, [pc, #-3952]	; 52c0b8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2c4>
  52d024:	e08f0000 	add	r0, pc, r0
  52d028:	eb0f5fb6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  52d02c:	e59d00dc 	ldr	r0, [sp, #220]
  52d030:	e3500000 	cmp	r0, #0	; 0x0
  52d034:	0a000001 	beq	52d040 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x124c>
  52d038:	e3a01000 	mov	r1, #0	; 0x0
  52d03c:	ebf97ccf 	bl	38c380 <_Z10CustomFreePvi>
  52d040:	e28ddf43 	add	sp, sp, #268	; 0x10c
  52d044:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  52d048:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  52d04c:	e51f0f98 	ldr	r0, [pc, #-3992]	; 52c0bc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2c8>
  52d050:	e3a010a6 	mov	r1, #166	; 0xa6
  52d054:	e51f2f9c 	ldr	r2, [pc, #-3996]	; 52c0c0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2cc>
  52d058:	e51f3f9c 	ldr	r3, [pc, #-3996]	; 52c0c4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2d0>
  52d05c:	e08f0000 	add	r0, pc, r0
  52d060:	e08f2002 	add	r2, pc, r2
  52d064:	e08f3003 	add	r3, pc, r3
  52d068:	ebf910c4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d06c:	eaffffb1 	b	52cf38 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1144>
  52d070:	e51f0fb0 	ldr	r0, [pc, #-4016]	; 52c0c8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x2d4>
  52d074:	e3a010a6 	mov	r1, #166	; 0xa6
  52d078:	e59f2630 	ldr	r2, [pc, #1584]	; 52d6b0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18bc>
  52d07c:	e59f3630 	ldr	r3, [pc, #1584]	; 52d6b4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18c0>
  52d080:	e08f0000 	add	r0, pc, r0
  52d084:	e08f2002 	add	r2, pc, r2
  52d088:	e08f3003 	add	r3, pc, r3
  52d08c:	ebf910bb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d090:	eaffffb2 	b	52cf60 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x116c>
  52d094:	e1a02004 	mov	r2, r4
  52d098:	e5983000 	ldr	r3, [r8]
  52d09c:	e28d00f0 	add	r0, sp, #240	; 0xf0
  52d0a0:	e1a01008 	mov	r1, r8
  52d0a4:	e1a0e00f 	mov	lr, pc
  52d0a8:	e593f014 	ldr	pc, [r3, #20]
  52d0ac:	e59d40f0 	ldr	r4, [sp, #240]
  52d0b0:	e3540000 	cmp	r4, #0	; 0x0
  52d0b4:	1a000008 	bne	52d0dc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x12e8>
  52d0b8:	e59f05f8 	ldr	r0, [pc, #1528]	; 52d6b8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18c4>
  52d0bc:	e3a010a6 	mov	r1, #166	; 0xa6
  52d0c0:	e59f25f4 	ldr	r2, [pc, #1524]	; 52d6bc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18c8>
  52d0c4:	e59f35f4 	ldr	r3, [pc, #1524]	; 52d6c0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18cc>
  52d0c8:	e08f0000 	add	r0, pc, r0
  52d0cc:	e08f2002 	add	r2, pc, r2
  52d0d0:	e08f3003 	add	r3, pc, r3
  52d0d4:	ebf910a9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d0d8:	e59d40f0 	ldr	r4, [sp, #240]
  52d0dc:	e5940014 	ldr	r0, [r4, #20]
  52d0e0:	e3a01003 	mov	r1, #3	; 0x3
  52d0e4:	ebf950e0 	bl	38146c <__aeabi_uidiv>
  52d0e8:	e1a05000 	mov	r5, r0
  52d0ec:	e1a00004 	mov	r0, r4
  52d0f0:	ebf97139 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52d0f4:	e3550002 	cmp	r5, #2	; 0x2
  52d0f8:	0a000012 	beq	52d148 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1354>
  52d0fc:	e1a0000a 	mov	r0, sl
  52d100:	e59a3000 	ldr	r3, [sl]
  52d104:	e1a0e00f 	mov	lr, pc
  52d108:	e593f068 	ldr	pc, [r3, #104]
  52d10c:	e1a01005 	mov	r1, r5
  52d110:	e1a02000 	mov	r2, r0
  52d114:	e59f05a8 	ldr	r0, [pc, #1448]	; 52d6c4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18d0>
  52d118:	e08f0000 	add	r0, pc, r0
  52d11c:	eb0f5f79 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  52d120:	eaffffc6 	b	52d040 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x124c>
  52d124:	e1a00004 	mov	r0, r4
  52d128:	e5943000 	ldr	r3, [r4]
  52d12c:	e1a0e00f 	mov	lr, pc
  52d130:	e593f008 	ldr	pc, [r3, #8]
  52d134:	e1a00004 	mov	r0, r4
  52d138:	e5943000 	ldr	r3, [r4]
  52d13c:	e1a0e00f 	mov	lr, pc
  52d140:	e593f004 	ldr	pc, [r3, #4]
  52d144:	eaffff90 	b	52cf8c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1198>
  52d148:	e1a01008 	mov	r1, r8
  52d14c:	e5983000 	ldr	r3, [r8]
  52d150:	e28d00ec 	add	r0, sp, #236	; 0xec
  52d154:	e3a02000 	mov	r2, #0	; 0x0
  52d158:	e1a0e00f 	mov	lr, pc
  52d15c:	e593f014 	ldr	pc, [r3, #20]
  52d160:	e59d50ec 	ldr	r5, [sp, #236]
  52d164:	e3550000 	cmp	r5, #0	; 0x0
  52d168:	1a000008 	bne	52d190 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x139c>
  52d16c:	e59f0554 	ldr	r0, [pc, #1364]	; 52d6c8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18d4>
  52d170:	e3a010a6 	mov	r1, #166	; 0xa6
  52d174:	e59f2550 	ldr	r2, [pc, #1360]	; 52d6cc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18d8>
  52d178:	e59f3550 	ldr	r3, [pc, #1360]	; 52d6d0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18dc>
  52d17c:	e08f0000 	add	r0, pc, r0
  52d180:	e08f2002 	add	r2, pc, r2
  52d184:	e08f3003 	add	r3, pc, r3
  52d188:	ebf9107c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d18c:	e59d50ec 	ldr	r5, [sp, #236]
  52d190:	e595300c 	ldr	r3, [r5, #12]
  52d194:	e1a08005 	mov	r8, r5
  52d198:	e3530000 	cmp	r3, #0	; 0x0
  52d19c:	1a000007 	bne	52d1c0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x13cc>
  52d1a0:	e59f052c 	ldr	r0, [pc, #1324]	; 52d6d4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18e0>
  52d1a4:	e3a010a6 	mov	r1, #166	; 0xa6
  52d1a8:	e59f2528 	ldr	r2, [pc, #1320]	; 52d6d8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18e4>
  52d1ac:	e59f3528 	ldr	r3, [pc, #1320]	; 52d6dc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18e8>
  52d1b0:	e08f0000 	add	r0, pc, r0
  52d1b4:	e08f2002 	add	r2, pc, r2
  52d1b8:	e08f3003 	add	r3, pc, r3
  52d1bc:	ebf9106f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d1c0:	e595000c 	ldr	r0, [r5, #12]
  52d1c4:	e3a01001 	mov	r1, #1	; 0x1
  52d1c8:	eb084fb0 	bl	741090 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  52d1cc:	e5957010 	ldr	r7, [r5, #16]
  52d1d0:	e59d50ec 	ldr	r5, [sp, #236]
  52d1d4:	e3550000 	cmp	r5, #0	; 0x0
  52d1d8:	e1a06000 	mov	r6, r0
  52d1dc:	e080a007 	add	sl, r0, r7
  52d1e0:	1a000008 	bne	52d208 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1414>
  52d1e4:	e59f04f4 	ldr	r0, [pc, #1268]	; 52d6e0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18ec>
  52d1e8:	e3a010a6 	mov	r1, #166	; 0xa6
  52d1ec:	e59f24f0 	ldr	r2, [pc, #1264]	; 52d6e4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18f0>
  52d1f0:	e59f34f0 	ldr	r3, [pc, #1264]	; 52d6e8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18f4>
  52d1f4:	e08f0000 	add	r0, pc, r0
  52d1f8:	e08f2002 	add	r2, pc, r2
  52d1fc:	e08f3003 	add	r3, pc, r3
  52d200:	ebf9105e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d204:	e59d50ec 	ldr	r5, [sp, #236]
  52d208:	e5954008 	ldr	r4, [r5, #8]
  52d20c:	e3540000 	cmp	r4, #0	; 0x0
  52d210:	1a000008 	bne	52d238 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1444>
  52d214:	e59f04d0 	ldr	r0, [pc, #1232]	; 52d6ec <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18f8>
  52d218:	e3a010a6 	mov	r1, #166	; 0xa6
  52d21c:	e59f24cc 	ldr	r2, [pc, #1228]	; 52d6f0 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x18fc>
  52d220:	e59f34cc 	ldr	r3, [pc, #1228]	; 52d6f4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1900>
  52d224:	e08f0000 	add	r0, pc, r0
  52d228:	e08f2002 	add	r2, pc, r2
  52d22c:	e08f3003 	add	r3, pc, r3
  52d230:	ebf91052 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d234:	e5954008 	ldr	r4, [r5, #8]
  52d238:	e5943014 	ldr	r3, [r4, #20]
  52d23c:	e2845014 	add	r5, r4, #20	; 0x14
  52d240:	e3530000 	cmp	r3, #0	; 0x0
  52d244:	1a000007 	bne	52d268 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1474>
  52d248:	e59f04a8 	ldr	r0, [pc, #1192]	; 52d6f8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1904>
  52d24c:	e3a010a6 	mov	r1, #166	; 0xa6
  52d250:	e59f24a4 	ldr	r2, [pc, #1188]	; 52d6fc <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1908>
  52d254:	e59f34a4 	ldr	r3, [pc, #1188]	; 52d700 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x190c>
  52d258:	e08f0000 	add	r0, pc, r0
  52d25c:	e08f2002 	add	r2, pc, r2
  52d260:	e08f3003 	add	r3, pc, r3
  52d264:	ebf91045 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d268:	e3a01001 	mov	r1, #1	; 0x1
  52d26c:	e5940014 	ldr	r0, [r4, #20]
  52d270:	eb084f86 	bl	741090 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  52d274:	e1d530be 	ldrh	r3, [r5, #14]
  52d278:	e1dac0b2 	ldrh	ip, [sl, #2]
  52d27c:	ed9d5a19 	flds	s10, [sp, #100]
  52d280:	e19610b7 	ldrh	r1, [r6, r7]
  52d284:	eddd5a15 	flds	s11, [sp, #84]
  52d288:	e1da20b4 	ldrh	r2, [sl, #4]
  52d28c:	ed9d6a18 	flds	s12, [sp, #96]
  52d290:	e5955004 	ldr	r5, [r5, #4]
  52d294:	ed9dca14 	flds	s24, [sp, #80]
  52d298:	e0010193 	mul	r1, r3, r1
  52d29c:	ed9dba1a 	flds	s22, [sp, #104]
  52d2a0:	edddba1d 	flds	s23, [sp, #116]
  52d2a4:	ed9d9a16 	flds	s18, [sp, #88]
  52d2a8:	e0020293 	mul	r2, r3, r2
  52d2ac:	eddd9a1c 	flds	s19, [sp, #112]
  52d2b0:	ed9d8a21 	flds	s16, [sp, #132]
  52d2b4:	ed9d2a1e 	flds	s4, [sp, #120]
  52d2b8:	e0030c93 	mul	r3, r3, ip
  52d2bc:	eddd1a20 	flds	s3, [sp, #128]
  52d2c0:	ed9d0a22 	flds	s0, [sp, #136]
  52d2c4:	eddf2af5 	flds	s5, [pc, #980]
  52d2c8:	e0805005 	add	r5, r0, r5
  52d2cc:	e085e001 	add	lr, r5, r1
  52d2d0:	e085c003 	add	ip, r5, r3
  52d2d4:	edde6a01 	flds	s13, [lr, #4]
  52d2d8:	eddc7a01 	flds	s15, [ip, #4]
  52d2dc:	e0850002 	add	r0, r5, r2
  52d2e0:	ee264a85 	fmuls	s8, s13, s10
  52d2e4:	ed907a01 	flds	s14, [r0, #4]
  52d2e8:	eddeaa00 	flds	s21, [lr]
  52d2ec:	edd08a00 	flds	s17, [r0]
  52d2f0:	ed9caa00 	flds	s20, [ip]
  52d2f4:	edde0a02 	flds	s1, [lr, #8]
  52d2f8:	ed9c1a02 	flds	s2, [ip, #8]
  52d2fc:	ed903a02 	flds	s6, [r0, #8]
  52d300:	ee653a07 	fmuls	s7, s10, s14
  52d304:	ee654a27 	fmuls	s9, s10, s15
  52d308:	ee453aa8 	fmacs	s7, s11, s17
  52d30c:	ee0a4aa5 	fmacs	s8, s21, s11
  52d310:	ee265a07 	fmuls	s10, s12, s14
  52d314:	ee454a8a 	fmacs	s9, s11, s20
  52d318:	ee665a86 	fmuls	s11, s13, s12
  52d31c:	ee266a27 	fmuls	s12, s12, s15
  52d320:	ee0c5a28 	fmacs	s10, s24, s17
  52d324:	ee4a5a8c 	fmacs	s11, s21, s24
  52d328:	ee0c6a0a 	fmacs	s12, s24, s20
  52d32c:	ee666a8b 	fmuls	s13, s13, s22
  52d330:	ee6b7a27 	fmuls	s15, s22, s15
  52d334:	ee4b3a83 	fmacs	s7, s23, s6
  52d338:	ee004aab 	fmacs	s8, s1, s23
  52d33c:	ee4b4a81 	fmacs	s9, s23, s2
  52d340:	ee2b7a07 	fmuls	s14, s22, s14
  52d344:	ee4a6a89 	fmacs	s13, s21, s18
  52d348:	ee497a0a 	fmacs	s15, s18, s20
  52d34c:	ee095a83 	fmacs	s10, s19, s6
  52d350:	ee405aa9 	fmacs	s11, s1, s19
  52d354:	ee096a81 	fmacs	s12, s19, s2
  52d358:	ee097a28 	fmacs	s14, s18, s17
  52d35c:	ee783a23 	fadds	s7, s16, s7
  52d360:	ee344a08 	fadds	s8, s8, s16
  52d364:	ee784a24 	fadds	s9, s16, s9
  52d368:	ee406a82 	fmacs	s13, s1, s4
  52d36c:	ee427a01 	fmacs	s15, s4, s2
  52d370:	ee748a64 	fsubs	s17, s8, s9
  52d374:	ee341ae3 	fsubs	s2, s9, s7
  52d378:	ee755aa1 	fadds	s11, s11, s3
  52d37c:	ee315a85 	fadds	s10, s3, s10
  52d380:	ee316a86 	fadds	s12, s3, s12
  52d384:	ee027a03 	fmacs	s14, s4, s6
  52d388:	ee282aa8 	fmuls	s4, s17, s17
  52d38c:	ee213a01 	fmuls	s6, s2, s2
  52d390:	ee750ac6 	fsubs	s1, s11, s12
  52d394:	ee761a45 	fsubs	s3, s12, s10
  52d398:	ee766a80 	fadds	s13, s13, s0
  52d39c:	ee707a27 	fadds	s15, s0, s15
  52d3a0:	ee002aa0 	fmacs	s4, s1, s1
  52d3a4:	ee013aa1 	fmacs	s6, s3, s3
  52d3a8:	ee307a07 	fadds	s14, s0, s14
  52d3ac:	eef46ae7 	fcmpes	s13, s15
  52d3b0:	eef1fa10 	fmstat
  52d3b4:	def09a66 	fcpysle	s19, s13
  52d3b8:	cef09a67 	fcpysgt	s19, s15
  52d3bc:	eef49a47 	fcmps	s19, s14
  52d3c0:	eef1fa10 	fmstat
  52d3c4:	eef46ae7 	fcmpes	s13, s15
  52d3c8:	ee322a22 	fadds	s4, s4, s5
  52d3cc:	ee333a22 	fadds	s6, s6, s5
  52d3d0:	cef09a47 	fcpysgt	s19, s14
  52d3d4:	eef1fa10 	fmstat
  52d3d8:	5ef07a66 	fcpyspl	s15, s13
  52d3dc:	eef47ac7 	fcmpes	s15, s14
  52d3e0:	eef1fa10 	fmstat
  52d3e4:	eeb42ac3 	fcmpes	s4, s6
  52d3e8:	5ef0aa67 	fcpyspl	s21, s15
  52d3ec:	4ef0aa47 	fcpysmi	s21, s14
  52d3f0:	eef1fa10 	fmstat
  52d3f4:	ee757a65 	fsubs	s15, s10, s11
  52d3f8:	ee337ac4 	fsubs	s14, s7, s8
  52d3fc:	da00008b 	ble	52d630 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x183c>
  52d400:	ee676a07 	fmuls	s13, s14, s14
  52d404:	ee476aa7 	fmacs	s13, s15, s15
  52d408:	ee762aa2 	fadds	s5, s13, s5
  52d40c:	eeb42ae2 	fcmpes	s4, s5
  52d410:	eef1fa10 	fmstat
  52d414:	da000076 	ble	52d5f4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1800>
  52d418:	eef17ac2 	fsqrts	s15, s4
  52d41c:	eeb69a00 	fconsts	s18, #96
  52d420:	ee484a89 	fmacs	s9, s17, s18
  52d424:	ee006a89 	fmacs	s12, s1, s18
  52d428:	eef47a67 	fcmps	s15, s15
  52d42c:	eef08a64 	fcpys	s17, s9
  52d430:	eef1fa10 	fmstat
  52d434:	eeb09a46 	fcpys	s18, s12
  52d438:	0a000002 	beq	52d448 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1654>
  52d43c:	ee120a10 	fmrs	r0, s4
  52d440:	ebf90cf8 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  52d444:	ee070a90 	fmsr	s15, r0
  52d448:	eeb67a00 	fconsts	s14, #96
  52d44c:	ee278a87 	fmuls	s16, s15, s14
  52d450:	e59f72ac 	ldr	r7, [pc, #684]	; 52d704 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1910>
  52d454:	e300213f 	movw	r2, #319	; 0x13f
  52d458:	e3a03001 	mov	r3, #1	; 0x1
  52d45c:	e3a00020 	mov	r0, #32	; 0x20
  52d460:	e08f7007 	add	r7, pc, r7
  52d464:	eddf7a8e 	flds	s15, [pc, #568]
  52d468:	e1a01007 	mov	r1, r7
  52d46c:	ee28aaa7 	fmuls	s20, s17, s15
  52d470:	e3a06000 	mov	r6, #0	; 0x0
  52d474:	eddf8a89 	flds	s17, [pc, #548]
  52d478:	e3e0a000 	mvn	sl, #0	; 0x0
  52d47c:	ee299a27 	fmuls	s18, s18, s15
  52d480:	ebf97b89 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52d484:	e59f327c 	ldr	r3, [pc, #636]	; 52d708 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1914>
  52d488:	eddf7a86 	flds	s15, [pc, #536]
  52d48c:	e1a01007 	mov	r1, r7
  52d490:	e3a02d05 	mov	r2, #320	; 0x140
  52d494:	e79b3003 	ldr	r3, [fp, r3]
  52d498:	e2833008 	add	r3, r3, #8	; 0x8
  52d49c:	e1a0c000 	mov	ip, r0
  52d4a0:	edc08a04 	fsts	s17, [r0, #16]
  52d4a4:	edc08a05 	fsts	s17, [r0, #20]
  52d4a8:	e5806004 	str	r6, [r0, #4]
  52d4ac:	e58c3000 	str	r3, [ip]
  52d4b0:	edcc7a03 	fsts	s15, [ip, #12]
  52d4b4:	e58c6008 	str	r6, [ip, #8]
  52d4b8:	e3a00001 	mov	r0, #1	; 0x1
  52d4bc:	e1cca1bc 	strh	sl, [ip, #28]
  52d4c0:	e3a03001 	mov	r3, #1	; 0x1
  52d4c4:	e1cc01ba 	strh	r0, [ip, #26]
  52d4c8:	e3a0001c 	mov	r0, #28	; 0x1c
  52d4cc:	e1cc61be 	strh	r6, [ip, #30]
  52d4d0:	e5cc6018 	strb	r6, [ip, #24]
  52d4d4:	e58dc0e8 	str	ip, [sp, #232]
  52d4d8:	ebf97b73 	bl	38c2ac <_Z11CustomAllocjPKcii>
  52d4dc:	eddf7a72 	flds	s15, [pc, #456]
  52d4e0:	eec85a27 	fdivs	s11, s16, s15
  52d4e4:	e59f3220 	ldr	r3, [pc, #544]	; 52d70c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1918>
  52d4e8:	e3a02001 	mov	r2, #1	; 0x1
  52d4ec:	e28d1f42 	add	r1, sp, #264	; 0x108
  52d4f0:	e79b3003 	ldr	r3, [fp, r3]
  52d4f4:	e2833008 	add	r3, r3, #8	; 0x8
  52d4f8:	edc08a02 	fsts	s17, [r0, #8]
  52d4fc:	edc08a03 	fsts	s17, [r0, #12]
  52d500:	edc08a04 	fsts	s17, [r0, #16]
  52d504:	e8800048 	stm	r0, {r3, r6}
  52d508:	e599301c 	ldr	r3, [r9, #28]
  52d50c:	edd36a01 	flds	s13, [r3, #4]
  52d510:	ed937a02 	flds	s14, [r3, #8]
  52d514:	ee896aa7 	fdivs	s12, s19, s15
  52d518:	edc05a02 	fsts	s11, [r0, #8]
  52d51c:	eeca7aa7 	fdivs	s15, s21, s15
  52d520:	ed806a05 	fsts	s12, [r0, #20]
  52d524:	ee399a66 	fsubs	s18, s18, s13
  52d528:	edc07a06 	fsts	s15, [r0, #24]
  52d52c:	ee3aaa47 	fsubs	s20, s20, s14
  52d530:	ed809a03 	fsts	s18, [r0, #12]
  52d534:	eef77a00 	fconsts	s15, #112
  52d538:	ed80aa04 	fsts	s20, [r0, #16]
  52d53c:	e59d30e8 	ldr	r3, [sp, #232]
  52d540:	edc37a05 	fsts	s15, [r3, #20]
  52d544:	e59d30e8 	ldr	r3, [sp, #232]
  52d548:	edc38a04 	fsts	s17, [r3, #16]
  52d54c:	e59d30e8 	ldr	r3, [sp, #232]
  52d550:	e1c321ba 	strh	r2, [r3, #26]
  52d554:	e59d30e8 	ldr	r3, [sp, #232]
  52d558:	e1c3a1bc 	strh	sl, [r3, #28]
  52d55c:	e5313020 	ldr	r3, [r1, #-32]!
  52d560:	e5830004 	str	r0, [r3, #4]
  52d564:	e599001c 	ldr	r0, [r9, #28]
  52d568:	e280003c 	add	r0, r0, #60	; 0x3c
  52d56c:	eb006bbc 	bl	548464 <_ZNSt6vectorIP12b2FixtureDef13GameAllocatorIS1_EE9push_backERKS1_>
  52d570:	e1550006 	cmp	r5, r6
  52d574:	0a00000c 	beq	52d5ac <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x17b8>
  52d578:	e5943014 	ldr	r3, [r4, #20]
  52d57c:	e1530006 	cmp	r3, r6
  52d580:	1a000007 	bne	52d5a4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x17b0>
  52d584:	e59f0184 	ldr	r0, [pc, #388]	; 52d710 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x191c>
  52d588:	e3a010a6 	mov	r1, #166	; 0xa6
  52d58c:	e59f2180 	ldr	r2, [pc, #384]	; 52d714 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1920>
  52d590:	e59f3180 	ldr	r3, [pc, #384]	; 52d718 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1924>
  52d594:	e08f0000 	add	r0, pc, r0
  52d598:	e08f2002 	add	r2, pc, r2
  52d59c:	e08f3003 	add	r3, pc, r3
  52d5a0:	ebf90f76 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d5a4:	e5940014 	ldr	r0, [r4, #20]
  52d5a8:	ebf9701b 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  52d5ac:	e598300c 	ldr	r3, [r8, #12]
  52d5b0:	e3530000 	cmp	r3, #0	; 0x0
  52d5b4:	1a000007 	bne	52d5d8 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x17e4>
  52d5b8:	e59f015c 	ldr	r0, [pc, #348]	; 52d71c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1928>
  52d5bc:	e3a010a6 	mov	r1, #166	; 0xa6
  52d5c0:	e59f2158 	ldr	r2, [pc, #344]	; 52d720 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x192c>
  52d5c4:	e59f3158 	ldr	r3, [pc, #344]	; 52d724 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1930>
  52d5c8:	e08f0000 	add	r0, pc, r0
  52d5cc:	e08f2002 	add	r2, pc, r2
  52d5d0:	e08f3003 	add	r3, pc, r3
  52d5d4:	ebf90f69 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d5d8:	e598000c 	ldr	r0, [r8, #12]
  52d5dc:	ebf9700e 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  52d5e0:	e59d00ec 	ldr	r0, [sp, #236]
  52d5e4:	e3500000 	cmp	r0, #0	; 0x0
  52d5e8:	0afffe94 	beq	52d040 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x124c>
  52d5ec:	ebf96ffa 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  52d5f0:	eafffe92 	b	52d040 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x124c>
  52d5f4:	eef16ae2 	fsqrts	s13, s5
  52d5f8:	eeb69a00 	fconsts	s18, #96
  52d5fc:	ee475a89 	fmacs	s11, s15, s18
  52d600:	eef46a66 	fcmps	s13, s13
  52d604:	eef08a44 	fcpys	s17, s8
  52d608:	eef1fa10 	fmstat
  52d60c:	ee478a09 	fmacs	s17, s14, s18
  52d610:	eeb09a65 	fcpys	s18, s11
  52d614:	0a000002 	beq	52d624 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1830>
  52d618:	ee120a90 	fmrs	r0, s5
  52d61c:	ebf90c81 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  52d620:	ee060a90 	fmsr	s13, r0
  52d624:	eef67a00 	fconsts	s15, #96
  52d628:	ee268aa7 	fmuls	s16, s13, s15
  52d62c:	eaffff87 	b	52d450 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x165c>
  52d630:	ee676a07 	fmuls	s13, s14, s14
  52d634:	ee476aa7 	fmacs	s13, s15, s15
  52d638:	ee762aa2 	fadds	s5, s13, s5
  52d63c:	eeb43ae2 	fcmpes	s6, s5
  52d640:	eef1fa10 	fmstat
  52d644:	daffffea 	ble	52d5f4 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1800>
  52d648:	eef17ac3 	fsqrts	s15, s6
  52d64c:	eeb69a00 	fconsts	s18, #96
  52d650:	ee015a89 	fmacs	s10, s3, s18
  52d654:	eef47a67 	fcmps	s15, s15
  52d658:	eef08a63 	fcpys	s17, s7
  52d65c:	eef1fa10 	fmstat
  52d660:	ee418a09 	fmacs	s17, s2, s18
  52d664:	eeb09a45 	fcpys	s18, s10
  52d668:	0affff76 	beq	52d448 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1654>
  52d66c:	ee130a10 	fmrs	r0, s6
  52d670:	ebf90c6c 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  52d674:	ee070a90 	fmsr	s15, r0
  52d678:	eaffff72 	b	52d448 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1654>
  52d67c:	e1a0000a 	mov	r0, sl
  52d680:	e59a3000 	ldr	r3, [sl]
  52d684:	e1a0e00f 	mov	lr, pc
  52d688:	e593f068 	ldr	pc, [r3, #104]
  52d68c:	e1a01000 	mov	r1, r0
  52d690:	e59f0090 	ldr	r0, [pc, #144]	; 52d728 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1934>
  52d694:	e08f0000 	add	r0, pc, r0
  52d698:	eb0f5e1a 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  52d69c:	eafffe67 	b	52d040 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x124c>
  52d6a0:	00000000 	.word	0x00000000
  52d6a4:	3c23d70a 	.word	0x3c23d70a
  52d6a8:	3e4ccccd 	.word	0x3e4ccccd
  52d6ac:	42c80000 	.word	0x42c80000
  52d6b0:	0081a3c4 	.word	0x0081a3c4
  52d6b4:	007fcd48 	.word	0x007fcd48
  52d6b8:	007fcccc 	.word	0x007fcccc
  52d6bc:	0081a3d0 	.word	0x0081a3d0
  52d6c0:	007fcd00 	.word	0x007fcd00
  52d6c4:	00818ecc 	.word	0x00818ecc
  52d6c8:	007fcc18 	.word	0x007fcc18
  52d6cc:	0081a31c 	.word	0x0081a31c
  52d6d0:	007fcc4c 	.word	0x007fcc4c
  52d6d4:	007fcbe4 	.word	0x007fcbe4
  52d6d8:	0081a294 	.word	0x0081a294
  52d6dc:	007fcc18 	.word	0x007fcc18
  52d6e0:	007fcba0 	.word	0x007fcba0
  52d6e4:	0081a2a4 	.word	0x0081a2a4
  52d6e8:	007fcbd4 	.word	0x007fcbd4
  52d6ec:	007fcb70 	.word	0x007fcb70
  52d6f0:	0081a2cc 	.word	0x0081a2cc
  52d6f4:	007fcba4 	.word	0x007fcba4
  52d6f8:	007fcb3c 	.word	0x007fcb3c
  52d6fc:	0081a1ec 	.word	0x0081a1ec
  52d700:	007fcb70 	.word	0x007fcb70
  52d704:	00818ab0 	.word	0x00818ab0
  52d708:	000026a0 	.word	0x000026a0
  52d70c:	0000084c 	.word	0x0000084c
  52d710:	007fc800 	.word	0x007fc800
  52d714:	00819eb0 	.word	0x00819eb0
  52d718:	007fc834 	.word	0x007fc834
  52d71c:	007fc7cc 	.word	0x007fc7cc
  52d720:	00819e7c 	.word	0x00819e7c
  52d724:	007fc800 	.word	0x007fc800
  52d728:	008188c4 	.word	0x008188c4
  52d72c:	007fc610 	.word	0x007fc610
  52d730:	00819cc0 	.word	0x00819cc0
  52d734:	007fc644 	.word	0x007fc644
  52d738:	007fc5ec 	.word	0x007fc5ec
  52d73c:	00819d48 	.word	0x00819d48
  52d740:	007fc620 	.word	0x007fc620
  52d744:	007fc5c0 	.word	0x007fc5c0
  52d748:	00819cc4 	.word	0x00819cc4
  52d74c:	007fc5f4 	.word	0x007fc5f4
  52d750:	007fc598 	.word	0x007fc598
  52d754:	00819c48 	.word	0x00819c48
  52d758:	007fc5cc 	.word	0x007fc5cc
  52d75c:	007fc574 	.word	0x007fc574
  52d760:	00819c78 	.word	0x00819c78
  52d764:	007fc5a8 	.word	0x007fc5a8
  52d768:	007fc528 	.word	0x007fc528
  52d76c:	00819c2c 	.word	0x00819c2c
  52d770:	007fc55c 	.word	0x007fc55c
  52d774:	e51f0050 	ldr	r0, [pc, #-80]	; 52d72c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1938>
  52d778:	e3a010a6 	mov	r1, #166	; 0xa6
  52d77c:	e51f2054 	ldr	r2, [pc, #-84]	; 52d730 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x193c>
  52d780:	e51f3054 	ldr	r3, [pc, #-84]	; 52d734 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1940>
  52d784:	e08f0000 	add	r0, pc, r0
  52d788:	e08f2002 	add	r2, pc, r2
  52d78c:	e08f3003 	add	r3, pc, r3
  52d790:	ebf90efa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d794:	eafffa00 	b	52bf9c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1a8>
  52d798:	e51f0068 	ldr	r0, [pc, #-104]	; 52d738 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1944>
  52d79c:	e3a010a6 	mov	r1, #166	; 0xa6
  52d7a0:	e51f206c 	ldr	r2, [pc, #-108]	; 52d73c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1948>
  52d7a4:	e51f306c 	ldr	r3, [pc, #-108]	; 52d740 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x194c>
  52d7a8:	e08f0000 	add	r0, pc, r0
  52d7ac:	e08f2002 	add	r2, pc, r2
  52d7b0:	e08f3003 	add	r3, pc, r3
  52d7b4:	ebf90ef1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d7b8:	e5944008 	ldr	r4, [r4, #8]
  52d7bc:	e58d402c 	str	r4, [sp, #44]
  52d7c0:	eafff9ef 	b	52bf84 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x190>
  52d7c4:	e51f0088 	ldr	r0, [pc, #-136]	; 52d744 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1950>
  52d7c8:	e3a010a6 	mov	r1, #166	; 0xa6
  52d7cc:	e51f208c 	ldr	r2, [pc, #-140]	; 52d748 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1954>
  52d7d0:	e51f308c 	ldr	r3, [pc, #-140]	; 52d74c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1958>
  52d7d4:	e08f0000 	add	r0, pc, r0
  52d7d8:	e08f2002 	add	r2, pc, r2
  52d7dc:	e08f3003 	add	r3, pc, r3
  52d7e0:	ebf90ee6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d7e4:	e59d4100 	ldr	r4, [sp, #256]
  52d7e8:	eafff9e1 	b	52bf74 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x180>
  52d7ec:	e51f00a4 	ldr	r0, [pc, #-164]	; 52d750 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x195c>
  52d7f0:	e3a010a6 	mov	r1, #166	; 0xa6
  52d7f4:	e51f20a8 	ldr	r2, [pc, #-168]	; 52d754 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1960>
  52d7f8:	e51f30a8 	ldr	r3, [pc, #-168]	; 52d758 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1964>
  52d7fc:	e08f0000 	add	r0, pc, r0
  52d800:	e08f2002 	add	r2, pc, r2
  52d804:	e08f3003 	add	r3, pc, r3
  52d808:	ebf90edc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d80c:	eafff9cf 	b	52bf50 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x15c>
  52d810:	e51f00bc 	ldr	r0, [pc, #-188]	; 52d75c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1968>
  52d814:	e3a010a6 	mov	r1, #166	; 0xa6
  52d818:	e51f20c0 	ldr	r2, [pc, #-192]	; 52d760 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x196c>
  52d81c:	e51f30c0 	ldr	r3, [pc, #-192]	; 52d764 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1970>
  52d820:	e08f0000 	add	r0, pc, r0
  52d824:	e08f2002 	add	r2, pc, r2
  52d828:	e08f3003 	add	r3, pc, r3
  52d82c:	ebf90ed3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d830:	e59d4100 	ldr	r4, [sp, #256]
  52d834:	eafff9c1 	b	52bf40 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x14c>
  52d838:	e1a00004 	mov	r0, r4
  52d83c:	e5943000 	ldr	r3, [r4]
  52d840:	e1a0e00f 	mov	lr, pc
  52d844:	e593f008 	ldr	pc, [r3, #8]
  52d848:	e1a00004 	mov	r0, r4
  52d84c:	e5943000 	ldr	r3, [r4]
  52d850:	e1a0e00f 	mov	lr, pc
  52d854:	e593f004 	ldr	pc, [r3, #4]
  52d858:	eafff9af 	b	52bf1c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x128>
  52d85c:	e51f00fc 	ldr	r0, [pc, #-252]	; 52d768 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1974>
  52d860:	e3a010a6 	mov	r1, #166	; 0xa6
  52d864:	e51f2100 	ldr	r2, [pc, #-256]	; 52d76c <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x1978>
  52d868:	e51f3100 	ldr	r3, [pc, #-256]	; 52d770 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x197c>
  52d86c:	e08f0000 	add	r0, pc, r0
  52d870:	e08f2002 	add	r2, pc, r2
  52d874:	e08f3003 	add	r3, pc, r3
  52d878:	ebf90ec0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  52d87c:	e59d4104 	ldr	r4, [sp, #260]
  52d880:	eafff99e 	b	52bf00 <_ZN11SSegmentExt24CreateWallCollisionsListEPN6glitch5scene10ISceneNodeEPNS1_5IMeshEb+0x10c>

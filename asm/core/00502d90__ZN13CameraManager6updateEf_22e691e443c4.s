/* _ZN13CameraManager6updateEf
 * CameraManager::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6140
 * Address: 0x00502d90  Size: 0xfc4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 6140
 * Status: analysis listing
 */

00502d90 <_ZN13CameraManager6updateEf>:
  502d90:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  502d94:	ed2d8b0e 	vstmdb	sp!, {d8-d14}
  502d98:	e59f5428 	ldr	r5, [pc, #1064]	; 5031c8 <_ZN13CameraManager6updateEf+0x438>
  502d9c:	ee081a10 	fmsr	s16, r1
  502da0:	e59f3424 	ldr	r3, [pc, #1060]	; 5031cc <_ZN13CameraManager6updateEf+0x43c>
  502da4:	e24ddfd9 	sub	sp, sp, #868	; 0x364
  502da8:	e08f5005 	add	r5, pc, r5
  502dac:	e1a04000 	mov	r4, r0
  502db0:	e7953003 	ldr	r3, [r5, r3]
  502db4:	e5d33000 	ldrb	r3, [r3]
  502db8:	e3530000 	cmp	r3, #0	; 0x0
  502dbc:	1a000115 	bne	503218 <_ZN13CameraManager6updateEf+0x488>
  502dc0:	edd07a28 	flds	s15, [r0, #160]
  502dc4:	edd06a29 	flds	s13, [r0, #164]
  502dc8:	eef47a66 	fcmps	s15, s13
  502dcc:	eef1fa10 	fmstat
  502dd0:	0a00000b 	beq	502e04 <_ZN13CameraManager6updateEf+0x74>
  502dd4:	eeb57a00 	fconsts	s14, #80
  502dd8:	edd07a2a 	flds	s15, [r0, #168]
  502ddc:	ee286a07 	fmuls	s12, s16, s14
  502de0:	ed9f7af6 	flds	s14, [pc, #984]
  502de4:	ee867a07 	fdivs	s14, s12, s14
  502de8:	eeb76a00 	fconsts	s12, #112
  502dec:	ee766ae7 	fsubs	s13, s13, s15
  502df0:	eeb47a46 	fcmps	s14, s12
  502df4:	eef1fa10 	fmstat
  502df8:	ceb07a46 	fcpysgt	s14, s12
  502dfc:	ee467a87 	fmacs	s15, s13, s14
  502e00:	edc07a28 	fsts	s15, [r0, #160]
  502e04:	e5943004 	ldr	r3, [r4, #4]
  502e08:	edc47a2a 	fsts	s15, [r4, #168]
  502e0c:	e3530000 	cmp	r3, #0	; 0x0
  502e10:	0a000030 	beq	502ed8 <_ZN13CameraManager6updateEf+0x148>
  502e14:	e1a01004 	mov	r1, r4
  502e18:	e28d0fd5 	add	r0, sp, #852	; 0x354
  502e1c:	ebfffccd 	bl	502158 <_ZNK13CameraManager9getLookAtEv>
  502e20:	e1a00004 	mov	r0, r4
  502e24:	ebfffcab 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  502e28:	eddd6ad5 	flds	s13, [sp, #852]
  502e2c:	ed9d7ad6 	flds	s14, [sp, #856]
  502e30:	edcd6acc 	fsts	s13, [sp, #816]
  502e34:	ed8d7acd 	fsts	s14, [sp, #820]
  502e38:	eddd7ad7 	flds	s15, [sp, #860]
  502e3c:	edcd7ace 	fsts	s15, [sp, #824]
  502e40:	eeb79a00 	fconsts	s18, #112
  502e44:	e28d7e33 	add	r7, sp, #816	; 0x330
  502e48:	e28d80d4 	add	r8, sp, #212	; 0xd4
  502e4c:	eddf8ae2 	flds	s17, [pc, #904]
  502e50:	e28d6fcf 	add	r6, sp, #828	; 0x33c
  502e54:	e1a03000 	mov	r3, r0
  502e58:	ed936a00 	flds	s12, [r3]
  502e5c:	ee766ac6 	fsubs	s13, s13, s12
  502e60:	e1a00007 	mov	r0, r7
  502e64:	edcd6acc 	fsts	s13, [sp, #816]
  502e68:	edd36a01 	flds	s13, [r3, #4]
  502e6c:	ee377a66 	fsubs	s14, s14, s13
  502e70:	ed8d7acd 	fsts	s14, [sp, #820]
  502e74:	ed937a02 	flds	s14, [r3, #8]
  502e78:	ee777ac7 	fsubs	s15, s15, s14
  502e7c:	edcd7ace 	fsts	s15, [sp, #824]
  502e80:	ebfbc654 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  502e84:	e59410a0 	ldr	r1, [r4, #160]
  502e88:	e1a02007 	mov	r2, r7
  502e8c:	e1a00008 	mov	r0, r8
  502e90:	edcd8a35 	fsts	s17, [sp, #212]
  502e94:	edcd8a36 	fsts	s17, [sp, #216]
  502e98:	edcd8a37 	fsts	s17, [sp, #220]
  502e9c:	ed8d9a38 	fsts	s18, [sp, #224]
  502ea0:	ebfe8173 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  502ea4:	e5947004 	ldr	r7, [r4, #4]
  502ea8:	e1a01008 	mov	r1, r8
  502eac:	e1a00006 	mov	r0, r6
  502eb0:	e28d2fd2 	add	r2, sp, #840	; 0x348
  502eb4:	e5973000 	ldr	r3, [r7]
  502eb8:	e593810c 	ldr	r8, [r3, #268]
  502ebc:	edcd8ad3 	fsts	s17, [sp, #844]
  502ec0:	ed8d9ad4 	fsts	s18, [sp, #848]
  502ec4:	edcd8ad2 	fsts	s17, [sp, #840]
  502ec8:	ebfa18fe 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  502ecc:	e1a00007 	mov	r0, r7
  502ed0:	e1a01006 	mov	r1, r6
  502ed4:	e12fff38 	blx	r8
  502ed8:	e594301c 	ldr	r3, [r4, #28]
  502edc:	e594202c 	ldr	r2, [r4, #44]
  502ee0:	e1530002 	cmp	r3, r2
  502ee4:	0a000386 	beq	503d04 <_ZN13CameraManager6updateEf+0xf74>
  502ee8:	e3530000 	cmp	r3, #0	; 0x0
  502eec:	0a0000c9 	beq	503218 <_ZN13CameraManager6updateEf+0x488>
  502ef0:	e1a00003 	mov	r0, r3
  502ef4:	ee181a10 	fmrs	r1, s16
  502ef8:	e5933000 	ldr	r3, [r3]
  502efc:	e1a0e00f 	mov	lr, pc
  502f00:	e593f018 	ldr	pc, [r3, #24]
  502f04:	e5d43035 	ldrb	r3, [r4, #53]
  502f08:	e3530000 	cmp	r3, #0	; 0x0
  502f0c:	05c43036 	strbeq	r3, [r4, #54]
  502f10:	0a000004 	beq	502f28 <_ZN13CameraManager6updateEf+0x198>
  502f14:	eef77a00 	fconsts	s15, #112
  502f18:	ed947a17 	flds	s14, [r4, #92]
  502f1c:	eeb47ae7 	fcmpes	s14, s15
  502f20:	eef1fa10 	fmstat
  502f24:	aa0000f2 	bge	5032f4 <_ZN13CameraManager6updateEf+0x564>
  502f28:	e594301c 	ldr	r3, [r4, #28]
  502f2c:	e1a00003 	mov	r0, r3
  502f30:	e5933000 	ldr	r3, [r3]
  502f34:	e1a0e00f 	mov	lr, pc
  502f38:	e593f008 	ldr	pc, [r3, #8]
  502f3c:	e5943008 	ldr	r3, [r4, #8]
  502f40:	e3530007 	cmp	r3, #7	; 0x7
  502f44:	13530002 	cmpne	r3, #2	; 0x2
  502f48:	edd07a00 	flds	s15, [r0]
  502f4c:	edcd7acc 	fsts	s15, [sp, #816]
  502f50:	edd07a01 	flds	s15, [r0, #4]
  502f54:	edcd7acd 	fsts	s15, [sp, #820]
  502f58:	edd07a02 	flds	s15, [r0, #8]
  502f5c:	edcd7ace 	fsts	s15, [sp, #824]
  502f60:	9a00012a 	bls	503410 <_ZN13CameraManager6updateEf+0x680>
  502f64:	e5d43035 	ldrb	r3, [r4, #53]
  502f68:	e3530000 	cmp	r3, #0	; 0x0
  502f6c:	1a0000ac 	bne	503224 <_ZN13CameraManager6updateEf+0x494>
  502f70:	eef77a00 	fconsts	s15, #112
  502f74:	e59f3254 	ldr	r3, [pc, #596]	; 5031d0 <_ZN13CameraManager6updateEf+0x440>
  502f78:	e7953003 	ldr	r3, [r5, r3]
  502f7c:	e5933000 	ldr	r3, [r3]
  502f80:	e2830e52 	add	r0, r3, #1312	; 0x520
  502f84:	e2800004 	add	r0, r0, #4	; 0x4
  502f88:	ed907a00 	flds	s14, [r0]
  502f8c:	eeb47a67 	fcmps	s14, s15
  502f90:	eef1fa10 	fmstat
  502f94:	1a000005 	bne	502fb0 <_ZN13CameraManager6updateEf+0x220>
  502f98:	e2833e52 	add	r3, r3, #1312	; 0x520
  502f9c:	e2833008 	add	r3, r3, #8	; 0x8
  502fa0:	ed937a00 	flds	s14, [r3]
  502fa4:	eeb47a67 	fcmps	s14, s15
  502fa8:	eef1fa10 	fmstat
  502fac:	0a00031a 	beq	503c1c <_ZN13CameraManager6updateEf+0xe8c>
  502fb0:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  502fb4:	e1a00004 	mov	r0, r4
  502fb8:	e28d1f5a 	add	r1, sp, #360	; 0x168
  502fbc:	e3432dcc 	movt	r2, #15820	; 0x3dcc
  502fc0:	eddd7acc 	flds	s15, [sp, #816]
  502fc4:	edcd7a5a 	fsts	s15, [sp, #360]
  502fc8:	eddd7acd 	flds	s15, [sp, #820]
  502fcc:	edcd7a5b 	fsts	s15, [sp, #364]
  502fd0:	eddd7ace 	flds	s15, [sp, #824]
  502fd4:	edcd7a5c 	fsts	s15, [sp, #368]
  502fd8:	ebfffea3 	bl	502a6c <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf>
  502fdc:	e5d43035 	ldrb	r3, [r4, #53]
  502fe0:	e3530000 	cmp	r3, #0	; 0x0
  502fe4:	1a000093 	bne	503238 <_ZN13CameraManager6updateEf+0x4a8>
  502fe8:	e594301c 	ldr	r3, [r4, #28]
  502fec:	e28d6e15 	add	r6, sp, #336	; 0x150
  502ff0:	e1a00006 	mov	r0, r6
  502ff4:	e1a01003 	mov	r1, r3
  502ff8:	e5933000 	ldr	r3, [r3]
  502ffc:	e1a0e00f 	mov	lr, pc
  503000:	e593f00c 	ldr	pc, [r3, #12]
  503004:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  503008:	e1a00004 	mov	r0, r4
  50300c:	e1a01006 	mov	r1, r6
  503010:	e3432dcc 	movt	r2, #15820	; 0x3dcc
  503014:	ebfffed7 	bl	502b78 <_ZN13CameraManager21startLookAtTransitionEN6glitch4core8vector3dIfEEf>
  503018:	e5d43000 	ldrb	r3, [r4]
  50301c:	e3530000 	cmp	r3, #0	; 0x0
  503020:	1a0000c0 	bne	503328 <_ZN13CameraManager6updateEf+0x598>
  503024:	ee181a10 	fmrs	r1, s16
  503028:	e2840038 	add	r0, r4, #56	; 0x38
  50302c:	eb0047b6 	bl	514f0c <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf>
  503030:	ee181a10 	fmrs	r1, s16
  503034:	e284006c 	add	r0, r4, #108	; 0x6c
  503038:	eb0047b3 	bl	514f0c <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf>
  50303c:	eddf7a60 	flds	s15, [pc, #384]
  503040:	ee687a27 	fmuls	s15, s16, s15
  503044:	e28d0f4e 	add	r0, sp, #312	; 0x138
  503048:	eefd7ae7 	ftosizs	s15, s15
  50304c:	ee171a90 	fmrs	r1, s15
  503050:	ebfcffcf 	bl	442f94 <_ZN9Explosion13updateShakeFxEi>
  503054:	e594001c 	ldr	r0, [r4, #28]
  503058:	e28d1f4b 	add	r1, sp, #300	; 0x12c
  50305c:	edd47a14 	flds	s15, [r4, #80]
  503060:	edcd7a4b 	fsts	s15, [sp, #300]
  503064:	edd47a15 	flds	s15, [r4, #84]
  503068:	edcd7a4c 	fsts	s15, [sp, #304]
  50306c:	edd47a16 	flds	s15, [r4, #88]
  503070:	edcd7a4d 	fsts	s15, [sp, #308]
  503074:	ebfff823 	bl	501108 <_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE>
  503078:	ed946a14 	flds	s12, [r4, #80]
  50307c:	eddd7a4e 	flds	s15, [sp, #312]
  503080:	ee767a27 	fadds	s15, s12, s15
  503084:	edd46a15 	flds	s13, [r4, #84]
  503088:	ed947a16 	flds	s14, [r4, #88]
  50308c:	e5943008 	ldr	r3, [r4, #8]
  503090:	eddd5a4f 	flds	s11, [sp, #316]
  503094:	e3530007 	cmp	r3, #7	; 0x7
  503098:	13530002 	cmpne	r3, #2	; 0x2
  50309c:	ee765aa5 	fadds	s11, s13, s11
  5030a0:	edcd7a48 	fsts	s15, [sp, #288]
  5030a4:	eddd7a50 	flds	s15, [sp, #320]
  5030a8:	ee777a27 	fadds	s15, s14, s15
  5030ac:	edcd5a49 	fsts	s11, [sp, #292]
  5030b0:	ee080a10 	fmsr	s16, r0
  5030b4:	edcd7a4a 	fsts	s15, [sp, #296]
  5030b8:	8a000004 	bhi	5030d0 <_ZN13CameraManager6updateEf+0x340>
  5030bc:	eddf5a45 	flds	s11, [pc, #276]
  5030c0:	ee777ae5 	fsubs	s15, s15, s11
  5030c4:	eeb48ae7 	fcmpes	s16, s15
  5030c8:	eef1fa10 	fmstat
  5030cc:	ca000080 	bgt	5032d4 <_ZN13CameraManager6updateEf+0x544>
  5030d0:	e594301c 	ldr	r3, [r4, #28]
  5030d4:	e1a00003 	mov	r0, r3
  5030d8:	e5933000 	ldr	r3, [r3]
  5030dc:	e1a0e00f 	mov	lr, pc
  5030e0:	e593f010 	ldr	pc, [r3, #16]
  5030e4:	e3500000 	cmp	r0, #0	; 0x0
  5030e8:	0a000058 	beq	503250 <_ZN13CameraManager6updateEf+0x4c0>
  5030ec:	eef37a09 	fconsts	s15, #57
  5030f0:	ed9d7a4a 	flds	s14, [sp, #296]
  5030f4:	eeb47ae7 	fcmpes	s14, s15
  5030f8:	eef1fa10 	fmstat
  5030fc:	5a000053 	bpl	503250 <_ZN13CameraManager6updateEf+0x4c0>
  503100:	edcd7a4a 	fsts	s15, [sp, #296]
  503104:	e5943004 	ldr	r3, [r4, #4]
  503108:	e28d1e12 	add	r1, sp, #288	; 0x120
  50310c:	e28d60d4 	add	r6, sp, #212	; 0xd4
  503110:	ed9f8a31 	flds	s16, [pc, #196]
  503114:	e1a00003 	mov	r0, r3
  503118:	e5933000 	ldr	r3, [r3]
  50311c:	e1a0e00f 	mov	lr, pc
  503120:	e593f0a8 	ldr	pc, [r3, #168]
  503124:	ed947a21 	flds	s14, [r4, #132]
  503128:	eddd7a4e 	flds	s15, [sp, #312]
  50312c:	ee777a27 	fadds	s15, s14, s15
  503130:	e5943004 	ldr	r3, [r4, #4]
  503134:	ed946a22 	flds	s12, [r4, #136]
  503138:	edd46a23 	flds	s13, [r4, #140]
  50313c:	ed9d7a4f 	flds	s14, [sp, #316]
  503140:	e1a00003 	mov	r0, r3
  503144:	e28d1f42 	add	r1, sp, #264	; 0x108
  503148:	e5933000 	ldr	r3, [r3]
  50314c:	e5933100 	ldr	r3, [r3, #256]
  503150:	ee367a07 	fadds	s14, s12, s14
  503154:	edcd7a42 	fsts	s15, [sp, #264]
  503158:	eddd7a50 	flds	s15, [sp, #320]
  50315c:	ee767aa7 	fadds	s15, s13, s15
  503160:	ed8d7a43 	fsts	s14, [sp, #268]
  503164:	edcd7a44 	fsts	s15, [sp, #272]
  503168:	e12fff33 	blx	r3
  50316c:	e3a01000 	mov	r1, #0	; 0x0
  503170:	e5940004 	ldr	r0, [r4, #4]
  503174:	eb0656e1 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  503178:	e5943004 	ldr	r3, [r4, #4]
  50317c:	e1a00003 	mov	r0, r3
  503180:	e5933000 	ldr	r3, [r3]
  503184:	e1a0e00f 	mov	lr, pc
  503188:	e593f104 	ldr	pc, [r3, #260]
  50318c:	e5943004 	ldr	r3, [r4, #4]
  503190:	e1a07000 	mov	r7, r0
  503194:	e1a00003 	mov	r0, r3
  503198:	e5933000 	ldr	r3, [r3]
  50319c:	e1a0e00f 	mov	lr, pc
  5031a0:	e593f0a4 	ldr	pc, [r3, #164]
  5031a4:	ed977a00 	flds	s14, [r7]
  5031a8:	ed8d7a35 	fsts	s14, [sp, #212]
  5031ac:	edd77a01 	flds	s15, [r7, #4]
  5031b0:	edcd7a36 	fsts	s15, [sp, #216]
  5031b4:	edd76a02 	flds	s13, [r7, #8]
  5031b8:	edcd6a37 	fsts	s13, [sp, #220]
  5031bc:	ea000008 	b	5031e4 <_ZN13CameraManager6updateEf+0x454>
  5031c0:	3d072b02 	.word	0x3d072b02
  5031c4:	447a0000 	.word	0x447a0000
  5031c8:	009826fc 	.word	0x009826fc
  5031cc:	00003b04 	.word	0x00003b04
  5031d0:	00003748 	.word	0x00003748
  5031d4:	0000192c 	.word	0x0000192c
  5031d8:	42480000 	.word	0x42480000
  5031dc:	00000000 	.word	0x00000000
  5031e0:	42c80000 	.word	0x42c80000
  5031e4:	edd06a00 	flds	s13, [r0]
  5031e8:	ee377a66 	fsubs	s14, s14, s13
  5031ec:	e1a03000 	mov	r3, r0
  5031f0:	e1a00006 	mov	r0, r6
  5031f4:	ed8d7a35 	fsts	s14, [sp, #212]
  5031f8:	ed937a01 	flds	s14, [r3, #4]
  5031fc:	ee777ac7 	fsubs	s15, s15, s14
  503200:	ed8d8a37 	fsts	s16, [sp, #220]
  503204:	edcd7a36 	fsts	s15, [sp, #216]
  503208:	ebfbc572 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  50320c:	e5d43037 	ldrb	r3, [r4, #55]
  503210:	e3530000 	cmp	r3, #0	; 0x0
  503214:	1a000019 	bne	503280 <_ZN13CameraManager6updateEf+0x4f0>
  503218:	e28ddfd9 	add	sp, sp, #868	; 0x364
  50321c:	ecbd8b0e 	vldmia	sp!, {d8-d14}
  503220:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  503224:	eef77a00 	fconsts	s15, #112
  503228:	ed947a17 	flds	s14, [r4, #92]
  50322c:	eeb47ae7 	fcmpes	s14, s15
  503230:	eef1fa10 	fmstat
  503234:	aaffff4d 	bge	502f70 <_ZN13CameraManager6updateEf+0x1e0>
  503238:	eef77a00 	fconsts	s15, #112
  50323c:	ed947a24 	flds	s14, [r4, #144]
  503240:	eeb47ae7 	fcmpes	s14, s15
  503244:	eef1fa10 	fmstat
  503248:	baffff72 	blt	503018 <_ZN13CameraManager6updateEf+0x288>
  50324c:	eaffff65 	b	502fe8 <_ZN13CameraManager6updateEf+0x258>
  503250:	e5943008 	ldr	r3, [r4, #8]
  503254:	e3530007 	cmp	r3, #7	; 0x7
  503258:	13530002 	cmpne	r3, #2	; 0x2
  50325c:	8affffa8 	bhi	503104 <_ZN13CameraManager6updateEf+0x374>
  503260:	ed5f7a24 	flds	s15, [pc, #-144]
  503264:	ed9d7a4a 	flds	s14, [sp, #296]
  503268:	ee377a67 	fsubs	s14, s14, s15
  50326c:	eeb47ac8 	fcmpes	s14, s16
  503270:	eef1fa10 	fmstat
  503274:	4e787a27 	faddsmi	s15, s16, s15
  503278:	4dcd7a4a 	fstsmi	s15, [sp, #296]
  50327c:	eaffffa0 	b	503104 <_ZN13CameraManager6updateEf+0x374>
  503280:	ebfa3666 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  503284:	eb014da0 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  503288:	e3500000 	cmp	r0, #0	; 0x0
  50328c:	0a00024c 	beq	503bc4 <_ZN13CameraManager6updateEf+0xe34>
  503290:	e594301c 	ldr	r3, [r4, #28]
  503294:	e3530000 	cmp	r3, #0	; 0x0
  503298:	0a000249 	beq	503bc4 <_ZN13CameraManager6updateEf+0xe34>
  50329c:	ebfa36a3 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  5032a0:	e1a05000 	mov	r5, r0
  5032a4:	e1a00004 	mov	r0, r4
  5032a8:	ebfffb8a 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  5032ac:	eef77a00 	fconsts	s15, #112
  5032b0:	e1a02006 	mov	r2, r6
  5032b4:	e28d30fc 	add	r3, sp, #252	; 0xfc
  5032b8:	ed8d8a40 	fsts	s16, [sp, #256]
  5032bc:	ed8d8a3f 	fsts	s16, [sp, #252]
  5032c0:	edcd7a41 	fsts	s15, [sp, #260]
  5032c4:	e1a01000 	mov	r1, r0
  5032c8:	e1a00005 	mov	r0, r5
  5032cc:	eb00fa5b 	bl	541c40 <_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_>
  5032d0:	eaffffd0 	b	503218 <_ZN13CameraManager6updateEf+0x488>
  5032d4:	e594001c 	ldr	r0, [r4, #28]
  5032d8:	e28d1f45 	add	r1, sp, #276	; 0x114
  5032dc:	ed8d6a45 	fsts	s12, [sp, #276]
  5032e0:	edcd6a46 	fsts	s13, [sp, #280]
  5032e4:	ed8d7a47 	fsts	s14, [sp, #284]
  5032e8:	ebfff786 	bl	501108 <_ZNK6Camera9getHeightEN6glitch4core8vector3dIfEE>
  5032ec:	ee080a10 	fmsr	s16, r0
  5032f0:	eaffff76 	b	5030d0 <_ZN13CameraManager6updateEf+0x340>
  5032f4:	ed947a24 	flds	s14, [r4, #144]
  5032f8:	eeb47ae7 	fcmpes	s14, s15
  5032fc:	eef1fa10 	fmstat
  503300:	baffff08 	blt	502f28 <_ZN13CameraManager6updateEf+0x198>
  503304:	e594301c 	ldr	r3, [r4, #28]
  503308:	e1a00003 	mov	r0, r3
  50330c:	e5933000 	ldr	r3, [r3]
  503310:	e1a0e00f 	mov	lr, pc
  503314:	e593f01c 	ldr	pc, [r3, #28]
  503318:	e3a03000 	mov	r3, #0	; 0x0
  50331c:	e5c43036 	strb	r3, [r4, #54]
  503320:	e5c43035 	strb	r3, [r4, #53]
  503324:	eafffeff 	b	502f28 <_ZN13CameraManager6updateEf+0x198>
  503328:	e5943004 	ldr	r3, [r4, #4]
  50332c:	e3a06001 	mov	r6, #1	; 0x1
  503330:	ed5f8a57 	flds	s17, [pc, #-348]
  503334:	e1a00003 	mov	r0, r3
  503338:	e5933000 	ldr	r3, [r3]
  50333c:	e1a0e00f 	mov	lr, pc
  503340:	e593f0a4 	ldr	pc, [r3, #164]
  503344:	e5943004 	ldr	r3, [r4, #4]
  503348:	edd07a02 	flds	s15, [r0, #8]
  50334c:	edd06a00 	flds	s13, [r0]
  503350:	ed907a01 	flds	s14, [r0, #4]
  503354:	edc46a14 	fsts	s13, [r4, #80]
  503358:	ed847a15 	fsts	s14, [r4, #84]
  50335c:	edc46a0e 	fsts	s13, [r4, #56]
  503360:	ed847a0f 	fsts	s14, [r4, #60]
  503364:	edc47a16 	fsts	s15, [r4, #88]
  503368:	edc47a10 	fsts	s15, [r4, #64]
  50336c:	edc48a17 	fsts	s17, [r4, #92]
  503370:	e5846060 	str	r6, [r4, #96]
  503374:	e1a00003 	mov	r0, r3
  503378:	e5c46064 	strb	r6, [r4, #100]
  50337c:	eddd7acc 	flds	s15, [sp, #816]
  503380:	edc47a11 	fsts	s15, [r4, #68]
  503384:	eddd7acd 	flds	s15, [sp, #820]
  503388:	edc47a12 	fsts	s15, [r4, #72]
  50338c:	eddd7ace 	flds	s15, [sp, #824]
  503390:	edc47a13 	fsts	s15, [r4, #76]
  503394:	e5933000 	ldr	r3, [r3]
  503398:	e1a0e00f 	mov	lr, pc
  50339c:	e593f104 	ldr	pc, [r3, #260]
  5033a0:	e594201c 	ldr	r2, [r4, #28]
  5033a4:	e1a01002 	mov	r1, r2
  5033a8:	e1a03000 	mov	r3, r0
  5033ac:	e28d0f51 	add	r0, sp, #324	; 0x144
  5033b0:	ed93aa02 	flds	s20, [r3, #8]
  5033b4:	ed939a00 	flds	s18, [r3]
  5033b8:	edd39a01 	flds	s19, [r3, #4]
  5033bc:	e5923000 	ldr	r3, [r2]
  5033c0:	e1a0e00f 	mov	lr, pc
  5033c4:	e593f00c 	ldr	pc, [r3, #12]
  5033c8:	ed849a21 	fsts	s18, [r4, #132]
  5033cc:	edc49a22 	fsts	s19, [r4, #136]
  5033d0:	ed84aa23 	fsts	s20, [r4, #140]
  5033d4:	edc48a24 	fsts	s17, [r4, #144]
  5033d8:	e5c46098 	strb	r6, [r4, #152]
  5033dc:	ed849a1b 	fsts	s18, [r4, #108]
  5033e0:	edc49a1c 	fsts	s19, [r4, #112]
  5033e4:	ed84aa1d 	fsts	s20, [r4, #116]
  5033e8:	e5846094 	str	r6, [r4, #148]
  5033ec:	eddd7a51 	flds	s15, [sp, #324]
  5033f0:	edc47a1e 	fsts	s15, [r4, #120]
  5033f4:	eddd7a52 	flds	s15, [sp, #328]
  5033f8:	edc47a1f 	fsts	s15, [r4, #124]
  5033fc:	eddd7a53 	flds	s15, [sp, #332]
  503400:	e3a03000 	mov	r3, #0	; 0x0
  503404:	edc47a20 	fsts	s15, [r4, #128]
  503408:	e5c43000 	strb	r3, [r4]
  50340c:	eaffff04 	b	503024 <_ZN13CameraManager6updateEf+0x294>
  503410:	e594301c 	ldr	r3, [r4, #28]
  503414:	e28d7fc9 	add	r7, sp, #804	; 0x324
  503418:	ed5f9a91 	flds	s19, [pc, #-580]
  50341c:	eef18a04 	fconsts	s17, #20
  503420:	e1a00003 	mov	r0, r3
  503424:	ed1f9a93 	flds	s18, [pc, #-588]
  503428:	e5933000 	ldr	r3, [r3]
  50342c:	e28d6024 	add	r6, sp, #36	; 0x24
  503430:	e1a0e00f 	mov	lr, pc
  503434:	e593f008 	ldr	pc, [r3, #8]
  503438:	e594301c 	ldr	r3, [r4, #28]
  50343c:	e1a01003 	mov	r1, r3
  503440:	e5933000 	ldr	r3, [r3]
  503444:	e1a08000 	mov	r8, r0
  503448:	e28d0fc6 	add	r0, sp, #792	; 0x318
  50344c:	e1a0e00f 	mov	lr, pc
  503450:	e593f00c 	ldr	pc, [r3, #12]
  503454:	ed987a00 	flds	s14, [r8]
  503458:	eddd6ac6 	flds	s13, [sp, #792]
  50345c:	ed8d7ac9 	fsts	s14, [sp, #804]
  503460:	ee377a66 	fsubs	s14, s14, s13
  503464:	edd87a01 	flds	s15, [r8, #4]
  503468:	eddd6ac7 	flds	s13, [sp, #796]
  50346c:	e1a00007 	mov	r0, r7
  503470:	edcd9acb 	fsts	s19, [sp, #812]
  503474:	ee777ae6 	fsubs	s15, s15, s13
  503478:	ed8d7ac9 	fsts	s14, [sp, #804]
  50347c:	edcd7aca 	fsts	s15, [sp, #808]
  503480:	ebfbc4d4 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  503484:	eef37a09 	fconsts	s15, #57
  503488:	eddd6ac9 	flds	s13, [sp, #804]
  50348c:	ed9d7aca 	flds	s14, [sp, #808]
  503490:	e594301c 	ldr	r3, [r4, #28]
  503494:	e28d0fbd 	add	r0, sp, #756	; 0x2f4
  503498:	edcd9ac5 	fsts	s19, [sp, #788]
  50349c:	e1a01003 	mov	r1, r3
  5034a0:	ee277a27 	fmuls	s14, s14, s15
  5034a4:	ee667ae7 	fnmuls	s15, s13, s15
  5034a8:	ed8d7ac3 	fsts	s14, [sp, #780]
  5034ac:	edcd7ac4 	fsts	s15, [sp, #784]
  5034b0:	e5933000 	ldr	r3, [r3]
  5034b4:	e1a0e00f 	mov	lr, pc
  5034b8:	e593f00c 	ldr	pc, [r3, #12]
  5034bc:	eddd7ac3 	flds	s15, [sp, #780]
  5034c0:	ed9d7abd 	flds	s14, [sp, #756]
  5034c4:	ee377a27 	fadds	s14, s14, s15
  5034c8:	eddd6abe 	flds	s13, [sp, #760]
  5034cc:	eddd7ac4 	flds	s15, [sp, #784]
  5034d0:	edddcabf 	flds	s25, [sp, #764]
  5034d4:	e594301c 	ldr	r3, [r4, #28]
  5034d8:	e1a00003 	mov	r0, r3
  5034dc:	ee767aa7 	fadds	s15, s13, s15
  5034e0:	eddd6ac5 	flds	s13, [sp, #788]
  5034e4:	ee7ccaa6 	fadds	s25, s25, s13
  5034e8:	eddd6ac9 	flds	s13, [sp, #804]
  5034ec:	ee067aa8 	fmacs	s14, s13, s17
  5034f0:	eddd6acb 	flds	s13, [sp, #812]
  5034f4:	ed8d7ac0 	fsts	s14, [sp, #768]
  5034f8:	ee46caa8 	fmacs	s25, s13, s17
  5034fc:	ed9d7aca 	flds	s14, [sp, #808]
  503500:	ee477a28 	fmacs	s15, s14, s17
  503504:	edcdcac2 	fsts	s25, [sp, #776]
  503508:	edcd7ac1 	fsts	s15, [sp, #772]
  50350c:	e5933000 	ldr	r3, [r3]
  503510:	e1a0e00f 	mov	lr, pc
  503514:	e593f008 	ldr	pc, [r3, #8]
  503518:	eddd7ac3 	flds	s15, [sp, #780]
  50351c:	e594301c 	ldr	r3, [r4, #28]
  503520:	e1a01003 	mov	r1, r3
  503524:	ed907a00 	flds	s14, [r0]
  503528:	ee377a27 	fadds	s14, s14, s15
  50352c:	edd06a01 	flds	s13, [r0, #4]
  503530:	ed90da02 	flds	s26, [r0, #8]
  503534:	eddd7ac4 	flds	s15, [sp, #784]
  503538:	e28d0e2d 	add	r0, sp, #720	; 0x2d0
  50353c:	ee767aa7 	fadds	s15, s13, s15
  503540:	eddd6ac5 	flds	s13, [sp, #788]
  503544:	ee3dda26 	fadds	s26, s26, s13
  503548:	eddd6ac9 	flds	s13, [sp, #804]
  50354c:	ee067aa8 	fmacs	s14, s13, s17
  503550:	eddd6acb 	flds	s13, [sp, #812]
  503554:	ed8d7aba 	fsts	s14, [sp, #744]
  503558:	ee06daa8 	fmacs	s26, s13, s17
  50355c:	ed9d7aca 	flds	s14, [sp, #808]
  503560:	ee477a28 	fmacs	s15, s14, s17
  503564:	ed8ddabc 	fsts	s26, [sp, #752]
  503568:	edcd7abb 	fsts	s15, [sp, #748]
  50356c:	e5933000 	ldr	r3, [r3]
  503570:	e1a0e00f 	mov	lr, pc
  503574:	e593f00c 	ldr	pc, [r3, #12]
  503578:	eddd7ac3 	flds	s15, [sp, #780]
  50357c:	ed9d7ab4 	flds	s14, [sp, #720]
  503580:	ee377a67 	fsubs	s14, s14, s15
  503584:	eddd6ab5 	flds	s13, [sp, #724]
  503588:	eddd7ac4 	flds	s15, [sp, #784]
  50358c:	eddddab6 	flds	s27, [sp, #728]
  503590:	e594301c 	ldr	r3, [r4, #28]
  503594:	e1a00003 	mov	r0, r3
  503598:	ee767ae7 	fsubs	s15, s13, s15
  50359c:	eddd6ac5 	flds	s13, [sp, #788]
  5035a0:	ee7ddae6 	fsubs	s27, s27, s13
  5035a4:	eddd6ac9 	flds	s13, [sp, #804]
  5035a8:	ee067aa8 	fmacs	s14, s13, s17
  5035ac:	eddd6acb 	flds	s13, [sp, #812]
  5035b0:	ed8d7ab7 	fsts	s14, [sp, #732]
  5035b4:	ee46daa8 	fmacs	s27, s13, s17
  5035b8:	ed9d7aca 	flds	s14, [sp, #808]
  5035bc:	ee477a28 	fmacs	s15, s14, s17
  5035c0:	edcddab9 	fsts	s27, [sp, #740]
  5035c4:	edcd7ab8 	fsts	s15, [sp, #736]
  5035c8:	e5933000 	ldr	r3, [r3]
  5035cc:	e1a0e00f 	mov	lr, pc
  5035d0:	e593f008 	ldr	pc, [r3, #8]
  5035d4:	eddd7ac3 	flds	s15, [sp, #780]
  5035d8:	edddbab7 	flds	s23, [sp, #732]
  5035dc:	edddaaba 	flds	s21, [sp, #744]
  5035e0:	eddd9ac0 	flds	s19, [sp, #768]
  5035e4:	ed9dcab8 	flds	s24, [sp, #736]
  5035e8:	ed9dbabb 	flds	s22, [sp, #748]
  5035ec:	ed9daac1 	flds	s20, [sp, #772]
  5035f0:	e594301c 	ldr	r3, [r4, #28]
  5035f4:	e1a01003 	mov	r1, r3
  5035f8:	ed907a00 	flds	s14, [r0]
  5035fc:	ee377a67 	fsubs	s14, s14, s15
  503600:	eddd7ac9 	flds	s15, [sp, #804]
  503604:	edd06a01 	flds	s13, [r0, #4]
  503608:	ed90ea02 	flds	s28, [r0, #8]
  50360c:	e28d0fae 	add	r0, sp, #696	; 0x2b8
  503610:	ee077aa8 	fmacs	s14, s15, s17
  503614:	eddd7ac4 	flds	s15, [sp, #784]
  503618:	ee767ae7 	fsubs	s15, s13, s15
  50361c:	eddd6aca 	flds	s13, [sp, #808]
  503620:	ed8d7ab1 	fsts	s14, [sp, #708]
  503624:	ee467aa8 	fmacs	s15, s13, s17
  503628:	eef4bac7 	fcmpes	s23, s14
  50362c:	edcd7ab2 	fsts	s15, [sp, #712]
  503630:	eef1fa10 	fmstat
  503634:	deb06a6b 	fcpysle	s12, s23
  503638:	ceb06a47 	fcpysgt	s12, s14
  50363c:	eeb46aea 	fcmpes	s12, s21
  503640:	eef1fa10 	fmstat
  503644:	5eb06a6a 	fcpyspl	s12, s21
  503648:	eeb46ae9 	fcmpes	s12, s19
  50364c:	eef1fa10 	fmstat
  503650:	eeb4cae7 	fcmpes	s24, s15
  503654:	5eb06a69 	fcpyspl	s12, s19
  503658:	eef1fa10 	fmstat
  50365c:	def06a4c 	fcpysle	s13, s24
  503660:	cef06a67 	fcpysgt	s13, s15
  503664:	eef46acb 	fcmpes	s13, s22
  503668:	eef1fa10 	fmstat
  50366c:	5ef06a4b 	fcpyspl	s13, s22
  503670:	eef46aca 	fcmpes	s13, s20
  503674:	eef1fa10 	fmstat
  503678:	eef4bac7 	fcmpes	s23, s14
  50367c:	5ef06a4a 	fcpyspl	s13, s20
  503680:	eef1fa10 	fmstat
  503684:	5eb07a6b 	fcpyspl	s14, s23
  503688:	eef4aac7 	fcmpes	s21, s14
  50368c:	eef1fa10 	fmstat
  503690:	5eb07a6a 	fcpyspl	s14, s21
  503694:	eef49ac7 	fcmpes	s19, s14
  503698:	eef1fa10 	fmstat
  50369c:	eeb4cae7 	fcmpes	s24, s15
  5036a0:	5eb07a69 	fcpyspl	s14, s19
  5036a4:	eef1fa10 	fmstat
  5036a8:	5ef07a4c 	fcpyspl	s15, s24
  5036ac:	eeb4bae7 	fcmpes	s22, s15
  5036b0:	eef1fa10 	fmstat
  5036b4:	5ef07a4b 	fcpyspl	s15, s22
  5036b8:	ee877a09 	fdivs	s14, s14, s18
  5036bc:	eeb4aae7 	fcmpes	s20, s15
  5036c0:	ed8d7a31 	fsts	s14, [sp, #196]
  5036c4:	ed9d7ac5 	flds	s14, [sp, #788]
  5036c8:	eef1fa10 	fmstat
  5036cc:	5ef07a4a 	fcpyspl	s15, s20
  5036d0:	eec77a89 	fdivs	s15, s15, s18
  5036d4:	ee866a09 	fdivs	s12, s12, s18
  5036d8:	edcd7a32 	fsts	s15, [sp, #200]
  5036dc:	eddd7acb 	flds	s15, [sp, #812]
  5036e0:	eec66a89 	fdivs	s13, s13, s18
  5036e4:	ed8d6a2f 	fsts	s12, [sp, #188]
  5036e8:	ee3eea47 	fsubs	s28, s28, s14
  5036ec:	edcd6a30 	fsts	s13, [sp, #192]
  5036f0:	ee07eaa8 	fmacs	s28, s15, s17
  5036f4:	ed8deab3 	fsts	s28, [sp, #716]
  5036f8:	e5933000 	ldr	r3, [r3]
  5036fc:	e1a0e00f 	mov	lr, pc
  503700:	e593f00c 	ldr	pc, [r3, #12]
  503704:	e594301c 	ldr	r3, [r4, #28]
  503708:	e1a00003 	mov	r0, r3
  50370c:	e5933000 	ldr	r3, [r3]
  503710:	e1a0e00f 	mov	lr, pc
  503714:	e593f008 	ldr	pc, [r3, #8]
  503718:	ed9d7ab0 	flds	s14, [sp, #704]
  50371c:	e594301c 	ldr	r3, [r4, #28]
  503720:	e1a01003 	mov	r1, r3
  503724:	edd07a02 	flds	s15, [r0, #8]
  503728:	eef47ac7 	fcmpes	s15, s14
  50372c:	e28d0fab 	add	r0, sp, #684	; 0x2ac
  503730:	eef1fa10 	fmstat
  503734:	5ef07a47 	fcpyspl	s15, s14
  503738:	eec77a89 	fdivs	s15, s15, s18
  50373c:	edcd7a33 	fsts	s15, [sp, #204]
  503740:	e5933000 	ldr	r3, [r3]
  503744:	e1a0e00f 	mov	lr, pc
  503748:	e593f00c 	ldr	pc, [r3, #12]
  50374c:	e594301c 	ldr	r3, [r4, #28]
  503750:	e1a00003 	mov	r0, r3
  503754:	e5933000 	ldr	r3, [r3]
  503758:	e1a0e00f 	mov	lr, pc
  50375c:	e593f008 	ldr	pc, [r3, #8]
  503760:	ed9d7aad 	flds	s14, [sp, #692]
  503764:	e3a01004 	mov	r1, #4	; 0x4
  503768:	edd07a02 	flds	s15, [r0, #8]
  50376c:	eeb47ae7 	fcmpes	s14, s15
  503770:	e1a00006 	mov	r0, r6
  503774:	eef1fa10 	fmstat
  503778:	5ef07a47 	fcpyspl	s15, s14
  50377c:	eec77a89 	fdivs	s15, s15, s18
  503780:	edcd7a34 	fsts	s15, [sp, #208]
  503784:	ebfb4719 	bl	3d53f0 <_ZN17AABBQueryCallbackC1E14EAABBQueryType>
  503788:	e51f35bc 	ldr	r3, [pc, #-1468]	; 5031d4 <_ZN13CameraManager6updateEf+0x444>
  50378c:	e1a01006 	mov	r1, r6
  503790:	e28d20bc 	add	r2, sp, #188	; 0xbc
  503794:	eddd7ab1 	flds	s15, [sp, #708]
  503798:	edcd9a21 	fsts	s19, [sp, #132]
  50379c:	edcd7a2a 	fsts	s15, [sp, #168]
  5037a0:	e7953003 	ldr	r3, [r5, r3]
  5037a4:	eddd7ab2 	flds	s15, [sp, #712]
  5037a8:	ed8daa22 	fsts	s20, [sp, #136]
  5037ac:	edcd7a2b 	fsts	s15, [sp, #172]
  5037b0:	edcdca23 	fsts	s25, [sp, #140]
  5037b4:	edcdaa24 	fsts	s21, [sp, #144]
  5037b8:	e5930000 	ldr	r0, [r3]
  5037bc:	ed8dba25 	fsts	s22, [sp, #148]
  5037c0:	ed8dda26 	fsts	s26, [sp, #152]
  5037c4:	edcdba27 	fsts	s23, [sp, #156]
  5037c8:	ed8dca28 	fsts	s24, [sp, #160]
  5037cc:	edcdda29 	fsts	s27, [sp, #164]
  5037d0:	ed8dea2c 	fsts	s28, [sp, #176]
  5037d4:	eb11a5b1 	bl	96cea0 <_ZNK7b2World9QueryAABBEP15b2QueryCallbackRK6b2AABB>
  5037d8:	eef77a00 	fconsts	s15, #112
  5037dc:	ed9d7a2d 	flds	s14, [sp, #180]
  5037e0:	eeb47ae7 	fcmpes	s14, s15
  5037e4:	eef1fa10 	fmstat
  5037e8:	4a00004a 	bmi	503918 <_ZN13CameraManager6updateEf+0xb88>
  5037ec:	eddd6a2e 	flds	s13, [sp, #184]
  5037f0:	eef46ae7 	fcmpes	s13, s15
  5037f4:	eef1fa10 	fmstat
  5037f8:	4a000046 	bmi	503918 <_ZN13CameraManager6updateEf+0xb88>
  5037fc:	e594201c 	ldr	r2, [r4, #28]
  503800:	e5923004 	ldr	r3, [r2, #4]
  503804:	e3530000 	cmp	r3, #0	; 0x0
  503808:	0a00003d 	beq	503904 <_ZN13CameraManager6updateEf+0xb74>
  50380c:	e28d7f6f 	add	r7, sp, #444	; 0x1bc
  503810:	eddf8aea 	flds	s17, [pc, #936]
  503814:	e1a01002 	mov	r1, r2
  503818:	edcd8a72 	fsts	s17, [sp, #456]
  50381c:	edcd8a73 	fsts	s17, [sp, #460]
  503820:	edcd8a74 	fsts	s17, [sp, #464]
  503824:	e1a00007 	mov	r0, r7
  503828:	e5923000 	ldr	r3, [r2]
  50382c:	e28daf69 	add	sl, sp, #420	; 0x1a4
  503830:	e592b004 	ldr	fp, [r2, #4]
  503834:	e1a0e00f 	mov	lr, pc
  503838:	e593f00c 	ldr	pc, [r3, #12]
  50383c:	e28d2e1b 	add	r2, sp, #432	; 0x1b0
  503840:	e1a0000a 	mov	r0, sl
  503844:	e28d1e33 	add	r1, sp, #816	; 0x330
  503848:	ed9f9ad5 	flds	s18, [pc, #852]
  50384c:	edcd8a6c 	fsts	s17, [sp, #432]
  503850:	edcd8a6d 	fsts	s17, [sp, #436]
  503854:	ed8d9a6e 	fsts	s18, [sp, #440]
  503858:	ebfbc3ce 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  50385c:	e594301c 	ldr	r3, [r4, #28]
  503860:	e28d8f66 	add	r8, sp, #408	; 0x198
  503864:	e28d6f63 	add	r6, sp, #396	; 0x18c
  503868:	e1a01003 	mov	r1, r3
  50386c:	e1a00008 	mov	r0, r8
  503870:	e5933000 	ldr	r3, [r3]
  503874:	e28d9f72 	add	r9, sp, #456	; 0x1c8
  503878:	e1a0e00f 	mov	lr, pc
  50387c:	e593f00c 	ldr	pc, [r3, #12]
  503880:	e1a0100a 	mov	r1, sl
  503884:	e1a02008 	mov	r2, r8
  503888:	e1a00006 	mov	r0, r6
  50388c:	ebfbc3f7 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  503890:	e3a0c000 	mov	ip, #0	; 0x0
  503894:	e1a0000b 	mov	r0, fp
  503898:	e1a01007 	mov	r1, r7
  50389c:	e1a02006 	mov	r2, r6
  5038a0:	e1a0300c 	mov	r3, ip
  5038a4:	e3a0e001 	mov	lr, #1	; 0x1
  5038a8:	e58dc008 	str	ip, [sp, #8]
  5038ac:	e58de004 	str	lr, [sp, #4]
  5038b0:	e58de000 	str	lr, [sp]
  5038b4:	e58d900c 	str	r9, [sp, #12]
  5038b8:	e58dc010 	str	ip, [sp, #16]
  5038bc:	e58dc014 	str	ip, [sp, #20]
  5038c0:	e58dc018 	str	ip, [sp, #24]
  5038c4:	ebfb2442 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  5038c8:	e3500000 	cmp	r0, #0	; 0x0
  5038cc:	1a00000c 	bne	503904 <_ZN13CameraManager6updateEf+0xb74>
  5038d0:	e1a01009 	mov	r1, r9
  5038d4:	e28d0f5d 	add	r0, sp, #372	; 0x174
  5038d8:	e28d2d06 	add	r2, sp, #384	; 0x180
  5038dc:	edcd8a61 	fsts	s17, [sp, #388]
  5038e0:	ed8d9a62 	fsts	s18, [sp, #392]
  5038e4:	edcd8a60 	fsts	s17, [sp, #384]
  5038e8:	ebfbc3e0 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  5038ec:	eddd7a5d 	flds	s15, [sp, #372]
  5038f0:	edcd7acc 	fsts	s15, [sp, #816]
  5038f4:	eddd7a5e 	flds	s15, [sp, #376]
  5038f8:	edcd7acd 	fsts	s15, [sp, #820]
  5038fc:	eddd7a5f 	flds	s15, [sp, #380]
  503900:	edcd7ace 	fsts	s15, [sp, #824]
  503904:	e59f32a0 	ldr	r3, [pc, #672]	; 503bac <_ZN13CameraManager6updateEf+0xe1c>
  503908:	e7953003 	ldr	r3, [r5, r3]
  50390c:	e2833008 	add	r3, r3, #8	; 0x8
  503910:	e58d3024 	str	r3, [sp, #36]
  503914:	eafffd92 	b	502f64 <_ZN13CameraManager6updateEf+0x1d4>
  503918:	e594301c 	ldr	r3, [r4, #28]
  50391c:	e3a08002 	mov	r8, #2	; 0x2
  503920:	e59f1288 	ldr	r1, [pc, #648]	; 503bb0 <_ZN13CameraManager6updateEf+0xe20>
  503924:	e3a09000 	mov	r9, #0	; 0x0
  503928:	e5930004 	ldr	r0, [r3, #4]
  50392c:	e08f1001 	add	r1, pc, r1
  503930:	e5d1c000 	ldrb	ip, [r1]
  503934:	e590304c 	ldr	r3, [r0, #76]
  503938:	e1c3a1d8 	ldrd	sl, [r3, #24]
  50393c:	e00a2008 	and	r2, sl, r8
  503940:	e00b3009 	and	r3, fp, r9
  503944:	e1922003 	orrs	r2, r2, r3
  503948:	11a02000 	movne	r2, r0
  50394c:	e35c0000 	cmp	ip, #0	; 0x0
  503950:	1a000036 	bne	503a30 <_ZN13CameraManager6updateEf+0xca0>
  503954:	e3520000 	cmp	r2, #0	; 0x0
  503958:	0a000009 	beq	503984 <_ZN13CameraManager6updateEf+0xbf4>
  50395c:	e30038b8 	movw	r3, #2232	; 0x8b8
  503960:	e3a08001 	mov	r8, #1	; 0x1
  503964:	e3a09000 	mov	r9, #0	; 0x0
  503968:	e182a0d3 	ldrd	sl, [r2, r3]
  50396c:	e00b3009 	and	r3, fp, r9
  503970:	e00a2008 	and	r2, sl, r8
  503974:	e1920003 	orrs	r0, r2, r3
  503978:	13a03001 	movne	r3, #1	; 0x1
  50397c:	15c13000 	strbne	r3, [r1]
  503980:	1a00002a 	bne	503a30 <_ZN13CameraManager6updateEf+0xca0>
  503984:	eef08a47 	fcpys	s17, s14
  503988:	ed9d9a2e 	flds	s18, [sp, #184]
  50398c:	eeb49ae8 	fcmpes	s18, s17
  503990:	eef1fa10 	fmstat
  503994:	da0000b4 	ble	503c6c <_ZN13CameraManager6updateEf+0xedc>
  503998:	e2868060 	add	r8, r6, #96	; 0x60
  50399c:	e28daf96 	add	sl, sp, #600	; 0x258
  5039a0:	e286106c 	add	r1, r6, #108	; 0x6c
  5039a4:	e1a0000a 	mov	r0, sl
  5039a8:	e1a02008 	mov	r2, r8
  5039ac:	e28d6f93 	add	r6, sp, #588	; 0x24c
  5039b0:	ebfbc3ae 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  5039b4:	e1a0100a 	mov	r1, sl
  5039b8:	e1a00006 	mov	r0, r6
  5039bc:	ee182a90 	fmrs	r2, s17
  5039c0:	e28dad09 	add	sl, sp, #576	; 0x240
  5039c4:	ebfbc39c 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  5039c8:	e1a01008 	mov	r1, r8
  5039cc:	e1a02006 	mov	r2, r6
  5039d0:	e1a0000a 	mov	r0, sl
  5039d4:	e28d8f8d 	add	r8, sp, #564	; 0x234
  5039d8:	ebfbc36e 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5039dc:	e1a0100a 	mov	r1, sl
  5039e0:	e1a00008 	mov	r0, r8
  5039e4:	e28d2fc3 	add	r2, sp, #780	; 0x30c
  5039e8:	ebfbc3a0 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  5039ec:	e28d6f8a 	add	r6, sp, #552	; 0x228
  5039f0:	e3002000 	movw	r2, #0	; 0x0
  5039f4:	e1a01007 	mov	r1, r7
  5039f8:	e1a00006 	mov	r0, r6
  5039fc:	e34420a0 	movt	r2, #16544	; 0x40a0
  503a00:	ebfbc38d 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  503a04:	e1a01008 	mov	r1, r8
  503a08:	e1a02006 	mov	r2, r6
  503a0c:	e28d0f87 	add	r0, sp, #540	; 0x21c
  503a10:	ebfbc396 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  503a14:	eddd7a87 	flds	s15, [sp, #540]
  503a18:	edcd7acc 	fsts	s15, [sp, #816]
  503a1c:	eddd7a88 	flds	s15, [sp, #544]
  503a20:	edcd7acd 	fsts	s15, [sp, #820]
  503a24:	eddd7a89 	flds	s15, [sp, #548]
  503a28:	edcd7ace 	fsts	s15, [sp, #824]
  503a2c:	eaffff72 	b	5037fc <_ZN13CameraManager6updateEf+0xa6c>
  503a30:	ebfa1c30 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  503a34:	e59030bc 	ldr	r3, [r0, #188]
  503a38:	e5d3306a 	ldrb	r3, [r3, #106]
  503a3c:	e3530000 	cmp	r3, #0	; 0x0
  503a40:	1a000080 	bne	503c48 <_ZN13CameraManager6updateEf+0xeb8>
  503a44:	e59f3168 	ldr	r3, [pc, #360]	; 503bb4 <_ZN13CameraManager6updateEf+0xe24>
  503a48:	eddd8a2d 	flds	s17, [sp, #180]
  503a4c:	eeb07a68 	fcpys	s14, s17
  503a50:	e08f3003 	add	r3, pc, r3
  503a54:	e5d33000 	ldrb	r3, [r3]
  503a58:	e3530000 	cmp	r3, #0	; 0x0
  503a5c:	0affffc8 	beq	503984 <_ZN13CameraManager6updateEf+0xbf4>
  503a60:	eef77a00 	fconsts	s15, #112
  503a64:	eef48a67 	fcmps	s17, s15
  503a68:	eef1fa10 	fmstat
  503a6c:	0a000003 	beq	503a80 <_ZN13CameraManager6updateEf+0xcf0>
  503a70:	ed9d9a2e 	flds	s18, [sp, #184]
  503a74:	eeb49a67 	fcmps	s18, s15
  503a78:	eef1fa10 	fmstat
  503a7c:	1affffc2 	bne	50398c <_ZN13CameraManager6updateEf+0xbfc>
  503a80:	e594301c 	ldr	r3, [r4, #28]
  503a84:	e5932004 	ldr	r2, [r3, #4]
  503a88:	e3520000 	cmp	r2, #0	; 0x0
  503a8c:	0a00000a 	beq	503abc <_ZN13CameraManager6updateEf+0xd2c>
  503a90:	e592104c 	ldr	r1, [r2, #76]
  503a94:	e3a08002 	mov	r8, #2	; 0x2
  503a98:	e3a09000 	mov	r9, #0	; 0x0
  503a9c:	e1c1a1d8 	ldrd	sl, [r1, #24]
  503aa0:	e00a0008 	and	r0, sl, r8
  503aa4:	e00b1009 	and	r1, fp, r9
  503aa8:	e190c001 	orrs	ip, r0, r1
  503aac:	0a000002 	beq	503abc <_ZN13CameraManager6updateEf+0xd2c>
  503ab0:	e5d229b4 	ldrb	r2, [r2, #2484]
  503ab4:	e3520000 	cmp	r2, #0	; 0x0
  503ab8:	1a000069 	bne	503c64 <_ZN13CameraManager6updateEf+0xed4>
  503abc:	e5942008 	ldr	r2, [r4, #8]
  503ac0:	e3520000 	cmp	r2, #0	; 0x0
  503ac4:	1a000066 	bne	503c64 <_ZN13CameraManager6updateEf+0xed4>
  503ac8:	e28d7e2a 	add	r7, sp, #672	; 0x2a0
  503acc:	e1a01003 	mov	r1, r3
  503ad0:	e1a00007 	mov	r0, r7
  503ad4:	e5933000 	ldr	r3, [r3]
  503ad8:	e28d6e33 	add	r6, sp, #816	; 0x330
  503adc:	e1a0e00f 	mov	lr, pc
  503ae0:	e593f00c 	ldr	pc, [r3, #12]
  503ae4:	e1a02007 	mov	r2, r7
  503ae8:	e28d0fa5 	add	r0, sp, #660	; 0x294
  503aec:	e1a01006 	mov	r1, r6
  503af0:	ebfbc35e 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  503af4:	eddd7aa5 	flds	s15, [sp, #660]
  503af8:	edcd7acc 	fsts	s15, [sp, #816]
  503afc:	eddd7aa6 	flds	s15, [sp, #664]
  503b00:	edcd7acd 	fsts	s15, [sp, #820]
  503b04:	eddd7aa7 	flds	s15, [sp, #668]
  503b08:	edcd7ace 	fsts	s15, [sp, #824]
  503b0c:	eef77a00 	fconsts	s15, #112
  503b10:	ed9d7a2d 	flds	s14, [sp, #180]
  503b14:	eeb47ae7 	fcmpes	s14, s15
  503b18:	eddf7a22 	flds	s15, [pc, #136]
  503b1c:	eef1fa10 	fmstat
  503b20:	ee687a27 	fmuls	s15, s16, s15
  503b24:	5a00007e 	bpl	503d24 <_ZN13CameraManager6updateEf+0xf94>
  503b28:	eeb76ae7 	fcvtds	d6, s15
  503b2c:	e1a00006 	mov	r0, r6
  503b30:	eddf7a22 	flds	s15, [pc, #136]
  503b34:	e28d1fa2 	add	r1, sp, #648	; 0x288
  503b38:	edcd7aa4 	fsts	s15, [sp, #656]
  503b3c:	edcd7aa2 	fsts	s15, [sp, #648]
  503b40:	e58d1000 	str	r1, [sp]
  503b44:	edcd7aa3 	fsts	s15, [sp, #652]
  503b48:	ec532b16 	vmov	r2, r3, d6
  503b4c:	eb004443 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  503b50:	e594301c 	ldr	r3, [r4, #28]
  503b54:	e28d7e27 	add	r7, sp, #624	; 0x270
  503b58:	e1a00007 	mov	r0, r7
  503b5c:	e1a01003 	mov	r1, r3
  503b60:	e5933000 	ldr	r3, [r3]
  503b64:	e1a0e00f 	mov	lr, pc
  503b68:	e593f00c 	ldr	pc, [r3, #12]
  503b6c:	e1a01007 	mov	r1, r7
  503b70:	e28d0f99 	add	r0, sp, #612	; 0x264
  503b74:	e1a02006 	mov	r2, r6
  503b78:	ebfbc306 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  503b7c:	e594001c 	ldr	r0, [r4, #28]
  503b80:	e1a01006 	mov	r1, r6
  503b84:	eddd7a99 	flds	s15, [sp, #612]
  503b88:	edcd7acc 	fsts	s15, [sp, #816]
  503b8c:	eddd7a9a 	flds	s15, [sp, #616]
  503b90:	edcd7acd 	fsts	s15, [sp, #820]
  503b94:	eddd7a9b 	flds	s15, [sp, #620]
  503b98:	edcd7ace 	fsts	s15, [sp, #824]
  503b9c:	ebfff542 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  503ba0:	eaffff15 	b	5037fc <_ZN13CameraManager6updateEf+0xa6c>
  503ba4:	42480000 	.word	0x42480000
  503ba8:	43b40000 	.word	0x43b40000
  503bac:	00001a88 	.word	0x00001a88
  503bb0:	00986f0c 	.word	0x00986f0c
  503bb4:	00986de8 	.word	0x00986de8
  503bb8:	00003748 	.word	0x00003748
  503bbc:	00986be0 	.word	0x00986be0
  503bc0:	00000000 	.word	0x00000000
  503bc4:	ebfa3459 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  503bc8:	e51f3018 	ldr	r3, [pc, #-24]	; 503bb8 <_ZN13CameraManager6updateEf+0xe28>
  503bcc:	e28d40f0 	add	r4, sp, #240	; 0xf0
  503bd0:	e7953003 	ldr	r3, [r5, r3]
  503bd4:	e5933000 	ldr	r3, [r3]
  503bd8:	e1a01003 	mov	r1, r3
  503bdc:	e5933000 	ldr	r3, [r3]
  503be0:	e1a07000 	mov	r7, r0
  503be4:	e1a00004 	mov	r0, r4
  503be8:	e1a0e00f 	mov	lr, pc
  503bec:	e593f06c 	ldr	pc, [r3, #108]
  503bf0:	ed5f7a0e 	flds	s15, [pc, #-56]
  503bf4:	edcd7a3a 	fsts	s15, [sp, #232]
  503bf8:	edcd7a39 	fsts	s15, [sp, #228]
  503bfc:	eef77a00 	fconsts	s15, #112
  503c00:	e1a00007 	mov	r0, r7
  503c04:	e1a01004 	mov	r1, r4
  503c08:	e1a02006 	mov	r2, r6
  503c0c:	e28d30e4 	add	r3, sp, #228	; 0xe4
  503c10:	edcd7a3b 	fsts	s15, [sp, #236]
  503c14:	eb00f809 	bl	541c40 <_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_>
  503c18:	eafffd7e 	b	503218 <_ZN13CameraManager6updateEf+0x488>
  503c1c:	e1a00004 	mov	r0, r4
  503c20:	e28d1f57 	add	r1, sp, #348	; 0x15c
  503c24:	e3a02000 	mov	r2, #0	; 0x0
  503c28:	eddd7acc 	flds	s15, [sp, #816]
  503c2c:	edcd7a57 	fsts	s15, [sp, #348]
  503c30:	eddd7acd 	flds	s15, [sp, #820]
  503c34:	edcd7a58 	fsts	s15, [sp, #352]
  503c38:	eddd7ace 	flds	s15, [sp, #824]
  503c3c:	edcd7a59 	fsts	s15, [sp, #356]
  503c40:	ebfffb89 	bl	502a6c <_ZN13CameraManager23startPositionTransitionEN6glitch4core8vector3dIfEEf>
  503c44:	eafffce4 	b	502fdc <_ZN13CameraManager6updateEf+0x24c>
  503c48:	e51f3094 	ldr	r3, [pc, #-148]	; 503bbc <_ZN13CameraManager6updateEf+0xe2c>
  503c4c:	e3a02000 	mov	r2, #0	; 0x0
  503c50:	eddd8a2d 	flds	s17, [sp, #180]
  503c54:	ed9d9a2e 	flds	s18, [sp, #184]
  503c58:	e08f3003 	add	r3, pc, r3
  503c5c:	e5c32000 	strb	r2, [r3]
  503c60:	eaffff49 	b	50398c <_ZN13CameraManager6updateEf+0xbfc>
  503c64:	ed9d9a2e 	flds	s18, [sp, #184]
  503c68:	eaffff47 	b	50398c <_ZN13CameraManager6updateEf+0xbfc>
  503c6c:	e2868078 	add	r8, r6, #120	; 0x78
  503c70:	e28dae21 	add	sl, sp, #528	; 0x210
  503c74:	e2861084 	add	r1, r6, #132	; 0x84
  503c78:	e1a0000a 	mov	r0, sl
  503c7c:	e1a02008 	mov	r2, r8
  503c80:	e28d6f81 	add	r6, sp, #516	; 0x204
  503c84:	ebfbc2f9 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  503c88:	e1a0100a 	mov	r1, sl
  503c8c:	e1a00006 	mov	r0, r6
  503c90:	ee192a10 	fmrs	r2, s18
  503c94:	e28daf7e 	add	sl, sp, #504	; 0x1f8
  503c98:	ebfbc2e7 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  503c9c:	e1a01008 	mov	r1, r8
  503ca0:	e1a02006 	mov	r2, r6
  503ca4:	e1a0000a 	mov	r0, sl
  503ca8:	e28d8f7b 	add	r8, sp, #492	; 0x1ec
  503cac:	ebfbc2b9 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  503cb0:	e1a0100a 	mov	r1, sl
  503cb4:	e1a00008 	mov	r0, r8
  503cb8:	e28d2fc3 	add	r2, sp, #780	; 0x30c
  503cbc:	ebfbc2b5 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  503cc0:	e28d6e1e 	add	r6, sp, #480	; 0x1e0
  503cc4:	e3002000 	movw	r2, #0	; 0x0
  503cc8:	e1a01007 	mov	r1, r7
  503ccc:	e1a00006 	mov	r0, r6
  503cd0:	e34420a0 	movt	r2, #16544	; 0x40a0
  503cd4:	ebfbc2d8 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  503cd8:	e1a01008 	mov	r1, r8
  503cdc:	e1a02006 	mov	r2, r6
  503ce0:	e28d0f75 	add	r0, sp, #468	; 0x1d4
  503ce4:	ebfbc2e1 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  503ce8:	eddd7a75 	flds	s15, [sp, #468]
  503cec:	edcd7acc 	fsts	s15, [sp, #816]
  503cf0:	eddd7a76 	flds	s15, [sp, #472]
  503cf4:	edcd7acd 	fsts	s15, [sp, #820]
  503cf8:	eddd7a77 	flds	s15, [sp, #476]
  503cfc:	edcd7ace 	fsts	s15, [sp, #824]
  503d00:	eafffebd 	b	5037fc <_ZN13CameraManager6updateEf+0xa6c>
  503d04:	e1a00003 	mov	r0, r3
  503d08:	e3a02000 	mov	r2, #0	; 0x0
  503d0c:	ee181a10 	fmrs	r1, s16
  503d10:	e5c42035 	strb	r2, [r4, #53]
  503d14:	e5933000 	ldr	r3, [r3]
  503d18:	e1a0e00f 	mov	lr, pc
  503d1c:	e593f018 	ldr	pc, [r3, #24]
  503d20:	eafffd3c 	b	503218 <_ZN13CameraManager6updateEf+0x488>
  503d24:	eeb17a67 	fnegs	s14, s15
  503d28:	e28d3f9f 	add	r3, sp, #636	; 0x27c
  503d2c:	e1a00006 	mov	r0, r6
  503d30:	e58d3000 	str	r3, [sp]
  503d34:	ed5f7a5f 	flds	s15, [pc, #-380]
  503d38:	edcd7aa1 	fsts	s15, [sp, #644]
  503d3c:	edcd7a9f 	fsts	s15, [sp, #636]
  503d40:	edcd7aa0 	fsts	s15, [sp, #640]
  503d44:	eeb76ac7 	fcvtds	d6, s14
  503d48:	ec532b16 	vmov	r2, r3, d6
  503d4c:	eb0043c3 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  503d50:	eaffff7e 	b	503b50 <_ZN13CameraManager6updateEf+0xdc0>

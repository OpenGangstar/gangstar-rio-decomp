/* _ZN13VehicleCamera6updateEf
 * VehicleCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27735
 * Address: 0x00509ea8  Size: 0x934
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27735
 * Status: analysis listing
 */

00509ea8 <_ZN13VehicleCamera6updateEf>:
  509ea8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  509eac:	ed2d8b0a 	vstmdb	sp!, {d8-d12}
  509eb0:	e24ddf4a 	sub	sp, sp, #296	; 0x128
  509eb4:	e3a07000 	mov	r7, #0	; 0x0
  509eb8:	e28d800c 	add	r8, sp, #12	; 0xc
  509ebc:	e1a04000 	mov	r4, r0
  509ec0:	e3a02040 	mov	r2, #64	; 0x40
  509ec4:	e1a06001 	mov	r6, r1
  509ec8:	e1a00008 	mov	r0, r8
  509ecc:	e1a01007 	mov	r1, r7
  509ed0:	e59f5440 	ldr	r5, [pc, #1088]	; 50a318 <_ZN13VehicleCamera6updateEf+0x470>
  509ed4:	ebf99b25 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  509ed8:	eef77a00 	fconsts	s15, #112
  509edc:	e59f2438 	ldr	r2, [pc, #1080]	; 50a31c <_ZN13VehicleCamera6updateEf+0x474>
  509ee0:	e08f5005 	add	r5, pc, r5
  509ee4:	e5943040 	ldr	r3, [r4, #64]
  509ee8:	e1a01008 	mov	r1, r8
  509eec:	e5cd704c 	strb	r7, [sp, #76]
  509ef0:	e7952002 	ldr	r2, [r5, r2]
  509ef4:	ed927a00 	flds	s14, [r2]
  509ef8:	e59f2420 	ldr	r2, [pc, #1056]	; 50a320 <_ZN13VehicleCamera6updateEf+0x478>
  509efc:	e7952002 	ldr	r2, [r5, r2]
  509f00:	edd26a00 	flds	s13, [r2]
  509f04:	edcd6a11 	fsts	s13, [sp, #68]
  509f08:	eeb17a47 	fnegs	s14, s14
  509f0c:	edcd7a12 	fsts	s15, [sp, #72]
  509f10:	edcd7a03 	fsts	s15, [sp, #12]
  509f14:	edcd7a08 	fsts	s15, [sp, #32]
  509f18:	edcd7a0d 	fsts	s15, [sp, #52]
  509f1c:	ed8d7a10 	fsts	s14, [sp, #64]
  509f20:	e5930000 	ldr	r0, [r3]
  509f24:	eb0637c6 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  509f28:	e5943004 	ldr	r3, [r4, #4]
  509f2c:	e3a01001 	mov	r1, #1	; 0x1
  509f30:	e5930024 	ldr	r0, [r3, #36]
  509f34:	eb063b71 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  509f38:	e5943004 	ldr	r3, [r4, #4]
  509f3c:	e1a00003 	mov	r0, r3
  509f40:	e5933000 	ldr	r3, [r3]
  509f44:	e1a0e00f 	mov	lr, pc
  509f48:	e593f0a0 	ldr	pc, [r3, #160]
  509f4c:	ee050a10 	fmsr	s10, r0
  509f50:	eeb55a40 	fcmpzs	s10
  509f54:	eef1fa10 	fmstat
  509f58:	1a000021 	bne	509fe4 <_ZN13VehicleCamera6updateEf+0x13c>
  509f5c:	e5943004 	ldr	r3, [r4, #4]
  509f60:	e5933364 	ldr	r3, [r3, #868]
  509f64:	e1530007 	cmp	r3, r7
  509f68:	0a00001d 	beq	509fe4 <_ZN13VehicleCamera6updateEf+0x13c>
  509f6c:	e5d4306d 	ldrb	r3, [r4, #109]
  509f70:	e1530007 	cmp	r3, r7
  509f74:	1a00001a 	bne	509fe4 <_ZN13VehicleCamera6updateEf+0x13c>
  509f78:	e5943000 	ldr	r3, [r4]
  509f7c:	e1a00004 	mov	r0, r4
  509f80:	e1a0e00f 	mov	lr, pc
  509f84:	e593f008 	ldr	pc, [r3, #8]
  509f88:	e5941040 	ldr	r1, [r4, #64]
  509f8c:	e284805c 	add	r8, r4, #92	; 0x5c
  509f90:	e1a07000 	mov	r7, r0
  509f94:	e28d0f47 	add	r0, sp, #284	; 0x11c
  509f98:	ebfa1985 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  509f9c:	ed9d7a48 	flds	s14, [sp, #288]
  509fa0:	edd75a02 	flds	s11, [r7, #8]
  509fa4:	eddd7a47 	flds	s15, [sp, #284]
  509fa8:	edd76a00 	flds	s13, [r7]
  509fac:	ed976a01 	flds	s12, [r7, #4]
  509fb0:	ee767ae7 	fsubs	s15, s13, s15
  509fb4:	e1a00008 	mov	r0, r8
  509fb8:	ee366a47 	fsubs	s12, s12, s14
  509fbc:	ed9d7a49 	flds	s14, [sp, #292]
  509fc0:	edc47a17 	fsts	s15, [r4, #92]
  509fc4:	ee357ac7 	fsubs	s14, s11, s14
  509fc8:	ed846a18 	fsts	s12, [r4, #96]
  509fcc:	ed847a19 	fsts	s14, [r4, #100]
  509fd0:	ebfbaa00 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  509fd4:	e3a03001 	mov	r3, #1	; 0x1
  509fd8:	e5c4306c 	strb	r3, [r4, #108]
  509fdc:	e5c4306d 	strb	r3, [r4, #109]
  509fe0:	ea000023 	b	50a074 <_ZN13VehicleCamera6updateEf+0x1cc>
  509fe4:	ebfa02c3 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  509fe8:	e59030bc 	ldr	r3, [r0, #188]
  509fec:	e5d3306a 	ldrb	r3, [r3, #106]
  509ff0:	e3530000 	cmp	r3, #0	; 0x0
  509ff4:	0a00000d 	beq	50a030 <_ZN13VehicleCamera6updateEf+0x188>
  509ff8:	e5d4306c 	ldrb	r3, [r4, #108]
  509ffc:	e3530000 	cmp	r3, #0	; 0x0
  50a000:	1a00000a 	bne	50a030 <_ZN13VehicleCamera6updateEf+0x188>
  50a004:	e5943004 	ldr	r3, [r4, #4]
  50a008:	e59f2314 	ldr	r2, [pc, #788]	; 50a324 <_ZN13VehicleCamera6updateEf+0x47c>
  50a00c:	e5933050 	ldr	r3, [r3, #80]
  50a010:	e7952002 	ldr	r2, [r5, r2]
  50a014:	e1a01303 	lsl	r1, r3, #6
  50a018:	e5922010 	ldr	r2, [r2, #16]
  50a01c:	e0413183 	sub	r3, r1, r3, lsl #3
  50a020:	e0823003 	add	r3, r2, r3
  50a024:	e5933010 	ldr	r3, [r3, #16]
  50a028:	e3530007 	cmp	r3, #7	; 0x7
  50a02c:	1affffd1 	bne	509f78 <_ZN13VehicleCamera6updateEf+0xd0>
  50a030:	ebfa02b0 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  50a034:	e59030bc 	ldr	r3, [r0, #188]
  50a038:	e5d3706a 	ldrb	r7, [r3, #106]
  50a03c:	e3570000 	cmp	r7, #0	; 0x0
  50a040:	0a000151 	beq	50a58c <_ZN13VehicleCamera6updateEf+0x6e4>
  50a044:	e5d4306c 	ldrb	r3, [r4, #108]
  50a048:	e3530000 	cmp	r3, #0	; 0x0
  50a04c:	1a000007 	bne	50a070 <_ZN13VehicleCamera6updateEf+0x1c8>
  50a050:	e5d4306d 	ldrb	r3, [r4, #109]
  50a054:	e3530000 	cmp	r3, #0	; 0x0
  50a058:	1a000004 	bne	50a070 <_ZN13VehicleCamera6updateEf+0x1c8>
  50a05c:	e59f32c4 	ldr	r3, [pc, #708]	; 50a328 <_ZN13VehicleCamera6updateEf+0x480>
  50a060:	e7953003 	ldr	r3, [r5, r3]
  50a064:	e5d33000 	ldrb	r3, [r3]
  50a068:	e3530000 	cmp	r3, #0	; 0x0
  50a06c:	0a0000b5 	beq	50a348 <_ZN13VehicleCamera6updateEf+0x4a0>
  50a070:	e284805c 	add	r8, r4, #92	; 0x5c
  50a074:	e28d0e11 	add	r0, sp, #272	; 0x110
  50a078:	e5941040 	ldr	r1, [r4, #64]
  50a07c:	e5947004 	ldr	r7, [r4, #4]
  50a080:	ebfa194b 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50a084:	eddd7a46 	flds	s15, [sp, #280]
  50a088:	e28d00d4 	add	r0, sp, #212	; 0xd4
  50a08c:	edc47a16 	fsts	s15, [r4, #88]
  50a090:	edd47a18 	flds	s15, [r4, #96]
  50a094:	edcd7a36 	fsts	s15, [sp, #216]
  50a098:	edd47a17 	flds	s15, [r4, #92]
  50a09c:	edcd7a35 	fsts	s15, [sp, #212]
  50a0a0:	eddf7aa6 	flds	s15, [pc, #664]
  50a0a4:	edcd7a37 	fsts	s15, [sp, #220]
  50a0a8:	ebfba9ca 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  50a0ac:	ed947a18 	flds	s14, [r4, #96]
  50a0b0:	eddd7a36 	flds	s15, [sp, #216]
  50a0b4:	ee677a27 	fmuls	s15, s14, s15
  50a0b8:	ed946a17 	flds	s12, [r4, #92]
  50a0bc:	ed9d7a35 	flds	s14, [sp, #212]
  50a0c0:	edd46a19 	flds	s13, [r4, #100]
  50a0c4:	ee467a07 	fmacs	s15, s12, s14
  50a0c8:	ed9d7a37 	flds	s14, [sp, #220]
  50a0cc:	ee467a87 	fmacs	s15, s13, s14
  50a0d0:	eeb77a00 	fconsts	s14, #112
  50a0d4:	eef47ac7 	fcmpes	s15, s14
  50a0d8:	eef1fa10 	fmstat
  50a0dc:	cef07a47 	fcpysgt	s15, s14
  50a0e0:	ca000003 	bgt	50a0f4 <_ZN13VehicleCamera6updateEf+0x24c>
  50a0e4:	eebf7a00 	fconsts	s14, #240
  50a0e8:	eef47a47 	fcmps	s15, s14
  50a0ec:	eef1fa10 	fmstat
  50a0f0:	4ef07a47 	fcpysmi	s15, s14
  50a0f4:	eeb75ae7 	fcvtds	d5, s15
  50a0f8:	ec510b15 	vmov	r0, r1, d5
  50a0fc:	ebf99b94 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  50a100:	edd47a19 	flds	s15, [r4, #100]
  50a104:	eef57ac0 	fcmpezs	s15
  50a108:	ed9f7b7e 	vldr	d7, [pc, #504]	; 50a308 <_ZN13VehicleCamera6updateEf+0x460>
  50a10c:	e59f3218 	ldr	r3, [pc, #536]	; 50a32c <_ZN13VehicleCamera6updateEf+0x484>
  50a110:	eef1fa10 	fmstat
  50a114:	e7953003 	ldr	r3, [r5, r3]
  50a118:	ec410b16 	vmov	d6, r0, r1
  50a11c:	ee268b07 	fmuld	d8, d6, d7
  50a120:	edd47a0c 	flds	s15, [r4, #48]
  50a124:	eeb78bc8 	fcvtsd	s16, d8
  50a128:	4eb18a48 	fnegsmi	s16, s16
  50a12c:	ee388a67 	fsubs	s16, s16, s15
  50a130:	edd37a00 	flds	s15, [r3]
  50a134:	eeb48ae7 	fcmpes	s16, s15
  50a138:	eef1fa10 	fmstat
  50a13c:	ceb08a67 	fcpysgt	s16, s15
  50a140:	ca000005 	bgt	50a15c <_ZN13VehicleCamera6updateEf+0x2b4>
  50a144:	e59f31e4 	ldr	r3, [pc, #484]	; 50a330 <_ZN13VehicleCamera6updateEf+0x488>
  50a148:	e7953003 	ldr	r3, [r5, r3]
  50a14c:	edd37a00 	flds	s15, [r3]
  50a150:	eeb48a67 	fcmps	s16, s15
  50a154:	eef1fa10 	fmstat
  50a158:	4eb08a67 	fcpysmi	s16, s15
  50a15c:	ed9f7a77 	flds	s14, [pc, #476]
  50a160:	ed9d6a35 	flds	s12, [sp, #212]
  50a164:	eddd7a36 	flds	s15, [sp, #216]
  50a168:	ee467a07 	fmacs	s15, s12, s14
  50a16c:	ed9d6a37 	flds	s12, [sp, #220]
  50a170:	ee467a07 	fmacs	s15, s12, s14
  50a174:	eef76a00 	fconsts	s13, #112
  50a178:	eef47ae6 	fcmpes	s15, s13
  50a17c:	eef1fa10 	fmstat
  50a180:	cef07a66 	fcpysgt	s15, s13
  50a184:	ca000003 	bgt	50a198 <_ZN13VehicleCamera6updateEf+0x2f0>
  50a188:	eebf7a00 	fconsts	s14, #240
  50a18c:	eef47a47 	fcmps	s15, s14
  50a190:	eef1fa10 	fmstat
  50a194:	4ef07a47 	fcpysmi	s15, s14
  50a198:	eeb75ae7 	fcvtds	d5, s15
  50a19c:	ed9fbb5b 	vldr	d11, [pc, #364]	; 50a310 <_ZN13VehicleCamera6updateEf+0x468>
  50a1a0:	ec510b15 	vmov	r0, r1, d5
  50a1a4:	ebf99b6a 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  50a1a8:	ed9f7a64 	flds	s14, [pc, #400]
  50a1ac:	eddd6a36 	flds	s13, [sp, #216]
  50a1b0:	eddd7a35 	flds	s15, [sp, #212]
  50a1b4:	ee567a87 	fmscs	s15, s13, s14
  50a1b8:	ed9f6b52 	vldr	d6, [pc, #328]	; 50a308 <_ZN13VehicleCamera6updateEf+0x460>
  50a1bc:	ee777a87 	fadds	s15, s15, s14
  50a1c0:	ec410b15 	vmov	d5, r0, r1
  50a1c4:	eef47ac7 	fcmpes	s15, s14
  50a1c8:	eeb77ac8 	fcvtds	d7, s16
  50a1cc:	eef1fa10 	fmstat
  50a1d0:	ed9f8a5a 	flds	s16, [pc, #360]
  50a1d4:	ee256b06 	fmuld	d6, d5, d6
  50a1d8:	ee279b0b 	fmuld	d9, d7, d11
  50a1dc:	eef78bc6 	fcvtsd	s17, d6
  50a1e0:	ec510b19 	vmov	r0, r1, d9
  50a1e4:	4ef18a68 	fnegsmi	s17, s17
  50a1e8:	ebf99997 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  50a1ec:	ec410b16 	vmov	d6, r0, r1
  50a1f0:	ec510b19 	vmov	r0, r1, d9
  50a1f4:	eeb7abc6 	fcvtsd	s20, d6
  50a1f8:	ebf9993f 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  50a1fc:	ed947a0b 	flds	s14, [r4, #44]
  50a200:	ee788ac7 	fsubs	s17, s17, s14
  50a204:	eeb77ae8 	fcvtds	d7, s17
  50a208:	ee279b0b 	fmuld	d9, d7, d11
  50a20c:	ec410b17 	vmov	d7, r0, r1
  50a210:	eef78bc7 	fcvtsd	s17, d7
  50a214:	ec510b19 	vmov	r0, r1, d9
  50a218:	eef07a68 	fcpys	s15, s17
  50a21c:	ee4a7a08 	fmacs	s15, s20, s16
  50a220:	ee777a88 	fadds	s15, s15, s16
  50a224:	edcd7a40 	fsts	s15, [sp, #256]
  50a228:	ebf99987 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  50a22c:	ee08aac8 	fnmacs	s20, s17, s16
  50a230:	ee7a8a08 	fadds	s17, s20, s16
  50a234:	ec410b15 	vmov	d5, r0, r1
  50a238:	ec510b19 	vmov	r0, r1, d9
  50a23c:	eeb7abc5 	fcvtsd	s20, d5
  50a240:	ebf9992d 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  50a244:	ee287a8a 	fmuls	s14, s17, s20
  50a248:	ec410b15 	vmov	d5, r0, r1
  50a24c:	eef76bc5 	fcvtsd	s13, d5
  50a250:	e28d00f8 	add	r0, sp, #248	; 0xf8
  50a254:	ee687aa6 	fmuls	s15, s17, s13
  50a258:	ee067a88 	fmacs	s14, s13, s16
  50a25c:	ee5a7a08 	fmscs	s15, s20, s16
  50a260:	ee377a08 	fadds	s14, s14, s16
  50a264:	ee777a88 	fadds	s15, s15, s16
  50a268:	ed8d7a3f 	fsts	s14, [sp, #252]
  50a26c:	edcd7a3e 	fsts	s15, [sp, #248]
  50a270:	ebfba958 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  50a274:	e59f30bc 	ldr	r3, [pc, #188]	; 50a338 <_ZN13VehicleCamera6updateEf+0x490>
  50a278:	ed9d6a40 	flds	s12, [sp, #256]
  50a27c:	ed848a0c 	fsts	s16, [r4, #48]
  50a280:	ed848a0b 	fsts	s16, [r4, #44]
  50a284:	ed846a19 	fsts	s12, [r4, #100]
  50a288:	e28d0f41 	add	r0, sp, #260	; 0x104
  50a28c:	eddd6a3e 	flds	s13, [sp, #248]
  50a290:	edc46a17 	fsts	s13, [r4, #92]
  50a294:	ed9d7a3f 	flds	s14, [sp, #252]
  50a298:	e7953003 	ldr	r3, [r5, r3]
  50a29c:	ed847a18 	fsts	s14, [r4, #96]
  50a2a0:	edd37a00 	flds	s15, [r3]
  50a2a4:	ee278a86 	fmuls	s16, s15, s12
  50a2a8:	e59f3084 	ldr	r3, [pc, #132]	; 50a334 <_ZN13VehicleCamera6updateEf+0x48c>
  50a2ac:	e7953003 	ldr	r3, [r5, r3]
  50a2b0:	ee279a87 	fmuls	s18, s15, s14
  50a2b4:	ed838a00 	fsts	s16, [r3]
  50a2b8:	e5941040 	ldr	r1, [r4, #64]
  50a2bc:	ee678aa6 	fmuls	s17, s15, s13
  50a2c0:	ebfa18bb 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50a2c4:	ed9d7a41 	flds	s14, [sp, #260]
  50a2c8:	eddd7a43 	flds	s15, [sp, #268]
  50a2cc:	e1a00007 	mov	r0, r7
  50a2d0:	e1a01008 	mov	r1, r8
  50a2d4:	e1a02006 	mov	r2, r6
  50a2d8:	e3a03000 	mov	r3, #0	; 0x0
  50a2dc:	ee788a87 	fadds	s17, s17, s14
  50a2e0:	ed9d7a42 	flds	s14, [sp, #264]
  50a2e4:	ee388a27 	fadds	s16, s16, s15
  50a2e8:	edc48a02 	fsts	s17, [r4, #8]
  50a2ec:	ee399a07 	fadds	s18, s18, s14
  50a2f0:	ed848a04 	fsts	s16, [r4, #16]
  50a2f4:	ed849a03 	fsts	s18, [r4, #12]
  50a2f8:	eb044354 	bl	61b050 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb>
  50a2fc:	e28ddf4a 	add	sp, sp, #296	; 0x128
  50a300:	ecbd8b0a 	vldmia	sp!, {d8-d12}
  50a304:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  50a308:	00000000 	.word	0x00000000
  50a30c:	404ca5dc 	.word	0x404ca5dc
  50a310:	a2529d39 	.word	0xa2529d39
  50a314:	3f91df46 	.word	0x3f91df46
  50a318:	0097b5c4 	.word	0x0097b5c4
  50a31c:	0000359c 	.word	0x0000359c
  50a320:	000019bc 	.word	0x000019bc
  50a324:	00003600 	.word	0x00003600
  50a328:	000042f4 	.word	0x000042f4
  50a32c:	00002660 	.word	0x00002660
  50a330:	00000fc0 	.word	0x00000fc0
  50a334:	00002b4c 	.word	0x00002b4c
  50a338:	00000bb0 	.word	0x00000bb0
  50a33c:	447a0000 	.word	0x447a0000
  50a340:	00000000 	.word	0x00000000
  50a344:	42652ee0 	.word	0x42652ee0
  50a348:	e5940004 	ldr	r0, [r4, #4]
  50a34c:	e3500000 	cmp	r0, #0	; 0x0
  50a350:	0affffe9 	beq	50a2fc <_ZN13VehicleCamera6updateEf+0x454>
  50a354:	e5903024 	ldr	r3, [r0, #36]
  50a358:	e3530000 	cmp	r3, #0	; 0x0
  50a35c:	0affffe6 	beq	50a2fc <_ZN13VehicleCamera6updateEf+0x454>
  50a360:	eb046834 	bl	624438 <_ZN7Vehicle11getVelDirecEv>
  50a364:	e5943004 	ldr	r3, [r4, #4]
  50a368:	e28d90c8 	add	r9, sp, #200	; 0xc8
  50a36c:	e28d70d4 	add	r7, sp, #212	; 0xd4
  50a370:	e1a08000 	mov	r8, r0
  50a374:	e1a00003 	mov	r0, r3
  50a378:	e5933000 	ldr	r3, [r3]
  50a37c:	e1a0e00f 	mov	lr, pc
  50a380:	e593f0a0 	ldr	pc, [r3, #160]
  50a384:	e1a01004 	mov	r1, r4
  50a388:	e5943000 	ldr	r3, [r4]
  50a38c:	e1a0a000 	mov	sl, r0
  50a390:	e28d00f8 	add	r0, sp, #248	; 0xf8
  50a394:	e1a0e00f 	mov	lr, pc
  50a398:	e593f024 	ldr	pc, [r3, #36]
  50a39c:	e5943004 	ldr	r3, [r4, #4]
  50a3a0:	e28d00ec 	add	r0, sp, #236	; 0xec
  50a3a4:	e1a01003 	mov	r1, r3
  50a3a8:	e5933000 	ldr	r3, [r3]
  50a3ac:	e1a0e00f 	mov	lr, pc
  50a3b0:	e593f074 	ldr	pc, [r3, #116]
  50a3b4:	e5943004 	ldr	r3, [r4, #4]
  50a3b8:	e28d00e0 	add	r0, sp, #224	; 0xe0
  50a3bc:	ed9daa3b 	flds	s20, [sp, #236]
  50a3c0:	e1a01003 	mov	r1, r3
  50a3c4:	edddaa3e 	flds	s21, [sp, #248]
  50a3c8:	e5933000 	ldr	r3, [r3]
  50a3cc:	ed9d9a3c 	flds	s18, [sp, #240]
  50a3d0:	eddd9a3f 	flds	s19, [sp, #252]
  50a3d4:	ed9dba3d 	flds	s22, [sp, #244]
  50a3d8:	edddba40 	flds	s23, [sp, #256]
  50a3dc:	e1a0e00f 	mov	lr, pc
  50a3e0:	e593f078 	ldr	pc, [r3, #120]
  50a3e4:	eddd7a3f 	flds	s15, [sp, #252]
  50a3e8:	ed9d7a39 	flds	s14, [sp, #228]
  50a3ec:	ee278a27 	fmuls	s16, s14, s15
  50a3f0:	eddd7a3e 	flds	s15, [sp, #248]
  50a3f4:	ed9d7a38 	flds	s14, [sp, #224]
  50a3f8:	e1a00009 	mov	r0, r9
  50a3fc:	e5941040 	ldr	r1, [r4, #64]
  50a400:	ee078a27 	fmacs	s16, s14, s15
  50a404:	eddd7a40 	flds	s15, [sp, #256]
  50a408:	ed9d7a3a 	flds	s14, [sp, #232]
  50a40c:	ee078a27 	fmacs	s16, s14, s15
  50a410:	ebfa1867 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50a414:	e1a02009 	mov	r2, r9
  50a418:	e1a00007 	mov	r0, r7
  50a41c:	e2841008 	add	r1, r4, #8	; 0x8
  50a420:	ebfba912 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  50a424:	e3580001 	cmp	r8, #1	; 0x1
  50a428:	ed5f7a3c 	flds	s15, [pc, #-240]
  50a42c:	edcd7a37 	fsts	s15, [sp, #220]
  50a430:	0a0000cf 	beq	50a774 <_ZN13VehicleCamera6updateEf+0x8cc>
  50a434:	e3580003 	cmp	r8, #3	; 0x3
  50a438:	0a000074 	beq	50a610 <_ZN13VehicleCamera6updateEf+0x768>
  50a43c:	edd47a16 	flds	s15, [r4, #88]
  50a440:	ed949a04 	flds	s18, [r4, #16]
  50a444:	ee399a67 	fsubs	s18, s18, s15
  50a448:	e51f311c 	ldr	r3, [pc, #-284]	; 50a334 <_ZN13VehicleCamera6updateEf+0x48c>
  50a44c:	e51f211c 	ldr	r2, [pc, #-284]	; 50a338 <_ZN13VehicleCamera6updateEf+0x490>
  50a450:	e28d00a4 	add	r0, sp, #164	; 0xa4
  50a454:	e7953003 	ldr	r3, [r5, r3]
  50a458:	e7952002 	ldr	r2, [r5, r2]
  50a45c:	ed928a00 	flds	s16, [r2]
  50a460:	ed839a00 	fsts	s18, [r3]
  50a464:	e5941040 	ldr	r1, [r4, #64]
  50a468:	ebfa1851 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50a46c:	ee697a09 	fmuls	s15, s18, s18
  50a470:	ed9d7a2b 	flds	s14, [sp, #172]
  50a474:	ed847a16 	fsts	s14, [r4, #88]
  50a478:	ee587a08 	fmscs	s15, s16, s16
  50a47c:	eeb77ae7 	fcvtds	d7, s15
  50a480:	eeb18bc7 	fsqrtd	d8, d7
  50a484:	eeb48b48 	fcmpd	d8, d8
  50a488:	eef1fa10 	fmstat
  50a48c:	1a00005b 	bne	50a600 <_ZN13VehicleCamera6updateEf+0x758>
  50a490:	e1a00007 	mov	r0, r7
  50a494:	e28d5098 	add	r5, sp, #152	; 0x98
  50a498:	ebfba8ce 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  50a49c:	eef76bc8 	fcvtsd	s13, d8
  50a4a0:	e1a01007 	mov	r1, r7
  50a4a4:	e1a00005 	mov	r0, r5
  50a4a8:	e28d8068 	add	r8, sp, #104	; 0x68
  50a4ac:	e28d705c 	add	r7, sp, #92	; 0x5c
  50a4b0:	ee162a90 	fmrs	r2, s13
  50a4b4:	ebfba8e0 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  50a4b8:	e28d208c 	add	r2, sp, #140	; 0x8c
  50a4bc:	e1a01005 	mov	r1, r5
  50a4c0:	e28d0080 	add	r0, sp, #128	; 0x80
  50a4c4:	ed5f7a63 	flds	s15, [pc, #-396]
  50a4c8:	ed8d9a25 	fsts	s18, [sp, #148]
  50a4cc:	edcd7a24 	fsts	s15, [sp, #144]
  50a4d0:	edcd7a23 	fsts	s15, [sp, #140]
  50a4d4:	ebfba8af 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  50a4d8:	eddd7a20 	flds	s15, [sp, #128]
  50a4dc:	edc47a13 	fsts	s15, [r4, #76]
  50a4e0:	e28d5074 	add	r5, sp, #116	; 0x74
  50a4e4:	eddd7a21 	flds	s15, [sp, #132]
  50a4e8:	edc47a14 	fsts	s15, [r4, #80]
  50a4ec:	eddd7a22 	flds	s15, [sp, #136]
  50a4f0:	e1a00008 	mov	r0, r8
  50a4f4:	edc47a15 	fsts	s15, [r4, #84]
  50a4f8:	e5941040 	ldr	r1, [r4, #64]
  50a4fc:	ebfa182c 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50a500:	e284204c 	add	r2, r4, #76	; 0x4c
  50a504:	e1a01008 	mov	r1, r8
  50a508:	e1a00005 	mov	r0, r5
  50a50c:	ebfba8a1 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  50a510:	e1a01005 	mov	r1, r5
  50a514:	e1a00004 	mov	r0, r4
  50a518:	e284505c 	add	r5, r4, #92	; 0x5c
  50a51c:	ebffdae2 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  50a520:	e5943000 	ldr	r3, [r4]
  50a524:	e1a00004 	mov	r0, r4
  50a528:	e5948004 	ldr	r8, [r4, #4]
  50a52c:	e1a0e00f 	mov	lr, pc
  50a530:	e593f008 	ldr	pc, [r3, #8]
  50a534:	e5941040 	ldr	r1, [r4, #64]
  50a538:	e1a0a000 	mov	sl, r0
  50a53c:	e1a00007 	mov	r0, r7
  50a540:	ebfa181b 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  50a544:	e1a0100a 	mov	r1, sl
  50a548:	e1a02007 	mov	r2, r7
  50a54c:	e28d0050 	add	r0, sp, #80	; 0x50
  50a550:	ebfba8c6 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  50a554:	eddd7a14 	flds	s15, [sp, #80]
  50a558:	edc47a17 	fsts	s15, [r4, #92]
  50a55c:	e1a00005 	mov	r0, r5
  50a560:	eddd7a15 	flds	s15, [sp, #84]
  50a564:	edc47a18 	fsts	s15, [r4, #96]
  50a568:	eddd7a16 	flds	s15, [sp, #88]
  50a56c:	edc47a19 	fsts	s15, [r4, #100]
  50a570:	ebfba898 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  50a574:	e1a00008 	mov	r0, r8
  50a578:	e1a01005 	mov	r1, r5
  50a57c:	e1a02006 	mov	r2, r6
  50a580:	e3a03000 	mov	r3, #0	; 0x0
  50a584:	eb0442b1 	bl	61b050 <_ZN7Vehicle26setWeaponDestinationVectorERKN6glitch4core8vector3dIfEEfb>
  50a588:	eaffff5b 	b	50a2fc <_ZN13VehicleCamera6updateEf+0x454>
  50a58c:	e5943004 	ldr	r3, [r4, #4]
  50a590:	e1a00003 	mov	r0, r3
  50a594:	e5933000 	ldr	r3, [r3]
  50a598:	e1a0e00f 	mov	lr, pc
  50a59c:	e593f0a0 	ldr	pc, [r3, #160]
  50a5a0:	ee050a90 	fmsr	s11, r0
  50a5a4:	eef55a40 	fcmpzs	s11
  50a5a8:	eef1fa10 	fmstat
  50a5ac:	0afffea4 	beq	50a044 <_ZN13VehicleCamera6updateEf+0x19c>
  50a5b0:	e5d4306c 	ldrb	r3, [r4, #108]
  50a5b4:	e3530000 	cmp	r3, #0	; 0x0
  50a5b8:	1a00000b 	bne	50a5ec <_ZN13VehicleCamera6updateEf+0x744>
  50a5bc:	e5942070 	ldr	r2, [r4, #112]
  50a5c0:	e3520e7d 	cmp	r2, #2000	; 0x7d0
  50a5c4:	a5c4306d 	strbge	r3, [r4, #109]
  50a5c8:	aafffea0 	bge	50a050 <_ZN13VehicleCamera6updateEf+0x1a8>
  50a5cc:	ed5f7aa6 	flds	s15, [pc, #-664]
  50a5d0:	ee066a10 	fmsr	s12, r6
  50a5d4:	ee667a27 	fmuls	s15, s12, s15
  50a5d8:	eefd7ae7 	ftosizs	s15, s15
  50a5dc:	ee171a90 	fmrs	r1, s15
  50a5e0:	e0822001 	add	r2, r2, r1
  50a5e4:	e5842070 	str	r2, [r4, #112]
  50a5e8:	eafffe96 	b	50a048 <_ZN13VehicleCamera6updateEf+0x1a0>
  50a5ec:	e1a02007 	mov	r2, r7
  50a5f0:	e5847070 	str	r7, [r4, #112]
  50a5f4:	e1a03007 	mov	r3, r7
  50a5f8:	e5c4706c 	strb	r7, [r4, #108]
  50a5fc:	eafffff2 	b	50a5cc <_ZN13VehicleCamera6updateEf+0x724>
  50a600:	ec510b17 	vmov	r0, r1, d7
  50a604:	ebf998b7 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  50a608:	ec410b18 	vmov	d8, r0, r1
  50a60c:	eaffff9f 	b	50a490 <_ZN13VehicleCamera6updateEf+0x5e8>
  50a610:	eeb58ac0 	fcmpezs	s16
  50a614:	eef1fa10 	fmstat
  50a618:	daffff87 	ble	50a43c <_ZN13VehicleCamera6updateEf+0x594>
  50a61c:	e28d90bc 	add	r9, sp, #188	; 0xbc
  50a620:	e5941040 	ldr	r1, [r4, #64]
  50a624:	e1a00009 	mov	r0, r9
  50a628:	ebfe7179 	bl	4a6c14 <_ZNK6Camera6LookAt8getFrontEv>
  50a62c:	ed9d7a30 	flds	s14, [sp, #192]
  50a630:	eddd6a36 	flds	s13, [sp, #216]
  50a634:	ee668a87 	fmuls	s17, s13, s14
  50a638:	ed9d7a2f 	flds	s14, [sp, #188]
  50a63c:	eddd6a35 	flds	s13, [sp, #212]
  50a640:	e1a00007 	mov	r0, r7
  50a644:	ed5f7ac3 	flds	s15, [pc, #-780]
  50a648:	edcd7a31 	fsts	s15, [sp, #196]
  50a64c:	ee468a87 	fmacs	s17, s13, s14
  50a650:	ed9d7a37 	flds	s14, [sp, #220]
  50a654:	ee478a27 	fmacs	s17, s14, s15
  50a658:	ebfbb0e1 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  50a65c:	ee0c0a10 	fmsr	s24, r0
  50a660:	e1a00009 	mov	r0, r9
  50a664:	ebfbb0de 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  50a668:	eeb77a00 	fconsts	s14, #112
  50a66c:	ee050a90 	fmsr	s11, r0
  50a670:	ee6c7a25 	fmuls	s15, s24, s11
  50a674:	eec87aa7 	fdivs	s15, s17, s15
  50a678:	eef47ac7 	fcmpes	s15, s14
  50a67c:	eef1fa10 	fmstat
  50a680:	cef07a47 	fcpysgt	s15, s14
  50a684:	ca000003 	bgt	50a698 <_ZN13VehicleCamera6updateEf+0x7f0>
  50a688:	eebf7a00 	fconsts	s14, #240
  50a68c:	eef47a47 	fcmps	s15, s14
  50a690:	eef1fa10 	fmstat
  50a694:	4ef07a47 	fcpysmi	s15, s14
  50a698:	eeb76ae7 	fcvtds	d6, s15
  50a69c:	ec510b16 	vmov	r0, r1, d6
  50a6a0:	ebf99a2b 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  50a6a4:	ee697a29 	fmuls	s15, s18, s19
  50a6a8:	ee4a7a2a 	fmacs	s15, s20, s21
  50a6ac:	ec410b15 	vmov	d5, r0, r1
  50a6b0:	ee4b7a2b 	fmacs	s15, s22, s23
  50a6b4:	eef57ac0 	fcmpezs	s15
  50a6b8:	eef77bc5 	fcvtsd	s15, d5
  50a6bc:	eef1fa10 	fmstat
  50a6c0:	d3a03000 	movle	r3, #0	; 0x0
  50a6c4:	c3a03001 	movgt	r3, #1	; 0x1
  50a6c8:	def17a67 	fnegsle	s15, s15
  50a6cc:	e3580001 	cmp	r8, #1	; 0x1
  50a6d0:	0a00002b 	beq	50a784 <_ZN13VehicleCamera6updateEf+0x8dc>
  50a6d4:	e3580003 	cmp	r8, #3	; 0x3
  50a6d8:	0a000029 	beq	50a784 <_ZN13VehicleCamera6updateEf+0x8dc>
  50a6dc:	ed1f7ae9 	flds	s14, [pc, #-932]
  50a6e0:	ee05aa90 	fmsr	s11, sl
  50a6e4:	ee277a25 	fmuls	s14, s14, s11
  50a6e8:	ee066a10 	fmsr	s12, r6
  50a6ec:	e3530000 	cmp	r3, #0	; 0x0
  50a6f0:	ee676a06 	fmuls	s13, s14, s12
  50a6f4:	eeb77a00 	fconsts	s14, #112
  50a6f8:	eebf6a00 	fconsts	s12, #240
  50a6fc:	1eb07a46 	fcpysne	s14, s12
  50a700:	e3580001 	cmp	r8, #1	; 0x1
  50a704:	ee267a87 	fmuls	s14, s13, s14
  50a708:	ed5f6af3 	flds	s13, [pc, #-972]
  50a70c:	eeb05a47 	fcpys	s10, s14
  50a710:	ee075aa6 	fmacs	s10, s15, s13
  50a714:	eef06a45 	fcpys	s13, s10
  50a718:	0a00001c 	beq	50a790 <_ZN13VehicleCamera6updateEf+0x8e8>
  50a71c:	e3580003 	cmp	r8, #3	; 0x3
  50a720:	1affff45 	bne	50a43c <_ZN13VehicleCamera6updateEf+0x594>
  50a724:	eddf7a29 	flds	s15, [pc, #164]
  50a728:	eeb45ae7 	fcmpes	s10, s15
  50a72c:	eef1fa10 	fmstat
  50a730:	5affff41 	bpl	50a43c <_ZN13VehicleCamera6updateEf+0x594>
  50a734:	eddf7a26 	flds	s15, [pc, #152]
  50a738:	eeb45ae7 	fcmpes	s10, s15
  50a73c:	eef1fa10 	fmstat
  50a740:	daffff3d 	ble	50a43c <_ZN13VehicleCamera6updateEf+0x594>
  50a744:	eeb17a47 	fnegs	s14, s14
  50a748:	e28d30b0 	add	r3, sp, #176	; 0xb0
  50a74c:	e1a00007 	mov	r0, r7
  50a750:	e58d3000 	str	r3, [sp]
  50a754:	eddf7a1f 	flds	s15, [pc, #124]
  50a758:	edcd7a2e 	fsts	s15, [sp, #184]
  50a75c:	edcd7a2c 	fsts	s15, [sp, #176]
  50a760:	edcd7a2d 	fsts	s15, [sp, #180]
  50a764:	eeb76ac7 	fcvtds	d6, s14
  50a768:	ec532b16 	vmov	r2, r3, d6
  50a76c:	eb00293b 	bl	514c60 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  50a770:	eaffff31 	b	50a43c <_ZN13VehicleCamera6updateEf+0x594>
  50a774:	eeb48ae7 	fcmpes	s16, s15
  50a778:	eef1fa10 	fmstat
  50a77c:	4affffa6 	bmi	50a61c <_ZN13VehicleCamera6updateEf+0x774>
  50a780:	eaffff2d 	b	50a43c <_ZN13VehicleCamera6updateEf+0x594>
  50a784:	eeb97a04 	fconsts	s14, #148
  50a788:	ee287a07 	fmuls	s14, s16, s14
  50a78c:	eaffffd3 	b	50a6e0 <_ZN13VehicleCamera6updateEf+0x838>
  50a790:	eeb58ac0 	fcmpezs	s16
  50a794:	eef1fa10 	fmstat
  50a798:	4affffe9 	bmi	50a744 <_ZN13VehicleCamera6updateEf+0x89c>
  50a79c:	eef57ac0 	fcmpezs	s15
  50a7a0:	eef1fa10 	fmstat
  50a7a4:	da000002 	ble	50a7b4 <_ZN13VehicleCamera6updateEf+0x90c>
  50a7a8:	eeb55ac0 	fcmpezs	s10
  50a7ac:	eef1fa10 	fmstat
  50a7b0:	caffffe3 	bgt	50a744 <_ZN13VehicleCamera6updateEf+0x89c>
  50a7b4:	eef57ac0 	fcmpezs	s15
  50a7b8:	eef1fa10 	fmstat
  50a7bc:	5affff1e 	bpl	50a43c <_ZN13VehicleCamera6updateEf+0x594>
  50a7c0:	eef56ac0 	fcmpezs	s13
  50a7c4:	eef1fa10 	fmstat
  50a7c8:	4affffdd 	bmi	50a744 <_ZN13VehicleCamera6updateEf+0x89c>
  50a7cc:	eaffff1a 	b	50a43c <_ZN13VehicleCamera6updateEf+0x594>
  50a7d0:	43340000 	.word	0x43340000
  50a7d4:	c3340000 	.word	0xc3340000
  50a7d8:	00000000 	.word	0x00000000

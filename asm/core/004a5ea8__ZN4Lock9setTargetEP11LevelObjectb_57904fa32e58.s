/* _ZN4Lock9setTargetEP11LevelObjectb
 * Lock::setTarget(LevelObject*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3756
 * Address: 0x004a5ea8  Size: 0x4c8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock; source candidate from embedded path
 * Source file candidate: Lock.cpp
 * Section: .text
 * Alias symbol indices: 3756
 * Status: analysis listing
 */

004a5ea8 <_ZN4Lock9setTargetEP11LevelObjectb>:
  4a5ea8:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  4a5eac:	e3510000 	cmp	r1, #0	; 0x0
  4a5eb0:	e1a04000 	mov	r4, r0
  4a5eb4:	e24dd048 	sub	sp, sp, #72	; 0x48
  4a5eb8:	e1a05001 	mov	r5, r1
  4a5ebc:	e5841004 	str	r1, [r4, #4]
  4a5ec0:	0a0000a9 	beq	4a616c <_ZN4Lock9setTargetEP11LevelObjectb+0x2c4>
  4a5ec4:	e3520000 	cmp	r2, #0	; 0x0
  4a5ec8:	1a00002a 	bne	4a5f78 <_ZN4Lock9setTargetEP11LevelObjectb+0xd0>
  4a5ecc:	e5903010 	ldr	r3, [r0, #16]
  4a5ed0:	e3530000 	cmp	r3, #0	; 0x0
  4a5ed4:	0a0000b7 	beq	4a61b8 <_ZN4Lock9setTargetEP11LevelObjectb+0x310>
  4a5ed8:	e1a00003 	mov	r0, r3
  4a5edc:	e3a01000 	mov	r1, #0	; 0x0
  4a5ee0:	e5933000 	ldr	r3, [r3]
  4a5ee4:	e1a0e00f 	mov	lr, pc
  4a5ee8:	e593f054 	ldr	pc, [r3, #84]
  4a5eec:	e5946004 	ldr	r6, [r4, #4]
  4a5ef0:	e596304c 	ldr	r3, [r6, #76]
  4a5ef4:	e5d32020 	ldrb	r2, [r3, #32]
  4a5ef8:	e3520000 	cmp	r2, #0	; 0x0
  4a5efc:	1a00002a 	bne	4a5fac <_ZN4Lock9setTargetEP11LevelObjectb+0x104>
  4a5f00:	e1c301d8 	ldrd	r0, [r3, #24]
  4a5f04:	e3a08002 	mov	r8, #2	; 0x2
  4a5f08:	e3a09000 	mov	r9, #0	; 0x0
  4a5f0c:	e0002008 	and	r2, r0, r8
  4a5f10:	e0013009 	and	r3, r1, r9
  4a5f14:	e192c003 	orrs	ip, r2, r3
  4a5f18:	1a00004a 	bne	4a6048 <_ZN4Lock9setTargetEP11LevelObjectb+0x1a0>
  4a5f1c:	e3a08008 	mov	r8, #8	; 0x8
  4a5f20:	e3a09000 	mov	r9, #0	; 0x0
  4a5f24:	e0002008 	and	r2, r0, r8
  4a5f28:	e0013009 	and	r3, r1, r9
  4a5f2c:	e1921003 	orrs	r1, r2, r3
  4a5f30:	1a000063 	bne	4a60c4 <_ZN4Lock9setTargetEP11LevelObjectb+0x21c>
  4a5f34:	e59f23d0 	ldr	r2, [pc, #976]	; 4a630c <_ZN4Lock9setTargetEP11LevelObjectb+0x464>
  4a5f38:	e3073abc 	movw	r3, #31420	; 0x7abc
  4a5f3c:	e3403001 	movt	r3, #1	; 0x1
  4a5f40:	e79f2002 	ldr	r2, [pc, r2]
  4a5f44:	e5922000 	ldr	r2, [r2]
  4a5f48:	e7923003 	ldr	r3, [r2, r3]
  4a5f4c:	e593301c 	ldr	r3, [r3, #28]
  4a5f50:	e1a00003 	mov	r0, r3
  4a5f54:	e5933000 	ldr	r3, [r3]
  4a5f58:	e1a0e00f 	mov	lr, pc
  4a5f5c:	e593f00c 	ldr	pc, [r3, #12]
  4a5f60:	e3a01000 	mov	r1, #0	; 0x0
  4a5f64:	e5840000 	str	r0, [r4]
  4a5f68:	e1a00004 	mov	r0, r4
  4a5f6c:	eb0000ff 	bl	4a6370 <_ZN4Lock8setColorEb>
  4a5f70:	e28dd048 	add	sp, sp, #72	; 0x48
  4a5f74:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  4a5f78:	e5903010 	ldr	r3, [r0, #16]
  4a5f7c:	e3530000 	cmp	r3, #0	; 0x0
  4a5f80:	0a000096 	beq	4a61e0 <_ZN4Lock9setTargetEP11LevelObjectb+0x338>
  4a5f84:	e1a00003 	mov	r0, r3
  4a5f88:	e3a01001 	mov	r1, #1	; 0x1
  4a5f8c:	e5933000 	ldr	r3, [r3]
  4a5f90:	e1a0e00f 	mov	lr, pc
  4a5f94:	e593f054 	ldr	pc, [r3, #84]
  4a5f98:	e5946004 	ldr	r6, [r4, #4]
  4a5f9c:	e596304c 	ldr	r3, [r6, #76]
  4a5fa0:	e5d32020 	ldrb	r2, [r3, #32]
  4a5fa4:	e3520000 	cmp	r2, #0	; 0x0
  4a5fa8:	0affffd4 	beq	4a5f00 <_ZN4Lock9setTargetEP11LevelObjectb+0x58>
  4a5fac:	eef07a00 	fconsts	s15, #0
  4a5fb0:	e5940008 	ldr	r0, [r4, #8]
  4a5fb4:	e3500000 	cmp	r0, #0	; 0x0
  4a5fb8:	eeb77a00 	fconsts	s14, #112
  4a5fbc:	edc47a08 	fsts	s15, [r4, #32]
  4a5fc0:	ed847a09 	fsts	s14, [r4, #36]
  4a5fc4:	0a00008f 	beq	4a6208 <_ZN4Lock9setTargetEP11LevelObjectb+0x360>
  4a5fc8:	e5903000 	ldr	r3, [r0]
  4a5fcc:	e28d103c 	add	r1, sp, #60	; 0x3c
  4a5fd0:	e5933098 	ldr	r3, [r3, #152]
  4a5fd4:	edcd7a11 	fsts	s15, [sp, #68]
  4a5fd8:	edcd7a0f 	fsts	s15, [sp, #60]
  4a5fdc:	edcd7a10 	fsts	s15, [sp, #64]
  4a5fe0:	e12fff33 	blx	r3
  4a5fe4:	e5943004 	ldr	r3, [r4, #4]
  4a5fe8:	e2841008 	add	r1, r4, #8	; 0x8
  4a5fec:	e5933024 	ldr	r3, [r3, #36]
  4a5ff0:	e1a00003 	mov	r0, r3
  4a5ff4:	e5933000 	ldr	r3, [r3]
  4a5ff8:	e1a0e00f 	mov	lr, pc
  4a5ffc:	e593f070 	ldr	pc, [r3, #112]
  4a6000:	e5940008 	ldr	r0, [r4, #8]
  4a6004:	e5945004 	ldr	r5, [r4, #4]
  4a6008:	e3500000 	cmp	r0, #0	; 0x0
  4a600c:	0a000088 	beq	4a6234 <_ZN4Lock9setTargetEP11LevelObjectb+0x38c>
  4a6010:	e2855c07 	add	r5, r5, #1792	; 0x700
  4a6014:	eddf6aba 	flds	s13, [pc, #744]
  4a6018:	e2855004 	add	r5, r5, #4	; 0x4
  4a601c:	ed957a00 	flds	s14, [r5]
  4a6020:	ee367ac7 	fsubs	s14, s13, s14
  4a6024:	e5903000 	ldr	r3, [r0]
  4a6028:	eddf7ab6 	flds	s15, [pc, #728]
  4a602c:	e28d1030 	add	r1, sp, #48	; 0x30
  4a6030:	e59330a8 	ldr	r3, [r3, #168]
  4a6034:	edcd7a0d 	fsts	s15, [sp, #52]
  4a6038:	edcd7a0c 	fsts	s15, [sp, #48]
  4a603c:	ed8d7a0e 	fsts	s14, [sp, #56]
  4a6040:	e12fff33 	blx	r3
  4a6044:	eaffffba 	b	4a5f34 <_ZN4Lock9setTargetEP11LevelObjectb+0x8c>
  4a6048:	eef77a00 	fconsts	s15, #112
  4a604c:	e5940008 	ldr	r0, [r4, #8]
  4a6050:	e3500000 	cmp	r0, #0	; 0x0
  4a6054:	edc47a08 	fsts	s15, [r4, #32]
  4a6058:	edc47a09 	fsts	s15, [r4, #36]
  4a605c:	0a000088 	beq	4a6284 <_ZN4Lock9setTargetEP11LevelObjectb+0x3dc>
  4a6060:	e5903000 	ldr	r3, [r0]
  4a6064:	e28d1024 	add	r1, sp, #36	; 0x24
  4a6068:	e5933098 	ldr	r3, [r3, #152]
  4a606c:	edcd7a0b 	fsts	s15, [sp, #44]
  4a6070:	edcd7a09 	fsts	s15, [sp, #36]
  4a6074:	edcd7a0a 	fsts	s15, [sp, #40]
  4a6078:	e12fff33 	blx	r3
  4a607c:	e5953444 	ldr	r3, [r5, #1092]
  4a6080:	e2841008 	add	r1, r4, #8	; 0x8
  4a6084:	e1a00003 	mov	r0, r3
  4a6088:	e5933000 	ldr	r3, [r3]
  4a608c:	e1a0e00f 	mov	lr, pc
  4a6090:	e593f070 	ldr	pc, [r3, #112]
  4a6094:	e5940008 	ldr	r0, [r4, #8]
  4a6098:	e3500000 	cmp	r0, #0	; 0x0
  4a609c:	0a00006e 	beq	4a625c <_ZN4Lock9setTargetEP11LevelObjectb+0x3b4>
  4a60a0:	e5903000 	ldr	r3, [r0]
  4a60a4:	eddf7a97 	flds	s15, [pc, #604]
  4a60a8:	e28d1018 	add	r1, sp, #24	; 0x18
  4a60ac:	e59330a8 	ldr	r3, [r3, #168]
  4a60b0:	edcd7a08 	fsts	s15, [sp, #32]
  4a60b4:	edcd7a06 	fsts	s15, [sp, #24]
  4a60b8:	edcd7a07 	fsts	s15, [sp, #28]
  4a60bc:	e12fff33 	blx	r3
  4a60c0:	eaffff9b 	b	4a5f34 <_ZN4Lock9setTargetEP11LevelObjectb+0x8c>
  4a60c4:	e5963000 	ldr	r3, [r6]
  4a60c8:	e1a00006 	mov	r0, r6
  4a60cc:	e1a0e00f 	mov	lr, pc
  4a60d0:	e593f0ac 	ldr	pc, [r3, #172]
  4a60d4:	eef77a00 	fconsts	s15, #112
  4a60d8:	edc47a09 	fsts	s15, [r4, #36]
  4a60dc:	e1a02000 	mov	r2, r0
  4a60e0:	e5940008 	ldr	r0, [r4, #8]
  4a60e4:	e5842020 	str	r2, [r4, #32]
  4a60e8:	e3500000 	cmp	r0, #0	; 0x0
  4a60ec:	0a000079 	beq	4a62d8 <_ZN4Lock9setTargetEP11LevelObjectb+0x430>
  4a60f0:	e5903000 	ldr	r3, [r0]
  4a60f4:	e28d100c 	add	r1, sp, #12	; 0xc
  4a60f8:	e5933098 	ldr	r3, [r3, #152]
  4a60fc:	e58d2014 	str	r2, [sp, #20]
  4a6100:	e58d200c 	str	r2, [sp, #12]
  4a6104:	e58d2010 	str	r2, [sp, #16]
  4a6108:	e12fff33 	blx	r3
  4a610c:	e5943004 	ldr	r3, [r4, #4]
  4a6110:	e2841008 	add	r1, r4, #8	; 0x8
  4a6114:	e5933024 	ldr	r3, [r3, #36]
  4a6118:	e1a00003 	mov	r0, r3
  4a611c:	e5933000 	ldr	r3, [r3]
  4a6120:	e1a0e00f 	mov	lr, pc
  4a6124:	e593f070 	ldr	pc, [r3, #112]
  4a6128:	e5945008 	ldr	r5, [r4, #8]
  4a612c:	e3550000 	cmp	r5, #0	; 0x0
  4a6130:	0a00005e 	beq	4a62b0 <_ZN4Lock9setTargetEP11LevelObjectb+0x408>
  4a6134:	e5952000 	ldr	r2, [r5]
  4a6138:	e1a00006 	mov	r0, r6
  4a613c:	e5963000 	ldr	r3, [r6]
  4a6140:	e59260a8 	ldr	r6, [r2, #168]
  4a6144:	e1a0e00f 	mov	lr, pc
  4a6148:	e593f0b0 	ldr	pc, [r3, #176]
  4a614c:	eddf7a6d 	flds	s15, [pc, #436]
  4a6150:	e1a0100d 	mov	r1, sp
  4a6154:	edcd7a01 	fsts	s15, [sp, #4]
  4a6158:	edcd7a00 	fsts	s15, [sp]
  4a615c:	e58d0008 	str	r0, [sp, #8]
  4a6160:	e1a00005 	mov	r0, r5
  4a6164:	e12fff36 	blx	r6
  4a6168:	eaffff71 	b	4a5f34 <_ZN4Lock9setTargetEP11LevelObjectb+0x8c>
  4a616c:	e2804008 	add	r4, r0, #8	; 0x8
  4a6170:	e1a00004 	mov	r0, r4
  4a6174:	ebfd3abf 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  4a6178:	e59030f8 	ldr	r3, [r0, #248]
  4a617c:	e2033018 	and	r3, r3, #24	; 0x18
  4a6180:	e3530018 	cmp	r3, #24	; 0x18
  4a6184:	1affff79 	bne	4a5f70 <_ZN4Lock9setTargetEP11LevelObjectb+0xc8>
  4a6188:	e1a00004 	mov	r0, r4
  4a618c:	ebfd3ab9 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  4a6190:	e1a01005 	mov	r1, r5
  4a6194:	e5903000 	ldr	r3, [r0]
  4a6198:	e1a0e00f 	mov	lr, pc
  4a619c:	e593f054 	ldr	pc, [r3, #84]
  4a61a0:	e1a00004 	mov	r0, r4
  4a61a4:	ebfd3ab3 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  4a61a8:	e5903000 	ldr	r3, [r0]
  4a61ac:	e1a0e00f 	mov	lr, pc
  4a61b0:	e593f07c 	ldr	pc, [r3, #124]
  4a61b4:	eaffff6d 	b	4a5f70 <_ZN4Lock9setTargetEP11LevelObjectb+0xc8>
  4a61b8:	e59f0150 	ldr	r0, [pc, #336]	; 4a6310 <_ZN4Lock9setTargetEP11LevelObjectb+0x468>
  4a61bc:	e3a010a6 	mov	r1, #166	; 0xa6
  4a61c0:	e59f214c 	ldr	r2, [pc, #332]	; 4a6314 <_ZN4Lock9setTargetEP11LevelObjectb+0x46c>
  4a61c4:	e59f314c 	ldr	r3, [pc, #332]	; 4a6318 <_ZN4Lock9setTargetEP11LevelObjectb+0x470>
  4a61c8:	e08f0000 	add	r0, pc, r0
  4a61cc:	e08f2002 	add	r2, pc, r2
  4a61d0:	e08f3003 	add	r3, pc, r3
  4a61d4:	ebfb2c69 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a61d8:	e5943010 	ldr	r3, [r4, #16]
  4a61dc:	eaffff3d 	b	4a5ed8 <_ZN4Lock9setTargetEP11LevelObjectb+0x30>
  4a61e0:	e59f0134 	ldr	r0, [pc, #308]	; 4a631c <_ZN4Lock9setTargetEP11LevelObjectb+0x474>
  4a61e4:	e3a010a6 	mov	r1, #166	; 0xa6
  4a61e8:	e59f2130 	ldr	r2, [pc, #304]	; 4a6320 <_ZN4Lock9setTargetEP11LevelObjectb+0x478>
  4a61ec:	e59f3130 	ldr	r3, [pc, #304]	; 4a6324 <_ZN4Lock9setTargetEP11LevelObjectb+0x47c>
  4a61f0:	e08f0000 	add	r0, pc, r0
  4a61f4:	e08f2002 	add	r2, pc, r2
  4a61f8:	e08f3003 	add	r3, pc, r3
  4a61fc:	ebfb2c5f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a6200:	e5943010 	ldr	r3, [r4, #16]
  4a6204:	eaffff5e 	b	4a5f84 <_ZN4Lock9setTargetEP11LevelObjectb+0xdc>
  4a6208:	e59f0118 	ldr	r0, [pc, #280]	; 4a6328 <_ZN4Lock9setTargetEP11LevelObjectb+0x480>
  4a620c:	e3a010a6 	mov	r1, #166	; 0xa6
  4a6210:	e59f2114 	ldr	r2, [pc, #276]	; 4a632c <_ZN4Lock9setTargetEP11LevelObjectb+0x484>
  4a6214:	e59f3114 	ldr	r3, [pc, #276]	; 4a6330 <_ZN4Lock9setTargetEP11LevelObjectb+0x488>
  4a6218:	e08f0000 	add	r0, pc, r0
  4a621c:	e08f2002 	add	r2, pc, r2
  4a6220:	e08f3003 	add	r3, pc, r3
  4a6224:	ebfb2c55 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a6228:	e5940008 	ldr	r0, [r4, #8]
  4a622c:	edd47a08 	flds	s15, [r4, #32]
  4a6230:	eaffff64 	b	4a5fc8 <_ZN4Lock9setTargetEP11LevelObjectb+0x120>
  4a6234:	e59f00f8 	ldr	r0, [pc, #248]	; 4a6334 <_ZN4Lock9setTargetEP11LevelObjectb+0x48c>
  4a6238:	e3a010a6 	mov	r1, #166	; 0xa6
  4a623c:	e59f20f4 	ldr	r2, [pc, #244]	; 4a6338 <_ZN4Lock9setTargetEP11LevelObjectb+0x490>
  4a6240:	e59f30f4 	ldr	r3, [pc, #244]	; 4a633c <_ZN4Lock9setTargetEP11LevelObjectb+0x494>
  4a6244:	e08f0000 	add	r0, pc, r0
  4a6248:	e08f2002 	add	r2, pc, r2
  4a624c:	e08f3003 	add	r3, pc, r3
  4a6250:	ebfb2c4a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a6254:	e5940008 	ldr	r0, [r4, #8]
  4a6258:	eaffff6c 	b	4a6010 <_ZN4Lock9setTargetEP11LevelObjectb+0x168>
  4a625c:	e59f00dc 	ldr	r0, [pc, #220]	; 4a6340 <_ZN4Lock9setTargetEP11LevelObjectb+0x498>
  4a6260:	e3a010a6 	mov	r1, #166	; 0xa6
  4a6264:	e59f20d8 	ldr	r2, [pc, #216]	; 4a6344 <_ZN4Lock9setTargetEP11LevelObjectb+0x49c>
  4a6268:	e59f30d8 	ldr	r3, [pc, #216]	; 4a6348 <_ZN4Lock9setTargetEP11LevelObjectb+0x4a0>
  4a626c:	e08f0000 	add	r0, pc, r0
  4a6270:	e08f2002 	add	r2, pc, r2
  4a6274:	e08f3003 	add	r3, pc, r3
  4a6278:	ebfb2c40 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a627c:	e5940008 	ldr	r0, [r4, #8]
  4a6280:	eaffff86 	b	4a60a0 <_ZN4Lock9setTargetEP11LevelObjectb+0x1f8>
  4a6284:	e59f00c0 	ldr	r0, [pc, #192]	; 4a634c <_ZN4Lock9setTargetEP11LevelObjectb+0x4a4>
  4a6288:	e3a010a6 	mov	r1, #166	; 0xa6
  4a628c:	e59f20bc 	ldr	r2, [pc, #188]	; 4a6350 <_ZN4Lock9setTargetEP11LevelObjectb+0x4a8>
  4a6290:	e59f30bc 	ldr	r3, [pc, #188]	; 4a6354 <_ZN4Lock9setTargetEP11LevelObjectb+0x4ac>
  4a6294:	e08f0000 	add	r0, pc, r0
  4a6298:	e08f2002 	add	r2, pc, r2
  4a629c:	e08f3003 	add	r3, pc, r3
  4a62a0:	ebfb2c36 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a62a4:	e5940008 	ldr	r0, [r4, #8]
  4a62a8:	edd47a08 	flds	s15, [r4, #32]
  4a62ac:	eaffff6b 	b	4a6060 <_ZN4Lock9setTargetEP11LevelObjectb+0x1b8>
  4a62b0:	e59f00a0 	ldr	r0, [pc, #160]	; 4a6358 <_ZN4Lock9setTargetEP11LevelObjectb+0x4b0>
  4a62b4:	e3a010a6 	mov	r1, #166	; 0xa6
  4a62b8:	e59f209c 	ldr	r2, [pc, #156]	; 4a635c <_ZN4Lock9setTargetEP11LevelObjectb+0x4b4>
  4a62bc:	e59f309c 	ldr	r3, [pc, #156]	; 4a6360 <_ZN4Lock9setTargetEP11LevelObjectb+0x4b8>
  4a62c0:	e08f0000 	add	r0, pc, r0
  4a62c4:	e08f2002 	add	r2, pc, r2
  4a62c8:	e08f3003 	add	r3, pc, r3
  4a62cc:	ebfb2c2b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a62d0:	e5945008 	ldr	r5, [r4, #8]
  4a62d4:	eaffff96 	b	4a6134 <_ZN4Lock9setTargetEP11LevelObjectb+0x28c>
  4a62d8:	e59f0084 	ldr	r0, [pc, #132]	; 4a6364 <_ZN4Lock9setTargetEP11LevelObjectb+0x4bc>
  4a62dc:	e3a010a6 	mov	r1, #166	; 0xa6
  4a62e0:	e59f2080 	ldr	r2, [pc, #128]	; 4a6368 <_ZN4Lock9setTargetEP11LevelObjectb+0x4c0>
  4a62e4:	e59f3080 	ldr	r3, [pc, #128]	; 4a636c <_ZN4Lock9setTargetEP11LevelObjectb+0x4c4>
  4a62e8:	e08f0000 	add	r0, pc, r0
  4a62ec:	e08f2002 	add	r2, pc, r2
  4a62f0:	e08f3003 	add	r3, pc, r3
  4a62f4:	ebfb2c21 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a62f8:	e5940008 	ldr	r0, [r4, #8]
  4a62fc:	e5942020 	ldr	r2, [r4, #32]
  4a6300:	eaffff7a 	b	4a60f0 <_ZN4Lock9setTargetEP11LevelObjectb+0x248>
  4a6304:	42c80000 	.word	0x42c80000
  4a6308:	00000000 	.word	0x00000000
  4a630c:	009e3d44 	.word	0x009e3d44
  4a6310:	00883bcc 	.word	0x00883bcc
  4a6314:	0089e8b4 	.word	0x0089e8b4
  4a6318:	00883c00 	.word	0x00883c00
  4a631c:	00883ba4 	.word	0x00883ba4
  4a6320:	0089e88c 	.word	0x0089e88c
  4a6324:	00883bd8 	.word	0x00883bd8
  4a6328:	00883b7c 	.word	0x00883b7c
  4a632c:	0089e864 	.word	0x0089e864
  4a6330:	00883bb0 	.word	0x00883bb0
  4a6334:	00883b50 	.word	0x00883b50
  4a6338:	0089e838 	.word	0x0089e838
  4a633c:	00883b84 	.word	0x00883b84
  4a6340:	00883b28 	.word	0x00883b28
  4a6344:	0089e810 	.word	0x0089e810
  4a6348:	00883b5c 	.word	0x00883b5c
  4a634c:	00883b00 	.word	0x00883b00
  4a6350:	0089e7e8 	.word	0x0089e7e8
  4a6354:	00883b34 	.word	0x00883b34
  4a6358:	00883ad4 	.word	0x00883ad4
  4a635c:	0089e7bc 	.word	0x0089e7bc
  4a6360:	00883b08 	.word	0x00883b08
  4a6364:	00883aac 	.word	0x00883aac
  4a6368:	0089e794 	.word	0x0089e794
  4a636c:	00883ae0 	.word	0x00883ae0

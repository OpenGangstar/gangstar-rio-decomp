/* _ZN9Character16debugPathFindingEv
 * Character::debugPathFinding()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33449
 * Address: 0x00590d50  Size: 0x844
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 33449
 * Status: analysis listing
 */

00590d50 <_ZN9Character16debugPathFindingEv>:
  590d50:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  590d54:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  590d58:	e590202c 	ldr	r2, [r0, #44]
  590d5c:	e24ddf63 	sub	sp, sp, #396	; 0x18c
  590d60:	e59f1330 	ldr	r1, [pc, #816]	; 591098 <_ZN9Character16debugPathFindingEv+0x348>
  590d64:	e3520000 	cmp	r2, #0	; 0x0
  590d68:	e1a04000 	mov	r4, r0
  590d6c:	e08f1001 	add	r1, pc, r1
  590d70:	e58d1010 	str	r1, [sp, #16]
  590d74:	0a0000b5 	beq	591050 <_ZN9Character16debugPathFindingEv+0x300>
  590d78:	e5921034 	ldr	r1, [r2, #52]
  590d7c:	e5923030 	ldr	r3, [r2, #48]
  590d80:	e0633001 	rsb	r3, r3, r1
  590d84:	e1b03123 	lsrs	r3, r3, #2
  590d88:	1a0000c6 	bne	5910a8 <_ZN9Character16debugPathFindingEv+0x358>
  590d8c:	e28d0f41 	add	r0, sp, #260	; 0x104
  590d90:	e1a01004 	mov	r1, r4
  590d94:	e5943000 	ldr	r3, [r4]
  590d98:	ed9f8ac0 	flds	s16, [pc, #768]
  590d9c:	e1a0e00f 	mov	lr, pc
  590da0:	e593f06c 	ldr	pc, [r3, #108]
  590da4:	ed9d6a41 	flds	s12, [sp, #260]
  590da8:	ee366a08 	fadds	s12, s12, s16
  590dac:	e2841eaf 	add	r1, r4, #2800	; 0xaf0
  590db0:	e2849c0b 	add	r9, r4, #2816	; 0xb00
  590db4:	eddf8aba 	flds	s17, [pc, #744]
  590db8:	e2843c0b 	add	r3, r4, #2816	; 0xb00
  590dbc:	e281100c 	add	r1, r1, #12	; 0xc
  590dc0:	ed937a00 	flds	s14, [r3]
  590dc4:	edd16a00 	flds	s13, [r1]
  590dc8:	e2899004 	add	r9, r9, #4	; 0x4
  590dcc:	eddd5a42 	flds	s11, [sp, #264]
  590dd0:	edd97a00 	flds	s15, [r9]
  590dd4:	e3a02000 	mov	r2, #0	; 0x0
  590dd8:	e7c7201f 	bfc	r2, #0, #8
  590ddc:	e28d00f8 	add	r0, sp, #248	; 0xf8
  590de0:	e7cf241f 	bfc	r2, #8, #8
  590de4:	e28d10ec 	add	r1, sp, #236	; 0xec
  590de8:	e38228ff 	orr	r2, r2, #16711680	; 0xff0000
  590dec:	e2849e86 	add	r9, r4, #2144	; 0x860
  590df0:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  590df4:	e2899004 	add	r9, r9, #4	; 0x4
  590df8:	ee755a88 	fadds	s11, s11, s16
  590dfc:	ed8d6a3e 	fsts	s12, [sp, #248]
  590e00:	ed9d6a43 	flds	s12, [sp, #268]
  590e04:	ee766a88 	fadds	s13, s13, s16
  590e08:	edcd5a3f 	fsts	s11, [sp, #252]
  590e0c:	ee366a28 	fadds	s12, s12, s17
  590e10:	edcd6a3b 	fsts	s13, [sp, #236]
  590e14:	ee377a08 	fadds	s14, s14, s16
  590e18:	ed8d6a40 	fsts	s12, [sp, #256]
  590e1c:	ee777aa8 	fadds	s15, s15, s17
  590e20:	ed8d7a3c 	fsts	s14, [sp, #240]
  590e24:	edcd7a3d 	fsts	s15, [sp, #244]
  590e28:	ebf88975 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  590e2c:	e28d00e0 	add	r0, sp, #224	; 0xe0
  590e30:	e1a01004 	mov	r1, r4
  590e34:	e5943000 	ldr	r3, [r4]
  590e38:	e1a0e00f 	mov	lr, pc
  590e3c:	e593f06c 	ldr	pc, [r3, #108]
  590e40:	ed9d6a38 	flds	s12, [sp, #224]
  590e44:	ee366a08 	fadds	s12, s12, s16
  590e48:	e284ce85 	add	ip, r4, #2128	; 0x850
  590e4c:	edd97a00 	flds	s15, [r9]
  590e50:	e28cc00c 	add	ip, ip, #12	; 0xc
  590e54:	e2841e86 	add	r1, r4, #2144	; 0x860
  590e58:	eddc6a00 	flds	s13, [ip]
  590e5c:	ed917a00 	flds	s14, [r1]
  590e60:	eddd5a39 	flds	s11, [sp, #228]
  590e64:	e3e0307f 	mvn	r3, #127	; 0x7f
  590e68:	e3a02000 	mov	r2, #0	; 0x0
  590e6c:	e7c72013 	bfi	r2, r3, #0, #8
  590e70:	e28d00d4 	add	r0, sp, #212	; 0xd4
  590e74:	e7cf241f 	bfc	r2, #8, #8
  590e78:	e28d10c8 	add	r1, sp, #200	; 0xc8
  590e7c:	e7d72813 	bfi	r2, r3, #16, #8
  590e80:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  590e84:	ee755a88 	fadds	s11, s11, s16
  590e88:	ed8d6a35 	fsts	s12, [sp, #212]
  590e8c:	ed9d6a3a 	flds	s12, [sp, #232]
  590e90:	ee766a88 	fadds	s13, s13, s16
  590e94:	edcd5a36 	fsts	s11, [sp, #216]
  590e98:	ee366a28 	fadds	s12, s12, s17
  590e9c:	edcd6a32 	fsts	s13, [sp, #200]
  590ea0:	ee377a08 	fadds	s14, s14, s16
  590ea4:	ed8d6a37 	fsts	s12, [sp, #220]
  590ea8:	ee777aa8 	fadds	s15, s15, s17
  590eac:	ed8d7a33 	fsts	s14, [sp, #204]
  590eb0:	edcd7a34 	fsts	s15, [sp, #208]
  590eb4:	ebf88952 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  590eb8:	e3a03000 	mov	r3, #0	; 0x0
  590ebc:	e3002000 	movw	r2, #0	; 0x0
  590ec0:	e7c7301f 	bfc	r3, #0, #8
  590ec4:	e2841e86 	add	r1, r4, #2144	; 0x860
  590ec8:	e7cf341f 	bfc	r3, #8, #8
  590ecc:	ed917a00 	flds	s14, [r1]
  590ed0:	e38338ff 	orr	r3, r3, #16711680	; 0xff0000
  590ed4:	e284ce85 	add	ip, r4, #2128	; 0x850
  590ed8:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  590edc:	e28d00bc 	add	r0, sp, #188	; 0xbc
  590ee0:	ee181a10 	fmrs	r1, s16
  590ee4:	e3442120 	movt	r2, #16672	; 0x4120
  590ee8:	edd97a00 	flds	s15, [r9]
  590eec:	e28cc00c 	add	ip, ip, #12	; 0xc
  590ef0:	eddc6a00 	flds	s13, [ip]
  590ef4:	ed8d7a30 	fsts	s14, [sp, #192]
  590ef8:	edcd6a2f 	fsts	s13, [sp, #188]
  590efc:	edcd7a31 	fsts	s15, [sp, #196]
  590f00:	ebf88924 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  590f04:	e594602c 	ldr	r6, [r4, #44]
  590f08:	ed8d8a2c 	fsts	s16, [sp, #176]
  590f0c:	ed8d8a2d 	fsts	s16, [sp, #180]
  590f10:	ed8d8a2e 	fsts	s16, [sp, #184]
  590f14:	ed8d8a29 	fsts	s16, [sp, #164]
  590f18:	ed8d8a2a 	fsts	s16, [sp, #168]
  590f1c:	ed8d8a2b 	fsts	s16, [sp, #172]
  590f20:	e5963058 	ldr	r3, [r6, #88]
  590f24:	e3530000 	cmp	r3, #0	; 0x0
  590f28:	da00014f 	ble	59146c <_ZN9Character16debugPathFindingEv+0x71c>
  590f2c:	e596705c 	ldr	r7, [r6, #92]
  590f30:	e3570000 	cmp	r7, #0	; 0x0
  590f34:	0a000048 	beq	59105c <_ZN9Character16debugPathFindingEv+0x30c>
  590f38:	e28d508c 	add	r5, sp, #140	; 0x8c
  590f3c:	e1a01004 	mov	r1, r4
  590f40:	e1a00005 	mov	r0, r5
  590f44:	e5943000 	ldr	r3, [r4]
  590f48:	e1a0e00f 	mov	lr, pc
  590f4c:	e593f06c 	ldr	pc, [r3, #108]
  590f50:	e1a01006 	mov	r1, r6
  590f54:	e2472001 	sub	r2, r7, #1	; 0x1
  590f58:	e1a03005 	mov	r3, r5
  590f5c:	e28d0080 	add	r0, sp, #128	; 0x80
  590f60:	e3a0c001 	mov	ip, #1	; 0x1
  590f64:	e58dc000 	str	ip, [sp]
  590f68:	ebf93632 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  590f6c:	eddd7a20 	flds	s15, [sp, #128]
  590f70:	ee777a88 	fadds	s15, s15, s16
  590f74:	ed9d7a21 	flds	s14, [sp, #132]
  590f78:	edcd7a2c 	fsts	s15, [sp, #176]
  590f7c:	ee378a08 	fadds	s16, s14, s16
  590f80:	eddd7a22 	flds	s15, [sp, #136]
  590f84:	ee778aa8 	fadds	s17, s15, s17
  590f88:	ed8d8a2d 	fsts	s16, [sp, #180]
  590f8c:	edcd8a2e 	fsts	s17, [sp, #184]
  590f90:	e594702c 	ldr	r7, [r4, #44]
  590f94:	e28d6074 	add	r6, sp, #116	; 0x74
  590f98:	e1a00006 	mov	r0, r6
  590f9c:	e1a01004 	mov	r1, r4
  590fa0:	e5943000 	ldr	r3, [r4]
  590fa4:	e597505c 	ldr	r5, [r7, #92]
  590fa8:	e1a0e00f 	mov	lr, pc
  590fac:	e593f06c 	ldr	pc, [r3, #108]
  590fb0:	e1a03006 	mov	r3, r6
  590fb4:	e1a01007 	mov	r1, r7
  590fb8:	e1a02005 	mov	r2, r5
  590fbc:	e28d0068 	add	r0, sp, #104	; 0x68
  590fc0:	e3a0c001 	mov	ip, #1	; 0x1
  590fc4:	e58dc000 	str	ip, [sp]
  590fc8:	ebf9361a 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  590fcc:	eddf5a33 	flds	s11, [pc, #204]
  590fd0:	eddd7a1a 	flds	s15, [sp, #104]
  590fd4:	ed9d5a1b 	flds	s10, [sp, #108]
  590fd8:	ee777aa5 	fadds	s15, s15, s11
  590fdc:	eddd4a1c 	flds	s9, [sp, #112]
  590fe0:	e594602c 	ldr	r6, [r4, #44]
  590fe4:	ed9d6a2c 	flds	s12, [sp, #176]
  590fe8:	eddd6a2d 	flds	s13, [sp, #180]
  590fec:	ed9d7a2e 	flds	s14, [sp, #184]
  590ff0:	ee355a25 	fadds	s10, s10, s11
  590ff4:	eddf5a2a 	flds	s11, [pc, #168]
  590ff8:	edcd7a29 	fsts	s15, [sp, #164]
  590ffc:	ee745aa5 	fadds	s11, s9, s11
  591000:	ed8d5a2a 	fsts	s10, [sp, #168]
  591004:	edcd5a2b 	fsts	s11, [sp, #172]
  591008:	ee774ac6 	fsubs	s9, s15, s12
  59100c:	edd67a18 	flds	s15, [r6, #96]
  591010:	e30f3fff 	movw	r3, #65535	; 0xffff
  591014:	e3002000 	movw	r2, #0	; 0x0
  591018:	e7d7381f 	bfc	r3, #16, #8
  59101c:	e28d0038 	add	r0, sp, #56	; 0x38
  591020:	e3a01000 	mov	r1, #0	; 0x0
  591024:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  591028:	e3442120 	movt	r2, #16672	; 0x4120
  59102c:	ee355a66 	fsubs	s10, s10, s13
  591030:	ee755ac7 	fsubs	s11, s11, s14
  591034:	ee076aa4 	fmacs	s12, s15, s9
  591038:	ee077aa5 	fmacs	s14, s15, s11
  59103c:	ed8d6a0e 	fsts	s12, [sp, #56]
  591040:	ee476a85 	fmacs	s13, s15, s10
  591044:	ed8d7a10 	fsts	s14, [sp, #64]
  591048:	edcd6a0f 	fsts	s13, [sp, #60]
  59104c:	ebf888d1 	bl	3b3398 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  591050:	e28ddf63 	add	sp, sp, #396	; 0x18c
  591054:	ecbd8b06 	vldmia	sp!, {d8-d10}
  591058:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  59105c:	e5943000 	ldr	r3, [r4]
  591060:	e28d0098 	add	r0, sp, #152	; 0x98
  591064:	e1a01004 	mov	r1, r4
  591068:	e1a0e00f 	mov	lr, pc
  59106c:	e593f06c 	ldr	pc, [r3, #108]
  591070:	eddd7a26 	flds	s15, [sp, #152]
  591074:	ee777a88 	fadds	s15, s15, s16
  591078:	ed9d7a27 	flds	s14, [sp, #156]
  59107c:	edcd7a2c 	fsts	s15, [sp, #176]
  591080:	ee378a08 	fadds	s16, s14, s16
  591084:	eddd7a28 	flds	s15, [sp, #160]
  591088:	ee778aa8 	fadds	s17, s15, s17
  59108c:	ed8d8a2d 	fsts	s16, [sp, #180]
  591090:	edcd8a2e 	fsts	s17, [sp, #184]
  591094:	eaffffbd 	b	590f90 <_ZN9Character16debugPathFindingEv+0x240>
  591098:	008f4738 	.word	0x008f4738
  59109c:	00004680 	.word	0x00004680
  5910a0:	00000000 	.word	0x00000000
  5910a4:	42480000 	.word	0x42480000
  5910a8:	e5903000 	ldr	r3, [r0]
  5910ac:	e1a01004 	mov	r1, r4
  5910b0:	e28d0f5f 	add	r0, sp, #380	; 0x17c
  5910b4:	e592a05c 	ldr	sl, [r2, #92]
  5910b8:	e1a0e00f 	mov	lr, pc
  5910bc:	e593f06c 	ldr	pc, [r3, #108]
  5910c0:	e594302c 	ldr	r3, [r4, #44]
  5910c4:	e1a09003 	mov	r9, r3
  5910c8:	e5932058 	ldr	r2, [r3, #88]
  5910cc:	e15a0002 	cmp	sl, r2
  5910d0:	aa000129 	bge	59157c <_ZN9Character16debugPathFindingEv+0x82c>
  5910d4:	e51f2040 	ldr	r2, [pc, #-64]	; 59109c <_ZN9Character16debugPathFindingEv+0x34c>
  5910d8:	e1a0c10a 	lsl	ip, sl, #2
  5910dc:	e28d1f53 	add	r1, sp, #332	; 0x14c
  5910e0:	e58dc008 	str	ip, [sp, #8]
  5910e4:	e58d100c 	str	r1, [sp, #12]
  5910e8:	e28dcf4d 	add	ip, sp, #308	; 0x134
  5910ec:	e28d1f4a 	add	r1, sp, #296	; 0x128
  5910f0:	e58d2034 	str	r2, [sp, #52]
  5910f4:	e58dc018 	str	ip, [sp, #24]
  5910f8:	e28d2d05 	add	r2, sp, #320	; 0x140
  5910fc:	e58d1014 	str	r1, [sp, #20]
  591100:	e28dcf59 	add	ip, sp, #356	; 0x164
  591104:	e58d201c 	str	r2, [sp, #28]
  591108:	e28d1f56 	add	r1, sp, #344	; 0x158
  59110c:	e28d2e17 	add	r2, sp, #368	; 0x170
  591110:	e58dc024 	str	ip, [sp, #36]
  591114:	e58d2020 	str	r2, [sp, #32]
  591118:	ed1f8a20 	flds	s16, [pc, #-128]
  59111c:	e58d1028 	str	r1, [sp, #40]
  591120:	ed5f8a21 	flds	s17, [pc, #-132]
  591124:	e5d4273e 	ldrb	r2, [r4, #1854]
  591128:	e3520000 	cmp	r2, #0	; 0x0
  59112c:	0a000082 	beq	59133c <_ZN9Character16debugPathFindingEv+0x5ec>
  591130:	ed8d8a5c 	fsts	s16, [sp, #368]
  591134:	ed8d8a5d 	fsts	s16, [sp, #372]
  591138:	ed8d8a5e 	fsts	s16, [sp, #376]
  59113c:	ed8d8a59 	fsts	s16, [sp, #356]
  591140:	ed8d8a5a 	fsts	s16, [sp, #360]
  591144:	ed8d8a5b 	fsts	s16, [sp, #364]
  591148:	ed8d8a56 	fsts	s16, [sp, #344]
  59114c:	ed8d8a57 	fsts	s16, [sp, #348]
  591150:	ed8d8a58 	fsts	s16, [sp, #352]
  591154:	e59d9010 	ldr	r9, [sp, #16]
  591158:	e5932030 	ldr	r2, [r3, #48]
  59115c:	e7c7701f 	bfc	r7, #0, #8
  591160:	e59d3034 	ldr	r3, [sp, #52]
  591164:	e7cf741f 	bfc	r7, #8, #8
  591168:	e59d1008 	ldr	r1, [sp, #8]
  59116c:	e7c7601f 	bfc	r6, #0, #8
  591170:	e59d0020 	ldr	r0, [sp, #32]
  591174:	e38778ff 	orr	r7, r7, #16711680	; 0xff0000
  591178:	e799c003 	ldr	ip, [r9, r3]
  59117c:	e0823001 	add	r3, r2, r1
  591180:	e192e0b1 	ldrh	lr, [r2, r1]
  591184:	e7cf641f 	bfc	r6, #8, #8
  591188:	e1d390b2 	ldrh	r9, [r3, #2]
  59118c:	e7c7801f 	bfc	r8, #0, #8
  591190:	e59cc00c 	ldr	ip, [ip, #12]
  591194:	e38774ff 	orr	r7, r7, #-16777216	; 0xff000000
  591198:	e5d3b002 	ldrb	fp, [r3, #2]
  59119c:	e1a0e0ae 	lsr	lr, lr, #1
  5911a0:	e1a031a9 	lsr	r3, r9, #3
  5911a4:	e58de030 	str	lr, [sp, #48]
  5911a8:	e58dc02c 	str	ip, [sp, #44]
  5911ac:	e20bc007 	and	ip, fp, #7	; 0x7
  5911b0:	e59d902c 	ldr	r9, [sp, #44]
  5911b4:	e0833183 	add	r3, r3, r3, lsl #3
  5911b8:	e1a0e28c 	lsl	lr, ip, #5
  5911bc:	e59d1024 	ldr	r1, [sp, #36]
  5911c0:	e0893103 	add	r3, r9, r3, lsl #2
  5911c4:	e38668ff 	orr	r6, r6, #16711680	; 0xff0000
  5911c8:	e04ec10c 	sub	ip, lr, ip, lsl #2
  5911cc:	e7cf841f 	bfc	r8, #8, #8
  5911d0:	e593e008 	ldr	lr, [r3, #8]
  5911d4:	e1a02007 	mov	r2, r7
  5911d8:	e5939014 	ldr	r9, [r3, #20]
  5911dc:	e38664ff 	orr	r6, r6, #-16777216	; 0xff000000
  5911e0:	e38888ff 	orr	r8, r8, #16711680	; 0xff0000
  5911e4:	e79ee00c 	ldr	lr, [lr, ip]
  5911e8:	e38884ff 	orr	r8, r8, #-16777216	; 0xff000000
  5911ec:	e59dc030 	ldr	ip, [sp, #48]
  5911f0:	e08ee28c 	add	lr, lr, ip, lsl #5
  5911f4:	e28eb00c 	add	fp, lr, #12	; 0xc
  5911f8:	e1dec0bc 	ldrh	ip, [lr, #12]
  5911fc:	e08cc08c 	add	ip, ip, ip, lsl #1
  591200:	e1a0c08c 	lsl	ip, ip, #1
  591204:	e089e00c 	add	lr, r9, ip
  591208:	e19990fc 	ldrsh	r9, [r9, ip]
  59120c:	e1dec0f2 	ldrsh	ip, [lr, #2]
  591210:	e1dee0f4 	ldrsh	lr, [lr, #4]
  591214:	ee06ea10 	fmsr	s12, lr
  591218:	e1a09109 	lsl	r9, r9, #2
  59121c:	eeb86ac6 	fsitos	s12, s12
  591220:	ee079a90 	fmsr	s15, r9
  591224:	e1a0c10c 	lsl	ip, ip, #2
  591228:	ee07ca10 	fmsr	s14, ip
  59122c:	eef87ae7 	fsitos	s15, s15
  591230:	eeb87ac7 	fsitos	s14, s14
  591234:	edcd7a5c 	fsts	s15, [sp, #368]
  591238:	ed8d7a5d 	fsts	s14, [sp, #372]
  59123c:	ed8d6a5e 	fsts	s12, [sp, #376]
  591240:	e1dbc0b2 	ldrh	ip, [fp, #2]
  591244:	ee374a08 	fadds	s8, s14, s16
  591248:	e5939014 	ldr	r9, [r3, #20]
  59124c:	e08cc08c 	add	ip, ip, ip, lsl #1
  591250:	e1a0c08c 	lsl	ip, ip, #1
  591254:	e089e00c 	add	lr, r9, ip
  591258:	e19990fc 	ldrsh	r9, [r9, ip]
  59125c:	e1dec0f2 	ldrsh	ip, [lr, #2]
  591260:	e1dee0f4 	ldrsh	lr, [lr, #4]
  591264:	ee775a88 	fadds	s11, s15, s16
  591268:	e1a09109 	lsl	r9, r9, #2
  59126c:	ee07ea90 	fmsr	s15, lr
  591270:	ee069a90 	fmsr	s13, r9
  591274:	e1a0c10c 	lsl	ip, ip, #2
  591278:	ee07ca10 	fmsr	s14, ip
  59127c:	eef86ae6 	fsitos	s13, s13
  591280:	eeb87ac7 	fsitos	s14, s14
  591284:	edcd6a59 	fsts	s13, [sp, #356]
  591288:	eef87ae7 	fsitos	s15, s15
  59128c:	ed8d7a5a 	fsts	s14, [sp, #360]
  591290:	edcd7a5b 	fsts	s15, [sp, #364]
  591294:	e1dbc0b4 	ldrh	ip, [fp, #4]
  591298:	ee766a88 	fadds	s13, s13, s16
  59129c:	e593e014 	ldr	lr, [r3, #20]
  5912a0:	e08cc08c 	add	ip, ip, ip, lsl #1
  5912a4:	e1a0c08c 	lsl	ip, ip, #1
  5912a8:	e08e300c 	add	r3, lr, ip
  5912ac:	e19ee0fc 	ldrsh	lr, [lr, ip]
  5912b0:	e1d3c0f2 	ldrsh	ip, [r3, #2]
  5912b4:	e1d330f4 	ldrsh	r3, [r3, #4]
  5912b8:	edcd5a5c 	fsts	s11, [sp, #368]
  5912bc:	ee053a10 	fmsr	s10, r3
  5912c0:	e1a0e10e 	lsl	lr, lr, #2
  5912c4:	ee377a08 	fadds	s14, s14, s16
  5912c8:	e1a0c10c 	lsl	ip, ip, #2
  5912cc:	edcd6a59 	fsts	s13, [sp, #356]
  5912d0:	ee05ca90 	fmsr	s11, ip
  5912d4:	ed8d4a5d 	fsts	s8, [sp, #372]
  5912d8:	ee777aa8 	fadds	s15, s15, s17
  5912dc:	ed8d7a5a 	fsts	s14, [sp, #360]
  5912e0:	ee764a28 	fadds	s9, s12, s17
  5912e4:	ee06ea10 	fmsr	s12, lr
  5912e8:	edcd7a5b 	fsts	s15, [sp, #364]
  5912ec:	eef85ae5 	fsitos	s11, s11
  5912f0:	edcd4a5e 	fsts	s9, [sp, #376]
  5912f4:	eef86ac5 	fsitos	s13, s10
  5912f8:	eeb86ac6 	fsitos	s12, s12
  5912fc:	ee357a88 	fadds	s14, s11, s16
  591300:	ee366a08 	fadds	s12, s12, s16
  591304:	ed8d7a57 	fsts	s14, [sp, #348]
  591308:	ee767aa8 	fadds	s15, s13, s17
  59130c:	ed8d6a56 	fsts	s12, [sp, #344]
  591310:	edcd7a58 	fsts	s15, [sp, #352]
  591314:	ebf8883a 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  591318:	e59d0024 	ldr	r0, [sp, #36]
  59131c:	e1a02006 	mov	r2, r6
  591320:	e59d1028 	ldr	r1, [sp, #40]
  591324:	ebf88836 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  591328:	e59d0028 	ldr	r0, [sp, #40]
  59132c:	e59d1020 	ldr	r1, [sp, #32]
  591330:	e1a02008 	mov	r2, r8
  591334:	ebf88832 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  591338:	e594902c 	ldr	r9, [r4, #44]
  59133c:	e59d000c 	ldr	r0, [sp, #12]
  591340:	e1a01004 	mov	r1, r4
  591344:	e5943000 	ldr	r3, [r4]
  591348:	e1e05825 	mvn	r5, r5, lsr #16
  59134c:	e1a0e00f 	mov	lr, pc
  591350:	e593f06c 	ldr	pc, [r3, #108]
  591354:	e1a01009 	mov	r1, r9
  591358:	e1a0200a 	mov	r2, sl
  59135c:	e59d300c 	ldr	r3, [sp, #12]
  591360:	e59d001c 	ldr	r0, [sp, #28]
  591364:	e3a09001 	mov	r9, #1	; 0x1
  591368:	e58d9000 	str	r9, [sp]
  59136c:	ebf93531 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  591370:	ed9d9a50 	flds	s18, [sp, #320]
  591374:	eddd7a5f 	flds	s15, [sp, #380]
  591378:	ee397a08 	fadds	s14, s18, s16
  59137c:	eddd9a51 	flds	s19, [sp, #324]
  591380:	ed9daa52 	flds	s20, [sp, #328]
  591384:	e1e05805 	mvn	r5, r5, lsl #16
  591388:	e7d7581f 	bfc	r5, #16, #8
  59138c:	e59dc008 	ldr	ip, [sp, #8]
  591390:	e38554ff 	orr	r5, r5, #-16777216	; 0xff000000
  591394:	e59d0018 	ldr	r0, [sp, #24]
  591398:	e1a02005 	mov	r2, r5
  59139c:	e59d1014 	ldr	r1, [sp, #20]
  5913a0:	e08aa009 	add	sl, sl, r9
  5913a4:	e28cc004 	add	ip, ip, #4	; 0x4
  5913a8:	e58dc008 	str	ip, [sp, #8]
  5913ac:	ee777a88 	fadds	s15, s15, s16
  5913b0:	ed8d7a4a 	fsts	s14, [sp, #296]
  5913b4:	ed9d7a60 	flds	s14, [sp, #384]
  5913b8:	edcd7a4d 	fsts	s15, [sp, #308]
  5913bc:	ee377a08 	fadds	s14, s14, s16
  5913c0:	eddd7a61 	flds	s15, [sp, #388]
  5913c4:	ee777aa8 	fadds	s15, s15, s17
  5913c8:	ed8d7a4e 	fsts	s14, [sp, #312]
  5913cc:	edcd7a4f 	fsts	s15, [sp, #316]
  5913d0:	ee397a88 	fadds	s14, s19, s16
  5913d4:	ee7a7a28 	fadds	s15, s20, s17
  5913d8:	ed8d7a4b 	fsts	s14, [sp, #300]
  5913dc:	edcd7a4c 	fsts	s15, [sp, #304]
  5913e0:	ebf88807 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  5913e4:	e594902c 	ldr	r9, [r4, #44]
  5913e8:	ed8d9a5f 	fsts	s18, [sp, #380]
  5913ec:	edcd9a60 	fsts	s19, [sp, #384]
  5913f0:	ed8daa61 	fsts	s20, [sp, #388]
  5913f4:	e1a03009 	mov	r3, r9
  5913f8:	e5992058 	ldr	r2, [r9, #88]
  5913fc:	e15a0002 	cmp	sl, r2
  591400:	baffff47 	blt	591124 <_ZN9Character16debugPathFindingEv+0x3d4>
  591404:	ed5f7adb 	flds	s15, [pc, #-876]
  591408:	ed1f7adb 	flds	s14, [pc, #-876]
  59140c:	ee399a27 	fadds	s18, s18, s15
  591410:	e30f2fff 	movw	r2, #65535	; 0xffff
  591414:	e7d7281f 	bfc	r2, #16, #8
  591418:	e28d0f47 	add	r0, sp, #284	; 0x11c
  59141c:	e38224ff 	orr	r2, r2, #-16777216	; 0xff000000
  591420:	e28d1e11 	add	r1, sp, #272	; 0x110
  591424:	ee799aa7 	fadds	s19, s19, s15
  591428:	ed8d9a47 	fsts	s18, [sp, #284]
  59142c:	ee3aaa07 	fadds	s20, s20, s14
  591430:	edcd9a48 	fsts	s19, [sp, #288]
  591434:	ed8daa49 	fsts	s20, [sp, #292]
  591438:	edd36a12 	flds	s13, [r3, #72]
  59143c:	edcd6a44 	fsts	s13, [sp, #272]
  591440:	ee765aa7 	fadds	s11, s13, s15
  591444:	edd36a13 	flds	s13, [r3, #76]
  591448:	edcd6a45 	fsts	s13, [sp, #276]
  59144c:	ed936a14 	flds	s12, [r3, #80]
  591450:	ee767aa7 	fadds	s15, s13, s15
  591454:	edcd5a44 	fsts	s11, [sp, #272]
  591458:	ee367a07 	fadds	s14, s12, s14
  59145c:	edcd7a45 	fsts	s15, [sp, #276]
  591460:	ed8d7a46 	fsts	s14, [sp, #280]
  591464:	ebf887e6 	bl	3b3404 <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  591468:	eafffe47 	b	590d8c <_ZN9Character16debugPathFindingEv+0x3c>
  59146c:	e5940914 	ldr	r0, [r4, #2324]
  591470:	e3500000 	cmp	r0, #0	; 0x0
  591474:	0a000035 	beq	591550 <_ZN9Character16debugPathFindingEv+0x800>
  591478:	e59020a8 	ldr	r2, [r0, #168]
  59147c:	e59030a4 	ldr	r3, [r0, #164]
  591480:	e0633002 	rsb	r3, r3, r2
  591484:	e353000b 	cmp	r3, #11	; 0xb
  591488:	da000030 	ble	591550 <_ZN9Character16debugPathFindingEv+0x800>
  59148c:	e596105c 	ldr	r1, [r6, #92]
  591490:	e3510000 	cmp	r1, #0	; 0x0
  591494:	1a000034 	bne	59156c <_ZN9Character16debugPathFindingEv+0x81c>
  591498:	e28d505c 	add	r5, sp, #92	; 0x5c
  59149c:	e1a01004 	mov	r1, r4
  5914a0:	e1a00005 	mov	r0, r5
  5914a4:	e5943000 	ldr	r3, [r4]
  5914a8:	e1a0e00f 	mov	lr, pc
  5914ac:	e593f06c 	ldr	pc, [r3, #108]
  5914b0:	e1a01005 	mov	r1, r5
  5914b4:	e28d0044 	add	r0, sp, #68	; 0x44
  5914b8:	e28d2050 	add	r2, sp, #80	; 0x50
  5914bc:	ed8d8a15 	fsts	s16, [sp, #84]
  5914c0:	edcd8a16 	fsts	s17, [sp, #88]
  5914c4:	ed8d8a14 	fsts	s16, [sp, #80]
  5914c8:	ebf98cb2 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  5914cc:	eddd7a11 	flds	s15, [sp, #68]
  5914d0:	edcd7a2c 	fsts	s15, [sp, #176]
  5914d4:	eddd7a12 	flds	s15, [sp, #72]
  5914d8:	edcd7a2d 	fsts	s15, [sp, #180]
  5914dc:	eddd7a13 	flds	s15, [sp, #76]
  5914e0:	edcd7a2e 	fsts	s15, [sp, #184]
  5914e4:	e594302c 	ldr	r3, [r4, #44]
  5914e8:	e28d20a4 	add	r2, sp, #164	; 0xa4
  5914ec:	e5940914 	ldr	r0, [r4, #2324]
  5914f0:	e593105c 	ldr	r1, [r3, #92]
  5914f4:	ebfc766c 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  5914f8:	eddf7a23 	flds	s15, [pc, #140]
  5914fc:	eddd4a2e 	flds	s9, [sp, #184]
  591500:	ed9f7a22 	flds	s14, [pc, #136]
  591504:	ed9d6a2c 	flds	s12, [sp, #176]
  591508:	ed9d5a2a 	flds	s10, [sp, #168]
  59150c:	ee366a27 	fadds	s12, s12, s15
  591510:	eddd5a2b 	flds	s11, [sp, #172]
  591514:	eddd6a2d 	flds	s13, [sp, #180]
  591518:	e594602c 	ldr	r6, [r4, #44]
  59151c:	ee355a27 	fadds	s10, s10, s15
  591520:	ed8d6a2c 	fsts	s12, [sp, #176]
  591524:	ee755a87 	fadds	s11, s11, s14
  591528:	ed8d5a2a 	fsts	s10, [sp, #168]
  59152c:	ee766aa7 	fadds	s13, s13, s15
  591530:	edcd5a2b 	fsts	s11, [sp, #172]
  591534:	ee347a87 	fadds	s14, s9, s14
  591538:	eddd4a29 	flds	s9, [sp, #164]
  59153c:	edcd6a2d 	fsts	s13, [sp, #180]
  591540:	ee747aa7 	fadds	s15, s9, s15
  591544:	ed8d7a2e 	fsts	s14, [sp, #184]
  591548:	edcd7a29 	fsts	s15, [sp, #164]
  59154c:	eafffead 	b	591008 <_ZN9Character16debugPathFindingEv+0x2b8>
  591550:	ed9f7a0d 	flds	s14, [pc, #52]
  591554:	eef06a47 	fcpys	s13, s14
  591558:	eeb06a47 	fcpys	s12, s14
  59155c:	eef05a47 	fcpys	s11, s14
  591560:	eeb05a47 	fcpys	s10, s14
  591564:	eef07a47 	fcpys	s15, s14
  591568:	eafffea6 	b	591008 <_ZN9Character16debugPathFindingEv+0x2b8>
  59156c:	e2411001 	sub	r1, r1, #1	; 0x1
  591570:	e28d20b0 	add	r2, sp, #176	; 0xb0
  591574:	ebfc764c 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  591578:	eaffffd9 	b	5914e4 <_ZN9Character16debugPathFindingEv+0x794>
  59157c:	ed9d9a5f 	flds	s18, [sp, #380]
  591580:	eddd9a60 	flds	s19, [sp, #384]
  591584:	ed9daa61 	flds	s20, [sp, #388]
  591588:	eaffff9d 	b	591404 <_ZN9Character16debugPathFindingEv+0x6b4>
  59158c:	00000000 	.word	0x00000000
  591590:	42480000 	.word	0x42480000

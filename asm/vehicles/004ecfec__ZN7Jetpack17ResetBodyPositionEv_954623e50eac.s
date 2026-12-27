/* _ZN7Jetpack17ResetBodyPositionEv
 * Jetpack::ResetBodyPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10576
 * Address: 0x004ecfec  Size: 0x204
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 10576
 * Status: analysis listing
 */

004ecfec <_ZN7Jetpack17ResetBodyPositionEv>:
  4ecfec:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4ecff0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4ecff4:	e24dd054 	sub	sp, sp, #84	; 0x54
  4ecff8:	e1a04000 	mov	r4, r0
  4ecffc:	ebfb7c7c 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4ed000:	e3500000 	cmp	r0, #0	; 0x0
  4ed004:	0a00006b 	beq	4ed1b8 <_ZN7Jetpack17ResetBodyPositionEv+0x1cc>
  4ed008:	ed9f8a74 	flds	s16, [pc, #464]
  4ed00c:	e1a00004 	mov	r0, r4
  4ed010:	ed8d8a0f 	fsts	s16, [sp, #60]
  4ed014:	ed8d8a10 	fsts	s16, [sp, #64]
  4ed018:	ed8d8a11 	fsts	s16, [sp, #68]
  4ed01c:	e5943000 	ldr	r3, [r4]
  4ed020:	e1a0e00f 	mov	lr, pc
  4ed024:	e593f070 	ldr	pc, [r3, #112]
  4ed028:	e28d103c 	add	r1, sp, #60	; 0x3c
  4ed02c:	ebfed929 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4ed030:	eef77a00 	fconsts	s15, #112
  4ed034:	ed8d8a0c 	fsts	s16, [sp, #48]
  4ed038:	ed8d8a0d 	fsts	s16, [sp, #52]
  4ed03c:	e28d0024 	add	r0, sp, #36	; 0x24
  4ed040:	e5943000 	ldr	r3, [r4]
  4ed044:	e5945184 	ldr	r5, [r4, #388]
  4ed048:	e1a01004 	mov	r1, r4
  4ed04c:	ed9f9a64 	flds	s18, [pc, #400]
  4ed050:	edcd7a0e 	fsts	s15, [sp, #56]
  4ed054:	e1a0e00f 	mov	lr, pc
  4ed058:	e593f06c 	ldr	pc, [r3, #108]
  4ed05c:	eddd7a0b 	flds	s15, [sp, #44]
  4ed060:	ee876a89 	fdivs	s12, s15, s18
  4ed064:	e28d2030 	add	r2, sp, #48	; 0x30
  4ed068:	e1a00005 	mov	r0, r5
  4ed06c:	ee161a10 	fmrs	r1, s12
  4ed070:	eb11f39c 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4ed074:	e28d0018 	add	r0, sp, #24	; 0x18
  4ed078:	e1a01004 	mov	r1, r4
  4ed07c:	e5943000 	ldr	r3, [r4]
  4ed080:	e5945184 	ldr	r5, [r4, #388]
  4ed084:	e1a0e00f 	mov	lr, pc
  4ed088:	e593f06c 	ldr	pc, [r3, #108]
  4ed08c:	e5943000 	ldr	r3, [r4]
  4ed090:	e28d000c 	add	r0, sp, #12	; 0xc
  4ed094:	e1a01004 	mov	r1, r4
  4ed098:	eddd7a06 	flds	s15, [sp, #24]
  4ed09c:	eec78a89 	fdivs	s17, s15, s18
  4ed0a0:	e1a0e00f 	mov	lr, pc
  4ed0a4:	e593f06c 	ldr	pc, [r3, #108]
  4ed0a8:	eddd7a04 	flds	s15, [sp, #16]
  4ed0ac:	ed9f7a4d 	flds	s14, [pc, #308]
  4ed0b0:	eddd6a11 	flds	s13, [sp, #68]
  4ed0b4:	e28d1048 	add	r1, sp, #72	; 0x48
  4ed0b8:	e1a00005 	mov	r0, r5
  4ed0bc:	eec77a89 	fdivs	s15, s15, s18
  4ed0c0:	edcd8a12 	fsts	s17, [sp, #72]
  4ed0c4:	ee266a87 	fmuls	s12, s13, s14
  4ed0c8:	edcd7a13 	fsts	s15, [sp, #76]
  4ed0cc:	ee162a10 	fmrs	r2, s12
  4ed0d0:	eb11f3e2 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4ed0d4:	e1a00004 	mov	r0, r4
  4ed0d8:	eb04f56c 	bl	62a690 <_ZN7Vehicle16resetPreviousPosEv>
  4ed0dc:	e5943000 	ldr	r3, [r4]
  4ed0e0:	e1a0000d 	mov	r0, sp
  4ed0e4:	e1a01004 	mov	r1, r4
  4ed0e8:	e1a0e00f 	mov	lr, pc
  4ed0ec:	e593f06c 	ldr	pc, [r3, #108]
  4ed0f0:	e59432dc 	ldr	r3, [r4, #732]
  4ed0f4:	ed9d9a02 	flds	s18, [sp, #8]
  4ed0f8:	e3530000 	cmp	r3, #0	; 0x0
  4ed0fc:	def08a48 	fcpysle	s17, s16
  4ed100:	da000017 	ble	4ed164 <_ZN7Jetpack17ResetBodyPositionEv+0x178>
  4ed104:	eef08a48 	fcpys	s17, s16
  4ed108:	e3a06000 	mov	r6, #0	; 0x0
  4ed10c:	e1a07006 	mov	r7, r6
  4ed110:	eef09a48 	fcpys	s19, s16
  4ed114:	e59432e0 	ldr	r3, [r4, #736]
  4ed118:	e2877001 	add	r7, r7, #1	; 0x1
  4ed11c:	e0835006 	add	r5, r3, r6
  4ed120:	e7933006 	ldr	r3, [r3, r6]
  4ed124:	e2866050 	add	r6, r6, #80	; 0x50
  4ed128:	e1a00003 	mov	r0, r3
  4ed12c:	e5933000 	ldr	r3, [r3]
  4ed130:	e1a0e00f 	mov	lr, pc
  4ed134:	e593f0a4 	ldr	pc, [r3, #164]
  4ed138:	edd07a01 	flds	s15, [r0, #4]
  4ed13c:	ed907a00 	flds	s14, [r0]
  4ed140:	ed859a05 	fsts	s18, [r5, #20]
  4ed144:	ed857a06 	fsts	s14, [r5, #24]
  4ed148:	edc57a07 	fsts	s15, [r5, #28]
  4ed14c:	edc59a08 	fsts	s19, [r5, #32]
  4ed150:	e59432dc 	ldr	r3, [r4, #732]
  4ed154:	ee388a07 	fadds	s16, s16, s14
  4ed158:	e1530007 	cmp	r3, r7
  4ed15c:	ee788aa7 	fadds	s17, s17, s15
  4ed160:	caffffeb 	bgt	4ed114 <_ZN7Jetpack17ResetBodyPositionEv+0x128>
  4ed164:	eeb77a00 	fconsts	s14, #112
  4ed168:	eddf7a1f 	flds	s15, [pc, #124]
  4ed16c:	ee063a10 	fmsr	s12, r3
  4ed170:	ee171a90 	fmrs	r1, s15
  4ed174:	e59427d0 	ldr	r2, [r4, #2000]
  4ed178:	e58416d4 	str	r1, [r4, #1748]
  4ed17c:	e3520000 	cmp	r2, #0	; 0x0
  4ed180:	eef87ac6 	fsitos	s15, s12
  4ed184:	eec77a27 	fdivs	s15, s14, s15
  4ed188:	ed9f7a14 	flds	s14, [pc, #80]
  4ed18c:	ee676a87 	fmuls	s13, s15, s14
  4ed190:	ee277a88 	fmuls	s14, s15, s16
  4ed194:	edc46a60 	fsts	s13, [r4, #384]
  4ed198:	ee677aa8 	fmuls	s15, s15, s17
  4ed19c:	ed847a5e 	fsts	s14, [r4, #376]
  4ed1a0:	edc47a5f 	fsts	s15, [r4, #380]
  4ed1a4:	da000006 	ble	4ed1c4 <_ZN7Jetpack17ResetBodyPositionEv+0x1d8>
  4ed1a8:	e59437dc 	ldr	r3, [r4, #2012]
  4ed1ac:	e5933000 	ldr	r3, [r3]
  4ed1b0:	e3530000 	cmp	r3, #0	; 0x0
  4ed1b4:	0a000002 	beq	4ed1c4 <_ZN7Jetpack17ResetBodyPositionEv+0x1d8>
  4ed1b8:	e28dd054 	add	sp, sp, #84	; 0x54
  4ed1bc:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4ed1c0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4ed1c4:	e5943008 	ldr	r3, [r4, #8]
  4ed1c8:	e3130080 	tst	r3, #128	; 0x80
  4ed1cc:	0afffff9 	beq	4ed1b8 <_ZN7Jetpack17ResetBodyPositionEv+0x1cc>
  4ed1d0:	e1a00004 	mov	r0, r4
  4ed1d4:	e3a01001 	mov	r1, #1	; 0x1
  4ed1d8:	eb000ea9 	bl	4f0c84 <_ZN7Jetpack16togglePickupModeEb>
  4ed1dc:	eafffff5 	b	4ed1b8 <_ZN7Jetpack17ResetBodyPositionEv+0x1cc>
  4ed1e0:	00000000 	.word	0x00000000
  4ed1e4:	42c80000 	.word	0x42c80000
  4ed1e8:	3c8efa35 	.word	0x3c8efa35
  4ed1ec:	447a0000 	.word	0x447a0000

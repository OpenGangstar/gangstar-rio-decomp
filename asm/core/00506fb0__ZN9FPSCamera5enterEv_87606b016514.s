/* _ZN9FPSCamera5enterEv
 * FPSCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27805
 * Address: 0x00506fb0  Size: 0x2b8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27805
 * Status: analysis listing
 */

00506fb0 <_ZN9FPSCamera5enterEv>:
  506fb0:	e92d4070 	push	{r4, r5, r6, lr}
  506fb4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  506fb8:	e5904004 	ldr	r4, [r0, #4]
  506fbc:	eddf7aa5 	flds	s15, [pc, #660]
  506fc0:	edc07a12 	fsts	s15, [r0, #72]
  506fc4:	e24dd080 	sub	sp, sp, #128	; 0x80
  506fc8:	e1a05000 	mov	r5, r0
  506fcc:	e5943960 	ldr	r3, [r4, #2400]
  506fd0:	e3530000 	cmp	r3, #0	; 0x0
  506fd4:	0a00007e 	beq	5071d4 <_ZN9FPSCamera5enterEv+0x224>
  506fd8:	e1a01004 	mov	r1, r4
  506fdc:	e28d0074 	add	r0, sp, #116	; 0x74
  506fe0:	e5943000 	ldr	r3, [r4]
  506fe4:	e28d6050 	add	r6, sp, #80	; 0x50
  506fe8:	e1a0e00f 	mov	lr, pc
  506fec:	e593f06c 	ldr	pc, [r3, #108]
  506ff0:	e5943000 	ldr	r3, [r4]
  506ff4:	e1a00004 	mov	r0, r4
  506ff8:	e1a0e00f 	mov	lr, pc
  506ffc:	e593f164 	ldr	pc, [r3, #356]
  507000:	e5901168 	ldr	r1, [r0, #360]
  507004:	e3510000 	cmp	r1, #0	; 0x0
  507008:	05901024 	ldreq	r1, [r0, #36]
  50700c:	e28d0068 	add	r0, sp, #104	; 0x68
  507010:	eb064632 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  507014:	eddd7a1c 	flds	s15, [sp, #112]
  507018:	e28d005c 	add	r0, sp, #92	; 0x5c
  50701c:	edcd7a1f 	fsts	s15, [sp, #124]
  507020:	e1a01004 	mov	r1, r4
  507024:	e5943000 	ldr	r3, [r4]
  507028:	e1a0e00f 	mov	lr, pc
  50702c:	e593f074 	ldr	pc, [r3, #116]
  507030:	e1a01004 	mov	r1, r4
  507034:	e5943000 	ldr	r3, [r4]
  507038:	e1a00006 	mov	r0, r6
  50703c:	e1a0e00f 	mov	lr, pc
  507040:	e593f078 	ldr	pc, [r3, #120]
  507044:	ed957a12 	flds	s14, [r5, #72]
  507048:	eddf7a83 	flds	s15, [pc, #524]
  50704c:	ee277a27 	fmuls	s14, s14, s15
  507050:	eef67a00 	fconsts	s15, #96
  507054:	ee278a27 	fmuls	s16, s14, s15
  507058:	ee180a10 	fmrs	r0, s16
  50705c:	ebf9a879 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  507060:	ed9d7a18 	flds	s14, [sp, #96]
  507064:	ee070a90 	fmsr	s15, r0
  507068:	ee180a10 	fmrs	r0, s16
  50706c:	ee278a87 	fmuls	s16, s15, s14
  507070:	ed9d7a19 	flds	s14, [sp, #100]
  507074:	ee279a87 	fmuls	s18, s15, s14
  507078:	ed9d7a17 	flds	s14, [sp, #92]
  50707c:	ee678a87 	fmuls	s17, s15, s14
  507080:	ebf9a783 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  507084:	ed8d8a02 	fsts	s16, [sp, #8]
  507088:	ed8d9a03 	fsts	s18, [sp, #12]
  50708c:	ee687a08 	fmuls	s15, s16, s16
  507090:	edcd8a01 	fsts	s17, [sp, #4]
  507094:	ee487aa8 	fmacs	s15, s17, s17
  507098:	ee070a10 	fmsr	s14, r0
  50709c:	e58d0010 	str	r0, [sp, #16]
  5070a0:	ee497a09 	fmacs	s15, s18, s18
  5070a4:	ee477a07 	fmacs	s15, s14, s14
  5070a8:	eef57a40 	fcmpzs	s15
  5070ac:	eef1fa10 	fmstat
  5070b0:	1a000051 	bne	5071fc <_ZN9FPSCamera5enterEv+0x24c>
  5070b4:	e1a02006 	mov	r2, r6
  5070b8:	e28d1004 	add	r1, sp, #4	; 0x4
  5070bc:	e28d0038 	add	r0, sp, #56	; 0x38
  5070c0:	ebfa0880 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  5070c4:	eddf7a65 	flds	s15, [pc, #404]
  5070c8:	ed9d7a0e 	flds	s14, [sp, #56]
  5070cc:	ee676a27 	fmuls	s13, s14, s15
  5070d0:	ed9d7a10 	flds	s14, [sp, #64]
  5070d4:	e28d0044 	add	r0, sp, #68	; 0x44
  5070d8:	ee277a27 	fmuls	s14, s14, s15
  5070dc:	edcd6a11 	fsts	s13, [sp, #68]
  5070e0:	eddd6a0f 	flds	s13, [sp, #60]
  5070e4:	ee667aa7 	fmuls	s15, s13, s15
  5070e8:	ed8d7a13 	fsts	s14, [sp, #76]
  5070ec:	edcd7a12 	fsts	s15, [sp, #72]
  5070f0:	ebfbb5b8 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5070f4:	e28d0020 	add	r0, sp, #32	; 0x20
  5070f8:	e1a01005 	mov	r1, r5
  5070fc:	e5953000 	ldr	r3, [r5]
  507100:	e1a0e00f 	mov	lr, pc
  507104:	e593f00c 	ldr	pc, [r3, #12]
  507108:	ed9d7a08 	flds	s14, [sp, #32]
  50710c:	eddd7a1d 	flds	s15, [sp, #116]
  507110:	ee777a67 	fsubs	s15, s14, s15
  507114:	eddd6a09 	flds	s13, [sp, #36]
  507118:	ed9d7a1e 	flds	s14, [sp, #120]
  50711c:	e28d002c 	add	r0, sp, #44	; 0x2c
  507120:	ee367ac7 	fsubs	s14, s13, s14
  507124:	edcd7a0b 	fsts	s15, [sp, #44]
  507128:	eddd6a0a 	flds	s13, [sp, #40]
  50712c:	eddd7a1f 	flds	s15, [sp, #124]
  507130:	ee767ae7 	fsubs	s15, s13, s15
  507134:	ed8d7a0c 	fsts	s14, [sp, #48]
  507138:	edcd7a0d 	fsts	s15, [sp, #52]
  50713c:	ebfbb5a5 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  507140:	eddd6a12 	flds	s13, [sp, #72]
  507144:	eddd7a0c 	flds	s15, [sp, #48]
  507148:	ee667aa7 	fmuls	s15, s13, s15
  50714c:	ed9d6a11 	flds	s12, [sp, #68]
  507150:	eddd6a0b 	flds	s13, [sp, #44]
  507154:	ee467a26 	fmacs	s15, s12, s13
  507158:	eddd6a0d 	flds	s13, [sp, #52]
  50715c:	ed9d6a13 	flds	s12, [sp, #76]
  507160:	ee467a26 	fmacs	s15, s12, s13
  507164:	eeb77a00 	fconsts	s14, #112
  507168:	eef47ac7 	fcmpes	s15, s14
  50716c:	eef1fa10 	fmstat
  507170:	cef07a47 	fcpysgt	s15, s14
  507174:	da00001b 	ble	5071e8 <_ZN9FPSCamera5enterEv+0x238>
  507178:	ee170a90 	fmrs	r0, s15
  50717c:	e28d6014 	add	r6, sp, #20	; 0x14
  507180:	ebf9a653 	bl	370ad4 <_ZN3glf11GlobalsBaseD1Ev-0xa74>
  507184:	eddd7a0d 	flds	s15, [sp, #52]
  507188:	eeb77a00 	fconsts	s14, #112
  50718c:	eef57ac0 	fcmpezs	s15
  507190:	eeff7a00 	fconsts	s15, #240
  507194:	eef1fa10 	fmstat
  507198:	5eb07a67 	fcpyspl	s14, s15
  50719c:	eddf7a30 	flds	s15, [pc, #192]
  5071a0:	ee060a90 	fmsr	s13, r0
  5071a4:	ee667aa7 	fmuls	s15, s13, s15
  5071a8:	e1a00006 	mov	r0, r6
  5071ac:	ee277a27 	fmuls	s14, s14, s15
  5071b0:	ed857a12 	fsts	s14, [r5, #72]
  5071b4:	e5943960 	ldr	r3, [r4, #2400]
  5071b8:	e1a01003 	mov	r1, r3
  5071bc:	e5933000 	ldr	r3, [r3]
  5071c0:	e1a0e00f 	mov	lr, pc
  5071c4:	e593f06c 	ldr	pc, [r3, #108]
  5071c8:	e1a00004 	mov	r0, r4
  5071cc:	e1a01006 	mov	r1, r6
  5071d0:	eb01a56b 	bl	570784 <_ZN9Character18setTurnTowardPointERKN6glitch4core8vector3dIfEE>
  5071d4:	e3a03001 	mov	r3, #1	; 0x1
  5071d8:	e5c53020 	strb	r3, [r5, #32]
  5071dc:	e28dd080 	add	sp, sp, #128	; 0x80
  5071e0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  5071e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5071e8:	eebf7a00 	fconsts	s14, #240
  5071ec:	eef47a47 	fcmps	s15, s14
  5071f0:	eef1fa10 	fmstat
  5071f4:	4ef07a47 	fcpysmi	s15, s14
  5071f8:	eaffffde 	b	507178 <_ZN9FPSCamera5enterEv+0x1c8>
  5071fc:	eeb17ae7 	fsqrts	s14, s15
  507200:	eeb47a47 	fcmps	s14, s14
  507204:	eef1fa10 	fmstat
  507208:	1a00000e 	bne	507248 <_ZN9FPSCamera5enterEv+0x298>
  50720c:	eef77a00 	fconsts	s15, #112
  507210:	eddd6a01 	flds	s13, [sp, #4]
  507214:	eec77a87 	fdivs	s15, s15, s14
  507218:	ed9d7a04 	flds	s14, [sp, #16]
  50721c:	ee666aa7 	fmuls	s13, s13, s15
  507220:	ee277a27 	fmuls	s14, s14, s15
  507224:	edcd6a01 	fsts	s13, [sp, #4]
  507228:	eddd6a03 	flds	s13, [sp, #12]
  50722c:	ed8d7a04 	fsts	s14, [sp, #16]
  507230:	ed9d7a02 	flds	s14, [sp, #8]
  507234:	ee277a27 	fmuls	s14, s14, s15
  507238:	ee667aa7 	fmuls	s15, s13, s15
  50723c:	ed8d7a02 	fsts	s14, [sp, #8]
  507240:	edcd7a03 	fsts	s15, [sp, #12]
  507244:	eaffff9a 	b	5070b4 <_ZN9FPSCamera5enterEv+0x104>
  507248:	ee170a90 	fmrs	r0, s15
  50724c:	ebf9a575 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  507250:	ee070a10 	fmsr	s14, r0
  507254:	eaffffec 	b	50720c <_ZN9FPSCamera5enterEv+0x25c>
  507258:	00000000 	.word	0x00000000
  50725c:	bc8efa35 	.word	0xbc8efa35
  507260:	43960000 	.word	0x43960000
  507264:	42652ee0 	.word	0x42652ee0

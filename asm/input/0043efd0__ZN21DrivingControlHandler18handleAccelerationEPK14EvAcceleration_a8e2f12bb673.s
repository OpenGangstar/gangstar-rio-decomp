/* _ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration
 * DrivingControlHandler::handleAcceleration(EvAcceleration const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32742
 * Address: 0x0043efd0  Size: 0x364
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32742
 * Status: analysis listing
 */

0043efd0 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration>:
  43efd0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  43efd4:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  43efd8:	e1a04000 	mov	r4, r0
  43efdc:	e5913000 	ldr	r3, [r1]
  43efe0:	e1a00001 	mov	r0, r1
  43efe4:	e59f532c 	ldr	r5, [pc, #812]	; 43f318 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x348>
  43efe8:	e1a06001 	mov	r6, r1
  43efec:	e1a0e00f 	mov	lr, pc
  43eff0:	e593f008 	ldr	pc, [r3, #8]
  43eff4:	e59f3320 	ldr	r3, [pc, #800]	; 43f31c <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x34c>
  43eff8:	e08f5005 	add	r5, pc, r5
  43effc:	edd69a04 	flds	s19, [r6, #16]
  43f000:	edd68a03 	flds	s17, [r6, #12]
  43f004:	ed969a02 	flds	s18, [r6, #8]
  43f008:	e7957003 	ldr	r7, [r5, r3]
  43f00c:	e5973000 	ldr	r3, [r7]
  43f010:	e3130001 	tst	r3, #1	; 0x1
  43f014:	0a000094 	beq	43f26c <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x29c>
  43f018:	e59f6300 	ldr	r6, [pc, #768]	; 43f320 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x350>
  43f01c:	e7953006 	ldr	r3, [r5, r6]
  43f020:	e5933020 	ldr	r3, [r3, #32]
  43f024:	e3530502 	cmp	r3, #8388608	; 0x800000
  43f028:	0a000016 	beq	43f088 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xb8>
  43f02c:	eddf8ab0 	flds	s17, [pc, #704]
  43f030:	eeb59a40 	fcmpzs	s18
  43f034:	eef1fa10 	fmstat
  43f038:	1a000015 	bne	43f094 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xc4>
  43f03c:	eef59a40 	fcmpzs	s19
  43f040:	eef1fa10 	fmstat
  43f044:	1a000012 	bne	43f094 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0xc4>
  43f048:	e5943004 	ldr	r3, [r4, #4]
  43f04c:	eddf7aa8 	flds	s15, [pc, #672]
  43f050:	edc37a25 	fsts	s15, [r3, #148]
  43f054:	e5943004 	ldr	r3, [r4, #4]
  43f058:	e3a04000 	mov	r4, #0	; 0x0
  43f05c:	e59327d0 	ldr	r2, [r3, #2000]
  43f060:	e3520000 	cmp	r2, #0	; 0x0
  43f064:	d3a03000 	movle	r3, #0	; 0x0
  43f068:	c59337dc 	ldrgt	r3, [r3, #2012]
  43f06c:	c5933000 	ldrgt	r3, [r3]
  43f070:	e5834610 	str	r4, [r3, #1552]
  43f074:	eb03094a 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43f078:	e1a01004 	mov	r1, r4
  43f07c:	ecbd8b06 	vldmia	sp!, {d8-d10}
  43f080:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  43f084:	ea030c8b 	b	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  43f088:	eef58a40 	fcmpzs	s17
  43f08c:	eef1fa10 	fmstat
  43f090:	0affffe6 	beq	43f030 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x60>
  43f094:	eeb07ae8 	fabss	s14, s17
  43f098:	eddf7a96 	flds	s15, [pc, #600]
  43f09c:	e59f6280 	ldr	r6, [pc, #640]	; 43f324 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x354>
  43f0a0:	ee278a27 	fmuls	s16, s14, s15
  43f0a4:	e7953006 	ldr	r3, [r5, r6]
  43f0a8:	e5930000 	ldr	r0, [r3]
  43f0ac:	eef77a00 	fconsts	s15, #112
  43f0b0:	eeb48a67 	fcmps	s16, s15
  43f0b4:	eef1fa10 	fmstat
  43f0b8:	ceb08a67 	fcpysgt	s16, s15
  43f0bc:	ebfd82e1 	bl	39fc48 <_ZNK11Application19isLandscapeReversedEv>
  43f0c0:	eef58ac0 	fcmpezs	s17
  43f0c4:	e3500000 	cmp	r0, #0	; 0x0
  43f0c8:	1eb18a48 	fnegsne	s16, s16
  43f0cc:	eef1fa10 	fmstat
  43f0d0:	da000062 	ble	43f260 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x290>
  43f0d4:	e5943004 	ldr	r3, [r4, #4]
  43f0d8:	ed838a24 	fsts	s16, [r3, #144]
  43f0dc:	e59f3244 	ldr	r3, [pc, #580]	; 43f328 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x358>
  43f0e0:	eddf7a85 	flds	s15, [pc, #532]
  43f0e4:	e7952006 	ldr	r2, [r5, r6]
  43f0e8:	ed9faa84 	flds	s20, [pc, #528]
  43f0ec:	e7953003 	ldr	r3, [r5, r3]
  43f0f0:	ed937a00 	flds	s14, [r3]
  43f0f4:	eeb87ac7 	fsitos	s14, s14
  43f0f8:	e5920000 	ldr	r0, [r2]
  43f0fc:	ee278a27 	fmuls	s16, s14, s15
  43f100:	ebfd82d0 	bl	39fc48 <_ZNK11Application19isLandscapeReversedEv>
  43f104:	ee38aa4a 	fsubs	s20, s16, s20
  43f108:	e3500000 	cmp	r0, #0	; 0x0
  43f10c:	0ef07a49 	fcpyseq	s15, s18
  43f110:	1ef17a49 	fnegsne	s15, s18
  43f114:	eef47aca 	fcmpes	s15, s20
  43f118:	eef1fa10 	fmstat
  43f11c:	4a000039 	bmi	43f208 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x238>
  43f120:	ed9f7a77 	flds	s14, [pc, #476]
  43f124:	ee387a07 	fadds	s14, s16, s14
  43f128:	eef47ac7 	fcmpes	s15, s14
  43f12c:	eef1fa10 	fmstat
  43f130:	ca00005e 	bgt	43f2b0 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x2e0>
  43f134:	eddf7a6e 	flds	s15, [pc, #440]
  43f138:	e5943004 	ldr	r3, [r4, #4]
  43f13c:	edc37a25 	fsts	s15, [r3, #148]
  43f140:	e5943004 	ldr	r3, [r4, #4]
  43f144:	e59327d0 	ldr	r2, [r3, #2000]
  43f148:	e3520000 	cmp	r2, #0	; 0x0
  43f14c:	da000004 	ble	43f164 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x194>
  43f150:	e59337dc 	ldr	r3, [r3, #2012]
  43f154:	e5933000 	ldr	r3, [r3]
  43f158:	e3530000 	cmp	r3, #0	; 0x0
  43f15c:	1e172a90 	fmrsne	r2, s15
  43f160:	15832610 	strne	r2, [r3, #1552]
  43f164:	edd47a05 	flds	s15, [r4, #20]
  43f168:	eddf6a66 	flds	s13, [pc, #408]
  43f16c:	ee677aa6 	fmuls	s15, s15, s13
  43f170:	ed9f6a65 	flds	s12, [pc, #404]
  43f174:	ed947a04 	flds	s14, [r4, #16]
  43f178:	edd44a03 	flds	s9, [r4, #12]
  43f17c:	ee497a86 	fmacs	s15, s19, s12
  43f180:	ee277a26 	fmuls	s14, s14, s13
  43f184:	edc47a05 	fsts	s15, [r4, #20]
  43f188:	ee097a06 	fmacs	s14, s18, s12
  43f18c:	ee675aa7 	fmuls	s11, s15, s15
  43f190:	ed847a04 	fsts	s14, [r4, #16]
  43f194:	ee475a07 	fmacs	s11, s14, s14
  43f198:	eeb75ae5 	fcvtds	d5, s11
  43f19c:	eeb15bc5 	fsqrtd	d5, d5
  43f1a0:	ee646aa6 	fmuls	s13, s9, s13
  43f1a4:	ee486a86 	fmacs	s13, s17, s12
  43f1a8:	ee799ae7 	fsubs	s19, s19, s15
  43f1ac:	edc46a03 	fsts	s13, [r4, #12]
  43f1b0:	ee160a90 	fmrs	r0, s13
  43f1b4:	ee788ae6 	fsubs	s17, s17, s13
  43f1b8:	edc49a08 	fsts	s19, [r4, #32]
  43f1bc:	ee399a47 	fsubs	s18, s18, s14
  43f1c0:	edc48a06 	fsts	s17, [r4, #24]
  43f1c4:	eeb77bc5 	fcvtsd	s14, d5
  43f1c8:	ed849a07 	fsts	s18, [r4, #28]
  43f1cc:	ee171a10 	fmrs	r1, s14
  43f1d0:	ebfcc4bf 	bl	3704d4 <_ZN3glf11GlobalsBaseD1Ev-0x1074>
  43f1d4:	e7953006 	ldr	r3, [r5, r6]
  43f1d8:	ee080a10 	fmsr	s16, r0
  43f1dc:	e5930000 	ldr	r0, [r3]
  43f1e0:	ebfd8298 	bl	39fc48 <_ZNK11Application19isLandscapeReversedEv>
  43f1e4:	e3500000 	cmp	r0, #0	; 0x0
  43f1e8:	1eb18a48 	fnegsne	s16, s16
  43f1ec:	eb0308ec 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  43f1f0:	eef67a00 	fconsts	s15, #96
  43f1f4:	ee287a27 	fmuls	s14, s16, s15
  43f1f8:	ee171a10 	fmrs	r1, s14
  43f1fc:	ecbd8b06 	vldmia	sp!, {d8-d10}
  43f200:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  43f204:	ea030c2b 	b	5022b8 <_ZN13CameraManager14updateUpVectorEf>
  43f208:	ed9f6a40 	flds	s12, [pc, #256]
  43f20c:	ee386a46 	fsubs	s12, s16, s12
  43f210:	ee366a4a 	fsubs	s12, s12, s20
  43f214:	eeb06ac6 	fabss	s12, s12
  43f218:	eebf5b00 	fconstd	d5, #240
  43f21c:	eeb76ac6 	fcvtds	d6, s12
  43f220:	ee856b06 	fdivd	d6, d5, d6
  43f224:	ee37aaca 	fsubs	s20, s15, s20
  43f228:	eeb0aaca 	fabss	s20, s20
  43f22c:	eeb7aaca 	fcvtds	d10, s20
  43f230:	ee2a7b06 	fmuld	d7, d10, d6
  43f234:	eef77bc7 	fcvtsd	s15, d7
  43f238:	eeb77a00 	fconsts	s14, #112
  43f23c:	eef47ac7 	fcmpes	s15, s14
  43f240:	eef1fa10 	fmstat
  43f244:	cef07a47 	fcpysgt	s15, s14
  43f248:	caffffba 	bgt	43f138 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x168>
  43f24c:	eebf7a00 	fconsts	s14, #240
  43f250:	eef47a47 	fcmps	s15, s14
  43f254:	eef1fa10 	fmstat
  43f258:	4ef07a47 	fcpysmi	s15, s14
  43f25c:	eaffffb5 	b	43f138 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x168>
  43f260:	5a00001f 	bpl	43f2e4 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x314>
  43f264:	eeb18a48 	fnegs	s16, s16
  43f268:	eaffff99 	b	43f0d4 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x104>
  43f26c:	e1a00007 	mov	r0, r7
  43f270:	ebfcc710 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  43f274:	e3500000 	cmp	r0, #0	; 0x0
  43f278:	0affff66 	beq	43f018 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x48>
  43f27c:	e59f609c 	ldr	r6, [pc, #156]	; 43f320 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x350>
  43f280:	e7958006 	ldr	r8, [r5, r6]
  43f284:	e1a00008 	mov	r0, r8
  43f288:	ebff841a 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  43f28c:	e1a00007 	mov	r0, r7
  43f290:	ebfcc7b6 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  43f294:	e59f3090 	ldr	r3, [pc, #144]	; 43f32c <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x35c>
  43f298:	e1a00008 	mov	r0, r8
  43f29c:	e7951003 	ldr	r1, [r5, r3]
  43f2a0:	e59f3088 	ldr	r3, [pc, #136]	; 43f330 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x360>
  43f2a4:	e7952003 	ldr	r2, [r5, r3]
  43f2a8:	ebfcc5dc 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  43f2ac:	eaffff5a 	b	43f01c <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x4c>
  43f2b0:	ed9f6a17 	flds	s12, [pc, #92]
  43f2b4:	ee386a06 	fadds	s12, s16, s12
  43f2b8:	ee366a47 	fsubs	s12, s12, s14
  43f2bc:	eeb06ac6 	fabss	s12, s12
  43f2c0:	eeb75b00 	fconstd	d5, #112
  43f2c4:	eeb76ac6 	fcvtds	d6, s12
  43f2c8:	ee856b06 	fdivd	d6, d5, d6
  43f2cc:	ee377ac7 	fsubs	s14, s15, s14
  43f2d0:	eeb07ac7 	fabss	s14, s14
  43f2d4:	eeb77ac7 	fcvtds	d7, s14
  43f2d8:	ee277b06 	fmuld	d7, d7, d6
  43f2dc:	eef77bc7 	fcvtsd	s15, d7
  43f2e0:	eaffffd4 	b	43f238 <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x268>
  43f2e4:	e5943004 	ldr	r3, [r4, #4]
  43f2e8:	eddf7a01 	flds	s15, [pc, #4]
  43f2ec:	edc37a24 	fsts	s15, [r3, #144]
  43f2f0:	eaffff79 	b	43f0dc <_ZN21DrivingControlHandler18handleAccelerationEPK14EvAcceleration+0x10c>
  43f2f4:	00000000 	.word	0x00000000
  43f2f8:	3fe66666 	.word	0x3fe66666
  43f2fc:	3c360b61 	.word	0x3c360b61
  43f300:	3ee38e39 	.word	0x3ee38e39
  43f304:	3de38e39 	.word	0x3de38e39
  43f308:	3f333333 	.word	0x3f333333
  43f30c:	3e99999a 	.word	0x3e99999a
  43f310:	3f2aaaab 	.word	0x3f2aaaab
  43f314:	3eaaaaab 	.word	0x3eaaaaab
  43f318:	00a464ac 	.word	0x00a464ac
  43f31c:	00002200 	.word	0x00002200
  43f320:	00002558 	.word	0x00002558
  43f324:	000047e0 	.word	0x000047e0
  43f328:	00003750 	.word	0x00003750
  43f32c:	00002714 	.word	0x00002714
  43f330:	00001838 	.word	0x00001838

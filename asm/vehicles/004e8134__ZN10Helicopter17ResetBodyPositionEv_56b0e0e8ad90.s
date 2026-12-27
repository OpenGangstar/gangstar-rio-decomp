/* _ZN10Helicopter17ResetBodyPositionEv
 * Helicopter::ResetBodyPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24640
 * Address: 0x004e8134  Size: 0x238
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 24640
 * Status: analysis listing
 */

004e8134 <_ZN10Helicopter17ResetBodyPositionEv>:
  4e8134:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4e8138:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4e813c:	e24dd054 	sub	sp, sp, #84	; 0x54
  4e8140:	e1a04000 	mov	r4, r0
  4e8144:	ebfb902a 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4e8148:	e3500000 	cmp	r0, #0	; 0x0
  4e814c:	0a00006f 	beq	4e8310 <_ZN10Helicopter17ResetBodyPositionEv+0x1dc>
  4e8150:	eddf7a7e 	flds	s15, [pc, #504]
  4e8154:	e1a00004 	mov	r0, r4
  4e8158:	edcd7a11 	fsts	s15, [sp, #68]
  4e815c:	edcd7a0f 	fsts	s15, [sp, #60]
  4e8160:	edcd7a10 	fsts	s15, [sp, #64]
  4e8164:	e5943000 	ldr	r3, [r4]
  4e8168:	e1a0e00f 	mov	lr, pc
  4e816c:	e593f070 	ldr	pc, [r3, #112]
  4e8170:	e28d103c 	add	r1, sp, #60	; 0x3c
  4e8174:	ebfeecd7 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4e8178:	e5943000 	ldr	r3, [r4]
  4e817c:	e28d0030 	add	r0, sp, #48	; 0x30
  4e8180:	e1a01004 	mov	r1, r4
  4e8184:	e5945184 	ldr	r5, [r4, #388]
  4e8188:	e1a0e00f 	mov	lr, pc
  4e818c:	e593f06c 	ldr	pc, [r3, #108]
  4e8190:	e5943024 	ldr	r3, [r4, #36]
  4e8194:	eddf7a6e 	flds	s15, [pc, #440]
  4e8198:	ed9d7a0e 	flds	s14, [sp, #56]
  4e819c:	ee878a27 	fdivs	s16, s14, s15
  4e81a0:	e3530000 	cmp	r3, #0	; 0x0
  4e81a4:	0a00005c 	beq	4e831c <_ZN10Helicopter17ResetBodyPositionEv+0x1e8>
  4e81a8:	e1a00003 	mov	r0, r3
  4e81ac:	e5933000 	ldr	r3, [r3]
  4e81b0:	e1a0e00f 	mov	lr, pc
  4e81b4:	e593f050 	ldr	pc, [r3, #80]
  4e81b8:	e28d2024 	add	r2, sp, #36	; 0x24
  4e81bc:	ee181a10 	fmrs	r1, s16
  4e81c0:	eddf8a63 	flds	s17, [pc, #396]
  4e81c4:	e1a03000 	mov	r3, r0
  4e81c8:	e1a00005 	mov	r0, r5
  4e81cc:	edd36a08 	flds	s13, [r3, #32]
  4e81d0:	ed937a09 	flds	s14, [r3, #36]
  4e81d4:	edd37a0a 	flds	s15, [r3, #40]
  4e81d8:	edcd6a09 	fsts	s13, [sp, #36]
  4e81dc:	ed8d7a0a 	fsts	s14, [sp, #40]
  4e81e0:	edcd7a0b 	fsts	s15, [sp, #44]
  4e81e4:	eb12073f 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4e81e8:	e28d0018 	add	r0, sp, #24	; 0x18
  4e81ec:	e1a01004 	mov	r1, r4
  4e81f0:	e5943000 	ldr	r3, [r4]
  4e81f4:	e5945184 	ldr	r5, [r4, #388]
  4e81f8:	e1a0e00f 	mov	lr, pc
  4e81fc:	e593f06c 	ldr	pc, [r3, #108]
  4e8200:	e5943000 	ldr	r3, [r4]
  4e8204:	e28d000c 	add	r0, sp, #12	; 0xc
  4e8208:	e1a01004 	mov	r1, r4
  4e820c:	eddd7a06 	flds	s15, [sp, #24]
  4e8210:	ee878aa8 	fdivs	s16, s15, s17
  4e8214:	e1a0e00f 	mov	lr, pc
  4e8218:	e593f06c 	ldr	pc, [r3, #108]
  4e821c:	eddd7a04 	flds	s15, [sp, #16]
  4e8220:	ed9f7a4c 	flds	s14, [pc, #304]
  4e8224:	eddd6a11 	flds	s13, [sp, #68]
  4e8228:	e28d1048 	add	r1, sp, #72	; 0x48
  4e822c:	e1a00005 	mov	r0, r5
  4e8230:	eec77aa8 	fdivs	s15, s15, s17
  4e8234:	ed8d8a12 	fsts	s16, [sp, #72]
  4e8238:	ee266a87 	fmuls	s12, s13, s14
  4e823c:	edcd7a13 	fsts	s15, [sp, #76]
  4e8240:	ee162a10 	fmrs	r2, s12
  4e8244:	eb120785 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4e8248:	e1a00004 	mov	r0, r4
  4e824c:	eb05090f 	bl	62a690 <_ZN7Vehicle16resetPreviousPosEv>
  4e8250:	e5943000 	ldr	r3, [r4]
  4e8254:	e1a0000d 	mov	r0, sp
  4e8258:	e1a01004 	mov	r1, r4
  4e825c:	e1a0e00f 	mov	lr, pc
  4e8260:	e593f06c 	ldr	pc, [r3, #108]
  4e8264:	e59432dc 	ldr	r3, [r4, #732]
  4e8268:	ed9d9a02 	flds	s18, [sp, #8]
  4e826c:	e3530000 	cmp	r3, #0	; 0x0
  4e8270:	da000033 	ble	4e8344 <_ZN10Helicopter17ResetBodyPositionEv+0x210>
  4e8274:	ed9f8a35 	flds	s16, [pc, #212]
  4e8278:	eef08a48 	fcpys	s17, s16
  4e827c:	e3a06000 	mov	r6, #0	; 0x0
  4e8280:	e1a07006 	mov	r7, r6
  4e8284:	eef09a48 	fcpys	s19, s16
  4e8288:	e59432e0 	ldr	r3, [r4, #736]
  4e828c:	e2877001 	add	r7, r7, #1	; 0x1
  4e8290:	e0835006 	add	r5, r3, r6
  4e8294:	e7933006 	ldr	r3, [r3, r6]
  4e8298:	e2866050 	add	r6, r6, #80	; 0x50
  4e829c:	e1a00003 	mov	r0, r3
  4e82a0:	e5933000 	ldr	r3, [r3]
  4e82a4:	e1a0e00f 	mov	lr, pc
  4e82a8:	e593f0a4 	ldr	pc, [r3, #164]
  4e82ac:	edd07a01 	flds	s15, [r0, #4]
  4e82b0:	ed907a00 	flds	s14, [r0]
  4e82b4:	ed859a05 	fsts	s18, [r5, #20]
  4e82b8:	ed857a06 	fsts	s14, [r5, #24]
  4e82bc:	edc57a07 	fsts	s15, [r5, #28]
  4e82c0:	edc59a08 	fsts	s19, [r5, #32]
  4e82c4:	e59432dc 	ldr	r3, [r4, #732]
  4e82c8:	ee388a07 	fadds	s16, s16, s14
  4e82cc:	e1530007 	cmp	r3, r7
  4e82d0:	ee788aa7 	fadds	s17, s17, s15
  4e82d4:	caffffeb 	bgt	4e8288 <_ZN10Helicopter17ResetBodyPositionEv+0x154>
  4e82d8:	eeb77a00 	fconsts	s14, #112
  4e82dc:	eddf7a1e 	flds	s15, [pc, #120]
  4e82e0:	ee063a10 	fmsr	s12, r3
  4e82e4:	ee172a90 	fmrs	r2, s15
  4e82e8:	e58426d4 	str	r2, [r4, #1748]
  4e82ec:	eef87ac6 	fsitos	s15, s12
  4e82f0:	eec77a27 	fdivs	s15, s14, s15
  4e82f4:	ed9f7a15 	flds	s14, [pc, #84]
  4e82f8:	ee676a87 	fmuls	s13, s15, s14
  4e82fc:	ee277a88 	fmuls	s14, s15, s16
  4e8300:	edc46a60 	fsts	s13, [r4, #384]
  4e8304:	ee677aa8 	fmuls	s15, s15, s17
  4e8308:	ed847a5e 	fsts	s14, [r4, #376]
  4e830c:	edc47a5f 	fsts	s15, [r4, #380]
  4e8310:	e28dd054 	add	sp, sp, #84	; 0x54
  4e8314:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4e8318:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4e831c:	e59f003c 	ldr	r0, [pc, #60]	; 4e8360 <_ZN10Helicopter17ResetBodyPositionEv+0x22c>
  4e8320:	e3a010a6 	mov	r1, #166	; 0xa6
  4e8324:	e59f2038 	ldr	r2, [pc, #56]	; 4e8364 <_ZN10Helicopter17ResetBodyPositionEv+0x230>
  4e8328:	e59f3038 	ldr	r3, [pc, #56]	; 4e8368 <_ZN10Helicopter17ResetBodyPositionEv+0x234>
  4e832c:	e08f0000 	add	r0, pc, r0
  4e8330:	e08f2002 	add	r2, pc, r2
  4e8334:	e08f3003 	add	r3, pc, r3
  4e8338:	ebfa2410 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e833c:	e5943024 	ldr	r3, [r4, #36]
  4e8340:	eaffff98 	b	4e81a8 <_ZN10Helicopter17ResetBodyPositionEv+0x74>
  4e8344:	ed9f8a01 	flds	s16, [pc, #4]
  4e8348:	eef08a48 	fcpys	s17, s16
  4e834c:	eaffffe1 	b	4e82d8 <_ZN10Helicopter17ResetBodyPositionEv+0x1a4>
  4e8350:	00000000 	.word	0x00000000
  4e8354:	42c80000 	.word	0x42c80000
  4e8358:	3c8efa35 	.word	0x3c8efa35
  4e835c:	447a0000 	.word	0x447a0000
  4e8360:	00841a68 	.word	0x00841a68
  4e8364:	0085c750 	.word	0x0085c750
  4e8368:	00841a9c 	.word	0x00841a9c

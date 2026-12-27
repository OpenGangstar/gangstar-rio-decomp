/* _ZN4Moto13_processBrakeEi
 * Moto::_processBrake(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11888
 * Address: 0x004f61d4  Size: 0x1dc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 11888
 * Status: analysis listing
 */

004f61d4 <_ZN4Moto13_processBrakeEi>:
  4f61d4:	e2803e55 	add	r3, r0, #1360	; 0x550
  4f61d8:	eddf7a71 	flds	s15, [pc, #452]
  4f61dc:	e92d4010 	push	{r4, lr}
  4f61e0:	e2833004 	add	r3, r3, #4	; 0x4
  4f61e4:	ed937a00 	flds	s14, [r3]
  4f61e8:	eeb47ae7 	fcmpes	s14, s15
  4f61ec:	e24dd018 	sub	sp, sp, #24	; 0x18
  4f61f0:	e1a04000 	mov	r4, r0
  4f61f4:	eef1fa10 	fmstat
  4f61f8:	4e173a90 	fmrsmi	r3, s15
  4f61fc:	45803554 	strmi	r3, [r0, #1364]
  4f6200:	e59032c4 	ldr	r3, [r0, #708]
  4f6204:	e3530001 	cmp	r3, #1	; 0x1
  4f6208:	0a000055 	beq	4f6364 <_ZN4Moto13_processBrakeEi+0x190>
  4f620c:	e59037d0 	ldr	r3, [r0, #2000]
  4f6210:	e3530000 	cmp	r3, #0	; 0x0
  4f6214:	da000006 	ble	4f6234 <_ZN4Moto13_processBrakeEi+0x60>
  4f6218:	e59037dc 	ldr	r3, [r0, #2012]
  4f621c:	e5930000 	ldr	r0, [r3]
  4f6220:	e3500000 	cmp	r0, #0	; 0x0
  4f6224:	0a000002 	beq	4f6234 <_ZN4Moto13_processBrakeEi+0x60>
  4f6228:	eb01d2b5 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f622c:	e3500000 	cmp	r0, #0	; 0x0
  4f6230:	1a00003b 	bne	4f6324 <_ZN4Moto13_processBrakeEi+0x150>
  4f6234:	e5d430fc 	ldrb	r3, [r4, #252]
  4f6238:	e3130001 	tst	r3, #1	; 0x1
  4f623c:	13a03001 	movne	r3, #1	; 0x1
  4f6240:	15c4354e 	strbne	r3, [r4, #1358]
  4f6244:	0a000051 	beq	4f6390 <_ZN4Moto13_processBrakeEi+0x1bc>
  4f6248:	e5943518 	ldr	r3, [r4, #1304]
  4f624c:	e3833002 	orr	r3, r3, #2	; 0x2
  4f6250:	e5843518 	str	r3, [r4, #1304]
  4f6254:	e59437d0 	ldr	r3, [r4, #2000]
  4f6258:	e3530000 	cmp	r3, #0	; 0x0
  4f625c:	da00002e 	ble	4f631c <_ZN4Moto13_processBrakeEi+0x148>
  4f6260:	e59437dc 	ldr	r3, [r4, #2012]
  4f6264:	e5930000 	ldr	r0, [r3]
  4f6268:	e3500000 	cmp	r0, #0	; 0x0
  4f626c:	0a00002a 	beq	4f631c <_ZN4Moto13_processBrakeEi+0x148>
  4f6270:	eb01d2a3 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  4f6274:	e3500000 	cmp	r0, #0	; 0x0
  4f6278:	0a000027 	beq	4f631c <_ZN4Moto13_processBrakeEi+0x148>
  4f627c:	e2843e55 	add	r3, r4, #1360	; 0x550
  4f6280:	edd37a00 	flds	s15, [r3]
  4f6284:	eef57ac0 	fcmpezs	s15
  4f6288:	eef1fa10 	fmstat
  4f628c:	5a000022 	bpl	4f631c <_ZN4Moto13_processBrakeEi+0x148>
  4f6290:	edd47a40 	flds	s15, [r4, #256]
  4f6294:	eef57ac0 	fcmpezs	s15
  4f6298:	eef1fa10 	fmstat
  4f629c:	da00001e 	ble	4f631c <_ZN4Moto13_processBrakeEi+0x148>
  4f62a0:	e28d000c 	add	r0, sp, #12	; 0xc
  4f62a4:	edd47a51 	flds	s15, [r4, #324]
  4f62a8:	edcd7a03 	fsts	s15, [sp, #12]
  4f62ac:	edd47a52 	flds	s15, [r4, #328]
  4f62b0:	edcd7a04 	fsts	s15, [sp, #16]
  4f62b4:	edd47a53 	flds	s15, [r4, #332]
  4f62b8:	edcd7a05 	fsts	s15, [sp, #20]
  4f62bc:	edd47aa7 	flds	s15, [r4, #668]
  4f62c0:	edcd7a00 	fsts	s15, [sp]
  4f62c4:	edd47aa8 	flds	s15, [r4, #672]
  4f62c8:	edcd7a01 	fsts	s15, [sp, #4]
  4f62cc:	edd47aa9 	flds	s15, [r4, #676]
  4f62d0:	edcd7a02 	fsts	s15, [sp, #8]
  4f62d4:	ebfbf93f 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f62d8:	e1a0000d 	mov	r0, sp
  4f62dc:	ebfbf93d 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4f62e0:	ed9d7a04 	flds	s14, [sp, #16]
  4f62e4:	eddd7a01 	flds	s15, [sp, #4]
  4f62e8:	ee677a27 	fmuls	s15, s14, s15
  4f62ec:	eddd6a03 	flds	s13, [sp, #12]
  4f62f0:	ed9d7a00 	flds	s14, [sp]
  4f62f4:	ee467a87 	fmacs	s15, s13, s14
  4f62f8:	ed9d7a02 	flds	s14, [sp, #8]
  4f62fc:	eddd6a05 	flds	s13, [sp, #20]
  4f6300:	ee467a87 	fmacs	s15, s13, s14
  4f6304:	ed9f7a27 	flds	s14, [pc, #156]
  4f6308:	eef47ac7 	fcmpes	s15, s14
  4f630c:	eef1fa10 	fmstat
  4f6310:	4ddf7a25 	fldsmi	s15, [pc, #148]
  4f6314:	4e173a90 	fmrsmi	r3, s15
  4f6318:	45843550 	strmi	r3, [r4, #1360]
  4f631c:	e28dd018 	add	sp, sp, #24	; 0x18
  4f6320:	e8bd8010 	pop	{r4, pc}
  4f6324:	e5943518 	ldr	r3, [r4, #1304]
  4f6328:	e3130040 	tst	r3, #64	; 0x40
  4f632c:	1a000002 	bne	4f633c <_ZN4Moto13_processBrakeEi+0x168>
  4f6330:	e5d43834 	ldrb	r3, [r4, #2100]
  4f6334:	e3530000 	cmp	r3, #0	; 0x0
  4f6338:	0a000002 	beq	4f6348 <_ZN4Moto13_processBrakeEi+0x174>
  4f633c:	e3a03001 	mov	r3, #1	; 0x1
  4f6340:	e5c4354e 	strb	r3, [r4, #1358]
  4f6344:	eaffffc2 	b	4f6254 <_ZN4Moto13_processBrakeEi+0x80>
  4f6348:	edd47aba 	flds	s15, [r4, #744]
  4f634c:	eef17a67 	fnegs	s15, s15
  4f6350:	e5940184 	ldr	r0, [r4, #388]
  4f6354:	ee173a90 	fmrs	r3, s15
  4f6358:	e5843550 	str	r3, [r4, #1360]
  4f635c:	eb009ab9 	bl	51ce48 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x1f8c>
  4f6360:	eaffffbb 	b	4f6254 <_ZN4Moto13_processBrakeEi+0x80>
  4f6364:	e5903000 	ldr	r3, [r0]
  4f6368:	e1a0e00f 	mov	lr, pc
  4f636c:	e593f164 	ldr	pc, [r3, #356]
  4f6370:	e2843e52 	add	r3, r4, #1312	; 0x520
  4f6374:	e283300c 	add	r3, r3, #12	; 0xc
  4f6378:	edd37a00 	flds	s15, [r3]
  4f637c:	ee070a10 	fmsr	s14, r0
  4f6380:	ee677a67 	fnmuls	s15, s14, s15
  4f6384:	ee173a90 	fmrs	r3, s15
  4f6388:	e5843550 	str	r3, [r4, #1360]
  4f638c:	eaffffb0 	b	4f6254 <_ZN4Moto13_processBrakeEi+0x80>
  4f6390:	e5943000 	ldr	r3, [r4]
  4f6394:	e1a00004 	mov	r0, r4
  4f6398:	e1a0e00f 	mov	lr, pc
  4f639c:	e593f0c4 	ldr	pc, [r3, #196]
  4f63a0:	eaffffa8 	b	4f6248 <_ZN4Moto13_processBrakeEi+0x74>
  4f63a4:	42a00000 	.word	0x42a00000
  4f63a8:	3f666666 	.word	0x3f666666
  4f63ac:	00000000 	.word	0x00000000

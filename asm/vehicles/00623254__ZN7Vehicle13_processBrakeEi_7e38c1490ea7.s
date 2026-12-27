/* _ZN7Vehicle13_processBrakeEi
 * Vehicle::_processBrake(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24475
 * Address: 0x00623254  Size: 0xfc
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 24475
 * Status: analysis listing
 */

00623254 <_ZN7Vehicle13_processBrakeEi>:
  623254:	e2803e55 	add	r3, r0, #1360	; 0x550
  623258:	eddf7a3b 	flds	s15, [pc, #236]
  62325c:	e92d4010 	push	{r4, lr}
  623260:	e2833004 	add	r3, r3, #4	; 0x4
  623264:	ed937a00 	flds	s14, [r3]
  623268:	eeb47ae7 	fcmpes	s14, s15
  62326c:	e1a04000 	mov	r4, r0
  623270:	eef1fa10 	fmstat
  623274:	4e173a90 	fmrsmi	r3, s15
  623278:	45803554 	strmi	r3, [r0, #1364]
  62327c:	e59032c4 	ldr	r3, [r0, #708]
  623280:	e3530001 	cmp	r3, #1	; 0x1
  623284:	0a000025 	beq	623320 <_ZN7Vehicle13_processBrakeEi+0xcc>
  623288:	e59037d0 	ldr	r3, [r0, #2000]
  62328c:	e3530000 	cmp	r3, #0	; 0x0
  623290:	da000013 	ble	6232e4 <_ZN7Vehicle13_processBrakeEi+0x90>
  623294:	e59037dc 	ldr	r3, [r0, #2012]
  623298:	e5930000 	ldr	r0, [r3]
  62329c:	e3500000 	cmp	r0, #0	; 0x0
  6232a0:	0a00000f 	beq	6232e4 <_ZN7Vehicle13_processBrakeEi+0x90>
  6232a4:	ebfd1e96 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  6232a8:	e3500000 	cmp	r0, #0	; 0x0
  6232ac:	0a00000c 	beq	6232e4 <_ZN7Vehicle13_processBrakeEi+0x90>
  6232b0:	e5943518 	ldr	r3, [r4, #1304]
  6232b4:	e3130040 	tst	r3, #64	; 0x40
  6232b8:	18bd8010 	popne	{r4, pc}
  6232bc:	e2843e52 	add	r3, r4, #1312	; 0x520
  6232c0:	ed947aba 	flds	s14, [r4, #744]
  6232c4:	e283300c 	add	r3, r3, #12	; 0xc
  6232c8:	edd37a00 	flds	s15, [r3]
  6232cc:	ee677a67 	fnmuls	s15, s14, s15
  6232d0:	e5940184 	ldr	r0, [r4, #388]
  6232d4:	ee173a90 	fmrs	r3, s15
  6232d8:	e5843550 	str	r3, [r4, #1360]
  6232dc:	e8bd4010 	pop	{r4, lr}
  6232e0:	ea002f56 	b	62f040 <_ZN10VehicleTabD0Ev+0xc70>
  6232e4:	e5d430fc 	ldrb	r3, [r4, #252]
  6232e8:	e3130001 	tst	r3, #1	; 0x1
  6232ec:	0a000003 	beq	623300 <_ZN7Vehicle13_processBrakeEi+0xac>
  6232f0:	e5943518 	ldr	r3, [r4, #1304]
  6232f4:	e3833002 	orr	r3, r3, #2	; 0x2
  6232f8:	e5843518 	str	r3, [r4, #1304]
  6232fc:	e8bd8010 	pop	{r4, pc}
  623300:	e5943000 	ldr	r3, [r4]
  623304:	e1a00004 	mov	r0, r4
  623308:	e1a0e00f 	mov	lr, pc
  62330c:	e593f0c4 	ldr	pc, [r3, #196]
  623310:	e5943518 	ldr	r3, [r4, #1304]
  623314:	e3833002 	orr	r3, r3, #2	; 0x2
  623318:	e5843518 	str	r3, [r4, #1304]
  62331c:	e8bd8010 	pop	{r4, pc}
  623320:	e5903000 	ldr	r3, [r0]
  623324:	e1a0e00f 	mov	lr, pc
  623328:	e593f164 	ldr	pc, [r3, #356]
  62332c:	e2843e52 	add	r3, r4, #1312	; 0x520
  623330:	e283300c 	add	r3, r3, #12	; 0xc
  623334:	edd37a00 	flds	s15, [r3]
  623338:	ee070a10 	fmsr	s14, r0
  62333c:	ee677a67 	fnmuls	s15, s14, s15
  623340:	ee173a90 	fmrs	r3, s15
  623344:	e5843550 	str	r3, [r4, #1360]
  623348:	e8bd8010 	pop	{r4, pc}
  62334c:	42a00000 	.word	0x42a00000

/* _ZN12DebugConsole4drawEv
 * DebugConsole::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16280
 * Address: 0x005292e8  Size: 0xb4
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16280
 * Status: analysis listing
 */

005292e8 <_ZN12DebugConsole4drawEv>:
  5292e8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5292ec:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  5292f0:	ebf9a0b4 	bl	3915c8 <_Z14GetVideoDriverv>
  5292f4:	e3a06000 	mov	r6, #0	; 0x0
  5292f8:	e28d5004 	add	r5, sp, #4	; 0x4
  5292fc:	e1a01006 	mov	r1, r6
  529300:	e3a02040 	mov	r2, #64	; 0x40
  529304:	e5903000 	ldr	r3, [r0]
  529308:	e1a04000 	mov	r4, r0
  52930c:	e1a00005 	mov	r0, r5
  529310:	e593704c 	ldr	r7, [r3, #76]
  529314:	ebf91e15 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  529318:	eef77a00 	fconsts	s15, #112
  52931c:	e3a03001 	mov	r3, #1	; 0x1
  529320:	e1a01006 	mov	r1, r6
  529324:	e5cd3044 	strb	r3, [sp, #68]
  529328:	e1a02005 	mov	r2, r5
  52932c:	e1a00004 	mov	r0, r4
  529330:	edcd7a10 	fsts	s15, [sp, #64]
  529334:	edcd7a01 	fsts	s15, [sp, #4]
  529338:	edcd7a06 	fsts	s15, [sp, #24]
  52933c:	edcd7a0b 	fsts	s15, [sp, #44]
  529340:	e12fff37 	blx	r7
  529344:	e59f3048 	ldr	r3, [pc, #72]	; 529394 <_ZN12DebugConsole4drawEv+0xac>
  529348:	e79f3003 	ldr	r3, [pc, r3]
  52934c:	e5933000 	ldr	r3, [r3]
  529350:	e1530006 	cmp	r3, r6
  529354:	da00000c 	ble	52938c <_ZN12DebugConsole4drawEv+0xa4>
  529358:	e59f2038 	ldr	r2, [pc, #56]	; 529398 <_ZN12DebugConsole4drawEv+0xb0>
  52935c:	e79f2002 	ldr	r2, [pc, r2]
  529360:	e5921004 	ldr	r1, [r2, #4]
  529364:	e5922000 	ldr	r2, [r2]
  529368:	e0621001 	rsb	r1, r2, r1
  52936c:	e1530141 	cmp	r3, r1, asr #2
  529370:	2a000005 	bcs	52938c <_ZN12DebugConsole4drawEv+0xa4>
  529374:	e7923103 	ldr	r3, [r2, r3, lsl #2]
  529378:	e1a01004 	mov	r1, r4
  52937c:	e1a00003 	mov	r0, r3
  529380:	e5933000 	ldr	r3, [r3]
  529384:	e1a0e00f 	mov	lr, pc
  529388:	e593f010 	ldr	pc, [r3, #16]
  52938c:	e28dd04c 	add	sp, sp, #76	; 0x4c
  529390:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  529394:	009606f8 	.word	0x009606f8
  529398:	0095ebb0 	.word	0x0095ebb0

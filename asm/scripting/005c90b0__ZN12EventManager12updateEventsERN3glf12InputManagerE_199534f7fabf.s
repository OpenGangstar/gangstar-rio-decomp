/* _ZN12EventManager12updateEventsERN3glf12InputManagerE
 * EventManager::updateEvents(glf::InputManager&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12073
 * Address: 0x005c90b0  Size: 0x14d4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12073
 * Status: analysis listing
 */

005c90b0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE>:
  5c90b0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c90b4:	e1a05001 	mov	r5, r1
  5c90b8:	e24dd094 	sub	sp, sp, #148	; 0x94
  5c90bc:	e3a01000 	mov	r1, #0	; 0x0
  5c90c0:	e1a08000 	mov	r8, r0
  5c90c4:	e1a00005 	mov	r0, r5
  5c90c8:	eb0cfb07 	bl	907cec <_ZN3glf12InputManager11GetKeyboardEj>
  5c90cc:	e3a01000 	mov	r1, #0	; 0x0
  5c90d0:	e59f6fc0 	ldr	r6, [pc, #4032]	; 5ca098 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xfe8>
  5c90d4:	e08f6006 	add	r6, pc, r6
  5c90d8:	e1a04000 	mov	r4, r0
  5c90dc:	e1a00005 	mov	r0, r5
  5c90e0:	eb0cfb06 	bl	907d00 <_ZN3glf12InputManager8GetMouseEj>
  5c90e4:	e1a07000 	mov	r7, r0
  5c90e8:	ebfd7f7a 	bl	528ed8 <_ZN12DebugConsole11getInstanceEv>
  5c90ec:	e1a05000 	mov	r5, r0
  5c90f0:	e2870052 	add	r0, r7, #82	; 0x52
  5c90f4:	eb0cf110 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  5c90f8:	e3500000 	cmp	r0, #0	; 0x0
  5c90fc:	0a0004f3 	beq	5ca4d0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1420>
  5c9100:	e59f3fa0 	ldr	r3, [pc, #4000]	; 5ca0a8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xff8>
  5c9104:	e1a00008 	mov	r0, r8
  5c9108:	e28d1084 	add	r1, sp, #132	; 0x84
  5c910c:	e3a02003 	mov	r2, #3	; 0x3
  5c9110:	e58d2088 	str	r2, [sp, #136]
  5c9114:	e3a02001 	mov	r2, #1	; 0x1
  5c9118:	e7963003 	ldr	r3, [r6, r3]
  5c911c:	e58d208c 	str	r2, [sp, #140]
  5c9120:	e2833008 	add	r3, r3, #8	; 0x8
  5c9124:	e58d3084 	str	r3, [sp, #132]
  5c9128:	ebffff62 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5c912c:	e59f3f78 	ldr	r3, [pc, #3960]	; 5ca0ac <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xffc>
  5c9130:	e7963003 	ldr	r3, [r6, r3]
  5c9134:	e2833008 	add	r3, r3, #8	; 0x8
  5c9138:	e58d3084 	str	r3, [sp, #132]
  5c913c:	e5973014 	ldr	r3, [r7, #20]
  5c9140:	e3530000 	cmp	r3, #0	; 0x0
  5c9144:	1a000024 	bne	5c91dc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x12c>
  5c9148:	e59f3f4c 	ldr	r3, [pc, #3916]	; 5ca09c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xfec>
  5c914c:	e796a003 	ldr	sl, [r6, r3]
  5c9150:	e5da3000 	ldrb	r3, [sl]
  5c9154:	e3530000 	cmp	r3, #0	; 0x0
  5c9158:	0a0004f0 	beq	5ca520 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1470>
  5c915c:	e5972018 	ldr	r2, [r7, #24]
  5c9160:	e1a03002 	mov	r3, r2
  5c9164:	e1d290b6 	ldrh	r9, [r2, #6]
  5c9168:	e287704e 	add	r7, r7, #78	; 0x4e
  5c916c:	e1d3a0b8 	ldrh	sl, [r3, #8]
  5c9170:	e1a00007 	mov	r0, r7
  5c9174:	eb0cf0f0 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  5c9178:	e250b000 	subs	fp, r0, #0	; 0x0
  5c917c:	1a00001e 	bne	5c91fc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x14c>
  5c9180:	e1a00007 	mov	r0, r7
  5c9184:	eb0cf0ec 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  5c9188:	e3500000 	cmp	r0, #0	; 0x0
  5c918c:	0a00002c 	beq	5c9244 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x194>
  5c9190:	e59f3f08 	ldr	r3, [pc, #3848]	; 5ca0a0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xff0>
  5c9194:	e1a00008 	mov	r0, r8
  5c9198:	e28d1050 	add	r1, sp, #80	; 0x50
  5c919c:	e3a02002 	mov	r2, #2	; 0x2
  5c91a0:	e5cdb05c 	strb	fp, [sp, #92]
  5c91a4:	e7963003 	ldr	r3, [r6, r3]
  5c91a8:	e58d2054 	str	r2, [sp, #84]
  5c91ac:	e3a02001 	mov	r2, #1	; 0x1
  5c91b0:	e2833008 	add	r3, r3, #8	; 0x8
  5c91b4:	e1cd95be 	strh	r9, [sp, #94]
  5c91b8:	e58d3050 	str	r3, [sp, #80]
  5c91bc:	e58d2058 	str	r2, [sp, #88]
  5c91c0:	e1cda6b0 	strh	sl, [sp, #96]
  5c91c4:	ebffff3b 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5c91c8:	e59f3edc 	ldr	r3, [pc, #3804]	; 5ca0ac <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xffc>
  5c91cc:	e7963003 	ldr	r3, [r6, r3]
  5c91d0:	e2833008 	add	r3, r3, #8	; 0x8
  5c91d4:	e58d3050 	str	r3, [sp, #80]
  5c91d8:	ea000019 	b	5c9244 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x194>
  5c91dc:	e5973018 	ldr	r3, [r7, #24]
  5c91e0:	e1d390b6 	ldrh	r9, [r3, #6]
  5c91e4:	e287704e 	add	r7, r7, #78	; 0x4e
  5c91e8:	e1d3a0b8 	ldrh	sl, [r3, #8]
  5c91ec:	e1a00007 	mov	r0, r7
  5c91f0:	eb0cf0d1 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  5c91f4:	e250b000 	subs	fp, r0, #0	; 0x0
  5c91f8:	0affffe0 	beq	5c9180 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xd0>
  5c91fc:	e59f3e9c 	ldr	r3, [pc, #3740]	; 5ca0a0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xff0>
  5c9200:	e1a00008 	mov	r0, r8
  5c9204:	e28d1064 	add	r1, sp, #100	; 0x64
  5c9208:	e3a02001 	mov	r2, #1	; 0x1
  5c920c:	e3a0c002 	mov	ip, #2	; 0x2
  5c9210:	e1cd97b2 	strh	r9, [sp, #114]
  5c9214:	e7963003 	ldr	r3, [r6, r3]
  5c9218:	e1cda7b4 	strh	sl, [sp, #116]
  5c921c:	e2833008 	add	r3, r3, #8	; 0x8
  5c9220:	e5cd2070 	strb	r2, [sp, #112]
  5c9224:	e58d3064 	str	r3, [sp, #100]
  5c9228:	e58dc068 	str	ip, [sp, #104]
  5c922c:	e58d206c 	str	r2, [sp, #108]
  5c9230:	ebffff20 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5c9234:	e59f3e70 	ldr	r3, [pc, #3696]	; 5ca0ac <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xffc>
  5c9238:	e7963003 	ldr	r3, [r6, r3]
  5c923c:	e2833008 	add	r3, r3, #8	; 0x8
  5c9240:	e58d3064 	str	r3, [sp, #100]
  5c9244:	e3a0a000 	mov	sl, #0	; 0x0
  5c9248:	e3a030cc 	mov	r3, #204	; 0xcc
  5c924c:	e1cda3b2 	strh	sl, [sp, #50]
  5c9250:	e1a0700a 	mov	r7, sl
  5c9254:	e1cd33b0 	strh	r3, [sp, #48]
  5c9258:	e3a06028 	mov	r6, #40	; 0x28
  5c925c:	e58da034 	str	sl, [sp, #52]
  5c9260:	eb0cedb4 	bl	904938 <_ZN3glf15GetMillisecondsEv>
  5c9264:	e28d8030 	add	r8, sp, #48	; 0x30
  5c9268:	e3e03000 	mvn	r3, #0	; 0x0
  5c926c:	e58da040 	str	sl, [sp, #64]
  5c9270:	e58d3044 	str	r3, [sp, #68]
  5c9274:	e58da048 	str	sl, [sp, #72]
  5c9278:	e1cd03f8 	strd	r0, [sp, #56]
  5c927c:	e084a086 	add	sl, r4, r6, lsl #1
  5c9280:	e28aa04a 	add	sl, sl, #74	; 0x4a
  5c9284:	e1a0000a 	mov	r0, sl
  5c9288:	eb0cf093 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c928c:	e1a09000 	mov	r9, r0
  5c9290:	e1a0000a 	mov	r0, sl
  5c9294:	eb0cf0b0 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9298:	e3590000 	cmp	r9, #0	; 0x0
  5c929c:	1a00038b 	bne	5ca0d0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1020>
  5c92a0:	e3500000 	cmp	r0, #0	; 0x0
  5c92a4:	0a000007 	beq	5c92c8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x218>
  5c92a8:	e3a030cd 	mov	r3, #205	; 0xcd
  5c92ac:	e1a00005 	mov	r0, r5
  5c92b0:	e1a01008 	mov	r1, r8
  5c92b4:	e1cd33b0 	strh	r3, [sp, #48]
  5c92b8:	e58d6044 	str	r6, [sp, #68]
  5c92bc:	e58d7040 	str	r7, [sp, #64]
  5c92c0:	e58d7048 	str	r7, [sp, #72]
  5c92c4:	ebfd807c 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c92c8:	e2866001 	add	r6, r6, #1	; 0x1
  5c92cc:	e3560033 	cmp	r6, #51	; 0x33
  5c92d0:	1affffe9 	bne	5c927c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1cc>
  5c92d4:	e28460ba 	add	r6, r4, #186	; 0xba
  5c92d8:	e1a00006 	mov	r0, r6
  5c92dc:	eb0cf07e 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c92e0:	e1a07000 	mov	r7, r0
  5c92e4:	e1a00006 	mov	r0, r6
  5c92e8:	eb0cf09b 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c92ec:	e3570000 	cmp	r7, #0	; 0x0
  5c92f0:	0a0003f0 	beq	5ca2b8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1208>
  5c92f4:	e3500000 	cmp	r0, #0	; 0x0
  5c92f8:	03a030cc 	moveq	r3, #204	; 0xcc
  5c92fc:	1a0003ef 	bne	5ca2c0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1210>
  5c9300:	e1a00005 	mov	r0, r5
  5c9304:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9308:	e1cd33b0 	strh	r3, [sp, #48]
  5c930c:	e3a03030 	mov	r3, #48	; 0x30
  5c9310:	e58d3040 	str	r3, [sp, #64]
  5c9314:	e3a03038 	mov	r3, #56	; 0x38
  5c9318:	e58d3044 	str	r3, [sp, #68]
  5c931c:	e3a03000 	mov	r3, #0	; 0x0
  5c9320:	e58d3048 	str	r3, [sp, #72]
  5c9324:	ebfd8064 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9328:	e28460bc 	add	r6, r4, #188	; 0xbc
  5c932c:	e1a00006 	mov	r0, r6
  5c9330:	eb0cf069 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9334:	e1a07000 	mov	r7, r0
  5c9338:	e1a00006 	mov	r0, r6
  5c933c:	eb0cf086 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9340:	e3570000 	cmp	r7, #0	; 0x0
  5c9344:	0a0003d7 	beq	5ca2a8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x11f8>
  5c9348:	e3500000 	cmp	r0, #0	; 0x0
  5c934c:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9350:	1a0003d6 	bne	5ca2b0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1200>
  5c9354:	e1a00005 	mov	r0, r5
  5c9358:	e28d1030 	add	r1, sp, #48	; 0x30
  5c935c:	e1cd33b0 	strh	r3, [sp, #48]
  5c9360:	e3a03031 	mov	r3, #49	; 0x31
  5c9364:	e58d3040 	str	r3, [sp, #64]
  5c9368:	e3a03039 	mov	r3, #57	; 0x39
  5c936c:	e58d3044 	str	r3, [sp, #68]
  5c9370:	e3a03000 	mov	r3, #0	; 0x0
  5c9374:	e58d3048 	str	r3, [sp, #72]
  5c9378:	ebfd804f 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c937c:	e28460be 	add	r6, r4, #190	; 0xbe
  5c9380:	e1a00006 	mov	r0, r6
  5c9384:	eb0cf054 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9388:	e1a07000 	mov	r7, r0
  5c938c:	e1a00006 	mov	r0, r6
  5c9390:	eb0cf071 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9394:	e3570000 	cmp	r7, #0	; 0x0
  5c9398:	0a0003be 	beq	5ca298 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x11e8>
  5c939c:	e3500000 	cmp	r0, #0	; 0x0
  5c93a0:	03a030cc 	moveq	r3, #204	; 0xcc
  5c93a4:	1a0003bd 	bne	5ca2a0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x11f0>
  5c93a8:	e1a00005 	mov	r0, r5
  5c93ac:	e28d1030 	add	r1, sp, #48	; 0x30
  5c93b0:	e1cd33b0 	strh	r3, [sp, #48]
  5c93b4:	e3a03032 	mov	r3, #50	; 0x32
  5c93b8:	e58d3040 	str	r3, [sp, #64]
  5c93bc:	e3a0303a 	mov	r3, #58	; 0x3a
  5c93c0:	e58d3044 	str	r3, [sp, #68]
  5c93c4:	e3a03000 	mov	r3, #0	; 0x0
  5c93c8:	e58d3048 	str	r3, [sp, #72]
  5c93cc:	ebfd803a 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c93d0:	e28460c0 	add	r6, r4, #192	; 0xc0
  5c93d4:	e1a00006 	mov	r0, r6
  5c93d8:	eb0cf03f 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c93dc:	e1a07000 	mov	r7, r0
  5c93e0:	e1a00006 	mov	r0, r6
  5c93e4:	eb0cf05c 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c93e8:	e3570000 	cmp	r7, #0	; 0x0
  5c93ec:	0a000401 	beq	5ca3f8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1348>
  5c93f0:	e3500000 	cmp	r0, #0	; 0x0
  5c93f4:	03a030cc 	moveq	r3, #204	; 0xcc
  5c93f8:	1a000400 	bne	5ca400 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1350>
  5c93fc:	e1a00005 	mov	r0, r5
  5c9400:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9404:	e1cd33b0 	strh	r3, [sp, #48]
  5c9408:	e3a03033 	mov	r3, #51	; 0x33
  5c940c:	e58d3040 	str	r3, [sp, #64]
  5c9410:	e3a0303b 	mov	r3, #59	; 0x3b
  5c9414:	e58d3044 	str	r3, [sp, #68]
  5c9418:	e3a03000 	mov	r3, #0	; 0x0
  5c941c:	e58d3048 	str	r3, [sp, #72]
  5c9420:	ebfd8025 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9424:	e28460c2 	add	r6, r4, #194	; 0xc2
  5c9428:	e1a00006 	mov	r0, r6
  5c942c:	eb0cf02a 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9430:	e1a07000 	mov	r7, r0
  5c9434:	e1a00006 	mov	r0, r6
  5c9438:	eb0cf047 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c943c:	e3570000 	cmp	r7, #0	; 0x0
  5c9440:	0a0003e8 	beq	5ca3e8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1338>
  5c9444:	e3500000 	cmp	r0, #0	; 0x0
  5c9448:	03a030cc 	moveq	r3, #204	; 0xcc
  5c944c:	1a0003e7 	bne	5ca3f0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1340>
  5c9450:	e1a00005 	mov	r0, r5
  5c9454:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9458:	e1cd33b0 	strh	r3, [sp, #48]
  5c945c:	e3a03034 	mov	r3, #52	; 0x34
  5c9460:	e58d3040 	str	r3, [sp, #64]
  5c9464:	e3a0303c 	mov	r3, #60	; 0x3c
  5c9468:	e58d3044 	str	r3, [sp, #68]
  5c946c:	e3a03000 	mov	r3, #0	; 0x0
  5c9470:	e58d3048 	str	r3, [sp, #72]
  5c9474:	ebfd8010 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9478:	e28460c4 	add	r6, r4, #196	; 0xc4
  5c947c:	e1a00006 	mov	r0, r6
  5c9480:	eb0cf015 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9484:	e1a07000 	mov	r7, r0
  5c9488:	e1a00006 	mov	r0, r6
  5c948c:	eb0cf032 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9490:	e3570000 	cmp	r7, #0	; 0x0
  5c9494:	0a0003cf 	beq	5ca3d8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1328>
  5c9498:	e3500000 	cmp	r0, #0	; 0x0
  5c949c:	03a030cc 	moveq	r3, #204	; 0xcc
  5c94a0:	1a0003ce 	bne	5ca3e0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1330>
  5c94a4:	e1a00005 	mov	r0, r5
  5c94a8:	e28d1030 	add	r1, sp, #48	; 0x30
  5c94ac:	e1cd33b0 	strh	r3, [sp, #48]
  5c94b0:	e3a03035 	mov	r3, #53	; 0x35
  5c94b4:	e58d3040 	str	r3, [sp, #64]
  5c94b8:	e3a0303d 	mov	r3, #61	; 0x3d
  5c94bc:	e58d3044 	str	r3, [sp, #68]
  5c94c0:	e3a03000 	mov	r3, #0	; 0x0
  5c94c4:	e58d3048 	str	r3, [sp, #72]
  5c94c8:	ebfd7ffb 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c94cc:	e28460c6 	add	r6, r4, #198	; 0xc6
  5c94d0:	e1a00006 	mov	r0, r6
  5c94d4:	eb0cf000 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c94d8:	e1a07000 	mov	r7, r0
  5c94dc:	e1a00006 	mov	r0, r6
  5c94e0:	eb0cf01d 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c94e4:	e3570000 	cmp	r7, #0	; 0x0
  5c94e8:	0a0003b6 	beq	5ca3c8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1318>
  5c94ec:	e3500000 	cmp	r0, #0	; 0x0
  5c94f0:	03a030cc 	moveq	r3, #204	; 0xcc
  5c94f4:	1a0003b5 	bne	5ca3d0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1320>
  5c94f8:	e1a00005 	mov	r0, r5
  5c94fc:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9500:	e1cd33b0 	strh	r3, [sp, #48]
  5c9504:	e3a03036 	mov	r3, #54	; 0x36
  5c9508:	e58d3040 	str	r3, [sp, #64]
  5c950c:	e3a0303e 	mov	r3, #62	; 0x3e
  5c9510:	e58d3044 	str	r3, [sp, #68]
  5c9514:	e3a03000 	mov	r3, #0	; 0x0
  5c9518:	e58d3048 	str	r3, [sp, #72]
  5c951c:	ebfd7fe6 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9520:	e28460c8 	add	r6, r4, #200	; 0xc8
  5c9524:	e1a00006 	mov	r0, r6
  5c9528:	eb0cefeb 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c952c:	e1a07000 	mov	r7, r0
  5c9530:	e1a00006 	mov	r0, r6
  5c9534:	eb0cf008 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9538:	e3570000 	cmp	r7, #0	; 0x0
  5c953c:	0a0003d7 	beq	5ca4a0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x13f0>
  5c9540:	e3500000 	cmp	r0, #0	; 0x0
  5c9544:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9548:	1a0003d6 	bne	5ca4a8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x13f8>
  5c954c:	e1a00005 	mov	r0, r5
  5c9550:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9554:	e1cd33b0 	strh	r3, [sp, #48]
  5c9558:	e3a03037 	mov	r3, #55	; 0x37
  5c955c:	e58d3040 	str	r3, [sp, #64]
  5c9560:	e3a0303f 	mov	r3, #63	; 0x3f
  5c9564:	e58d3044 	str	r3, [sp, #68]
  5c9568:	e3a03000 	mov	r3, #0	; 0x0
  5c956c:	e58d3048 	str	r3, [sp, #72]
  5c9570:	ebfd7fd1 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9574:	e28460ca 	add	r6, r4, #202	; 0xca
  5c9578:	e1a00006 	mov	r0, r6
  5c957c:	eb0cefd6 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9580:	e1a07000 	mov	r7, r0
  5c9584:	e1a00006 	mov	r0, r6
  5c9588:	eb0ceff3 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c958c:	e3570000 	cmp	r7, #0	; 0x0
  5c9590:	1a0003b4 	bne	5ca468 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x13b8>
  5c9594:	e3500000 	cmp	r0, #0	; 0x0
  5c9598:	1a0003ca 	bne	5ca4c8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1418>
  5c959c:	e284604a 	add	r6, r4, #74	; 0x4a
  5c95a0:	e1a00006 	mov	r0, r6
  5c95a4:	eb0cefcc 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c95a8:	e1a07000 	mov	r7, r0
  5c95ac:	e1a00006 	mov	r0, r6
  5c95b0:	eb0cefe9 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c95b4:	e3570000 	cmp	r7, #0	; 0x0
  5c95b8:	0a0003a6 	beq	5ca458 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x13a8>
  5c95bc:	e3500000 	cmp	r0, #0	; 0x0
  5c95c0:	03a030cc 	moveq	r3, #204	; 0xcc
  5c95c4:	1a0003a5 	bne	5ca460 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x13b0>
  5c95c8:	e1a00005 	mov	r0, r5
  5c95cc:	e28d1030 	add	r1, sp, #48	; 0x30
  5c95d0:	e1cd33b0 	strh	r3, [sp, #48]
  5c95d4:	e3a02030 	mov	r2, #48	; 0x30
  5c95d8:	e3a03000 	mov	r3, #0	; 0x0
  5c95dc:	e58d2040 	str	r2, [sp, #64]
  5c95e0:	e58d3048 	str	r3, [sp, #72]
  5c95e4:	e58d3044 	str	r3, [sp, #68]
  5c95e8:	ebfd7fb3 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c95ec:	e284604c 	add	r6, r4, #76	; 0x4c
  5c95f0:	e1a00006 	mov	r0, r6
  5c95f4:	eb0cefb8 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c95f8:	e1a07000 	mov	r7, r0
  5c95fc:	e1a00006 	mov	r0, r6
  5c9600:	eb0cefd5 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9604:	e3570000 	cmp	r7, #0	; 0x0
  5c9608:	0a00038e 	beq	5ca448 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1398>
  5c960c:	e3500000 	cmp	r0, #0	; 0x0
  5c9610:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9614:	1a00038d 	bne	5ca450 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x13a0>
  5c9618:	e1a00005 	mov	r0, r5
  5c961c:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9620:	e1cd33b0 	strh	r3, [sp, #48]
  5c9624:	e3a03031 	mov	r3, #49	; 0x31
  5c9628:	e58d3040 	str	r3, [sp, #64]
  5c962c:	e3a03001 	mov	r3, #1	; 0x1
  5c9630:	e58d3044 	str	r3, [sp, #68]
  5c9634:	e3a03000 	mov	r3, #0	; 0x0
  5c9638:	e58d3048 	str	r3, [sp, #72]
  5c963c:	ebfd7f9e 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9640:	e284604e 	add	r6, r4, #78	; 0x4e
  5c9644:	e1a00006 	mov	r0, r6
  5c9648:	eb0cefa3 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c964c:	e1a07000 	mov	r7, r0
  5c9650:	e1a00006 	mov	r0, r6
  5c9654:	eb0cefc0 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9658:	e3570000 	cmp	r7, #0	; 0x0
  5c965c:	0a000375 	beq	5ca438 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1388>
  5c9660:	e3500000 	cmp	r0, #0	; 0x0
  5c9664:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9668:	1a000374 	bne	5ca440 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1390>
  5c966c:	e1a00005 	mov	r0, r5
  5c9670:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9674:	e1cd33b0 	strh	r3, [sp, #48]
  5c9678:	e3a03032 	mov	r3, #50	; 0x32
  5c967c:	e58d3040 	str	r3, [sp, #64]
  5c9680:	e3a03002 	mov	r3, #2	; 0x2
  5c9684:	e58d3044 	str	r3, [sp, #68]
  5c9688:	e3a03000 	mov	r3, #0	; 0x0
  5c968c:	e58d3048 	str	r3, [sp, #72]
  5c9690:	ebfd7f89 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9694:	e2846050 	add	r6, r4, #80	; 0x50
  5c9698:	e1a00006 	mov	r0, r6
  5c969c:	eb0cef8e 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c96a0:	e1a07000 	mov	r7, r0
  5c96a4:	e1a00006 	mov	r0, r6
  5c96a8:	eb0cefab 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c96ac:	e3570000 	cmp	r7, #0	; 0x0
  5c96b0:	0a00035c 	beq	5ca428 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1378>
  5c96b4:	e3500000 	cmp	r0, #0	; 0x0
  5c96b8:	03a030cc 	moveq	r3, #204	; 0xcc
  5c96bc:	1a00035b 	bne	5ca430 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1380>
  5c96c0:	e1a00005 	mov	r0, r5
  5c96c4:	e28d1030 	add	r1, sp, #48	; 0x30
  5c96c8:	e1cd33b0 	strh	r3, [sp, #48]
  5c96cc:	e3a03033 	mov	r3, #51	; 0x33
  5c96d0:	e58d3040 	str	r3, [sp, #64]
  5c96d4:	e3a03003 	mov	r3, #3	; 0x3
  5c96d8:	e58d3044 	str	r3, [sp, #68]
  5c96dc:	e3a03000 	mov	r3, #0	; 0x0
  5c96e0:	e58d3048 	str	r3, [sp, #72]
  5c96e4:	ebfd7f74 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c96e8:	e2846052 	add	r6, r4, #82	; 0x52
  5c96ec:	e1a00006 	mov	r0, r6
  5c96f0:	eb0cef79 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c96f4:	e1a07000 	mov	r7, r0
  5c96f8:	e1a00006 	mov	r0, r6
  5c96fc:	eb0cef96 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9700:	e3570000 	cmp	r7, #0	; 0x0
  5c9704:	0a000343 	beq	5ca418 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1368>
  5c9708:	e3500000 	cmp	r0, #0	; 0x0
  5c970c:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9710:	1a000342 	bne	5ca420 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1370>
  5c9714:	e1a00005 	mov	r0, r5
  5c9718:	e28d1030 	add	r1, sp, #48	; 0x30
  5c971c:	e1cd33b0 	strh	r3, [sp, #48]
  5c9720:	e3a03034 	mov	r3, #52	; 0x34
  5c9724:	e58d3040 	str	r3, [sp, #64]
  5c9728:	e3a03004 	mov	r3, #4	; 0x4
  5c972c:	e58d3044 	str	r3, [sp, #68]
  5c9730:	e3a03000 	mov	r3, #0	; 0x0
  5c9734:	e58d3048 	str	r3, [sp, #72]
  5c9738:	ebfd7f5f 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c973c:	e2846054 	add	r6, r4, #84	; 0x54
  5c9740:	e1a00006 	mov	r0, r6
  5c9744:	eb0cef64 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9748:	e1a07000 	mov	r7, r0
  5c974c:	e1a00006 	mov	r0, r6
  5c9750:	eb0cef81 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9754:	e3570000 	cmp	r7, #0	; 0x0
  5c9758:	0a00032a 	beq	5ca408 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1358>
  5c975c:	e3500000 	cmp	r0, #0	; 0x0
  5c9760:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9764:	1a000329 	bne	5ca410 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1360>
  5c9768:	e1a00005 	mov	r0, r5
  5c976c:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9770:	e1cd33b0 	strh	r3, [sp, #48]
  5c9774:	e3a03035 	mov	r3, #53	; 0x35
  5c9778:	e58d3040 	str	r3, [sp, #64]
  5c977c:	e3a03005 	mov	r3, #5	; 0x5
  5c9780:	e58d3044 	str	r3, [sp, #68]
  5c9784:	e3a03000 	mov	r3, #0	; 0x0
  5c9788:	e58d3048 	str	r3, [sp, #72]
  5c978c:	ebfd7f4a 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9790:	e2846056 	add	r6, r4, #86	; 0x56
  5c9794:	e1a00006 	mov	r0, r6
  5c9798:	eb0cef4f 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c979c:	e1a07000 	mov	r7, r0
  5c97a0:	e1a00006 	mov	r0, r6
  5c97a4:	eb0cef6c 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c97a8:	e3570000 	cmp	r7, #0	; 0x0
  5c97ac:	0a0002d7 	beq	5ca310 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1260>
  5c97b0:	e3500000 	cmp	r0, #0	; 0x0
  5c97b4:	03a030cc 	moveq	r3, #204	; 0xcc
  5c97b8:	1a0002d6 	bne	5ca318 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1268>
  5c97bc:	e1a00005 	mov	r0, r5
  5c97c0:	e28d1030 	add	r1, sp, #48	; 0x30
  5c97c4:	e1cd33b0 	strh	r3, [sp, #48]
  5c97c8:	e3a03036 	mov	r3, #54	; 0x36
  5c97cc:	e58d3040 	str	r3, [sp, #64]
  5c97d0:	e3a03006 	mov	r3, #6	; 0x6
  5c97d4:	e58d3044 	str	r3, [sp, #68]
  5c97d8:	e3a03000 	mov	r3, #0	; 0x0
  5c97dc:	e58d3048 	str	r3, [sp, #72]
  5c97e0:	ebfd7f35 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c97e4:	e2846058 	add	r6, r4, #88	; 0x58
  5c97e8:	e1a00006 	mov	r0, r6
  5c97ec:	eb0cef3a 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c97f0:	e1a07000 	mov	r7, r0
  5c97f4:	e1a00006 	mov	r0, r6
  5c97f8:	eb0cef57 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c97fc:	e3570000 	cmp	r7, #0	; 0x0
  5c9800:	0a0002be 	beq	5ca300 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1250>
  5c9804:	e3500000 	cmp	r0, #0	; 0x0
  5c9808:	03a030cc 	moveq	r3, #204	; 0xcc
  5c980c:	1a0002bd 	bne	5ca308 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1258>
  5c9810:	e1a00005 	mov	r0, r5
  5c9814:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9818:	e1cd33b0 	strh	r3, [sp, #48]
  5c981c:	e3a03037 	mov	r3, #55	; 0x37
  5c9820:	e58d3040 	str	r3, [sp, #64]
  5c9824:	e3a03007 	mov	r3, #7	; 0x7
  5c9828:	e58d3044 	str	r3, [sp, #68]
  5c982c:	e3a03000 	mov	r3, #0	; 0x0
  5c9830:	e58d3048 	str	r3, [sp, #72]
  5c9834:	ebfd7f20 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9838:	e284605a 	add	r6, r4, #90	; 0x5a
  5c983c:	e1a00006 	mov	r0, r6
  5c9840:	eb0cef25 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9844:	e1a07000 	mov	r7, r0
  5c9848:	e1a00006 	mov	r0, r6
  5c984c:	eb0cef42 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9850:	e3570000 	cmp	r7, #0	; 0x0
  5c9854:	1a00029b 	bne	5ca2c8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1218>
  5c9858:	e3500000 	cmp	r0, #0	; 0x0
  5c985c:	1a000315 	bne	5ca4b8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1408>
  5c9860:	e3a0600a 	mov	r6, #10	; 0xa
  5c9864:	e3a08000 	mov	r8, #0	; 0x0
  5c9868:	e28d7030 	add	r7, sp, #48	; 0x30
  5c986c:	e084a086 	add	sl, r4, r6, lsl #1
  5c9870:	e28aa04a 	add	sl, sl, #74	; 0x4a
  5c9874:	e1a0000a 	mov	r0, sl
  5c9878:	eb0cef17 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c987c:	e1a09000 	mov	r9, r0
  5c9880:	e1a0000a 	mov	r0, sl
  5c9884:	eb0cef34 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9888:	e3590000 	cmp	r9, #0	; 0x0
  5c988c:	1a00020b 	bne	5ca0c0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1010>
  5c9890:	e3500000 	cmp	r0, #0	; 0x0
  5c9894:	0a000008 	beq	5c98bc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x80c>
  5c9898:	e3a030cd 	mov	r3, #205	; 0xcd
  5c989c:	e1a00005 	mov	r0, r5
  5c98a0:	e1a01007 	mov	r1, r7
  5c98a4:	e1cd33b0 	strh	r3, [sp, #48]
  5c98a8:	e2863057 	add	r3, r6, #87	; 0x57
  5c98ac:	e58d6044 	str	r6, [sp, #68]
  5c98b0:	e58d3040 	str	r3, [sp, #64]
  5c98b4:	e58d8048 	str	r8, [sp, #72]
  5c98b8:	ebfd7eff 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c98bc:	e2866001 	add	r6, r6, #1	; 0x1
  5c98c0:	e3560023 	cmp	r6, #35	; 0x23
  5c98c4:	1affffe8 	bne	5c986c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x7bc>
  5c98c8:	e28460da 	add	r6, r4, #218	; 0xda
  5c98cc:	e1a00006 	mov	r0, r6
  5c98d0:	eb0cef01 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c98d4:	e1a07000 	mov	r7, r0
  5c98d8:	e1a00006 	mov	r0, r6
  5c98dc:	eb0cef1e 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c98e0:	e3570000 	cmp	r7, #0	; 0x0
  5c98e4:	0a000246 	beq	5ca204 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1154>
  5c98e8:	e3500000 	cmp	r0, #0	; 0x0
  5c98ec:	03a030cc 	moveq	r3, #204	; 0xcc
  5c98f0:	1a000245 	bne	5ca20c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x115c>
  5c98f4:	e1a00005 	mov	r0, r5
  5c98f8:	e28d1030 	add	r1, sp, #48	; 0x30
  5c98fc:	e1cd33b0 	strh	r3, [sp, #48]
  5c9900:	e3a03020 	mov	r3, #32	; 0x20
  5c9904:	e58d3040 	str	r3, [sp, #64]
  5c9908:	e3a03048 	mov	r3, #72	; 0x48
  5c990c:	e58d3044 	str	r3, [sp, #68]
  5c9910:	e3a03000 	mov	r3, #0	; 0x0
  5c9914:	e58d3048 	str	r3, [sp, #72]
  5c9918:	ebfd7ee7 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c991c:	e28460dc 	add	r6, r4, #220	; 0xdc
  5c9920:	e1a00006 	mov	r0, r6
  5c9924:	eb0ceeec 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9928:	e1a07000 	mov	r7, r0
  5c992c:	e1a00006 	mov	r0, r6
  5c9930:	eb0cef09 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9934:	e3570000 	cmp	r7, #0	; 0x0
  5c9938:	0a00022d 	beq	5ca1f4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1144>
  5c993c:	e3500000 	cmp	r0, #0	; 0x0
  5c9940:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9944:	1a00022c 	bne	5ca1fc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x114c>
  5c9948:	e1a00005 	mov	r0, r5
  5c994c:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9950:	e1cd33b0 	strh	r3, [sp, #48]
  5c9954:	e3a03021 	mov	r3, #33	; 0x21
  5c9958:	e58d3040 	str	r3, [sp, #64]
  5c995c:	e3a03049 	mov	r3, #73	; 0x49
  5c9960:	e58d3044 	str	r3, [sp, #68]
  5c9964:	e3a03000 	mov	r3, #0	; 0x0
  5c9968:	e58d3048 	str	r3, [sp, #72]
  5c996c:	ebfd7ed2 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9970:	e28460de 	add	r6, r4, #222	; 0xde
  5c9974:	e1a00006 	mov	r0, r6
  5c9978:	eb0ceed7 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c997c:	e1a07000 	mov	r7, r0
  5c9980:	e1a00006 	mov	r0, r6
  5c9984:	eb0ceef4 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9988:	e3570000 	cmp	r7, #0	; 0x0
  5c998c:	0a000214 	beq	5ca1e4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1134>
  5c9990:	e3500000 	cmp	r0, #0	; 0x0
  5c9994:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9998:	1a000213 	bne	5ca1ec <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x113c>
  5c999c:	e1a00005 	mov	r0, r5
  5c99a0:	e28d1030 	add	r1, sp, #48	; 0x30
  5c99a4:	e1cd33b0 	strh	r3, [sp, #48]
  5c99a8:	e3a03022 	mov	r3, #34	; 0x22
  5c99ac:	e58d3040 	str	r3, [sp, #64]
  5c99b0:	e3a0304a 	mov	r3, #74	; 0x4a
  5c99b4:	e58d3044 	str	r3, [sp, #68]
  5c99b8:	e3a03000 	mov	r3, #0	; 0x0
  5c99bc:	e58d3048 	str	r3, [sp, #72]
  5c99c0:	ebfd7ebd 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c99c4:	e28460e0 	add	r6, r4, #224	; 0xe0
  5c99c8:	e1a00006 	mov	r0, r6
  5c99cc:	eb0ceec2 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c99d0:	e1a07000 	mov	r7, r0
  5c99d4:	e1a00006 	mov	r0, r6
  5c99d8:	eb0ceedf 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c99dc:	e3570000 	cmp	r7, #0	; 0x0
  5c99e0:	0a0001fb 	beq	5ca1d4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1124>
  5c99e4:	e3500000 	cmp	r0, #0	; 0x0
  5c99e8:	03a030cc 	moveq	r3, #204	; 0xcc
  5c99ec:	1a0001fa 	bne	5ca1dc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x112c>
  5c99f0:	e1a00005 	mov	r0, r5
  5c99f4:	e28d1030 	add	r1, sp, #48	; 0x30
  5c99f8:	e1cd33b0 	strh	r3, [sp, #48]
  5c99fc:	e3a03023 	mov	r3, #35	; 0x23
  5c9a00:	e58d3040 	str	r3, [sp, #64]
  5c9a04:	e3a0304b 	mov	r3, #75	; 0x4b
  5c9a08:	e58d3044 	str	r3, [sp, #68]
  5c9a0c:	e3a03000 	mov	r3, #0	; 0x0
  5c9a10:	e58d3048 	str	r3, [sp, #72]
  5c9a14:	ebfd7ea8 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9a18:	e28460e2 	add	r6, r4, #226	; 0xe2
  5c9a1c:	e1a00006 	mov	r0, r6
  5c9a20:	eb0ceead 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9a24:	e1a07000 	mov	r7, r0
  5c9a28:	e1a00006 	mov	r0, r6
  5c9a2c:	eb0ceeca 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9a30:	e3570000 	cmp	r7, #0	; 0x0
  5c9a34:	0a000213 	beq	5ca288 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x11d8>
  5c9a38:	e3500000 	cmp	r0, #0	; 0x0
  5c9a3c:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9a40:	1a000212 	bne	5ca290 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x11e0>
  5c9a44:	e1a00005 	mov	r0, r5
  5c9a48:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9a4c:	e1cd33b0 	strh	r3, [sp, #48]
  5c9a50:	e3a03024 	mov	r3, #36	; 0x24
  5c9a54:	e58d3040 	str	r3, [sp, #64]
  5c9a58:	e3a0304c 	mov	r3, #76	; 0x4c
  5c9a5c:	e58d3044 	str	r3, [sp, #68]
  5c9a60:	e3a03000 	mov	r3, #0	; 0x0
  5c9a64:	e58d3048 	str	r3, [sp, #72]
  5c9a68:	ebfd7e93 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9a6c:	e28460e4 	add	r6, r4, #228	; 0xe4
  5c9a70:	e1a00006 	mov	r0, r6
  5c9a74:	eb0cee98 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9a78:	e1a07000 	mov	r7, r0
  5c9a7c:	e1a00006 	mov	r0, r6
  5c9a80:	eb0ceeb5 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9a84:	e3570000 	cmp	r7, #0	; 0x0
  5c9a88:	0a0001fa 	beq	5ca278 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x11c8>
  5c9a8c:	e3500000 	cmp	r0, #0	; 0x0
  5c9a90:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9a94:	1a0001f9 	bne	5ca280 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x11d0>
  5c9a98:	e1a00005 	mov	r0, r5
  5c9a9c:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9aa0:	e1cd33b0 	strh	r3, [sp, #48]
  5c9aa4:	e3a03025 	mov	r3, #37	; 0x25
  5c9aa8:	e58d3040 	str	r3, [sp, #64]
  5c9aac:	e3a0304d 	mov	r3, #77	; 0x4d
  5c9ab0:	e58d3044 	str	r3, [sp, #68]
  5c9ab4:	e3a03000 	mov	r3, #0	; 0x0
  5c9ab8:	e58d3048 	str	r3, [sp, #72]
  5c9abc:	ebfd7e7e 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9ac0:	e28460e6 	add	r6, r4, #230	; 0xe6
  5c9ac4:	e1a00006 	mov	r0, r6
  5c9ac8:	eb0cee83 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9acc:	e1a07000 	mov	r7, r0
  5c9ad0:	e1a00006 	mov	r0, r6
  5c9ad4:	eb0ceea0 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9ad8:	e3570000 	cmp	r7, #0	; 0x0
  5c9adc:	1a0001cc 	bne	5ca214 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1164>
  5c9ae0:	e3500000 	cmp	r0, #0	; 0x0
  5c9ae4:	1a000271 	bne	5ca4b0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1400>
  5c9ae8:	e28460f6 	add	r6, r4, #246	; 0xf6
  5c9aec:	e1a00006 	mov	r0, r6
  5c9af0:	eb0cee79 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9af4:	e1a07000 	mov	r7, r0
  5c9af8:	e1a00006 	mov	r0, r6
  5c9afc:	eb0cee96 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9b00:	e3570000 	cmp	r7, #0	; 0x0
  5c9b04:	0a0001d7 	beq	5ca268 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x11b8>
  5c9b08:	e3500000 	cmp	r0, #0	; 0x0
  5c9b0c:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9b10:	1a0001d6 	bne	5ca270 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x11c0>
  5c9b14:	e1a00005 	mov	r0, r5
  5c9b18:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9b1c:	e1cd33b0 	strh	r3, [sp, #48]
  5c9b20:	e3a03017 	mov	r3, #23	; 0x17
  5c9b24:	e58d3040 	str	r3, [sp, #64]
  5c9b28:	e3a03056 	mov	r3, #86	; 0x56
  5c9b2c:	e58d3044 	str	r3, [sp, #68]
  5c9b30:	e3a03000 	mov	r3, #0	; 0x0
  5c9b34:	e58d3048 	str	r3, [sp, #72]
  5c9b38:	ebfd7e5f 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9b3c:	e28460f8 	add	r6, r4, #248	; 0xf8
  5c9b40:	e1a00006 	mov	r0, r6
  5c9b44:	eb0cee64 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9b48:	e1a07000 	mov	r7, r0
  5c9b4c:	e1a00006 	mov	r0, r6
  5c9b50:	eb0cee81 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9b54:	e3570000 	cmp	r7, #0	; 0x0
  5c9b58:	0a0001fc 	beq	5ca350 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x12a0>
  5c9b5c:	e3500000 	cmp	r0, #0	; 0x0
  5c9b60:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9b64:	1a0001fb 	bne	5ca358 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x12a8>
  5c9b68:	e1a00005 	mov	r0, r5
  5c9b6c:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9b70:	e1cd33b0 	strh	r3, [sp, #48]
  5c9b74:	e3a03018 	mov	r3, #24	; 0x18
  5c9b78:	e58d3040 	str	r3, [sp, #64]
  5c9b7c:	e3a03057 	mov	r3, #87	; 0x57
  5c9b80:	e58d3044 	str	r3, [sp, #68]
  5c9b84:	e3a03000 	mov	r3, #0	; 0x0
  5c9b88:	e58d3048 	str	r3, [sp, #72]
  5c9b8c:	ebfd7e4a 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9b90:	e28460fa 	add	r6, r4, #250	; 0xfa
  5c9b94:	e1a00006 	mov	r0, r6
  5c9b98:	eb0cee4f 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9b9c:	e1a07000 	mov	r7, r0
  5c9ba0:	e1a00006 	mov	r0, r6
  5c9ba4:	eb0cee6c 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9ba8:	e3570000 	cmp	r7, #0	; 0x0
  5c9bac:	0a0001e3 	beq	5ca340 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1290>
  5c9bb0:	e3500000 	cmp	r0, #0	; 0x0
  5c9bb4:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9bb8:	1a0001e2 	bne	5ca348 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1298>
  5c9bbc:	e1a00005 	mov	r0, r5
  5c9bc0:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9bc4:	e1cd33b0 	strh	r3, [sp, #48]
  5c9bc8:	e3a03019 	mov	r3, #25	; 0x19
  5c9bcc:	e58d3040 	str	r3, [sp, #64]
  5c9bd0:	e3a03058 	mov	r3, #88	; 0x58
  5c9bd4:	e58d3044 	str	r3, [sp, #68]
  5c9bd8:	e3a03000 	mov	r3, #0	; 0x0
  5c9bdc:	e58d3048 	str	r3, [sp, #72]
  5c9be0:	ebfd7e35 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9be4:	e28460fc 	add	r6, r4, #252	; 0xfc
  5c9be8:	e1a00006 	mov	r0, r6
  5c9bec:	eb0cee3a 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9bf0:	e1a07000 	mov	r7, r0
  5c9bf4:	e1a00006 	mov	r0, r6
  5c9bf8:	eb0cee57 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9bfc:	e3570000 	cmp	r7, #0	; 0x0
  5c9c00:	0a0001ca 	beq	5ca330 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1280>
  5c9c04:	e3500000 	cmp	r0, #0	; 0x0
  5c9c08:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9c0c:	1a0001c9 	bne	5ca338 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1288>
  5c9c10:	e1a00005 	mov	r0, r5
  5c9c14:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9c18:	e1cd33b0 	strh	r3, [sp, #48]
  5c9c1c:	e3a0301a 	mov	r3, #26	; 0x1a
  5c9c20:	e58d3040 	str	r3, [sp, #64]
  5c9c24:	e3a03059 	mov	r3, #89	; 0x59
  5c9c28:	e58d3044 	str	r3, [sp, #68]
  5c9c2c:	e3a03000 	mov	r3, #0	; 0x0
  5c9c30:	e58d3048 	str	r3, [sp, #72]
  5c9c34:	ebfd7e20 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9c38:	e28460fe 	add	r6, r4, #254	; 0xfe
  5c9c3c:	e1a00006 	mov	r0, r6
  5c9c40:	eb0cee25 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9c44:	e1a07000 	mov	r7, r0
  5c9c48:	e1a00006 	mov	r0, r6
  5c9c4c:	eb0cee42 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9c50:	e3570000 	cmp	r7, #0	; 0x0
  5c9c54:	0a0001b1 	beq	5ca320 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1270>
  5c9c58:	e3500000 	cmp	r0, #0	; 0x0
  5c9c5c:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9c60:	1a0001b0 	bne	5ca328 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1278>
  5c9c64:	e1a00005 	mov	r0, r5
  5c9c68:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9c6c:	e1cd33b0 	strh	r3, [sp, #48]
  5c9c70:	e3a0301b 	mov	r3, #27	; 0x1b
  5c9c74:	e58d3040 	str	r3, [sp, #64]
  5c9c78:	e3a0305a 	mov	r3, #90	; 0x5a
  5c9c7c:	e58d3044 	str	r3, [sp, #68]
  5c9c80:	e3a03000 	mov	r3, #0	; 0x0
  5c9c84:	e58d3048 	str	r3, [sp, #72]
  5c9c88:	ebfd7e0b 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9c8c:	e2846c01 	add	r6, r4, #256	; 0x100
  5c9c90:	e1a00006 	mov	r0, r6
  5c9c94:	eb0cee10 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9c98:	e1a07000 	mov	r7, r0
  5c9c9c:	e1a00006 	mov	r0, r6
  5c9ca0:	eb0cee2d 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9ca4:	e3570000 	cmp	r7, #0	; 0x0
  5c9ca8:	0a0001c2 	beq	5ca3b8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1308>
  5c9cac:	e3500000 	cmp	r0, #0	; 0x0
  5c9cb0:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9cb4:	1a0001c1 	bne	5ca3c0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1310>
  5c9cb8:	e1a00005 	mov	r0, r5
  5c9cbc:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9cc0:	e1cd33b0 	strh	r3, [sp, #48]
  5c9cc4:	e3a0301c 	mov	r3, #28	; 0x1c
  5c9cc8:	e58d3040 	str	r3, [sp, #64]
  5c9ccc:	e3a0305b 	mov	r3, #91	; 0x5b
  5c9cd0:	e58d3044 	str	r3, [sp, #68]
  5c9cd4:	e3a03000 	mov	r3, #0	; 0x0
  5c9cd8:	e58d3048 	str	r3, [sp, #72]
  5c9cdc:	ebfd7df6 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9ce0:	e2866002 	add	r6, r6, #2	; 0x2
  5c9ce4:	e1a00006 	mov	r0, r6
  5c9ce8:	eb0cedfb 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9cec:	e1a07000 	mov	r7, r0
  5c9cf0:	e1a00006 	mov	r0, r6
  5c9cf4:	eb0cee18 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9cf8:	e3570000 	cmp	r7, #0	; 0x0
  5c9cfc:	0a0001a9 	beq	5ca3a8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x12f8>
  5c9d00:	e3500000 	cmp	r0, #0	; 0x0
  5c9d04:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9d08:	1a0001a8 	bne	5ca3b0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1300>
  5c9d0c:	e1a00005 	mov	r0, r5
  5c9d10:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9d14:	e1cd33b0 	strh	r3, [sp, #48]
  5c9d18:	e3a0301d 	mov	r3, #29	; 0x1d
  5c9d1c:	e58d3040 	str	r3, [sp, #64]
  5c9d20:	e3a0305c 	mov	r3, #92	; 0x5c
  5c9d24:	e58d3044 	str	r3, [sp, #68]
  5c9d28:	e3a03000 	mov	r3, #0	; 0x0
  5c9d2c:	e58d3048 	str	r3, [sp, #72]
  5c9d30:	ebfd7de1 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9d34:	e2846f41 	add	r6, r4, #260	; 0x104
  5c9d38:	e1a00006 	mov	r0, r6
  5c9d3c:	eb0cede6 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9d40:	e1a07000 	mov	r7, r0
  5c9d44:	e1a00006 	mov	r0, r6
  5c9d48:	eb0cee03 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9d4c:	e3570000 	cmp	r7, #0	; 0x0
  5c9d50:	0a000190 	beq	5ca398 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x12e8>
  5c9d54:	e3500000 	cmp	r0, #0	; 0x0
  5c9d58:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9d5c:	1a00018f 	bne	5ca3a0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x12f0>
  5c9d60:	e1a00005 	mov	r0, r5
  5c9d64:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9d68:	e1cd33b0 	strh	r3, [sp, #48]
  5c9d6c:	e3a0301e 	mov	r3, #30	; 0x1e
  5c9d70:	e58d3040 	str	r3, [sp, #64]
  5c9d74:	e3a0305d 	mov	r3, #93	; 0x5d
  5c9d78:	e58d3044 	str	r3, [sp, #68]
  5c9d7c:	e3a03000 	mov	r3, #0	; 0x0
  5c9d80:	e58d3048 	str	r3, [sp, #72]
  5c9d84:	ebfd7dcc 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9d88:	e2866002 	add	r6, r6, #2	; 0x2
  5c9d8c:	e1a00006 	mov	r0, r6
  5c9d90:	eb0cedd1 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9d94:	e1a07000 	mov	r7, r0
  5c9d98:	e1a00006 	mov	r0, r6
  5c9d9c:	eb0cedee 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9da0:	e3570000 	cmp	r7, #0	; 0x0
  5c9da4:	1a00016d 	bne	5ca360 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x12b0>
  5c9da8:	e3500000 	cmp	r0, #0	; 0x0
  5c9dac:	1a0001c3 	bne	5ca4c0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1410>
  5c9db0:	e28470b4 	add	r7, r4, #180	; 0xb4
  5c9db4:	e3a06036 	mov	r6, #54	; 0x36
  5c9db8:	e3a0b020 	mov	fp, #32	; 0x20
  5c9dbc:	e3a09035 	mov	r9, #53	; 0x35
  5c9dc0:	e3a0a000 	mov	sl, #0	; 0x0
  5c9dc4:	e28d8030 	add	r8, sp, #48	; 0x30
  5c9dc8:	e3560036 	cmp	r6, #54	; 0x36
  5c9dcc:	0a0000c3 	beq	5ca0e0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1030>
  5c9dd0:	da0000d5 	ble	5ca12c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x107c>
  5c9dd4:	e59fe2c8 	ldr	lr, [pc, #712]	; 5ca0a4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xff4>
  5c9dd8:	e28dc010 	add	ip, sp, #16	; 0x10
  5c9ddc:	e08fe00e 	add	lr, pc, lr
  5c9de0:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  5c9de4:	e1a07000 	mov	r7, r0
  5c9de8:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  5c9dec:	e0846087 	add	r6, r4, r7, lsl #1
  5c9df0:	e89e000f 	ldm	lr, {r0, r1, r2, r3}
  5c9df4:	e286604a 	add	r6, r6, #74	; 0x4a
  5c9df8:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  5c9dfc:	e1a00006 	mov	r0, r6
  5c9e00:	eb0cedb5 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9e04:	e1a08000 	mov	r8, r0
  5c9e08:	e1a00006 	mov	r0, r6
  5c9e0c:	eb0cedd2 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9e10:	e3580000 	cmp	r8, #0	; 0x0
  5c9e14:	0a0000c6 	beq	5ca134 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1084>
  5c9e18:	e3500000 	cmp	r0, #0	; 0x0
  5c9e1c:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9e20:	1a0000c5 	bne	5ca13c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x108c>
  5c9e24:	e1a00005 	mov	r0, r5
  5c9e28:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9e2c:	e1cd33b0 	strh	r3, [sp, #48]
  5c9e30:	e3a03000 	mov	r3, #0	; 0x0
  5c9e34:	e58d7044 	str	r7, [sp, #68]
  5c9e38:	e58d3048 	str	r3, [sp, #72]
  5c9e3c:	e58d3040 	str	r3, [sp, #64]
  5c9e40:	ebfd7d9d 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9e44:	e59d6014 	ldr	r6, [sp, #20]
  5c9e48:	e0847086 	add	r7, r4, r6, lsl #1
  5c9e4c:	e287704a 	add	r7, r7, #74	; 0x4a
  5c9e50:	e1a00007 	mov	r0, r7
  5c9e54:	eb0ceda0 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9e58:	e1a08000 	mov	r8, r0
  5c9e5c:	e1a00007 	mov	r0, r7
  5c9e60:	eb0cedbd 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9e64:	e3580000 	cmp	r8, #0	; 0x0
  5c9e68:	0a0000b9 	beq	5ca154 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10a4>
  5c9e6c:	e3500000 	cmp	r0, #0	; 0x0
  5c9e70:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9e74:	1a0000b8 	bne	5ca15c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10ac>
  5c9e78:	e1a00005 	mov	r0, r5
  5c9e7c:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9e80:	e1cd33b0 	strh	r3, [sp, #48]
  5c9e84:	e3a03000 	mov	r3, #0	; 0x0
  5c9e88:	e58d6044 	str	r6, [sp, #68]
  5c9e8c:	e58d3048 	str	r3, [sp, #72]
  5c9e90:	e58d3040 	str	r3, [sp, #64]
  5c9e94:	ebfd7d88 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9e98:	e59d6018 	ldr	r6, [sp, #24]
  5c9e9c:	e0847086 	add	r7, r4, r6, lsl #1
  5c9ea0:	e287704a 	add	r7, r7, #74	; 0x4a
  5c9ea4:	e1a00007 	mov	r0, r7
  5c9ea8:	eb0ced8b 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9eac:	e1a08000 	mov	r8, r0
  5c9eb0:	e1a00007 	mov	r0, r7
  5c9eb4:	eb0ceda8 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9eb8:	e3580000 	cmp	r8, #0	; 0x0
  5c9ebc:	0a0000a0 	beq	5ca144 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1094>
  5c9ec0:	e3500000 	cmp	r0, #0	; 0x0
  5c9ec4:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9ec8:	1a00009f 	bne	5ca14c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x109c>
  5c9ecc:	e1a00005 	mov	r0, r5
  5c9ed0:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9ed4:	e1cd33b0 	strh	r3, [sp, #48]
  5c9ed8:	e3a03000 	mov	r3, #0	; 0x0
  5c9edc:	e58d6044 	str	r6, [sp, #68]
  5c9ee0:	e58d3048 	str	r3, [sp, #72]
  5c9ee4:	e58d3040 	str	r3, [sp, #64]
  5c9ee8:	ebfd7d73 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9eec:	e59d601c 	ldr	r6, [sp, #28]
  5c9ef0:	e0847086 	add	r7, r4, r6, lsl #1
  5c9ef4:	e287704a 	add	r7, r7, #74	; 0x4a
  5c9ef8:	e1a00007 	mov	r0, r7
  5c9efc:	eb0ced76 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9f00:	e1a08000 	mov	r8, r0
  5c9f04:	e1a00007 	mov	r0, r7
  5c9f08:	eb0ced93 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9f0c:	e3580000 	cmp	r8, #0	; 0x0
  5c9f10:	0a00009f 	beq	5ca194 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10e4>
  5c9f14:	e3500000 	cmp	r0, #0	; 0x0
  5c9f18:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9f1c:	1a00009e 	bne	5ca19c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10ec>
  5c9f20:	e1a00005 	mov	r0, r5
  5c9f24:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9f28:	e1cd33b0 	strh	r3, [sp, #48]
  5c9f2c:	e3a03000 	mov	r3, #0	; 0x0
  5c9f30:	e58d6044 	str	r6, [sp, #68]
  5c9f34:	e58d3048 	str	r3, [sp, #72]
  5c9f38:	e58d3040 	str	r3, [sp, #64]
  5c9f3c:	ebfd7d5e 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9f40:	e59d6020 	ldr	r6, [sp, #32]
  5c9f44:	e0847086 	add	r7, r4, r6, lsl #1
  5c9f48:	e287704a 	add	r7, r7, #74	; 0x4a
  5c9f4c:	e1a00007 	mov	r0, r7
  5c9f50:	eb0ced61 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9f54:	e1a08000 	mov	r8, r0
  5c9f58:	e1a00007 	mov	r0, r7
  5c9f5c:	eb0ced7e 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9f60:	e3580000 	cmp	r8, #0	; 0x0
  5c9f64:	0a000086 	beq	5ca184 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10d4>
  5c9f68:	e3500000 	cmp	r0, #0	; 0x0
  5c9f6c:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9f70:	1a000085 	bne	5ca18c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10dc>
  5c9f74:	e1a00005 	mov	r0, r5
  5c9f78:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9f7c:	e1cd33b0 	strh	r3, [sp, #48]
  5c9f80:	e3a03000 	mov	r3, #0	; 0x0
  5c9f84:	e58d6044 	str	r6, [sp, #68]
  5c9f88:	e58d3048 	str	r3, [sp, #72]
  5c9f8c:	e58d3040 	str	r3, [sp, #64]
  5c9f90:	ebfd7d49 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9f94:	e59d6024 	ldr	r6, [sp, #36]
  5c9f98:	e0847086 	add	r7, r4, r6, lsl #1
  5c9f9c:	e287704a 	add	r7, r7, #74	; 0x4a
  5c9fa0:	e1a00007 	mov	r0, r7
  5c9fa4:	eb0ced4c 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9fa8:	e1a08000 	mov	r8, r0
  5c9fac:	e1a00007 	mov	r0, r7
  5c9fb0:	eb0ced69 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5c9fb4:	e3580000 	cmp	r8, #0	; 0x0
  5c9fb8:	0a00006d 	beq	5ca174 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10c4>
  5c9fbc:	e3500000 	cmp	r0, #0	; 0x0
  5c9fc0:	03a030cc 	moveq	r3, #204	; 0xcc
  5c9fc4:	1a00006c 	bne	5ca17c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10cc>
  5c9fc8:	e1a00005 	mov	r0, r5
  5c9fcc:	e28d1030 	add	r1, sp, #48	; 0x30
  5c9fd0:	e1cd33b0 	strh	r3, [sp, #48]
  5c9fd4:	e3a03000 	mov	r3, #0	; 0x0
  5c9fd8:	e58d6044 	str	r6, [sp, #68]
  5c9fdc:	e58d3048 	str	r3, [sp, #72]
  5c9fe0:	e58d3040 	str	r3, [sp, #64]
  5c9fe4:	ebfd7d34 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5c9fe8:	e59d6028 	ldr	r6, [sp, #40]
  5c9fec:	e0847086 	add	r7, r4, r6, lsl #1
  5c9ff0:	e287704a 	add	r7, r7, #74	; 0x4a
  5c9ff4:	e1a00007 	mov	r0, r7
  5c9ff8:	eb0ced37 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5c9ffc:	e1a08000 	mov	r8, r0
  5ca000:	e1a00007 	mov	r0, r7
  5ca004:	eb0ced54 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5ca008:	e3580000 	cmp	r8, #0	; 0x0
  5ca00c:	0a000054 	beq	5ca164 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10b4>
  5ca010:	e3500000 	cmp	r0, #0	; 0x0
  5ca014:	03a030cc 	moveq	r3, #204	; 0xcc
  5ca018:	1a000053 	bne	5ca16c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10bc>
  5ca01c:	e1a00005 	mov	r0, r5
  5ca020:	e28d1030 	add	r1, sp, #48	; 0x30
  5ca024:	e1cd33b0 	strh	r3, [sp, #48]
  5ca028:	e3a03000 	mov	r3, #0	; 0x0
  5ca02c:	e58d6044 	str	r6, [sp, #68]
  5ca030:	e58d3048 	str	r3, [sp, #72]
  5ca034:	e58d3040 	str	r3, [sp, #64]
  5ca038:	ebfd7d1f 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5ca03c:	e59d602c 	ldr	r6, [sp, #44]
  5ca040:	e0844086 	add	r4, r4, r6, lsl #1
  5ca044:	e284404a 	add	r4, r4, #74	; 0x4a
  5ca048:	e1a00004 	mov	r0, r4
  5ca04c:	eb0ced22 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5ca050:	e1a07000 	mov	r7, r0
  5ca054:	e1a00004 	mov	r0, r4
  5ca058:	eb0ced3f 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5ca05c:	e3570000 	cmp	r7, #0	; 0x0
  5ca060:	1a00004f 	bne	5ca1a4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x10f4>
  5ca064:	e3500000 	cmp	r0, #0	; 0x0
  5ca068:	0a000008 	beq	5ca090 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xfe0>
  5ca06c:	e1a00005 	mov	r0, r5
  5ca070:	e28d1030 	add	r1, sp, #48	; 0x30
  5ca074:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca078:	e58d6044 	str	r6, [sp, #68]
  5ca07c:	e1cd33b0 	strh	r3, [sp, #48]
  5ca080:	e3a03000 	mov	r3, #0	; 0x0
  5ca084:	e58d3048 	str	r3, [sp, #72]
  5ca088:	e58d3040 	str	r3, [sp, #64]
  5ca08c:	ebfd7d0a 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5ca090:	e28dd094 	add	sp, sp, #148	; 0x94
  5ca094:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5ca098:	008bc3d0 	.word	0x008bc3d0
  5ca09c:	000041e0 	.word	0x000041e0
  5ca0a0:	00000afc 	.word	0x00000afc
  5ca0a4:	00788380 	.word	0x00788380
  5ca0a8:	000014ec 	.word	0x000014ec
  5ca0ac:	00000b74 	.word	0x00000b74
  5ca0b0:	00760130 	.word	0x00760130
  5ca0b4:	00760138 	.word	0x00760138
  5ca0b8:	00787c40 	.word	0x00787c40
  5ca0bc:	00760160 	.word	0x00760160
  5ca0c0:	e3500000 	cmp	r0, #0	; 0x0
  5ca0c4:	e3a030cc 	mov	r3, #204	; 0xcc
  5ca0c8:	0afffdf3 	beq	5c989c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x7ec>
  5ca0cc:	eafffdf1 	b	5c9898 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x7e8>
  5ca0d0:	e3500000 	cmp	r0, #0	; 0x0
  5ca0d4:	e3a030cc 	mov	r3, #204	; 0xcc
  5ca0d8:	0afffc73 	beq	5c92ac <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1fc>
  5ca0dc:	eafffc71 	b	5c92a8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1f8>
  5ca0e0:	e1a00007 	mov	r0, r7
  5ca0e4:	eb0cecfc 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5ca0e8:	e1a03000 	mov	r3, r0
  5ca0ec:	e1a00007 	mov	r0, r7
  5ca0f0:	e58d300c 	str	r3, [sp, #12]
  5ca0f4:	eb0ced18 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5ca0f8:	e59d300c 	ldr	r3, [sp, #12]
  5ca0fc:	e3530000 	cmp	r3, #0	; 0x0
  5ca100:	0a00011b 	beq	5ca574 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x14c4>
  5ca104:	e3500000 	cmp	r0, #0	; 0x0
  5ca108:	e3a030cc 	mov	r3, #204	; 0xcc
  5ca10c:	1a00011a 	bne	5ca57c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x14cc>
  5ca110:	e1a00005 	mov	r0, r5
  5ca114:	e1a01008 	mov	r1, r8
  5ca118:	e1cd33b0 	strh	r3, [sp, #48]
  5ca11c:	e58db040 	str	fp, [sp, #64]
  5ca120:	e58d9044 	str	r9, [sp, #68]
  5ca124:	e58da048 	str	sl, [sp, #72]
  5ca128:	ebfd7ce3 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5ca12c:	e2866001 	add	r6, r6, #1	; 0x1
  5ca130:	eaffff24 	b	5c9dc8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xd18>
  5ca134:	e3500000 	cmp	r0, #0	; 0x0
  5ca138:	0affff41 	beq	5c9e44 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xd94>
  5ca13c:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca140:	eaffff37 	b	5c9e24 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xd74>
  5ca144:	e3500000 	cmp	r0, #0	; 0x0
  5ca148:	0affff67 	beq	5c9eec <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xe3c>
  5ca14c:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca150:	eaffff5d 	b	5c9ecc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xe1c>
  5ca154:	e3500000 	cmp	r0, #0	; 0x0
  5ca158:	0affff4e 	beq	5c9e98 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xde8>
  5ca15c:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca160:	eaffff44 	b	5c9e78 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xdc8>
  5ca164:	e3500000 	cmp	r0, #0	; 0x0
  5ca168:	0affffb3 	beq	5ca03c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xf8c>
  5ca16c:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca170:	eaffffa9 	b	5ca01c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xf6c>
  5ca174:	e3500000 	cmp	r0, #0	; 0x0
  5ca178:	0affff9a 	beq	5c9fe8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xf38>
  5ca17c:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca180:	eaffff90 	b	5c9fc8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xf18>
  5ca184:	e3500000 	cmp	r0, #0	; 0x0
  5ca188:	0affff81 	beq	5c9f94 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xee4>
  5ca18c:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca190:	eaffff77 	b	5c9f74 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xec4>
  5ca194:	e3500000 	cmp	r0, #0	; 0x0
  5ca198:	0affff68 	beq	5c9f40 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xe90>
  5ca19c:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca1a0:	eaffff5e 	b	5c9f20 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xe70>
  5ca1a4:	e3500000 	cmp	r0, #0	; 0x0
  5ca1a8:	03a030cc 	moveq	r3, #204	; 0xcc
  5ca1ac:	1affffae 	bne	5ca06c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xfbc>
  5ca1b0:	e1a00005 	mov	r0, r5
  5ca1b4:	e28d1030 	add	r1, sp, #48	; 0x30
  5ca1b8:	e1cd33b0 	strh	r3, [sp, #48]
  5ca1bc:	e3a03000 	mov	r3, #0	; 0x0
  5ca1c0:	e58d6044 	str	r6, [sp, #68]
  5ca1c4:	e58d3048 	str	r3, [sp, #72]
  5ca1c8:	e58d3040 	str	r3, [sp, #64]
  5ca1cc:	ebfd7cba 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5ca1d0:	eaffffae 	b	5ca090 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xfe0>
  5ca1d4:	e3500000 	cmp	r0, #0	; 0x0
  5ca1d8:	0afffe0e 	beq	5c9a18 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x968>
  5ca1dc:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca1e0:	eafffe02 	b	5c99f0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x940>
  5ca1e4:	e3500000 	cmp	r0, #0	; 0x0
  5ca1e8:	0afffdf5 	beq	5c99c4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x914>
  5ca1ec:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca1f0:	eafffde9 	b	5c999c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x8ec>
  5ca1f4:	e3500000 	cmp	r0, #0	; 0x0
  5ca1f8:	0afffddc 	beq	5c9970 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x8c0>
  5ca1fc:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca200:	eafffdd0 	b	5c9948 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x898>
  5ca204:	e3500000 	cmp	r0, #0	; 0x0
  5ca208:	0afffdc3 	beq	5c991c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x86c>
  5ca20c:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca210:	eafffdb7 	b	5c98f4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x844>
  5ca214:	e3500000 	cmp	r0, #0	; 0x0
  5ca218:	03a030cc 	moveq	r3, #204	; 0xcc
  5ca21c:	1a0000a3 	bne	5ca4b0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1400>
  5ca220:	e28d1030 	add	r1, sp, #48	; 0x30
  5ca224:	e1a00005 	mov	r0, r5
  5ca228:	e28460f6 	add	r6, r4, #246	; 0xf6
  5ca22c:	e1cd33b0 	strh	r3, [sp, #48]
  5ca230:	e3a03026 	mov	r3, #38	; 0x26
  5ca234:	e58d3040 	str	r3, [sp, #64]
  5ca238:	e3a0304e 	mov	r3, #78	; 0x4e
  5ca23c:	e58d3044 	str	r3, [sp, #68]
  5ca240:	e3a03000 	mov	r3, #0	; 0x0
  5ca244:	e58d3048 	str	r3, [sp, #72]
  5ca248:	ebfd7c9b 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5ca24c:	e1a00006 	mov	r0, r6
  5ca250:	eb0ceca1 	bl	9054dc <_ZNK3glf12SimpleButton6IsDownEv>
  5ca254:	e1a07000 	mov	r7, r0
  5ca258:	e1a00006 	mov	r0, r6
  5ca25c:	eb0cecbe 	bl	90555c <_ZNK3glf12SimpleButton11WasReleasedEv>
  5ca260:	e3570000 	cmp	r7, #0	; 0x0
  5ca264:	1afffe27 	bne	5c9b08 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xa58>
  5ca268:	e3500000 	cmp	r0, #0	; 0x0
  5ca26c:	0afffe32 	beq	5c9b3c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xa8c>
  5ca270:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca274:	eafffe26 	b	5c9b14 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xa64>
  5ca278:	e3500000 	cmp	r0, #0	; 0x0
  5ca27c:	0afffe0f 	beq	5c9ac0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xa10>
  5ca280:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca284:	eafffe03 	b	5c9a98 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x9e8>
  5ca288:	e3500000 	cmp	r0, #0	; 0x0
  5ca28c:	0afffdf6 	beq	5c9a6c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x9bc>
  5ca290:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca294:	eafffdea 	b	5c9a44 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x994>
  5ca298:	e3500000 	cmp	r0, #0	; 0x0
  5ca29c:	0afffc4b 	beq	5c93d0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x320>
  5ca2a0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca2a4:	eafffc3f 	b	5c93a8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2f8>
  5ca2a8:	e3500000 	cmp	r0, #0	; 0x0
  5ca2ac:	0afffc32 	beq	5c937c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2cc>
  5ca2b0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca2b4:	eafffc26 	b	5c9354 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x2a4>
  5ca2b8:	e3500000 	cmp	r0, #0	; 0x0
  5ca2bc:	0afffc19 	beq	5c9328 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x278>
  5ca2c0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca2c4:	eafffc0d 	b	5c9300 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x250>
  5ca2c8:	e3500000 	cmp	r0, #0	; 0x0
  5ca2cc:	03a030cc 	moveq	r3, #204	; 0xcc
  5ca2d0:	1a000078 	bne	5ca4b8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1408>
  5ca2d4:	e1a00005 	mov	r0, r5
  5ca2d8:	e28d1030 	add	r1, sp, #48	; 0x30
  5ca2dc:	e1cd33b0 	strh	r3, [sp, #48]
  5ca2e0:	e3a03038 	mov	r3, #56	; 0x38
  5ca2e4:	e58d3040 	str	r3, [sp, #64]
  5ca2e8:	e3a03008 	mov	r3, #8	; 0x8
  5ca2ec:	e58d3044 	str	r3, [sp, #68]
  5ca2f0:	e3a03000 	mov	r3, #0	; 0x0
  5ca2f4:	e58d3048 	str	r3, [sp, #72]
  5ca2f8:	ebfd7c6f 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5ca2fc:	eafffd57 	b	5c9860 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x7b0>
  5ca300:	e3500000 	cmp	r0, #0	; 0x0
  5ca304:	0afffd4b 	beq	5c9838 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x788>
  5ca308:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca30c:	eafffd3f 	b	5c9810 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x760>
  5ca310:	e3500000 	cmp	r0, #0	; 0x0
  5ca314:	0afffd32 	beq	5c97e4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x734>
  5ca318:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca31c:	eafffd26 	b	5c97bc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x70c>
  5ca320:	e3500000 	cmp	r0, #0	; 0x0
  5ca324:	0afffe58 	beq	5c9c8c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xbdc>
  5ca328:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca32c:	eafffe4c 	b	5c9c64 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xbb4>
  5ca330:	e3500000 	cmp	r0, #0	; 0x0
  5ca334:	0afffe3f 	beq	5c9c38 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xb88>
  5ca338:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca33c:	eafffe33 	b	5c9c10 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xb60>
  5ca340:	e3500000 	cmp	r0, #0	; 0x0
  5ca344:	0afffe26 	beq	5c9be4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xb34>
  5ca348:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca34c:	eafffe1a 	b	5c9bbc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xb0c>
  5ca350:	e3500000 	cmp	r0, #0	; 0x0
  5ca354:	0afffe0d 	beq	5c9b90 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xae0>
  5ca358:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca35c:	eafffe01 	b	5c9b68 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xab8>
  5ca360:	e3500000 	cmp	r0, #0	; 0x0
  5ca364:	03a030cc 	moveq	r3, #204	; 0xcc
  5ca368:	1a000054 	bne	5ca4c0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1410>
  5ca36c:	e1a00005 	mov	r0, r5
  5ca370:	e28d1030 	add	r1, sp, #48	; 0x30
  5ca374:	e1cd33b0 	strh	r3, [sp, #48]
  5ca378:	e3a0301f 	mov	r3, #31	; 0x1f
  5ca37c:	e58d3040 	str	r3, [sp, #64]
  5ca380:	e3a0305e 	mov	r3, #94	; 0x5e
  5ca384:	e58d3044 	str	r3, [sp, #68]
  5ca388:	e3a03000 	mov	r3, #0	; 0x0
  5ca38c:	e58d3048 	str	r3, [sp, #72]
  5ca390:	ebfd7c49 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5ca394:	eafffe85 	b	5c9db0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xd00>
  5ca398:	e3500000 	cmp	r0, #0	; 0x0
  5ca39c:	0afffe79 	beq	5c9d88 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xcd8>
  5ca3a0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca3a4:	eafffe6d 	b	5c9d60 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xcb0>
  5ca3a8:	e3500000 	cmp	r0, #0	; 0x0
  5ca3ac:	0afffe60 	beq	5c9d34 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xc84>
  5ca3b0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca3b4:	eafffe54 	b	5c9d0c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xc5c>
  5ca3b8:	e3500000 	cmp	r0, #0	; 0x0
  5ca3bc:	0afffe47 	beq	5c9ce0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xc30>
  5ca3c0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca3c4:	eafffe3b 	b	5c9cb8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xc08>
  5ca3c8:	e3500000 	cmp	r0, #0	; 0x0
  5ca3cc:	0afffc53 	beq	5c9520 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x470>
  5ca3d0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca3d4:	eafffc47 	b	5c94f8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x448>
  5ca3d8:	e3500000 	cmp	r0, #0	; 0x0
  5ca3dc:	0afffc3a 	beq	5c94cc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x41c>
  5ca3e0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca3e4:	eafffc2e 	b	5c94a4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x3f4>
  5ca3e8:	e3500000 	cmp	r0, #0	; 0x0
  5ca3ec:	0afffc21 	beq	5c9478 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x3c8>
  5ca3f0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca3f4:	eafffc15 	b	5c9450 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x3a0>
  5ca3f8:	e3500000 	cmp	r0, #0	; 0x0
  5ca3fc:	0afffc08 	beq	5c9424 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x374>
  5ca400:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca404:	eafffbfc 	b	5c93fc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x34c>
  5ca408:	e3500000 	cmp	r0, #0	; 0x0
  5ca40c:	0afffcdf 	beq	5c9790 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x6e0>
  5ca410:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca414:	eafffcd3 	b	5c9768 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x6b8>
  5ca418:	e3500000 	cmp	r0, #0	; 0x0
  5ca41c:	0afffcc6 	beq	5c973c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x68c>
  5ca420:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca424:	eafffcba 	b	5c9714 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x664>
  5ca428:	e3500000 	cmp	r0, #0	; 0x0
  5ca42c:	0afffcad 	beq	5c96e8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x638>
  5ca430:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca434:	eafffca1 	b	5c96c0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x610>
  5ca438:	e3500000 	cmp	r0, #0	; 0x0
  5ca43c:	0afffc94 	beq	5c9694 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x5e4>
  5ca440:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca444:	eafffc88 	b	5c966c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x5bc>
  5ca448:	e3500000 	cmp	r0, #0	; 0x0
  5ca44c:	0afffc7b 	beq	5c9640 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x590>
  5ca450:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca454:	eafffc6f 	b	5c9618 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x568>
  5ca458:	e3500000 	cmp	r0, #0	; 0x0
  5ca45c:	0afffc62 	beq	5c95ec <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x53c>
  5ca460:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca464:	eafffc57 	b	5c95c8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x518>
  5ca468:	e3500000 	cmp	r0, #0	; 0x0
  5ca46c:	03a030cc 	moveq	r3, #204	; 0xcc
  5ca470:	1a000014 	bne	5ca4c8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1418>
  5ca474:	e1a00005 	mov	r0, r5
  5ca478:	e28d1030 	add	r1, sp, #48	; 0x30
  5ca47c:	e1cd33b0 	strh	r3, [sp, #48]
  5ca480:	e3a03038 	mov	r3, #56	; 0x38
  5ca484:	e58d3040 	str	r3, [sp, #64]
  5ca488:	e3a03040 	mov	r3, #64	; 0x40
  5ca48c:	e58d3044 	str	r3, [sp, #68]
  5ca490:	e3a03000 	mov	r3, #0	; 0x0
  5ca494:	e58d3048 	str	r3, [sp, #72]
  5ca498:	ebfd7c07 	bl	5294bc <_ZN12DebugConsole15onKeyboardEventERKN3glf13KeyboardEventE>
  5ca49c:	eafffc3e 	b	5c959c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x4ec>
  5ca4a0:	e3500000 	cmp	r0, #0	; 0x0
  5ca4a4:	0afffc32 	beq	5c9574 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x4c4>
  5ca4a8:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca4ac:	eafffc26 	b	5c954c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x49c>
  5ca4b0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca4b4:	eaffff59 	b	5ca220 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1170>
  5ca4b8:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca4bc:	eaffff84 	b	5ca2d4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1224>
  5ca4c0:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca4c4:	eaffffa8 	b	5ca36c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x12bc>
  5ca4c8:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca4cc:	eaffffe8 	b	5ca474 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x13c4>
  5ca4d0:	e2870050 	add	r0, r7, #80	; 0x50
  5ca4d4:	eb0cec18 	bl	90553c <_ZNK3glf12SimpleButton10WasPressedEv>
  5ca4d8:	e3500000 	cmp	r0, #0	; 0x0
  5ca4dc:	0afffb16 	beq	5c913c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x8c>
  5ca4e0:	e51f3440 	ldr	r3, [pc, #-1088]	; 5ca0a8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xff8>
  5ca4e4:	e1a00008 	mov	r0, r8
  5ca4e8:	e28d1078 	add	r1, sp, #120	; 0x78
  5ca4ec:	e3a02003 	mov	r2, #3	; 0x3
  5ca4f0:	e58d207c 	str	r2, [sp, #124]
  5ca4f4:	e3e02000 	mvn	r2, #0	; 0x0
  5ca4f8:	e7963003 	ldr	r3, [r6, r3]
  5ca4fc:	e58d2080 	str	r2, [sp, #128]
  5ca500:	e2833008 	add	r3, r3, #8	; 0x8
  5ca504:	e58d3078 	str	r3, [sp, #120]
  5ca508:	ebfffa6a 	bl	5c8eb8 <_ZN12EventManager5raiseERK6IEvent>
  5ca50c:	e51f3468 	ldr	r3, [pc, #-1128]	; 5ca0ac <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xffc>
  5ca510:	e7963003 	ldr	r3, [r6, r3]
  5ca514:	e2833008 	add	r3, r3, #8	; 0x8
  5ca518:	e58d3078 	str	r3, [sp, #120]
  5ca51c:	eafffb06 	b	5c913c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x8c>
  5ca520:	e51f0478 	ldr	r0, [pc, #-1144]	; 5ca0b0 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1000>
  5ca524:	e3a020e6 	mov	r2, #230	; 0xe6
  5ca528:	e51f147c 	ldr	r1, [pc, #-1148]	; 5ca0b4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1004>
  5ca52c:	e51f347c 	ldr	r3, [pc, #-1148]	; 5ca0b8 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1008>
  5ca530:	e08f0000 	add	r0, pc, r0
  5ca534:	e51fc480 	ldr	ip, [pc, #-1152]	; 5ca0bc <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x100c>
  5ca538:	e08f1001 	add	r1, pc, r1
  5ca53c:	e08f3003 	add	r3, pc, r3
  5ca540:	e08fc00c 	add	ip, pc, ip
  5ca544:	e58dc000 	str	ip, [sp]
  5ca548:	eb0cea6e 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5ca54c:	e3a03001 	mov	r3, #1	; 0x1
  5ca550:	e5ca3000 	strb	r3, [sl]
  5ca554:	e5973014 	ldr	r3, [r7, #20]
  5ca558:	e5972018 	ldr	r2, [r7, #24]
  5ca55c:	e3530000 	cmp	r3, #0	; 0x0
  5ca560:	e1a03002 	mov	r3, r2
  5ca564:	e1d290b6 	ldrh	r9, [r2, #6]
  5ca568:	1afffb1d 	bne	5c91e4 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x134>
  5ca56c:	e1a03002 	mov	r3, r2
  5ca570:	eafffafc 	b	5c9168 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0xb8>
  5ca574:	e3500000 	cmp	r0, #0	; 0x0
  5ca578:	0afffeeb 	beq	5ca12c <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x107c>
  5ca57c:	e3a030cd 	mov	r3, #205	; 0xcd
  5ca580:	eafffee2 	b	5ca110 <_ZN12EventManager12updateEventsERN3glf12InputManagerE+0x1060>

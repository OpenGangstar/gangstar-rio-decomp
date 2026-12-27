/* _ZN12StateMachine10_pushStateEP9StateBase
 * StateMachine::_pushState(StateBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17801
 * Address: 0x003a6204  Size: 0x1fc
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17801
 * Status: analysis listing
 */

003a6204 <_ZN12StateMachine10_pushStateEP9StateBase>:
  3a6204:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3a6208:	e1a04000 	mov	r4, r0
  3a620c:	e3a0000a 	mov	r0, #10	; 0xa
  3a6210:	e1a06001 	mov	r6, r1
  3a6214:	ebff3013 	bl	372268 <_ZN3glf21AndroidSetClearFramesEi>
  3a6218:	e5945014 	ldr	r5, [r4, #20]
  3a621c:	e5943010 	ldr	r3, [r4, #16]
  3a6220:	e0633005 	rsb	r3, r3, r5
  3a6224:	e1b03123 	lsrs	r3, r3, #2
  3a6228:	0a000004 	beq	3a6240 <_ZN12StateMachine10_pushStateEP9StateBase+0x3c>
  3a622c:	e59f31c4 	ldr	r3, [pc, #452]	; 3a63f8 <_ZN12StateMachine10_pushStateEP9StateBase+0x1f4>
  3a6230:	e79f3003 	ldr	r3, [pc, r3]
  3a6234:	e5d33000 	ldrb	r3, [r3]
  3a6238:	e3530000 	cmp	r3, #0	; 0x0
  3a623c:	0a00000e 	beq	3a627c <_ZN12StateMachine10_pushStateEP9StateBase+0x78>
  3a6240:	e594a018 	ldr	sl, [r4, #24]
  3a6244:	e15a0005 	cmp	sl, r5
  3a6248:	0a000015 	beq	3a62a4 <_ZN12StateMachine10_pushStateEP9StateBase+0xa0>
  3a624c:	e3550000 	cmp	r5, #0	; 0x0
  3a6250:	15856000 	strne	r6, [r5]
  3a6254:	15945014 	ldrne	r5, [r4, #20]
  3a6258:	e2855004 	add	r5, r5, #4	; 0x4
  3a625c:	e5845014 	str	r5, [r4, #20]
  3a6260:	e5153004 	ldr	r3, [r5, #-4]
  3a6264:	e1a01004 	mov	r1, r4
  3a6268:	e1a00003 	mov	r0, r3
  3a626c:	e5933000 	ldr	r3, [r3]
  3a6270:	e1a0e00f 	mov	lr, pc
  3a6274:	e593f00c 	ldr	pc, [r3, #12]
  3a6278:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3a627c:	e5153004 	ldr	r3, [r5, #-4]
  3a6280:	e1a01004 	mov	r1, r4
  3a6284:	e1a00003 	mov	r0, r3
  3a6288:	e5933000 	ldr	r3, [r3]
  3a628c:	e1a0e00f 	mov	lr, pc
  3a6290:	e593f014 	ldr	pc, [r3, #20]
  3a6294:	e5945014 	ldr	r5, [r4, #20]
  3a6298:	e594a018 	ldr	sl, [r4, #24]
  3a629c:	e15a0005 	cmp	sl, r5
  3a62a0:	1affffe9 	bne	3a624c <_ZN12StateMachine10_pushStateEP9StateBase+0x48>
  3a62a4:	e2845010 	add	r5, r4, #16	; 0x10
  3a62a8:	e1a00005 	mov	r0, r5
  3a62ac:	eb013ec7 	bl	3f5dd0 <_ZNKSt6vectorIP9StateBase13GameAllocatorIS1_EE4sizeEv>
  3a62b0:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  3a62b4:	0a00004c 	beq	3a63ec <_ZN12StateMachine10_pushStateEP9StateBase+0x1e8>
  3a62b8:	e1a00005 	mov	r0, r5
  3a62bc:	eb013ec3 	bl	3f5dd0 <_ZNKSt6vectorIP9StateBase13GameAllocatorIS1_EE4sizeEv>
  3a62c0:	e1a07000 	mov	r7, r0
  3a62c4:	e1a00005 	mov	r0, r5
  3a62c8:	eb013ec0 	bl	3f5dd0 <_ZNKSt6vectorIP9StateBase13GameAllocatorIS1_EE4sizeEv>
  3a62cc:	e3500001 	cmp	r0, #1	; 0x1
  3a62d0:	20877000 	addcs	r7, r7, r0
  3a62d4:	32877001 	addcc	r7, r7, #1	; 0x1
  3a62d8:	e1a00005 	mov	r0, r5
  3a62dc:	eb013ebb 	bl	3f5dd0 <_ZNKSt6vectorIP9StateBase13GameAllocatorIS1_EE4sizeEv>
  3a62e0:	e1570000 	cmp	r7, r0
  3a62e4:	33e08003 	mvncc	r8, #3	; 0x3
  3a62e8:	33e07103 	mvncc	r7, #-1073741824	; 0xc0000000
  3a62ec:	2a000035 	bcs	3a63c8 <_ZN12StateMachine10_pushStateEP9StateBase+0x1c4>
  3a62f0:	e5945010 	ldr	r5, [r4, #16]
  3a62f4:	e3570000 	cmp	r7, #0	; 0x0
  3a62f8:	e065500a 	rsb	r5, r5, sl
  3a62fc:	e1a05145 	asr	r5, r5, #2
  3a6300:	1a000035 	bne	3a63dc <_ZN12StateMachine10_pushStateEP9StateBase+0x1d8>
  3a6304:	e0873105 	add	r3, r7, r5, lsl #2
  3a6308:	e3530000 	cmp	r3, #0	; 0x0
  3a630c:	17876105 	strne	r6, [r7, r5, lsl #2]
  3a6310:	e5941010 	ldr	r1, [r4, #16]
  3a6314:	e15a0001 	cmp	sl, r1
  3a6318:	01a03007 	moveq	r3, r7
  3a631c:	0a00000d 	beq	3a6358 <_ZN12StateMachine10_pushStateEP9StateBase+0x154>
  3a6320:	e2810004 	add	r0, r1, #4	; 0x4
  3a6324:	e3a03000 	mov	r3, #0	; 0x0
  3a6328:	e060000a 	rsb	r0, r0, sl
  3a632c:	e3c00003 	bic	r0, r0, #3	; 0x3
  3a6330:	e2800004 	add	r0, r0, #4	; 0x4
  3a6334:	e0872003 	add	r2, r7, r3
  3a6338:	e3520000 	cmp	r2, #0	; 0x0
  3a633c:	17912003 	ldrne	r2, [r1, r3]
  3a6340:	17872003 	strne	r2, [r7, r3]
  3a6344:	e2833004 	add	r3, r3, #4	; 0x4
  3a6348:	e1530000 	cmp	r3, r0
  3a634c:	1afffff8 	bne	3a6334 <_ZN12StateMachine10_pushStateEP9StateBase+0x130>
  3a6350:	e081a003 	add	sl, r1, r3
  3a6354:	e0873003 	add	r3, r7, r3
  3a6358:	e5940014 	ldr	r0, [r4, #20]
  3a635c:	e2835004 	add	r5, r3, #4	; 0x4
  3a6360:	e15a0000 	cmp	sl, r0
  3a6364:	0a00000d 	beq	3a63a0 <_ZN12StateMachine10_pushStateEP9StateBase+0x19c>
  3a6368:	e1a0200a 	mov	r2, sl
  3a636c:	e1a03005 	mov	r3, r5
  3a6370:	e3530000 	cmp	r3, #0	; 0x0
  3a6374:	15921000 	ldrne	r1, [r2]
  3a6378:	e2822004 	add	r2, r2, #4	; 0x4
  3a637c:	15831000 	strne	r1, [r3]
  3a6380:	e1500002 	cmp	r0, r2
  3a6384:	e2833004 	add	r3, r3, #4	; 0x4
  3a6388:	1afffff8 	bne	3a6370 <_ZN12StateMachine10_pushStateEP9StateBase+0x16c>
  3a638c:	e28a3004 	add	r3, sl, #4	; 0x4
  3a6390:	e0633000 	rsb	r3, r3, r0
  3a6394:	e3c33003 	bic	r3, r3, #3	; 0x3
  3a6398:	e2833004 	add	r3, r3, #4	; 0x4
  3a639c:	e0855003 	add	r5, r5, r3
  3a63a0:	e5940010 	ldr	r0, [r4, #16]
  3a63a4:	e3500000 	cmp	r0, #0	; 0x0
  3a63a8:	0a000001 	beq	3a63b4 <_ZN12StateMachine10_pushStateEP9StateBase+0x1b0>
  3a63ac:	e3a01000 	mov	r1, #0	; 0x0
  3a63b0:	ebff97f2 	bl	38c380 <_Z10CustomFreePvi>
  3a63b4:	e0878008 	add	r8, r7, r8
  3a63b8:	e5847010 	str	r7, [r4, #16]
  3a63bc:	e5848018 	str	r8, [r4, #24]
  3a63c0:	e5845014 	str	r5, [r4, #20]
  3a63c4:	eaffffa5 	b	3a6260 <_ZN12StateMachine10_pushStateEP9StateBase+0x5c>
  3a63c8:	e3e03103 	mvn	r3, #-1073741824	; 0xc0000000
  3a63cc:	e1570003 	cmp	r7, r3
  3a63d0:	21a07003 	movcs	r7, r3
  3a63d4:	e1a08107 	lsl	r8, r7, #2
  3a63d8:	eaffffc4 	b	3a62f0 <_ZN12StateMachine10_pushStateEP9StateBase+0xec>
  3a63dc:	e1a00008 	mov	r0, r8
  3a63e0:	ebff97e0 	bl	38c368 <_Z11CustomAllocj>
  3a63e4:	e1a07000 	mov	r7, r0
  3a63e8:	eaffffc5 	b	3a6304 <_ZN12StateMachine10_pushStateEP9StateBase+0x100>
  3a63ec:	e59f0008 	ldr	r0, [pc, #8]	; 3a63fc <_ZN12StateMachine10_pushStateEP9StateBase+0x1f8>
  3a63f0:	e08f0000 	add	r0, pc, r0
  3a63f4:	eb224c4d 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3a63f8:	00ae2510 	.word	0x00ae2510
  3a63fc:	00983aac 	.word	0x00983aac

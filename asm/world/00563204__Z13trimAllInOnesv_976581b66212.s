/* _Z13trimAllInOnesv
 * trimAllInOnes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31465
 * Address: 0x00563204  Size: 0x240
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:trimAllInOnes
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31465
 * Status: analysis listing
 */

00563204 <_Z13trimAllInOnesv>:
  563204:	e59f0220 	ldr	r0, [pc, #544]	; 56342c <_Z13trimAllInOnesv+0x228>
  563208:	e59f3220 	ldr	r3, [pc, #544]	; 563430 <_Z13trimAllInOnesv+0x22c>
  56320c:	e08f0000 	add	r0, pc, r0
  563210:	e59f121c 	ldr	r1, [pc, #540]	; 563434 <_Z13trimAllInOnesv+0x230>
  563214:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  563218:	e7902003 	ldr	r2, [r0, r3]
  56321c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  563220:	e7903001 	ldr	r3, [r0, r1]
  563224:	e3a0a000 	mov	sl, #0	; 0x0
  563228:	e58d1010 	str	r1, [sp, #16]
  56322c:	e1a04003 	mov	r4, r3
  563230:	e59f1200 	ldr	r1, [pc, #512]	; 563438 <_Z13trimAllInOnesv+0x234>
  563234:	e5922000 	ldr	r2, [r2]
  563238:	e08f1001 	add	r1, pc, r1
  56323c:	e58d1014 	str	r1, [sp, #20]
  563240:	e59f11f4 	ldr	r1, [pc, #500]	; 56343c <_Z13trimAllInOnesv+0x238>
  563244:	e58d0004 	str	r0, [sp, #4]
  563248:	e08f1001 	add	r1, pc, r1
  56324c:	e58d1018 	str	r1, [sp, #24]
  563250:	e5921088 	ldr	r1, [r2, #136]
  563254:	e59f01e4 	ldr	r0, [pc, #484]	; 563440 <_Z13trimAllInOnesv+0x23c>
  563258:	e08f0000 	add	r0, pc, r0
  56325c:	e58d001c 	str	r0, [sp, #28]
  563260:	e583100c 	str	r1, [r3, #12]
  563264:	e5922084 	ldr	r2, [r2, #132]
  563268:	e583204c 	str	r2, [r3, #76]
  56326c:	ea000003 	b	563280 <_Z13trimAllInOnesv+0x7c>
  563270:	e28aa001 	add	sl, sl, #1	; 0x1
  563274:	e2844040 	add	r4, r4, #64	; 0x40
  563278:	e35a0010 	cmp	sl, #16	; 0x10
  56327c:	0a000035 	beq	563358 <_Z13trimAllInOnesv+0x154>
  563280:	e5949010 	ldr	r9, [r4, #16]
  563284:	e1a00009 	mov	r0, r9
  563288:	eb0e5fef 	bl	8fb24c <_ZN3glf5Mutex7TryLockEv>
  56328c:	e3500000 	cmp	r0, #0	; 0x0
  563290:	0afffff6 	beq	563270 <_Z13trimAllInOnesv+0x6c>
  563294:	e5943034 	ldr	r3, [r4, #52]
  563298:	e1a0230a 	lsl	r2, sl, #6
  56329c:	e58d2008 	str	r2, [sp, #8]
  5632a0:	e5941038 	ldr	r1, [r4, #56]
  5632a4:	e59d2004 	ldr	r2, [sp, #4]
  5632a8:	e59d0010 	ldr	r0, [sp, #16]
  5632ac:	e0631001 	rsb	r1, r3, r1
  5632b0:	e594700c 	ldr	r7, [r4, #12]
  5632b4:	e1a01141 	asr	r1, r1, #2
  5632b8:	e7926000 	ldr	r6, [r2, r0]
  5632bc:	e0677001 	rsb	r7, r7, r1
  5632c0:	e59d0008 	ldr	r0, [sp, #8]
  5632c4:	e3570000 	cmp	r7, #0	; 0x0
  5632c8:	e1a02001 	mov	r2, r1
  5632cc:	e0866000 	add	r6, r6, r0
  5632d0:	e2866034 	add	r6, r6, #52	; 0x34
  5632d4:	da000017 	ble	563338 <_Z13trimAllInOnesv+0x134>
  5632d8:	e3510000 	cmp	r1, #0	; 0x0
  5632dc:	0a00004b 	beq	563410 <_Z13trimAllInOnesv+0x20c>
  5632e0:	e3a05000 	mov	r5, #0	; 0x0
  5632e4:	e28d1024 	add	r1, sp, #36	; 0x24
  5632e8:	e1a0b005 	mov	fp, r5
  5632ec:	e58d100c 	str	r1, [sp, #12]
  5632f0:	ea000005 	b	56330c <_Z13trimAllInOnesv+0x108>
  5632f4:	e5961004 	ldr	r1, [r6, #4]
  5632f8:	e2855001 	add	r5, r5, #1	; 0x1
  5632fc:	e5962000 	ldr	r2, [r6]
  563300:	e0622001 	rsb	r2, r2, r1
  563304:	e1550142 	cmp	r5, r2, asr #2
  563308:	2a000007 	bcs	56332c <_Z13trimAllInOnesv+0x128>
  56330c:	e7938105 	ldr	r8, [r3, r5, lsl #2]
  563310:	e1a01105 	lsl	r1, r5, #2
  563314:	e58d1000 	str	r1, [sp]
  563318:	e5d82004 	ldrb	r2, [r8, #4]
  56331c:	e3520000 	cmp	r2, #0	; 0x0
  563320:	0a00000e 	beq	563360 <_Z13trimAllInOnesv+0x15c>
  563324:	e3570000 	cmp	r7, #0	; 0x0
  563328:	cafffff1 	bgt	5632f4 <_Z13trimAllInOnesv+0xf0>
  56332c:	e5942038 	ldr	r2, [r4, #56]
  563330:	e0633002 	rsb	r3, r3, r2
  563334:	e1a02143 	asr	r2, r3, #2
  563338:	e3520000 	cmp	r2, #0	; 0x0
  56333c:	0a000033 	beq	563410 <_Z13trimAllInOnesv+0x20c>
  563340:	e1a00009 	mov	r0, r9
  563344:	e28aa001 	add	sl, sl, #1	; 0x1
  563348:	eb0e5fc5 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  56334c:	e35a0010 	cmp	sl, #16	; 0x10
  563350:	e2844040 	add	r4, r4, #64	; 0x40
  563354:	1affffc9 	bne	563280 <_Z13trimAllInOnesv+0x7c>
  563358:	e28dd02c 	add	sp, sp, #44	; 0x2c
  56335c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  563360:	e598200c 	ldr	r2, [r8, #12]
  563364:	e3520000 	cmp	r2, #0	; 0x0
  563368:	0a000021 	beq	5633f4 <_Z13trimAllInOnesv+0x1f0>
  56336c:	e59230fc 	ldr	r3, [r2, #252]
  563370:	e582b0fc 	str	fp, [r2, #252]
  563374:	e3530000 	cmp	r3, #0	; 0x0
  563378:	0a000003 	beq	56338c <_Z13trimAllInOnesv+0x188>
  56337c:	e1a00003 	mov	r0, r3
  563380:	e5933000 	ldr	r3, [r3]
  563384:	e1a0e00f 	mov	lr, pc
  563388:	e593f00c 	ldr	pc, [r3, #12]
  56338c:	e5983000 	ldr	r3, [r8]
  563390:	e1a00008 	mov	r0, r8
  563394:	e1a0e00f 	mov	lr, pc
  563398:	e593f004 	ldr	pc, [r3, #4]
  56339c:	e5942038 	ldr	r2, [r4, #56]
  5633a0:	e5943034 	ldr	r3, [r4, #52]
  5633a4:	e2455001 	sub	r5, r5, #1	; 0x1
  5633a8:	e59d0000 	ldr	r0, [sp]
  5633ac:	e5122004 	ldr	r2, [r2, #-4]
  5633b0:	e7832000 	str	r2, [r3, r0]
  5633b4:	e5961004 	ldr	r1, [r6, #4]
  5633b8:	e5962000 	ldr	r2, [r6]
  5633bc:	e58db024 	str	fp, [sp, #36]
  5633c0:	e0623001 	rsb	r3, r2, r1
  5633c4:	e1a03143 	asr	r3, r3, #2
  5633c8:	e2533001 	subs	r3, r3, #1	; 0x1
  5633cc:	20823103 	addcs	r3, r2, r3, lsl #2
  5633d0:	25863004 	strcs	r3, [r6, #4]
  5633d4:	2a000003 	bcs	5633e8 <_Z13trimAllInOnesv+0x1e4>
  5633d8:	e1a00006 	mov	r0, r6
  5633dc:	e3e02000 	mvn	r2, #0	; 0x0
  5633e0:	e59d300c 	ldr	r3, [sp, #12]
  5633e4:	eb00d08e 	bl	597624 <_ZNSt6vectorIP12AllInOneInfo13GameAllocatorIS1_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS1_S4_EEjRKS1_>
  5633e8:	e5943034 	ldr	r3, [r4, #52]
  5633ec:	e2477001 	sub	r7, r7, #1	; 0x1
  5633f0:	eaffffcb 	b	563324 <_Z13trimAllInOnesv+0x120>
  5633f4:	e59d2018 	ldr	r2, [sp, #24]
  5633f8:	e3a010a6 	mov	r1, #166	; 0xa6
  5633fc:	e59d0014 	ldr	r0, [sp, #20]
  563400:	e59d301c 	ldr	r3, [sp, #28]
  563404:	ebf837dd 	bl	371380 <__assert2@plt>
  563408:	e598200c 	ldr	r2, [r8, #12]
  56340c:	eaffffd6 	b	56336c <_Z13trimAllInOnesv+0x168>
  563410:	e59d3004 	ldr	r3, [sp, #4]
  563414:	e59d2010 	ldr	r2, [sp, #16]
  563418:	e59d1008 	ldr	r1, [sp, #8]
  56341c:	e7930002 	ldr	r0, [r3, r2]
  563420:	e0800001 	add	r0, r0, r1
  563424:	ebfffc3d 	bl	562520 <_ZN18AllInOneDefinition6DeinitEv>
  563428:	eaffffc4 	b	563340 <_Z13trimAllInOnesv+0x13c>
  56342c:	00922298 	.word	0x00922298
  563430:	000019f8 	.word	0x000019f8
  563434:	00003170 	.word	0x00003170
  563438:	007c6b5c 	.word	0x007c6b5c
  56343c:	007ec738 	.word	0x007ec738
  563440:	007c6b78 	.word	0x007c6b78

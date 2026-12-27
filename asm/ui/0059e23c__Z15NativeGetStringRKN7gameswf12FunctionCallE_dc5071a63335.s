/* _Z15NativeGetStringRKN7gameswf12FunctionCallE
 * NativeGetString(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35089
 * Address: 0x0059e23c  Size: 0x3cc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35089
 * Status: analysis listing
 */

0059e23c <_Z15NativeGetStringRKN7gameswf12FunctionCallE>:
  59e23c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  59e240:	e59f53b4 	ldr	r5, [pc, #948]	; 59e5fc <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x3c0>
  59e244:	e590200c 	ldr	r2, [r0, #12]
  59e248:	e1a06000 	mov	r6, r0
  59e24c:	e59f13ac 	ldr	r1, [pc, #940]	; 59e600 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x3c4>
  59e250:	e08f5005 	add	r5, pc, r5
  59e254:	e5900014 	ldr	r0, [r0, #20]
  59e258:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  59e25c:	e5922000 	ldr	r2, [r2]
  59e260:	e3403001 	movt	r3, #1	; 0x1
  59e264:	e7951001 	ldr	r1, [r5, r1]
  59e268:	e24dd028 	sub	sp, sp, #40	; 0x28
  59e26c:	e0800080 	add	r0, r0, r0, lsl #1
  59e270:	e591c000 	ldr	ip, [r1]
  59e274:	e7d21100 	ldrb	r1, [r2, r0, lsl #2]
  59e278:	e0820100 	add	r0, r2, r0, lsl #2
  59e27c:	e2411003 	sub	r1, r1, #3	; 0x3
  59e280:	e79ca003 	ldr	sl, [ip, r3]
  59e284:	e6ef3071 	uxtb	r3, r1
  59e288:	e3530001 	cmp	r3, #1	; 0x1
  59e28c:	9a0000bc 	bls	59e584 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x348>
  59e290:	e3a04000 	mov	r4, #0	; 0x0
  59e294:	e3e01000 	mvn	r1, #0	; 0x0
  59e298:	e28d2024 	add	r2, sp, #36	; 0x24
  59e29c:	e1a00004 	mov	r0, r4
  59e2a0:	ebfbcd8d 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  59e2a4:	e596200c 	ldr	r2, [r6, #12]
  59e2a8:	e5963014 	ldr	r3, [r6, #20]
  59e2ac:	e2433001 	sub	r3, r3, #1	; 0x1
  59e2b0:	e0833083 	add	r3, r3, r3, lsl #1
  59e2b4:	e58d0014 	str	r0, [sp, #20]
  59e2b8:	e5922000 	ldr	r2, [r2]
  59e2bc:	e0820103 	add	r0, r2, r3, lsl #2
  59e2c0:	e7d23103 	ldrb	r3, [r2, r3, lsl #2]
  59e2c4:	e2433003 	sub	r3, r3, #3	; 0x3
  59e2c8:	e6ef3073 	uxtb	r3, r3
  59e2cc:	e3530001 	cmp	r3, #1	; 0x1
  59e2d0:	9a0000b1 	bls	59e59c <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x360>
  59e2d4:	e3a04000 	mov	r4, #0	; 0x0
  59e2d8:	e3e01000 	mvn	r1, #0	; 0x0
  59e2dc:	e28d2020 	add	r2, sp, #32	; 0x20
  59e2e0:	e1a00004 	mov	r0, r4
  59e2e4:	ebfbcd7c 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  59e2e8:	e59d7014 	ldr	r7, [sp, #20]
  59e2ec:	e247300c 	sub	r3, r7, #12	; 0xc
  59e2f0:	e58d0010 	str	r0, [sp, #16]
  59e2f4:	e5932008 	ldr	r2, [r3, #8]
  59e2f8:	e3520000 	cmp	r2, #0	; 0x0
  59e2fc:	ba0000ac 	blt	59e5b4 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x378>
  59e300:	e59f12fc 	ldr	r1, [pc, #764]	; 59e604 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x3c8>
  59e304:	e7958001 	ldr	r8, [r5, r1]
  59e308:	e1530008 	cmp	r3, r8
  59e30c:	0a0000b3 	beq	59e5e0 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x3a4>
  59e310:	e3520000 	cmp	r2, #0	; 0x0
  59e314:	0a000006 	beq	59e334 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0xf8>
  59e318:	e3a01000 	mov	r1, #0	; 0x0
  59e31c:	e28d0014 	add	r0, sp, #20	; 0x14
  59e320:	e1a03001 	mov	r3, r1
  59e324:	e1a02001 	mov	r2, r1
  59e328:	ebfad714 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  59e32c:	e59d3014 	ldr	r3, [sp, #20]
  59e330:	e243300c 	sub	r3, r3, #12	; 0xc
  59e334:	e3e02000 	mvn	r2, #0	; 0x0
  59e338:	e5832008 	str	r2, [r3, #8]
  59e33c:	e59d7014 	ldr	r7, [sp, #20]
  59e340:	e247300c 	sub	r3, r7, #12	; 0xc
  59e344:	e1a01003 	mov	r1, r3
  59e348:	e5932008 	ldr	r2, [r3, #8]
  59e34c:	e3520000 	cmp	r2, #0	; 0x0
  59e350:	ba000097 	blt	59e5b4 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x378>
  59e354:	e1580001 	cmp	r8, r1
  59e358:	0a00009c 	beq	59e5d0 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x394>
  59e35c:	e3520000 	cmp	r2, #0	; 0x0
  59e360:	0a000006 	beq	59e380 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x144>
  59e364:	e3a01000 	mov	r1, #0	; 0x0
  59e368:	e28d0014 	add	r0, sp, #20	; 0x14
  59e36c:	e1a03001 	mov	r3, r1
  59e370:	e1a02001 	mov	r2, r1
  59e374:	ebfad701 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  59e378:	e59d3014 	ldr	r3, [sp, #20]
  59e37c:	e243300c 	sub	r3, r3, #12	; 0xc
  59e380:	e3e02000 	mvn	r2, #0	; 0x0
  59e384:	e5832008 	str	r2, [r3, #8]
  59e388:	e59d9014 	ldr	r9, [sp, #20]
  59e38c:	e249300c 	sub	r3, r9, #12	; 0xc
  59e390:	e519400c 	ldr	r4, [r9, #-12]
  59e394:	e5932008 	ldr	r2, [r3, #8]
  59e398:	e0894004 	add	r4, r9, r4
  59e39c:	e3520000 	cmp	r2, #0	; 0x0
  59e3a0:	ba00000d 	blt	59e3dc <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x1a0>
  59e3a4:	e1530008 	cmp	r3, r8
  59e3a8:	0a00000b 	beq	59e3dc <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x1a0>
  59e3ac:	e3520000 	cmp	r2, #0	; 0x0
  59e3b0:	0a000006 	beq	59e3d0 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x194>
  59e3b4:	e3a01000 	mov	r1, #0	; 0x0
  59e3b8:	e28d0014 	add	r0, sp, #20	; 0x14
  59e3bc:	e1a03001 	mov	r3, r1
  59e3c0:	e1a02001 	mov	r2, r1
  59e3c4:	ebfad6ed 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  59e3c8:	e59d3014 	ldr	r3, [sp, #20]
  59e3cc:	e243300c 	sub	r3, r3, #12	; 0xc
  59e3d0:	e3e02000 	mvn	r2, #0	; 0x0
  59e3d4:	e5832008 	str	r2, [r3, #8]
  59e3d8:	e59d9014 	ldr	r9, [sp, #20]
  59e3dc:	e1570004 	cmp	r7, r4
  59e3e0:	0a000004 	beq	59e3f8 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x1bc>
  59e3e4:	e0d700d1 	ldrsb	r0, [r7], #1
  59e3e8:	ebf749e9 	bl	370b94 <_ZN3glf11GlobalsBaseD1Ev-0x9b4>
  59e3ec:	e1570004 	cmp	r7, r4
  59e3f0:	e4c90001 	strb	r0, [r9], #1
  59e3f4:	1afffffa 	bne	59e3e4 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x1a8>
  59e3f8:	e59d7010 	ldr	r7, [sp, #16]
  59e3fc:	e247200c 	sub	r2, r7, #12	; 0xc
  59e400:	e5923008 	ldr	r3, [r2, #8]
  59e404:	e3530000 	cmp	r3, #0	; 0x0
  59e408:	ba000059 	blt	59e574 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x338>
  59e40c:	e59f11f0 	ldr	r1, [pc, #496]	; 59e604 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x3c8>
  59e410:	e7955001 	ldr	r5, [r5, r1]
  59e414:	e1520005 	cmp	r2, r5
  59e418:	0a000069 	beq	59e5c4 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x388>
  59e41c:	e3530000 	cmp	r3, #0	; 0x0
  59e420:	0a000006 	beq	59e440 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x204>
  59e424:	e3a01000 	mov	r1, #0	; 0x0
  59e428:	e28d0010 	add	r0, sp, #16	; 0x10
  59e42c:	e1a02001 	mov	r2, r1
  59e430:	e1a03001 	mov	r3, r1
  59e434:	ebfad6d1 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  59e438:	e59d2010 	ldr	r2, [sp, #16]
  59e43c:	e242200c 	sub	r2, r2, #12	; 0xc
  59e440:	e3e03000 	mvn	r3, #0	; 0x0
  59e444:	e5823008 	str	r3, [r2, #8]
  59e448:	e59d7010 	ldr	r7, [sp, #16]
  59e44c:	e247200c 	sub	r2, r7, #12	; 0xc
  59e450:	e1a01002 	mov	r1, r2
  59e454:	e5923008 	ldr	r3, [r2, #8]
  59e458:	e3530000 	cmp	r3, #0	; 0x0
  59e45c:	ba000044 	blt	59e574 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x338>
  59e460:	e1550001 	cmp	r5, r1
  59e464:	0a000060 	beq	59e5ec <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x3b0>
  59e468:	e3530000 	cmp	r3, #0	; 0x0
  59e46c:	0a000006 	beq	59e48c <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x250>
  59e470:	e3a01000 	mov	r1, #0	; 0x0
  59e474:	e28d0010 	add	r0, sp, #16	; 0x10
  59e478:	e1a02001 	mov	r2, r1
  59e47c:	e1a03001 	mov	r3, r1
  59e480:	ebfad6be 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  59e484:	e59d2010 	ldr	r2, [sp, #16]
  59e488:	e242200c 	sub	r2, r2, #12	; 0xc
  59e48c:	e3e03000 	mvn	r3, #0	; 0x0
  59e490:	e5823008 	str	r3, [r2, #8]
  59e494:	e59d8010 	ldr	r8, [sp, #16]
  59e498:	e248200c 	sub	r2, r8, #12	; 0xc
  59e49c:	e518400c 	ldr	r4, [r8, #-12]
  59e4a0:	e5923008 	ldr	r3, [r2, #8]
  59e4a4:	e0884004 	add	r4, r8, r4
  59e4a8:	e3530000 	cmp	r3, #0	; 0x0
  59e4ac:	ba00000d 	blt	59e4e8 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x2ac>
  59e4b0:	e1520005 	cmp	r2, r5
  59e4b4:	0a00000b 	beq	59e4e8 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x2ac>
  59e4b8:	e3530000 	cmp	r3, #0	; 0x0
  59e4bc:	0a000006 	beq	59e4dc <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x2a0>
  59e4c0:	e3a01000 	mov	r1, #0	; 0x0
  59e4c4:	e28d0010 	add	r0, sp, #16	; 0x10
  59e4c8:	e1a02001 	mov	r2, r1
  59e4cc:	e1a03001 	mov	r3, r1
  59e4d0:	ebfad6aa 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  59e4d4:	e59d2010 	ldr	r2, [sp, #16]
  59e4d8:	e242200c 	sub	r2, r2, #12	; 0xc
  59e4dc:	e3e03000 	mvn	r3, #0	; 0x0
  59e4e0:	e5823008 	str	r3, [r2, #8]
  59e4e4:	e59d8010 	ldr	r8, [sp, #16]
  59e4e8:	e1570004 	cmp	r7, r4
  59e4ec:	0a000005 	beq	59e508 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x2cc>
  59e4f0:	e0d700d1 	ldrsb	r0, [r7], #1
  59e4f4:	ebf749a6 	bl	370b94 <_ZN3glf11GlobalsBaseD1Ev-0x9b4>
  59e4f8:	e1570004 	cmp	r7, r4
  59e4fc:	e4c80001 	strb	r0, [r8], #1
  59e500:	1afffffa 	bne	59e4f0 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x2b4>
  59e504:	e59d8010 	ldr	r8, [sp, #16]
  59e508:	e1a02008 	mov	r2, r8
  59e50c:	e59d1014 	ldr	r1, [sp, #20]
  59e510:	e1a0000a 	mov	r0, sl
  59e514:	e5965000 	ldr	r5, [r6]
  59e518:	ebfe1496 	bl	523778 <_ZNK13StringManager9getStringEPKcS1_>
  59e51c:	e28d4004 	add	r4, sp, #4	; 0x4
  59e520:	e3a03000 	mov	r3, #0	; 0x0
  59e524:	e5cd3005 	strb	r3, [sp, #5]
  59e528:	e5cd3004 	strb	r3, [sp, #4]
  59e52c:	e1a01000 	mov	r1, r0
  59e530:	e1a00004 	mov	r0, r4
  59e534:	eb11eb5c 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59e538:	e1a01004 	mov	r1, r4
  59e53c:	e1a00005 	mov	r0, r5
  59e540:	eb11e805 	bl	a1855c <_ZN7gameswf7ASValueaSERKS0_>
  59e544:	e1a00004 	mov	r0, r4
  59e548:	eb11e8de 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59e54c:	e59d0010 	ldr	r0, [sp, #16]
  59e550:	e28d101c 	add	r1, sp, #28	; 0x1c
  59e554:	e240000c 	sub	r0, r0, #12	; 0xc
  59e558:	ebf99ac0 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59e55c:	e59d0014 	ldr	r0, [sp, #20]
  59e560:	e28d1018 	add	r1, sp, #24	; 0x18
  59e564:	e240000c 	sub	r0, r0, #12	; 0xc
  59e568:	ebf99abc 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59e56c:	e28dd028 	add	sp, sp, #40	; 0x28
  59e570:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  59e574:	e5924000 	ldr	r4, [r2]
  59e578:	e1a08007 	mov	r8, r7
  59e57c:	e0874004 	add	r4, r7, r4
  59e580:	eaffffd8 	b	59e4e8 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x2ac>
  59e584:	eb11e5e2 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59e588:	e2504000 	subs	r4, r0, #0	; 0x0
  59e58c:	0affff3f 	beq	59e290 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x54>
  59e590:	ebf747f3 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  59e594:	e0841000 	add	r1, r4, r0
  59e598:	eaffff3e 	b	59e298 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x5c>
  59e59c:	eb11e5dc 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59e5a0:	e2504000 	subs	r4, r0, #0	; 0x0
  59e5a4:	0affff4a 	beq	59e2d4 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x98>
  59e5a8:	ebf747ed 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  59e5ac:	e0841000 	add	r1, r4, r0
  59e5b0:	eaffff49 	b	59e2dc <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0xa0>
  59e5b4:	e5934000 	ldr	r4, [r3]
  59e5b8:	e1a09007 	mov	r9, r7
  59e5bc:	e0874004 	add	r4, r7, r4
  59e5c0:	eaffff85 	b	59e3dc <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x1a0>
  59e5c4:	e1a02005 	mov	r2, r5
  59e5c8:	e1a01005 	mov	r1, r5
  59e5cc:	eaffffa3 	b	59e460 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x224>
  59e5d0:	e5934000 	ldr	r4, [r3]
  59e5d4:	e1a09007 	mov	r9, r7
  59e5d8:	e0874004 	add	r4, r7, r4
  59e5dc:	eaffff70 	b	59e3a4 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x168>
  59e5e0:	e1a03008 	mov	r3, r8
  59e5e4:	e1a01008 	mov	r1, r8
  59e5e8:	eaffff59 	b	59e354 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x118>
  59e5ec:	e5924000 	ldr	r4, [r2]
  59e5f0:	e1a08007 	mov	r8, r7
  59e5f4:	e0874004 	add	r4, r7, r4
  59e5f8:	eaffffac 	b	59e4b0 <_Z15NativeGetStringRKN7gameswf12FunctionCallE+0x274>
  59e5fc:	008e7254 	.word	0x008e7254
  59e600:	000047e0 	.word	0x000047e0
  59e604:	000041b8 	.word	0x000041b8

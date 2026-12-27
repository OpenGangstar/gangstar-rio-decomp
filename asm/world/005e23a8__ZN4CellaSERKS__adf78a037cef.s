/* _ZN4CellaSERKS_
 * Cell::operator=(Cell const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15162
 * Address: 0x005e23a8  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Cell
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15162
 * Status: analysis listing
 */

005e23a8 <_ZN4CellaSERKS_>:
  5e23a8:	e1500001 	cmp	r0, r1
  5e23ac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5e23b0:	e1a05001 	mov	r5, r1
  5e23b4:	e1a04000 	mov	r4, r0
  5e23b8:	0a000021 	beq	5e2444 <_ZN4CellaSERKS_+0x9c>
  5e23bc:	e8910180 	ldm	r1, {r7, r8}
  5e23c0:	e5902008 	ldr	r2, [r0, #8]
  5e23c4:	e5903000 	ldr	r3, [r0]
  5e23c8:	e0676008 	rsb	r6, r7, r8
  5e23cc:	e0633002 	rsb	r3, r3, r2
  5e23d0:	e1a06146 	asr	r6, r6, #2
  5e23d4:	e1560143 	cmp	r6, r3, asr #2
  5e23d8:	9a00001b 	bls	5e244c <_ZN4CellaSERKS_+0xa4>
  5e23dc:	e3560000 	cmp	r6, #0	; 0x0
  5e23e0:	01a05006 	moveq	r5, r6
  5e23e4:	1a000021 	bne	5e2470 <_ZN4CellaSERKS_+0xc8>
  5e23e8:	e1580007 	cmp	r8, r7
  5e23ec:	0a00000b 	beq	5e2420 <_ZN4CellaSERKS_+0x78>
  5e23f0:	e2872004 	add	r2, r7, #4	; 0x4
  5e23f4:	e3a03000 	mov	r3, #0	; 0x0
  5e23f8:	e0628008 	rsb	r8, r2, r8
  5e23fc:	e3c88003 	bic	r8, r8, #3	; 0x3
  5e2400:	e2888004 	add	r8, r8, #4	; 0x4
  5e2404:	e0852003 	add	r2, r5, r3
  5e2408:	e3520000 	cmp	r2, #0	; 0x0
  5e240c:	17972003 	ldrne	r2, [r7, r3]
  5e2410:	17852003 	strne	r2, [r5, r3]
  5e2414:	e2833004 	add	r3, r3, #4	; 0x4
  5e2418:	e1530008 	cmp	r3, r8
  5e241c:	1afffff8 	bne	5e2404 <_ZN4CellaSERKS_+0x5c>
  5e2420:	e5940000 	ldr	r0, [r4]
  5e2424:	e3500000 	cmp	r0, #0	; 0x0
  5e2428:	0a000001 	beq	5e2434 <_ZN4CellaSERKS_+0x8c>
  5e242c:	e3a01000 	mov	r1, #0	; 0x0
  5e2430:	ebf6a7d2 	bl	38c380 <_Z10CustomFreePvi>
  5e2434:	e0856006 	add	r6, r5, r6
  5e2438:	e5845000 	str	r5, [r4]
  5e243c:	e5846008 	str	r6, [r4, #8]
  5e2440:	e5846004 	str	r6, [r4, #4]
  5e2444:	e1a00004 	mov	r0, r4
  5e2448:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5e244c:	ebfaaa6c 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  5e2450:	e1500006 	cmp	r0, r6
  5e2454:	3a00000a 	bcc	5e2484 <_ZN4CellaSERKS_+0xdc>
  5e2458:	e8950003 	ldm	r5, {r0, r1}
  5e245c:	e5942000 	ldr	r2, [r4]
  5e2460:	eb000130 	bl	5e2928 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_>
  5e2464:	e5943000 	ldr	r3, [r4]
  5e2468:	e0836106 	add	r6, r3, r6, lsl #2
  5e246c:	eafffff3 	b	5e2440 <_ZN4CellaSERKS_+0x98>
  5e2470:	e1a06106 	lsl	r6, r6, #2
  5e2474:	e1a00006 	mov	r0, r6
  5e2478:	ebf6a7ba 	bl	38c368 <_Z11CustomAllocj>
  5e247c:	e1a05000 	mov	r5, r0
  5e2480:	eaffffd8 	b	5e23e8 <_ZN4CellaSERKS_+0x40>
  5e2484:	e1a00004 	mov	r0, r4
  5e2488:	e5957000 	ldr	r7, [r5]
  5e248c:	ebfaaa5c 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  5e2490:	e5942000 	ldr	r2, [r4]
  5e2494:	e0871100 	add	r1, r7, r0, lsl #2
  5e2498:	e1a00007 	mov	r0, r7
  5e249c:	eb000121 	bl	5e2928 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIP11LevelObjectEEPT_PKS5_S8_S6_>
  5e24a0:	e1a00004 	mov	r0, r4
  5e24a4:	e5957000 	ldr	r7, [r5]
  5e24a8:	ebfaaa55 	bl	48ce04 <_ZNKSt6vectorIP11LevelObject13GameAllocatorIS1_EE4sizeEv>
  5e24ac:	e5952004 	ldr	r2, [r5, #4]
  5e24b0:	e5943004 	ldr	r3, [r4, #4]
  5e24b4:	e0870100 	add	r0, r7, r0, lsl #2
  5e24b8:	e1500002 	cmp	r0, r2
  5e24bc:	0affffe8 	beq	5e2464 <_ZN4CellaSERKS_+0xbc>
  5e24c0:	e280c004 	add	ip, r0, #4	; 0x4
  5e24c4:	e3a01000 	mov	r1, #0	; 0x0
  5e24c8:	e06c2002 	rsb	r2, ip, r2
  5e24cc:	e3c2c003 	bic	ip, r2, #3	; 0x3
  5e24d0:	e28cc004 	add	ip, ip, #4	; 0x4
  5e24d4:	e0832001 	add	r2, r3, r1
  5e24d8:	e3520000 	cmp	r2, #0	; 0x0
  5e24dc:	17902001 	ldrne	r2, [r0, r1]
  5e24e0:	17832001 	strne	r2, [r3, r1]
  5e24e4:	e2811004 	add	r1, r1, #4	; 0x4
  5e24e8:	e151000c 	cmp	r1, ip
  5e24ec:	1afffff8 	bne	5e24d4 <_ZN4CellaSERKS_+0x12c>
  5e24f0:	eaffffdb 	b	5e2464 <_ZN4CellaSERKS_+0xbc>

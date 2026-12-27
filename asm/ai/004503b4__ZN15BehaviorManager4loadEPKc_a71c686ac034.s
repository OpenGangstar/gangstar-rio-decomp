/* _ZN15BehaviorManager4loadEPKc
 * BehaviorManager::load(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16618
 * Address: 0x004503b4  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:BehaviorManager; source candidate from embedded path
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Alias symbol indices: 16618
 * Status: analysis listing
 */

004503b4 <_ZN15BehaviorManager4loadEPKc>:
  4503b4:	e59f313c 	ldr	r3, [pc, #316]	; 4504f8 <_ZN15BehaviorManager4loadEPKc+0x144>
  4503b8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4503bc:	e79f3003 	ldr	r3, [pc, r3]
  4503c0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4503c4:	e1a04000 	mov	r4, r0
  4503c8:	e5935000 	ldr	r5, [r3]
  4503cc:	e1a00005 	mov	r0, r5
  4503d0:	e5953000 	ldr	r3, [r5]
  4503d4:	e1a0e00f 	mov	lr, pc
  4503d8:	e593f01c 	ldr	pc, [r3, #28]
  4503dc:	e3a03000 	mov	r3, #0	; 0x0
  4503e0:	e1a01004 	mov	r1, r4
  4503e4:	e3a02004 	mov	r2, #4	; 0x4
  4503e8:	e58d0004 	str	r0, [sp, #4]
  4503ec:	e590c000 	ldr	ip, [r0]
  4503f0:	e1a0e00f 	mov	lr, pc
  4503f4:	e59cf014 	ldr	pc, [ip, #20]
  4503f8:	e3a03001 	mov	r3, #1	; 0x1
  4503fc:	e3530000 	cmp	r3, #0	; 0x0
  450400:	e58d3000 	str	r3, [sp]
  450404:	1a00000f 	bne	450448 <_ZN15BehaviorManager4loadEPKc+0x94>
  450408:	e0843003 	add	r3, r4, r3
  45040c:	e2842002 	add	r2, r4, #2	; 0x2
  450410:	e5d20001 	ldrb	r0, [r2, #1]
  450414:	e1530002 	cmp	r3, r2
  450418:	e5531001 	ldrb	r1, [r3, #-1]
  45041c:	e0201001 	eor	r1, r0, r1
  450420:	e5431001 	strb	r1, [r3, #-1]
  450424:	e5d20001 	ldrb	r0, [r2, #1]
  450428:	e0211000 	eor	r1, r1, r0
  45042c:	e5c21001 	strb	r1, [r2, #1]
  450430:	e5530001 	ldrb	r0, [r3, #-1]
  450434:	e2422001 	sub	r2, r2, #1	; 0x1
  450438:	e0211000 	eor	r1, r1, r0
  45043c:	e5431001 	strb	r1, [r3, #-1]
  450440:	e2833001 	add	r3, r3, #1	; 0x1
  450444:	3afffff1 	bcc	450410 <_ZN15BehaviorManager4loadEPKc+0x5c>
  450448:	e5940000 	ldr	r0, [r4]
  45044c:	e3500000 	cmp	r0, #0	; 0x0
  450450:	1a000007 	bne	450474 <_ZN15BehaviorManager4loadEPKc+0xc0>
  450454:	e1a00005 	mov	r0, r5
  450458:	e5953000 	ldr	r3, [r5]
  45045c:	e28d1004 	add	r1, sp, #4	; 0x4
  450460:	e1a0e00f 	mov	lr, pc
  450464:	e593f014 	ldr	pc, [r3, #20]
  450468:	e3a00001 	mov	r0, #1	; 0x1
  45046c:	e28dd00c 	add	sp, sp, #12	; 0xc
  450470:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  450474:	e59f1080 	ldr	r1, [pc, #128]	; 4504fc <_ZN15BehaviorManager4loadEPKc+0x148>
  450478:	e3a03002 	mov	r3, #2	; 0x2
  45047c:	e1a00100 	lsl	r0, r0, #2
  450480:	e3a02045 	mov	r2, #69	; 0x45
  450484:	e08f1001 	add	r1, pc, r1
  450488:	ebfcef87 	bl	38c2ac <_Z11CustomAllocjPKcii>
  45048c:	e5943000 	ldr	r3, [r4]
  450490:	e3530000 	cmp	r3, #0	; 0x0
  450494:	e1a07000 	mov	r7, r0
  450498:	e5840004 	str	r0, [r4, #4]
  45049c:	daffffec 	ble	450454 <_ZN15BehaviorManager4loadEPKc+0xa0>
  4504a0:	e3a06000 	mov	r6, #0	; 0x0
  4504a4:	ea000000 	b	4504ac <_ZN15BehaviorManager4loadEPKc+0xf8>
  4504a8:	e5947004 	ldr	r7, [r4, #4]
  4504ac:	e1a00004 	mov	r0, r4
  4504b0:	e59d1004 	ldr	r1, [sp, #4]
  4504b4:	eb00002a 	bl	450564 <_ZN15BehaviorManager12loadBehaviorEP11IFileStream>
  4504b8:	e7870106 	str	r0, [r7, r6, lsl #2]
  4504bc:	e2866001 	add	r6, r6, #1	; 0x1
  4504c0:	e5943000 	ldr	r3, [r4]
  4504c4:	e1530006 	cmp	r3, r6
  4504c8:	cafffff6 	bgt	4504a8 <_ZN15BehaviorManager4loadEPKc+0xf4>
  4504cc:	e3530000 	cmp	r3, #0	; 0x0
  4504d0:	daffffdf 	ble	450454 <_ZN15BehaviorManager4loadEPKc+0xa0>
  4504d4:	e3a06000 	mov	r6, #0	; 0x0
  4504d8:	e5943004 	ldr	r3, [r4, #4]
  4504dc:	e7930106 	ldr	r0, [r3, r6, lsl #2]
  4504e0:	e2866001 	add	r6, r6, #1	; 0x1
  4504e4:	ebfffbc7 	bl	44f408 <_ZN8Behavior15resolveChildrenEv>
  4504e8:	e5943000 	ldr	r3, [r4]
  4504ec:	e1530006 	cmp	r3, r6
  4504f0:	cafffff8 	bgt	4504d8 <_ZN15BehaviorManager4loadEPKc+0x124>
  4504f4:	eaffffd6 	b	450454 <_ZN15BehaviorManager4loadEPKc+0xa0>
  4504f8:	00a35eb4 	.word	0x00a35eb4
  4504fc:	008e68f8 	.word	0x008e68f8

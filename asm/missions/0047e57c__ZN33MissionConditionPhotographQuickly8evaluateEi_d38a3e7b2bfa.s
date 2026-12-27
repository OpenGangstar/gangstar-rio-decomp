/* _ZN33MissionConditionPhotographQuickly8evaluateEi
 * MissionConditionPhotographQuickly::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17493
 * Address: 0x0047e57c  Size: 0x164
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionPhotographQuickly
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17493
 * Status: analysis listing
 */

0047e57c <_ZN33MissionConditionPhotographQuickly8evaluateEi>:
  47e57c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  47e580:	e5d05008 	ldrb	r5, [r0, #8]
  47e584:	e24dd00c 	sub	sp, sp, #12	; 0xc
  47e588:	e1a04000 	mov	r4, r0
  47e58c:	e3550000 	cmp	r5, #0	; 0x0
  47e590:	e1a06001 	mov	r6, r1
  47e594:	1a000004 	bne	47e5ac <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x30>
  47e598:	e590300c 	ldr	r3, [r0, #12]
  47e59c:	e593204c 	ldr	r2, [r3, #76]
  47e5a0:	e5922010 	ldr	r2, [r2, #16]
  47e5a4:	e352000a 	cmp	r2, #10	; 0xa
  47e5a8:	0a000032 	beq	47e678 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0xfc>
  47e5ac:	e5943004 	ldr	r3, [r4, #4]
  47e5b0:	e3530000 	cmp	r3, #0	; 0x0
  47e5b4:	da000004 	ble	47e5cc <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x50>
  47e5b8:	e59f3118 	ldr	r3, [pc, #280]	; 47e6d8 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x15c>
  47e5bc:	e79f3003 	ldr	r3, [pc, r3]
  47e5c0:	e5d33000 	ldrb	r3, [r3]
  47e5c4:	e3530000 	cmp	r3, #0	; 0x0
  47e5c8:	0a000002 	beq	47e5d8 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x5c>
  47e5cc:	e1a00005 	mov	r0, r5
  47e5d0:	e28dd00c 	add	sp, sp, #12	; 0xc
  47e5d4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  47e5d8:	ebfc490b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47e5dc:	e5903004 	ldr	r3, [r0, #4]
  47e5e0:	e3530000 	cmp	r3, #0	; 0x0
  47e5e4:	0a00001e 	beq	47e664 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0xe8>
  47e5e8:	ebfc4907 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47e5ec:	e594c004 	ldr	ip, [r4, #4]
  47e5f0:	e3043dd3 	movw	r3, #19923	; 0x4dd3
  47e5f4:	e30be273 	movw	lr, #45683	; 0xb273
  47e5f8:	e3413062 	movt	r3, #4194	; 0x1062
  47e5fc:	e344e5e7 	movt	lr, #17895	; 0x45e7
  47e600:	e1a02fcc 	asr	r2, ip, #31
  47e604:	e3088889 	movw	r8, #34953	; 0x8889
  47e608:	e0c31c93 	smull	r1, r3, r3, ip
  47e60c:	e3488888 	movt	r8, #34952	; 0x8888
  47e610:	e0ce7c9e 	smull	r7, lr, lr, ip
  47e614:	e3a07ffa 	mov	r7, #1000	; 0x3e8
  47e618:	e3065667 	movw	r5, #26215	; 0x6667
  47e61c:	e3a01001 	mov	r1, #1	; 0x1
  47e620:	e0623343 	rsb	r3, r2, r3, asr #6
  47e624:	e3465666 	movt	r5, #26214	; 0x6666
  47e628:	e06cc397 	mls	ip, r7, r3, ip
  47e62c:	e062274e 	rsb	r2, r2, lr, asr #14
  47e630:	e0c8a398 	smull	sl, r8, r8, r3
  47e634:	e1a07fc3 	asr	r7, r3, #31
  47e638:	e0888003 	add	r8, r8, r3
  47e63c:	e1a0efcc 	asr	lr, ip, #31
  47e640:	e0ccac95 	smull	sl, ip, r5, ip
  47e644:	e06752c8 	rsb	r5, r7, r8, asr #5
  47e648:	e1a07305 	lsl	r7, r5, #6
  47e64c:	e0475105 	sub	r5, r7, r5, lsl #2
  47e650:	e0653003 	rsb	r3, r5, r3
  47e654:	e06ec14c 	rsb	ip, lr, ip, asr #2
  47e658:	e5900004 	ldr	r0, [r0, #4]
  47e65c:	e58dc000 	str	ip, [sp]
  47e660:	eb04fb5a 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47e664:	e5943004 	ldr	r3, [r4, #4]
  47e668:	e3a05001 	mov	r5, #1	; 0x1
  47e66c:	e0666003 	rsb	r6, r6, r3
  47e670:	e5846004 	str	r6, [r4, #4]
  47e674:	eaffffd4 	b	47e5cc <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x50>
  47e678:	e5933b0c 	ldr	r3, [r3, #2828]
  47e67c:	e3130801 	tst	r3, #65536	; 0x10000
  47e680:	0affffc9 	beq	47e5ac <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x30>
  47e684:	e59f3050 	ldr	r3, [pc, #80]	; 47e6dc <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x160>
  47e688:	e3a06001 	mov	r6, #1	; 0x1
  47e68c:	e5c06008 	strb	r6, [r0, #8]
  47e690:	e79f3003 	ldr	r3, [pc, r3]
  47e694:	e5930000 	ldr	r0, [r3]
  47e698:	eb00dd3c 	bl	4b5b90 <_ZN6Player17clearPhotoTargetsEv>
  47e69c:	ebfc48da 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47e6a0:	e5903004 	ldr	r3, [r0, #4]
  47e6a4:	e3530000 	cmp	r3, #0	; 0x0
  47e6a8:	0a000006 	beq	47e6c8 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x14c>
  47e6ac:	ebfc48d6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  47e6b0:	e1a02005 	mov	r2, r5
  47e6b4:	e1a01006 	mov	r1, r6
  47e6b8:	e1a03005 	mov	r3, r5
  47e6bc:	e5900004 	ldr	r0, [r0, #4]
  47e6c0:	e58d5000 	str	r5, [sp]
  47e6c4:	eb04fb41 	bl	5bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>
  47e6c8:	e3a03000 	mov	r3, #0	; 0x0
  47e6cc:	e5d45008 	ldrb	r5, [r4, #8]
  47e6d0:	e5843004 	str	r3, [r4, #4]
  47e6d4:	eaffffbc 	b	47e5cc <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x50>
  47e6d8:	00a07d38 	.word	0x00a07d38
  47e6dc:	00a0a55c 	.word	0x00a0a55c

/* _ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti
 * GameObjectManager::addListener(LevelObjectListener*, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24042
 * Address: 0x005df5a4  Size: 0x1c0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 24042
 * Status: analysis listing
 */

005df5a4 <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti>:
  5df5a4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5df5a8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5df5ac:	e1a04003 	mov	r4, r3
  5df5b0:	e1a05000 	mov	r5, r0
  5df5b4:	e1a07001 	mov	r7, r1
  5df5b8:	e1a08002 	mov	r8, r2
  5df5bc:	eb000068 	bl	5df764 <_ZN17GameObjectManager12findListenerEPK19LevelObjectListenerPK11LevelObject>
  5df5c0:	e3500000 	cmp	r0, #0	; 0x0
  5df5c4:	0a000004 	beq	5df5dc <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0x38>
  5df5c8:	e5903008 	ldr	r3, [r0, #8]
  5df5cc:	e1834004 	orr	r4, r3, r4
  5df5d0:	e5804008 	str	r4, [r0, #8]
  5df5d4:	e28dd00c 	add	sp, sp, #12	; 0xc
  5df5d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5df5dc:	e5956044 	ldr	r6, [r5, #68]
  5df5e0:	e595a048 	ldr	sl, [r5, #72]
  5df5e4:	e156000a 	cmp	r6, sl
  5df5e8:	0a000007 	beq	5df60c <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0x68>
  5df5ec:	e3560000 	cmp	r6, #0	; 0x0
  5df5f0:	15867000 	strne	r7, [r6]
  5df5f4:	15864008 	strne	r4, [r6, #8]
  5df5f8:	15868004 	strne	r8, [r6, #4]
  5df5fc:	15956044 	ldrne	r6, [r5, #68]
  5df600:	e286600c 	add	r6, r6, #12	; 0xc
  5df604:	e5856044 	str	r6, [r5, #68]
  5df608:	eafffff1 	b	5df5d4 <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0x30>
  5df60c:	e59f214c 	ldr	r2, [pc, #332]	; 5df760 <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0x1bc>
  5df610:	e2850040 	add	r0, r5, #64	; 0x40
  5df614:	e3a01001 	mov	r1, #1	; 0x1
  5df618:	e08f2002 	add	r2, pc, r2
  5df61c:	eb0008ac 	bl	5e18d4 <_ZNKSt6vectorIN17GameObjectManager23LevelObjectListenerInfoE13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  5df620:	e5953040 	ldr	r3, [r5, #64]
  5df624:	e0633006 	rsb	r3, r3, r6
  5df628:	e1a03143 	asr	r3, r3, #2
  5df62c:	e0832103 	add	r2, r3, r3, lsl #2
  5df630:	e0822202 	add	r2, r2, r2, lsl #4
  5df634:	e0822402 	add	r2, r2, r2, lsl #8
  5df638:	e0822802 	add	r2, r2, r2, lsl #16
  5df63c:	e0832082 	add	r2, r3, r2, lsl #1
  5df640:	e2509000 	subs	r9, r0, #0	; 0x0
  5df644:	01a0b009 	moveq	fp, r9
  5df648:	1a00003d 	bne	5df744 <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0x1a0>
  5df64c:	e0822082 	add	r2, r2, r2, lsl #1
  5df650:	e09b3102 	adds	r3, fp, r2, lsl #2
  5df654:	15838004 	strne	r8, [r3, #4]
  5df658:	15834008 	strne	r4, [r3, #8]
  5df65c:	178b7102 	strne	r7, [fp, r2, lsl #2]
  5df660:	e595c040 	ldr	ip, [r5, #64]
  5df664:	e156000c 	cmp	r6, ip
  5df668:	01a0300b 	moveq	r3, fp
  5df66c:	0a000012 	beq	5df6bc <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0x118>
  5df670:	e28c100c 	add	r1, ip, #12	; 0xc
  5df674:	e30a2aab 	movw	r2, #43691	; 0xaaab
  5df678:	e061100a 	rsb	r1, r1, sl
  5df67c:	e3422aaa 	movt	r2, #10922	; 0x2aaa
  5df680:	e3a03000 	mov	r3, #0	; 0x0
  5df684:	e1a01121 	lsr	r1, r1, #2
  5df688:	e0020192 	mul	r2, r2, r1
  5df68c:	e3c27103 	bic	r7, r2, #-1073741824	; 0xc0000000
  5df690:	e2877001 	add	r7, r7, #1	; 0x1
  5df694:	e0877087 	add	r7, r7, r7, lsl #1
  5df698:	e1a07107 	lsl	r7, r7, #2
  5df69c:	e09b4003 	adds	r4, fp, r3
  5df6a0:	e08c2003 	add	r2, ip, r3
  5df6a4:	e283300c 	add	r3, r3, #12	; 0xc
  5df6a8:	18920007 	ldmne	r2, {r0, r1, r2}
  5df6ac:	18840007 	stmne	r4, {r0, r1, r2}
  5df6b0:	e1530007 	cmp	r3, r7
  5df6b4:	1afffff8 	bne	5df69c <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0xf8>
  5df6b8:	e08b3003 	add	r3, fp, r3
  5df6bc:	e5954044 	ldr	r4, [r5, #68]
  5df6c0:	e283700c 	add	r7, r3, #12	; 0xc
  5df6c4:	e1560004 	cmp	r6, r4
  5df6c8:	0a000012 	beq	5df718 <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0x174>
  5df6cc:	e1a0c006 	mov	ip, r6
  5df6d0:	e1a03007 	mov	r3, r7
  5df6d4:	e3530000 	cmp	r3, #0	; 0x0
  5df6d8:	189c0007 	ldmne	ip, {r0, r1, r2}
  5df6dc:	e28cc00c 	add	ip, ip, #12	; 0xc
  5df6e0:	18830007 	stmne	r3, {r0, r1, r2}
  5df6e4:	e154000c 	cmp	r4, ip
  5df6e8:	e283300c 	add	r3, r3, #12	; 0xc
  5df6ec:	1afffff8 	bne	5df6d4 <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0x130>
  5df6f0:	e286200c 	add	r2, r6, #12	; 0xc
  5df6f4:	e30a3aab 	movw	r3, #43691	; 0xaaab
  5df6f8:	e0622004 	rsb	r2, r2, r4
  5df6fc:	e3423aaa 	movt	r3, #10922	; 0x2aaa
  5df700:	e1a02122 	lsr	r2, r2, #2
  5df704:	e0030293 	mul	r3, r3, r2
  5df708:	e3c33103 	bic	r3, r3, #-1073741824	; 0xc0000000
  5df70c:	e2833001 	add	r3, r3, #1	; 0x1
  5df710:	e0833083 	add	r3, r3, r3, lsl #1
  5df714:	e0877103 	add	r7, r7, r3, lsl #2
  5df718:	e5950040 	ldr	r0, [r5, #64]
  5df71c:	e3500000 	cmp	r0, #0	; 0x0
  5df720:	0a000001 	beq	5df72c <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0x188>
  5df724:	e3a01000 	mov	r1, #0	; 0x0
  5df728:	ebf6b314 	bl	38c380 <_Z10CustomFreePvi>
  5df72c:	e0899089 	add	r9, r9, r9, lsl #1
  5df730:	e585b040 	str	fp, [r5, #64]
  5df734:	e5857044 	str	r7, [r5, #68]
  5df738:	e08bb109 	add	fp, fp, r9, lsl #2
  5df73c:	e585b048 	str	fp, [r5, #72]
  5df740:	eaffffa3 	b	5df5d4 <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0x30>
  5df744:	e3a0000c 	mov	r0, #12	; 0xc
  5df748:	e58d2004 	str	r2, [sp, #4]
  5df74c:	e0000990 	mul	r0, r0, r9
  5df750:	ebf6b304 	bl	38c368 <_Z11CustomAllocj>
  5df754:	e59d2004 	ldr	r2, [sp, #4]
  5df758:	e1a0b000 	mov	fp, r0
  5df75c:	eaffffba 	b	5df64c <_ZN17GameObjectManager11addListenerEP19LevelObjectListenerP11LevelObjecti+0xa8>
  5df760:	0074a884 	.word	0x0074a884

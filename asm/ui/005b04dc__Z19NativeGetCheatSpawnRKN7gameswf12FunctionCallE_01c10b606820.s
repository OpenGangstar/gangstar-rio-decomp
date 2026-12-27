/* _Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE
 * NativeGetCheatSpawn(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12512
 * Address: 0x005b04dc  Size: 0x254
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12512
 * Status: analysis listing
 */

005b04dc <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE>:
  5b04dc:	e59f2238 	ldr	r2, [pc, #568]	; 5b071c <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x240>
  5b04e0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5b04e4:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  5b04e8:	e59f1230 	ldr	r1, [pc, #560]	; 5b0720 <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x244>
  5b04ec:	e1a04000 	mov	r4, r0
  5b04f0:	e58d2008 	str	r2, [sp, #8]
  5b04f4:	e28d8060 	add	r8, sp, #96	; 0x60
  5b04f8:	e59dc008 	ldr	ip, [sp, #8]
  5b04fc:	e08f1001 	add	r1, pc, r1
  5b0500:	e58d1004 	str	r1, [sp, #4]
  5b0504:	e5903014 	ldr	r3, [r0, #20]
  5b0508:	e791100c 	ldr	r1, [r1, ip]
  5b050c:	e590200c 	ldr	r2, [r0, #12]
  5b0510:	e0833083 	add	r3, r3, r3, lsl #1
  5b0514:	e5911000 	ldr	r1, [r1]
  5b0518:	e1a03103 	lsl	r3, r3, #2
  5b051c:	e58d1074 	str	r1, [sp, #116]
  5b0520:	e5922000 	ldr	r2, [r2]
  5b0524:	e0821003 	add	r1, r2, r3
  5b0528:	e19230d3 	ldrsb	r3, [r2, r3]
  5b052c:	e3530005 	cmp	r3, #5	; 0x5
  5b0530:	13a00000 	movne	r0, #0	; 0x0
  5b0534:	158d000c 	strne	r0, [sp, #12]
  5b0538:	05911004 	ldreq	r1, [r1, #4]
  5b053c:	e1a00004 	mov	r0, r4
  5b0540:	058d100c 	streq	r1, [sp, #12]
  5b0544:	ebffa315 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5b0548:	e3a01000 	mov	r1, #0	; 0x0
  5b054c:	e1a06000 	mov	r6, r0
  5b0550:	e3a0003c 	mov	r0, #60	; 0x3c
  5b0554:	eb0f59c1 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5b0558:	e1a01006 	mov	r1, r6
  5b055c:	e28d6034 	add	r6, sp, #52	; 0x34
  5b0560:	e1a05000 	mov	r5, r0
  5b0564:	eb10694f 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  5b0568:	e1a00004 	mov	r0, r4
  5b056c:	ebffa30b 	bl	5991a0 <_ZNK7gameswf12FunctionCall9getPlayerEv>
  5b0570:	e3a01000 	mov	r1, #0	; 0x0
  5b0574:	e1a07000 	mov	r7, r0
  5b0578:	e3a00060 	mov	r0, #96	; 0x60
  5b057c:	eb0f59b7 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  5b0580:	e1a01007 	mov	r1, r7
  5b0584:	e1a04000 	mov	r4, r0
  5b0588:	eb0f393c 	bl	97ea80 <_ZN7gameswf7ASArrayC1EPNS_6PlayerE>
  5b058c:	e5953000 	ldr	r3, [r5]
  5b0590:	e1a00008 	mov	r0, r8
  5b0594:	e59f1188 	ldr	r1, [pc, #392]	; 5b0724 <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x248>
  5b0598:	e08f1001 	add	r1, pc, r1
  5b059c:	e593701c 	ldr	r7, [r3, #28]
  5b05a0:	ebffa2e0 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5b05a4:	e59f117c 	ldr	r1, [pc, #380]	; 5b0728 <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x24c>
  5b05a8:	e1a00006 	mov	r0, r6
  5b05ac:	e3a03000 	mov	r3, #0	; 0x0
  5b05b0:	e08f1001 	add	r1, pc, r1
  5b05b4:	e5cd3035 	strb	r3, [sp, #53]
  5b05b8:	e5cd3034 	strb	r3, [sp, #52]
  5b05bc:	eb11a33a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5b05c0:	e1a01008 	mov	r1, r8
  5b05c4:	e1a02006 	mov	r2, r6
  5b05c8:	e1a00005 	mov	r0, r5
  5b05cc:	e12fff37 	blx	r7
  5b05d0:	e1a00006 	mov	r0, r6
  5b05d4:	eb11a0bb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b05d8:	e1dd36d0 	ldrsb	r3, [sp, #96]
  5b05dc:	e3730001 	cmn	r3, #1	; 0x1
  5b05e0:	0a000044 	beq	5b06f8 <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x21c>
  5b05e4:	e5953000 	ldr	r3, [r5]
  5b05e8:	e28d804c 	add	r8, sp, #76	; 0x4c
  5b05ec:	e59f1138 	ldr	r1, [pc, #312]	; 5b072c <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x250>
  5b05f0:	e1a00008 	mov	r0, r8
  5b05f4:	e08f1001 	add	r1, pc, r1
  5b05f8:	e593701c 	ldr	r7, [r3, #28]
  5b05fc:	ebffa2c9 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  5b0600:	e3540000 	cmp	r4, #0	; 0x0
  5b0604:	e3a03005 	mov	r3, #5	; 0x5
  5b0608:	e58d402c 	str	r4, [sp, #44]
  5b060c:	e5cd3028 	strb	r3, [sp, #40]
  5b0610:	e3a03000 	mov	r3, #0	; 0x0
  5b0614:	e5cd3029 	strb	r3, [sp, #41]
  5b0618:	0a000001 	beq	5b0624 <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x148>
  5b061c:	e1a00004 	mov	r0, r4
  5b0620:	eb0f659c 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5b0624:	e28d6028 	add	r6, sp, #40	; 0x28
  5b0628:	e1a01008 	mov	r1, r8
  5b062c:	e1a02006 	mov	r2, r6
  5b0630:	e1a00005 	mov	r0, r5
  5b0634:	e12fff37 	blx	r7
  5b0638:	e1a00006 	mov	r0, r6
  5b063c:	eb11a0a1 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b0640:	e1dd34dc 	ldrsb	r3, [sp, #76]
  5b0644:	e3730001 	cmn	r3, #1	; 0x1
  5b0648:	0a00002e 	beq	5b0708 <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x22c>
  5b064c:	e3a06000 	mov	r6, #0	; 0x0
  5b0650:	e28d701c 	add	r7, sp, #28	; 0x1c
  5b0654:	e28da040 	add	sl, sp, #64	; 0x40
  5b0658:	e3a0b002 	mov	fp, #2	; 0x2
  5b065c:	e1a09006 	mov	r9, r6
  5b0660:	e2878004 	add	r8, r7, #4	; 0x4
  5b0664:	ee066a90 	fmsr	s13, r6
  5b0668:	eeb87be6 	fsitod	d7, s13
  5b066c:	e5cdb01c 	strb	fp, [sp, #28]
  5b0670:	e2866001 	add	r6, r6, #1	; 0x1
  5b0674:	e5cd901d 	strb	r9, [sp, #29]
  5b0678:	ed8d7b10 	vstr	d7, [sp, #64]
  5b067c:	e89a0003 	ldm	sl, {r0, r1}
  5b0680:	e8880003 	stm	r8, {r0, r1}
  5b0684:	e1a01007 	mov	r1, r7
  5b0688:	e1a00004 	mov	r0, r4
  5b068c:	eb0f3ab7 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5b0690:	e1a00007 	mov	r0, r7
  5b0694:	eb11a08b 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b0698:	e3560018 	cmp	r6, #24	; 0x18
  5b069c:	1afffff0 	bne	5b0664 <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x188>
  5b06a0:	e1a00005 	mov	r0, r5
  5b06a4:	e28d4010 	add	r4, sp, #16	; 0x10
  5b06a8:	e3a03000 	mov	r3, #0	; 0x0
  5b06ac:	e58d5014 	str	r5, [sp, #20]
  5b06b0:	e5cd3011 	strb	r3, [sp, #17]
  5b06b4:	e3a03005 	mov	r3, #5	; 0x5
  5b06b8:	e5cd3010 	strb	r3, [sp, #16]
  5b06bc:	eb0f6575 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  5b06c0:	e1a01004 	mov	r1, r4
  5b06c4:	e59d000c 	ldr	r0, [sp, #12]
  5b06c8:	eb0f3aa8 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  5b06cc:	e1a00004 	mov	r0, r4
  5b06d0:	eb11a07c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5b06d4:	e59d2004 	ldr	r2, [sp, #4]
  5b06d8:	e59d1008 	ldr	r1, [sp, #8]
  5b06dc:	e7923001 	ldr	r3, [r2, r1]
  5b06e0:	e59d2074 	ldr	r2, [sp, #116]
  5b06e4:	e5933000 	ldr	r3, [r3]
  5b06e8:	e1520003 	cmp	r2, r3
  5b06ec:	1a000009 	bne	5b0718 <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x23c>
  5b06f0:	e28dd07c 	add	sp, sp, #124	; 0x7c
  5b06f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5b06f8:	e59d006c 	ldr	r0, [sp, #108]
  5b06fc:	e59d1068 	ldr	r1, [sp, #104]
  5b0700:	eb0f592f 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5b0704:	eaffffb6 	b	5b05e4 <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x108>
  5b0708:	e59d0058 	ldr	r0, [sp, #88]
  5b070c:	e59d1054 	ldr	r1, [sp, #84]
  5b0710:	eb0f592b 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  5b0714:	eaffffcc 	b	5b064c <_Z19NativeGetCheatSpawnRKN7gameswf12FunctionCallE+0x170>
  5b0718:	ebf700c3 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5b071c:	00004038 	.word	0x00004038
  5b0720:	008d4fa8 	.word	0x008d4fa8
  5b0724:	0079fc6c 	.word	0x0079fc6c
  5b0728:	0079fed8 	.word	0x0079fed8
  5b072c:	0079fea0 	.word	0x0079fea0

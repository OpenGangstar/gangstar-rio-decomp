/* _ZN19CharacterSFXManagerC1Ev
 * CharacterSFXManager::CharacterSFXManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34152
 * Address: 0x0053b550  Size: 0x3ec
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager; source candidate from embedded path
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Alias symbol indices: 34152
 * Status: analysis listing
 */

0053b550 <_ZN19CharacterSFXManagerC1Ev>:
  53b550:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  53b554:	ed2d8b02 	vstmdb	sp!, {d8}
  53b558:	e59fa3bc 	ldr	sl, [pc, #956]	; 53b91c <_ZN19CharacterSFXManagerC1Ev+0x3cc>
  53b55c:	e59f13bc 	ldr	r1, [pc, #956]	; 53b920 <_ZN19CharacterSFXManagerC1Ev+0x3d0>
  53b560:	e24ddd22 	sub	sp, sp, #2176	; 0x880
  53b564:	e24dd004 	sub	sp, sp, #4	; 0x4
  53b568:	e08fa00a 	add	sl, pc, sl
  53b56c:	e28d3e46 	add	r3, sp, #1120	; 0x460
  53b570:	e28d6030 	add	r6, sp, #48	; 0x30
  53b574:	e2433004 	sub	r3, r3, #4	; 0x4
  53b578:	e58d3008 	str	r3, [sp, #8]
  53b57c:	e79a3001 	ldr	r3, [sl, r1]
  53b580:	e1a05000 	mov	r5, r0
  53b584:	e58d1010 	str	r1, [sp, #16]
  53b588:	e3a02001 	mov	r2, #1	; 0x1
  53b58c:	e59f1390 	ldr	r1, [pc, #912]	; 53b924 <_ZN19CharacterSFXManagerC1Ev+0x3d4>
  53b590:	e2466004 	sub	r6, r6, #4	; 0x4
  53b594:	e5933000 	ldr	r3, [r3]
  53b598:	e08f1001 	add	r1, pc, r1
  53b59c:	e59d0008 	ldr	r0, [sp, #8]
  53b5a0:	e59f7380 	ldr	r7, [pc, #896]	; 53b928 <_ZN19CharacterSFXManagerC1Ev+0x3d8>
  53b5a4:	e58d387c 	str	r3, [sp, #2172]
  53b5a8:	ebffeb22 	bl	536238 <_ZN9ResStreamC1EPKci>
  53b5ac:	e59d1008 	ldr	r1, [sp, #8]
  53b5b0:	e3a02000 	mov	r2, #0	; 0x0
  53b5b4:	e1a00006 	mov	r0, r6
  53b5b8:	e08f7007 	add	r7, pc, r7
  53b5bc:	ebffe72a 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  53b5c0:	e1a00006 	mov	r0, r6
  53b5c4:	ebffe787 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b5c8:	e3a03002 	mov	r3, #2	; 0x2
  53b5cc:	e1a01007 	mov	r1, r7
  53b5d0:	e3a02021 	mov	r2, #33	; 0x21
  53b5d4:	e5850000 	str	r0, [r5]
  53b5d8:	e1a00100 	lsl	r0, r0, #2
  53b5dc:	ebf94332 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53b5e0:	e5953000 	ldr	r3, [r5]
  53b5e4:	e3530000 	cmp	r3, #0	; 0x0
  53b5e8:	e5850004 	str	r0, [r5, #4]
  53b5ec:	da000010 	ble	53b634 <_ZN19CharacterSFXManagerC1Ev+0xe4>
  53b5f0:	e3a04000 	mov	r4, #0	; 0x0
  53b5f4:	e3a03001 	mov	r3, #1	; 0x1
  53b5f8:	e3a02029 	mov	r2, #41	; 0x29
  53b5fc:	e1a01007 	mov	r1, r7
  53b600:	e3a00f5e 	mov	r0, #376	; 0x178
  53b604:	ebf94328 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53b608:	e1a08000 	mov	r8, r0
  53b60c:	ebfffe6e 	bl	53afcc <_ZN7Structs16CharacterSoundFXC1Ev>
  53b610:	e1a00008 	mov	r0, r8
  53b614:	e1a01006 	mov	r1, r6
  53b618:	ebfffd1c 	bl	53aa90 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream>
  53b61c:	e5953004 	ldr	r3, [r5, #4]
  53b620:	e7838104 	str	r8, [r3, r4, lsl #2]
  53b624:	e2844001 	add	r4, r4, #1	; 0x1
  53b628:	e5953000 	ldr	r3, [r5]
  53b62c:	e1530004 	cmp	r3, r4
  53b630:	caffffef 	bgt	53b5f4 <_ZN19CharacterSFXManagerC1Ev+0xa4>
  53b634:	e59f82f0 	ldr	r8, [pc, #752]	; 53b92c <_ZN19CharacterSFXManagerC1Ev+0x3dc>
  53b638:	e1a00006 	mov	r0, r6
  53b63c:	ebffe769 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b640:	e3a02097 	mov	r2, #151	; 0x97
  53b644:	e08f8008 	add	r8, pc, r8
  53b648:	e3a03001 	mov	r3, #1	; 0x1
  53b64c:	e1a01008 	mov	r1, r8
  53b650:	e3a00008 	mov	r0, #8	; 0x8
  53b654:	ebf94314 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53b658:	e59f32d0 	ldr	r3, [pc, #720]	; 53b930 <_ZN19CharacterSFXManagerC1Ev+0x3e0>
  53b65c:	e79a3003 	ldr	r3, [sl, r3]
  53b660:	e283300c 	add	r3, r3, #12	; 0xc
  53b664:	e1a04000 	mov	r4, r0
  53b668:	e1a01000 	mov	r1, r0
  53b66c:	e1a00006 	mov	r0, r6
  53b670:	e5843004 	str	r3, [r4, #4]
  53b674:	e5843000 	str	r3, [r4]
  53b678:	ebffe7f5 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53b67c:	e2841004 	add	r1, r4, #4	; 0x4
  53b680:	e1a00006 	mov	r0, r6
  53b684:	ebffe7f2 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  53b688:	e5854008 	str	r4, [r5, #8]
  53b68c:	e1a00006 	mov	r0, r6
  53b690:	e28d4020 	add	r4, sp, #32	; 0x20
  53b694:	ebffeb4a 	bl	5363c4 <_ZN6Stream5CloseEv>
  53b698:	e59d0008 	ldr	r0, [sp, #8]
  53b69c:	ebffdc26 	bl	53273c <_ZN12BufferStream5CloseEv>
  53b6a0:	e28d3040 	add	r3, sp, #64	; 0x40
  53b6a4:	e59f1288 	ldr	r1, [pc, #648]	; 53b934 <_ZN19CharacterSFXManagerC1Ev+0x3e4>
  53b6a8:	e2433004 	sub	r3, r3, #4	; 0x4
  53b6ac:	e1a00003 	mov	r0, r3
  53b6b0:	e3a02001 	mov	r2, #1	; 0x1
  53b6b4:	e08f1001 	add	r1, pc, r1
  53b6b8:	e2444004 	sub	r4, r4, #4	; 0x4
  53b6bc:	e58d300c 	str	r3, [sp, #12]
  53b6c0:	ebffeadc 	bl	536238 <_ZN9ResStreamC1EPKci>
  53b6c4:	e59d100c 	ldr	r1, [sp, #12]
  53b6c8:	e3a02000 	mov	r2, #0	; 0x0
  53b6cc:	e1a00004 	mov	r0, r4
  53b6d0:	ebffe6e5 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  53b6d4:	e1a00004 	mov	r0, r4
  53b6d8:	ebffe742 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b6dc:	e3a03002 	mov	r3, #2	; 0x2
  53b6e0:	e1a01008 	mov	r1, r8
  53b6e4:	e3a020a5 	mov	r2, #165	; 0xa5
  53b6e8:	e585000c 	str	r0, [r5, #12]
  53b6ec:	e1a00100 	lsl	r0, r0, #2
  53b6f0:	ebf942ed 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53b6f4:	e595300c 	ldr	r3, [r5, #12]
  53b6f8:	e3530000 	cmp	r3, #0	; 0x0
  53b6fc:	e5850010 	str	r0, [r5, #16]
  53b700:	da00006b 	ble	53b8b4 <_ZN19CharacterSFXManagerC1Ev+0x364>
  53b704:	e3a07000 	mov	r7, #0	; 0x0
  53b708:	ed9f8a82 	flds	s16, [pc, #520]
  53b70c:	e1a06007 	mov	r6, r7
  53b710:	e58da014 	str	sl, [sp, #20]
  53b714:	e58d8004 	str	r8, [sp, #4]
  53b718:	e3a020a8 	mov	r2, #168	; 0xa8
  53b71c:	e3a03001 	mov	r3, #1	; 0x1
  53b720:	e59d1004 	ldr	r1, [sp, #4]
  53b724:	e3a00018 	mov	r0, #24	; 0x18
  53b728:	ebf942df 	bl	38c2ac <_Z11CustomAllocjPKcii>
  53b72c:	e1a09000 	mov	r9, r0
  53b730:	e1a00004 	mov	r0, r4
  53b734:	e5896000 	str	r6, [r9]
  53b738:	e5896004 	str	r6, [r9, #4]
  53b73c:	e5896008 	str	r6, [r9, #8]
  53b740:	e589600c 	str	r6, [r9, #12]
  53b744:	e5896010 	str	r6, [r9, #16]
  53b748:	e5896014 	str	r6, [r9, #20]
  53b74c:	ebffe725 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b750:	e1a01000 	mov	r1, r0
  53b754:	e1a00009 	mov	r0, r9
  53b758:	eb004be8 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53b75c:	e5993000 	ldr	r3, [r9]
  53b760:	e5992004 	ldr	r2, [r9, #4]
  53b764:	e0632002 	rsb	r2, r3, r2
  53b768:	e1b02122 	lsrs	r2, r2, #2
  53b76c:	0a000012 	beq	53b7bc <_ZN19CharacterSFXManagerC1Ev+0x26c>
  53b770:	e1a08007 	mov	r8, r7
  53b774:	e1a0a005 	mov	sl, r5
  53b778:	e1a07004 	mov	r7, r4
  53b77c:	e1a0b006 	mov	fp, r6
  53b780:	e1a05006 	mov	r5, r6
  53b784:	e1a04003 	mov	r4, r3
  53b788:	e1a00007 	mov	r0, r7
  53b78c:	e28bb001 	add	fp, fp, #1	; 0x1
  53b790:	ebffe714 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b794:	e7840105 	str	r0, [r4, r5, lsl #2]
  53b798:	e1a0500b 	mov	r5, fp
  53b79c:	e5994000 	ldr	r4, [r9]
  53b7a0:	e5993004 	ldr	r3, [r9, #4]
  53b7a4:	e0643003 	rsb	r3, r4, r3
  53b7a8:	e15b0143 	cmp	fp, r3, asr #2
  53b7ac:	3afffff5 	bcc	53b788 <_ZN19CharacterSFXManagerC1Ev+0x238>
  53b7b0:	e1a04007 	mov	r4, r7
  53b7b4:	e1a0500a 	mov	r5, sl
  53b7b8:	e1a07008 	mov	r7, r8
  53b7bc:	e1a00004 	mov	r0, r4
  53b7c0:	ebffe708 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b7c4:	e1a01000 	mov	r1, r0
  53b7c8:	e289000c 	add	r0, r9, #12	; 0xc
  53b7cc:	eb004bcb 	bl	54e700 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x364>
  53b7d0:	e599300c 	ldr	r3, [r9, #12]
  53b7d4:	e5992010 	ldr	r2, [r9, #16]
  53b7d8:	e0632002 	rsb	r2, r3, r2
  53b7dc:	e1b02122 	lsrs	r2, r2, #2
  53b7e0:	0a000013 	beq	53b834 <_ZN19CharacterSFXManagerC1Ev+0x2e4>
  53b7e4:	e3a02000 	mov	r2, #0	; 0x0
  53b7e8:	e1a08007 	mov	r8, r7
  53b7ec:	e1a0a005 	mov	sl, r5
  53b7f0:	e1a07004 	mov	r7, r4
  53b7f4:	e1a0b002 	mov	fp, r2
  53b7f8:	e1a05002 	mov	r5, r2
  53b7fc:	e1a04003 	mov	r4, r3
  53b800:	e1a00007 	mov	r0, r7
  53b804:	e28bb001 	add	fp, fp, #1	; 0x1
  53b808:	ebffe6f6 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  53b80c:	e7840105 	str	r0, [r4, r5, lsl #2]
  53b810:	e1a0500b 	mov	r5, fp
  53b814:	e599400c 	ldr	r4, [r9, #12]
  53b818:	e5993010 	ldr	r3, [r9, #16]
  53b81c:	e0643003 	rsb	r3, r4, r3
  53b820:	e15b0143 	cmp	fp, r3, asr #2
  53b824:	3afffff5 	bcc	53b800 <_ZN19CharacterSFXManagerC1Ev+0x2b0>
  53b828:	e1a04007 	mov	r4, r7
  53b82c:	e1a0500a 	mov	r5, sl
  53b830:	e1a07008 	mov	r7, r8
  53b834:	e5953010 	ldr	r3, [r5, #16]
  53b838:	e1a00107 	lsl	r0, r7, #2
  53b83c:	e7839107 	str	r9, [r3, r7, lsl #2]
  53b840:	e5953010 	ldr	r3, [r5, #16]
  53b844:	e7933107 	ldr	r3, [r3, r7, lsl #2]
  53b848:	e5932004 	ldr	r2, [r3, #4]
  53b84c:	e5933000 	ldr	r3, [r3]
  53b850:	e0632002 	rsb	r2, r3, r2
  53b854:	e1b02122 	lsrs	r2, r2, #2
  53b858:	0a000010 	beq	53b8a0 <_ZN19CharacterSFXManagerC1Ev+0x350>
  53b85c:	e3a01000 	mov	r1, #0	; 0x0
  53b860:	e1a02001 	mov	r2, r1
  53b864:	e793c101 	ldr	ip, [r3, r1, lsl #2]
  53b868:	ee07ca90 	fmsr	s15, ip
  53b86c:	eef87ae7 	fsitos	s15, s15
  53b870:	e2822001 	add	r2, r2, #1	; 0x1
  53b874:	ee677a88 	fmuls	s15, s15, s16
  53b878:	eefd7ae7 	ftosizs	s15, s15
  53b87c:	ee17ca90 	fmrs	ip, s15
  53b880:	e783c101 	str	ip, [r3, r1, lsl #2]
  53b884:	e5953010 	ldr	r3, [r5, #16]
  53b888:	e1a01002 	mov	r1, r2
  53b88c:	e7933000 	ldr	r3, [r3, r0]
  53b890:	e8931008 	ldm	r3, {r3, ip}
  53b894:	e063c00c 	rsb	ip, r3, ip
  53b898:	e152014c 	cmp	r2, ip, asr #2
  53b89c:	3afffff0 	bcc	53b864 <_ZN19CharacterSFXManagerC1Ev+0x314>
  53b8a0:	e595300c 	ldr	r3, [r5, #12]
  53b8a4:	e2877001 	add	r7, r7, #1	; 0x1
  53b8a8:	e1530007 	cmp	r3, r7
  53b8ac:	caffff99 	bgt	53b718 <_ZN19CharacterSFXManagerC1Ev+0x1c8>
  53b8b0:	e59da014 	ldr	sl, [sp, #20]
  53b8b4:	e1a00004 	mov	r0, r4
  53b8b8:	e59f4078 	ldr	r4, [pc, #120]	; 53b938 <_ZN19CharacterSFXManagerC1Ev+0x3e8>
  53b8bc:	ebffeac0 	bl	5363c4 <_ZN6Stream5CloseEv>
  53b8c0:	e59d000c 	ldr	r0, [sp, #12]
  53b8c4:	ebffdb9c 	bl	53273c <_ZN12BufferStream5CloseEv>
  53b8c8:	e59d000c 	ldr	r0, [sp, #12]
  53b8cc:	e79a4004 	ldr	r4, [sl, r4]
  53b8d0:	e2844008 	add	r4, r4, #8	; 0x8
  53b8d4:	e58d401c 	str	r4, [sp, #28]
  53b8d8:	ebffea89 	bl	536304 <_ZN9ResStreamD1Ev>
  53b8dc:	e59d0008 	ldr	r0, [sp, #8]
  53b8e0:	e58d402c 	str	r4, [sp, #44]
  53b8e4:	ebffea86 	bl	536304 <_ZN9ResStreamD1Ev>
  53b8e8:	e59d1010 	ldr	r1, [sp, #16]
  53b8ec:	e1a00005 	mov	r0, r5
  53b8f0:	e59d287c 	ldr	r2, [sp, #2172]
  53b8f4:	e79a3001 	ldr	r3, [sl, r1]
  53b8f8:	e5933000 	ldr	r3, [r3]
  53b8fc:	e1520003 	cmp	r2, r3
  53b900:	1a000003 	bne	53b914 <_ZN19CharacterSFXManagerC1Ev+0x3c4>
  53b904:	e28dd084 	add	sp, sp, #132	; 0x84
  53b908:	e28ddb02 	add	sp, sp, #2048	; 0x800
  53b90c:	ecbd8b02 	vldmia	sp!, {d8}
  53b910:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  53b914:	ebf8d444 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  53b918:	42055555 	.word	0x42055555
  53b91c:	00949f3c 	.word	0x00949f3c
  53b920:	00004038 	.word	0x00004038
  53b924:	0080ace4 	.word	0x0080ace4
  53b928:	0080acdc 	.word	0x0080acdc
  53b92c:	0080ac50 	.word	0x0080ac50
  53b930:	000041b8 	.word	0x000041b8
  53b934:	0080ac30 	.word	0x0080ac30
  53b938:	00003058 	.word	0x00003058

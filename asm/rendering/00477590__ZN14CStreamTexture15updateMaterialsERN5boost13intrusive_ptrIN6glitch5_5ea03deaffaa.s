/* _ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE
 * CStreamTexture::updateMaterials(boost::intrusive_ptr<glitch::video::ITexture>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12551
 * Address: 0x00477590  Size: 0x3fc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 12551
 * Status: analysis listing
 */

00477590 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>:
  477590:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  477594:	e24dd024 	sub	sp, sp, #36	; 0x24
  477598:	e2802048 	add	r2, r0, #72	; 0x48
  47759c:	e1a06000 	mov	r6, r0
  4775a0:	e58d0010 	str	r0, [sp, #16]
  4775a4:	e1a00002 	mov	r0, r2
  4775a8:	e1a09001 	mov	r9, r1
  4775ac:	e58d2014 	str	r2, [sp, #20]
  4775b0:	eb120f23 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  4775b4:	e5b640b0 	ldr	r4, [r6, #176]!
  4775b8:	eb0004dd 	bl	478934 <_ZN21CStreamTextureManager3GetEv>
  4775bc:	e59f33bc 	ldr	r3, [pc, #956]	; 477980 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3f0>
  4775c0:	e1540006 	cmp	r4, r6
  4775c4:	e3a07000 	mov	r7, #0	; 0x0
  4775c8:	e08f3003 	add	r3, pc, r3
  4775cc:	e58d300c 	str	r3, [sp, #12]
  4775d0:	e59f33ac 	ldr	r3, [pc, #940]	; 477984 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3f4>
  4775d4:	e1a05007 	mov	r5, r7
  4775d8:	e1a0a007 	mov	sl, r7
  4775dc:	e08f3003 	add	r3, pc, r3
  4775e0:	e58d3018 	str	r3, [sp, #24]
  4775e4:	e59f339c 	ldr	r3, [pc, #924]	; 477988 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3f8>
  4775e8:	e08f3003 	add	r3, pc, r3
  4775ec:	e58d301c 	str	r3, [sp, #28]
  4775f0:	e1a08000 	mov	r8, r0
  4775f4:	0a000011 	beq	477640 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xb0>
  4775f8:	e1a00008 	mov	r0, r8
  4775fc:	e5941008 	ldr	r1, [r4, #8]
  477600:	eb000c45 	bl	47a71c <_ZN21CStreamTextureManager20HasMaterialReferenceEPN6glitch5video9CMaterialE>
  477604:	e3500000 	cmp	r0, #0	; 0x0
  477608:	01a0b004 	moveq	fp, r4
  47760c:	1a00006e 	bne	4777cc <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x23c>
  477610:	e156000b 	cmp	r6, fp
  477614:	e5944000 	ldr	r4, [r4]
  477618:	0a000004 	beq	477630 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xa0>
  47761c:	e155000a 	cmp	r5, sl
  477620:	0a0000a5 	beq	4778bc <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x32c>
  477624:	e3550000 	cmp	r5, #0	; 0x0
  477628:	1585b000 	strne	fp, [r5]
  47762c:	e2855004 	add	r5, r5, #4	; 0x4
  477630:	e1a03007 	mov	r3, r7
  477634:	e1a07003 	mov	r7, r3
  477638:	e1540006 	cmp	r4, r6
  47763c:	1affffed 	bne	4775f8 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x68>
  477640:	e59d3010 	ldr	r3, [sp, #16]
  477644:	e0675005 	rsb	r5, r7, r5
  477648:	e1a05145 	asr	r5, r5, #2
  47764c:	e59360b0 	ldr	r6, [r3, #176]
  477650:	e58d500c 	str	r5, [sp, #12]
  477654:	e1540006 	cmp	r4, r6
  477658:	03a02000 	moveq	r2, #0	; 0x0
  47765c:	0a000005 	beq	477678 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xe8>
  477660:	e1a03006 	mov	r3, r6
  477664:	e3a02000 	mov	r2, #0	; 0x0
  477668:	e5933000 	ldr	r3, [r3]
  47766c:	e2822001 	add	r2, r2, #1	; 0x1
  477670:	e1540003 	cmp	r4, r3
  477674:	1afffffb 	bne	477668 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xd8>
  477678:	e59d300c 	ldr	r3, [sp, #12]
  47767c:	e1530002 	cmp	r3, r2
  477680:	0a000072 	beq	477850 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2c0>
  477684:	e3530000 	cmp	r3, #0	; 0x0
  477688:	13a03000 	movne	r3, #0	; 0x0
  47768c:	11a0b003 	movne	fp, r3
  477690:	0a00005c 	beq	477808 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x278>
  477694:	e7979103 	ldr	r9, [r7, r3, lsl #2]
  477698:	e1540006 	cmp	r4, r6
  47769c:	e2899008 	add	r9, r9, #8	; 0x8
  4776a0:	0a000041 	beq	4777ac <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x21c>
  4776a4:	e5962008 	ldr	r2, [r6, #8]
  4776a8:	e1a08004 	mov	r8, r4
  4776ac:	e5993000 	ldr	r3, [r9]
  4776b0:	e5965000 	ldr	r5, [r6]
  4776b4:	e1520003 	cmp	r2, r3
  4776b8:	0a000009 	beq	4776e4 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x154>
  4776bc:	e1a06008 	mov	r6, r8
  4776c0:	e1540005 	cmp	r4, r5
  4776c4:	0a000023 	beq	477758 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1c8>
  4776c8:	e1a08006 	mov	r8, r6
  4776cc:	e1a06005 	mov	r6, r5
  4776d0:	e5993000 	ldr	r3, [r9]
  4776d4:	e5962008 	ldr	r2, [r6, #8]
  4776d8:	e5965000 	ldr	r5, [r6]
  4776dc:	e1520003 	cmp	r2, r3
  4776e0:	1afffff5 	bne	4776bc <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x12c>
  4776e4:	e5d6200c 	ldrb	r2, [r6, #12]
  4776e8:	e5d93004 	ldrb	r3, [r9, #4]
  4776ec:	e1520003 	cmp	r2, r3
  4776f0:	1afffff1 	bne	4776bc <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x12c>
  4776f4:	e2863008 	add	r3, r6, #8	; 0x8
  4776f8:	e1590003 	cmp	r9, r3
  4776fc:	0affffef 	beq	4776c0 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x130>
  477700:	e1a00006 	mov	r0, r6
  477704:	eb1f0f4b 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  477708:	e596a008 	ldr	sl, [r6, #8]
  47770c:	e35a0000 	cmp	sl, #0	; 0x0
  477710:	0a00000b 	beq	477744 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1b4>
  477714:	e59a3000 	ldr	r3, [sl]
  477718:	e3530002 	cmp	r3, #2	; 0x2
  47771c:	0a000033 	beq	4777f0 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x260>
  477720:	e1a0000a 	mov	r0, sl
  477724:	e3a01001 	mov	r1, #1	; 0x1
  477728:	ebfc3d52 	bl	386c78 <__aeabi_uwrite8+0x648>
  47772c:	e3500000 	cmp	r0, #0	; 0x0
  477730:	1a000003 	bne	477744 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1b4>
  477734:	e1a0000a 	mov	r0, sl
  477738:	eb0b4f21 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  47773c:	e1a0000a 	mov	r0, sl
  477740:	ebfc53c7 	bl	38c664 <_ZdlPv>
  477744:	e1a00006 	mov	r0, r6
  477748:	e1a06008 	mov	r6, r8
  47774c:	ebfc53c4 	bl	38c664 <_ZdlPv>
  477750:	e1540005 	cmp	r4, r5
  477754:	1affffdb 	bne	4776c8 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x138>
  477758:	e1560004 	cmp	r6, r4
  47775c:	0a000012 	beq	4777ac <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x21c>
  477760:	e1a00006 	mov	r0, r6
  477764:	eb1f0f33 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  477768:	e5965008 	ldr	r5, [r6, #8]
  47776c:	e3550000 	cmp	r5, #0	; 0x0
  477770:	0a00000b 	beq	4777a4 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x214>
  477774:	e5953000 	ldr	r3, [r5]
  477778:	e3530002 	cmp	r3, #2	; 0x2
  47777c:	0a000030 	beq	477844 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2b4>
  477780:	e1a00005 	mov	r0, r5
  477784:	e3a01001 	mov	r1, #1	; 0x1
  477788:	ebfc3d3a 	bl	386c78 <__aeabi_uwrite8+0x648>
  47778c:	e3500000 	cmp	r0, #0	; 0x0
  477790:	1a000003 	bne	4777a4 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x214>
  477794:	e1a00005 	mov	r0, r5
  477798:	eb0b4f09 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  47779c:	e1a00005 	mov	r0, r5
  4777a0:	ebfc53af 	bl	38c664 <_ZdlPv>
  4777a4:	e1a00006 	mov	r0, r6
  4777a8:	ebfc53ad 	bl	38c664 <_ZdlPv>
  4777ac:	e59d300c 	ldr	r3, [sp, #12]
  4777b0:	e28bb001 	add	fp, fp, #1	; 0x1
  4777b4:	e15b0003 	cmp	fp, r3
  4777b8:	e1a0300b 	mov	r3, fp
  4777bc:	0a000011 	beq	477808 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x278>
  4777c0:	e59d2010 	ldr	r2, [sp, #16]
  4777c4:	e59260b0 	ldr	r6, [r2, #176]
  4777c8:	eaffffb1 	b	477694 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x104>
  4777cc:	e5940008 	ldr	r0, [r4, #8]
  4777d0:	e3500000 	cmp	r0, #0	; 0x0
  4777d4:	0a000013 	beq	477828 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x298>
  4777d8:	e5d4100c 	ldrb	r1, [r4, #12]
  4777dc:	e3a02000 	mov	r2, #0	; 0x0
  4777e0:	e1a03009 	mov	r3, r9
  4777e4:	e1a0b006 	mov	fp, r6
  4777e8:	eb0c2d1d 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  4777ec:	eaffff87 	b	477610 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x80>
  4777f0:	e1a0000a 	mov	r0, sl
  4777f4:	eb0b557d 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4777f8:	eaffffc8 	b	477720 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x190>
  4777fc:	e59d2010 	ldr	r2, [sp, #16]
  477800:	e58240b4 	str	r4, [r2, #180]
  477804:	e58240b0 	str	r4, [r2, #176]
  477808:	e3570000 	cmp	r7, #0	; 0x0
  47780c:	0a000001 	beq	477818 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x288>
  477810:	e1a00007 	mov	r0, r7
  477814:	ebfc5392 	bl	38c664 <_ZdlPv>
  477818:	e59d0014 	ldr	r0, [sp, #20]
  47781c:	e28dd024 	add	sp, sp, #36	; 0x24
  477820:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  477824:	ea120e8e 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
  477828:	e59d000c 	ldr	r0, [sp, #12]
  47782c:	e3a010a6 	mov	r1, #166	; 0xa6
  477830:	e59d2018 	ldr	r2, [sp, #24]
  477834:	e59d301c 	ldr	r3, [sp, #28]
  477838:	ebfbe6d0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  47783c:	e5940008 	ldr	r0, [r4, #8]
  477840:	eaffffe4 	b	4777d8 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x248>
  477844:	e1a00005 	mov	r0, r5
  477848:	eb0b5568 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  47784c:	eaffffcb 	b	477780 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1f0>
  477850:	e1540006 	cmp	r4, r6
  477854:	1a00000e 	bne	477894 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x304>
  477858:	eaffffe7 	b	4777fc <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x26c>
  47785c:	e3a01001 	mov	r1, #1	; 0x1
  477860:	e1a00005 	mov	r0, r5
  477864:	ebfc3d03 	bl	386c78 <__aeabi_uwrite8+0x648>
  477868:	e3500000 	cmp	r0, #0	; 0x0
  47786c:	1a000003 	bne	477880 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2f0>
  477870:	e1a00005 	mov	r0, r5
  477874:	eb0b4ed2 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  477878:	e1a00005 	mov	r0, r5
  47787c:	ebfc5378 	bl	38c664 <_ZdlPv>
  477880:	e1a00006 	mov	r0, r6
  477884:	e1a06008 	mov	r6, r8
  477888:	ebfc5375 	bl	38c664 <_ZdlPv>
  47788c:	e1540008 	cmp	r4, r8
  477890:	0affffd9 	beq	4777fc <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x26c>
  477894:	e5965008 	ldr	r5, [r6, #8]
  477898:	e5968000 	ldr	r8, [r6]
  47789c:	e3550000 	cmp	r5, #0	; 0x0
  4778a0:	0afffff6 	beq	477880 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2f0>
  4778a4:	e5953000 	ldr	r3, [r5]
  4778a8:	e3530002 	cmp	r3, #2	; 0x2
  4778ac:	1affffea 	bne	47785c <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2cc>
  4778b0:	e1a00005 	mov	r0, r5
  4778b4:	eb0b554d 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4778b8:	eaffffe7 	b	47785c <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x2cc>
  4778bc:	e067a005 	rsb	sl, r7, r5
  4778c0:	e1b0a14a 	asrs	sl, sl, #2
  4778c4:	03a03001 	moveq	r3, #1	; 0x1
  4778c8:	1a000024 	bne	477960 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3d0>
  4778cc:	e3530000 	cmp	r3, #0	; 0x0
  4778d0:	e1a02103 	lsl	r2, r3, #2
  4778d4:	0a000004 	beq	4778ec <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x35c>
  4778d8:	e1a00002 	mov	r0, r2
  4778dc:	e58d2004 	str	r2, [sp, #4]
  4778e0:	ebfc535d 	bl	38c65c <_Znwj>
  4778e4:	e59d2004 	ldr	r2, [sp, #4]
  4778e8:	e1a03000 	mov	r3, r0
  4778ec:	e083110a 	add	r1, r3, sl, lsl #2
  4778f0:	e3510000 	cmp	r1, #0	; 0x0
  4778f4:	1783b10a 	strne	fp, [r3, sl, lsl #2]
  4778f8:	e1570005 	cmp	r7, r5
  4778fc:	01a01003 	moveq	r1, r3
  477900:	0a00000c 	beq	477938 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3a8>
  477904:	e2870004 	add	r0, r7, #4	; 0x4
  477908:	e3a01000 	mov	r1, #0	; 0x0
  47790c:	e0600005 	rsb	r0, r0, r5
  477910:	e3c0c003 	bic	ip, r0, #3	; 0x3
  477914:	e28cc004 	add	ip, ip, #4	; 0x4
  477918:	e0830001 	add	r0, r3, r1
  47791c:	e3500000 	cmp	r0, #0	; 0x0
  477920:	17970001 	ldrne	r0, [r7, r1]
  477924:	17830001 	strne	r0, [r3, r1]
  477928:	e2811004 	add	r1, r1, #4	; 0x4
  47792c:	e151000c 	cmp	r1, ip
  477930:	1afffff8 	bne	477918 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x388>
  477934:	e0831001 	add	r1, r3, r1
  477938:	e3570000 	cmp	r7, #0	; 0x0
  47793c:	e2815004 	add	r5, r1, #4	; 0x4
  477940:	0a000003 	beq	477954 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3c4>
  477944:	e1a00007 	mov	r0, r7
  477948:	e98d000c 	stmib	sp, {r2, r3}
  47794c:	ebfc5344 	bl	38c664 <_ZdlPv>
  477950:	e99d000c 	ldmib	sp, {r2, r3}
  477954:	e083a002 	add	sl, r3, r2
  477958:	e1a07003 	mov	r7, r3
  47795c:	eaffff35 	b	477638 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xa8>
  477960:	e1a0308a 	lsl	r3, sl, #1
  477964:	e153000a 	cmp	r3, sl
  477968:	33e02003 	mvncc	r2, #3	; 0x3
  47796c:	3affffd9 	bcc	4778d8 <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x348>
  477970:	e3e02103 	mvn	r2, #-1073741824	; 0xc0000000
  477974:	e1530002 	cmp	r3, r2
  477978:	21a03002 	movcs	r3, r2
  47797c:	eaffffd2 	b	4778cc <_ZN14CStreamTexture15updateMaterialsERN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x33c>
  477980:	008b27cc 	.word	0x008b27cc
  477984:	008c2158 	.word	0x008c2158
  477988:	008b27e8 	.word	0x008b27e8

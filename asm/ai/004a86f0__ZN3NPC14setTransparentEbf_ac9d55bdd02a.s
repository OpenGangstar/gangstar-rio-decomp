/* _ZN3NPC14setTransparentEbf
 * NPC::setTransparent(bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11027
 * Address: 0x004a86f0  Size: 0x688
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11027
 * Status: analysis listing
 */

004a86f0 <_ZN3NPC14setTransparentEbf>:
  4a86f0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4a86f4:	e2514000 	subs	r4, r1, #0	; 0x0
  4a86f8:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4a86fc:	e1a07000 	mov	r7, r0
  4a8700:	e58d200c 	str	r2, [sp, #12]
  4a8704:	1a000059 	bne	4a8870 <_ZN3NPC14setTransparentEbf+0x180>
  4a8708:	e5906024 	ldr	r6, [r0, #36]
  4a870c:	e3560000 	cmp	r6, #0	; 0x0
  4a8710:	0a000052 	beq	4a8860 <_ZN3NPC14setTransparentEbf+0x170>
  4a8714:	e59f35a4 	ldr	r3, [pc, #1444]	; 4a8cc0 <_ZN3NPC14setTransparentEbf+0x5d0>
  4a8718:	e59fb5a4 	ldr	fp, [pc, #1444]	; 4a8cc4 <_ZN3NPC14setTransparentEbf+0x5d4>
  4a871c:	e08f3003 	add	r3, pc, r3
  4a8720:	e58d3004 	str	r3, [sp, #4]
  4a8724:	e59f359c 	ldr	r3, [pc, #1436]	; 4a8cc8 <_ZN3NPC14setTransparentEbf+0x5d8>
  4a8728:	e08fb00b 	add	fp, pc, fp
  4a872c:	e59f8598 	ldr	r8, [pc, #1432]	; 4a8ccc <_ZN3NPC14setTransparentEbf+0x5dc>
  4a8730:	e08f3003 	add	r3, pc, r3
  4a8734:	e58d3008 	str	r3, [sp, #8]
  4a8738:	e5963124 	ldr	r3, [r6, #292]
  4a873c:	e08f8008 	add	r8, pc, r8
  4a8740:	e59fa588 	ldr	sl, [pc, #1416]	; 4a8cd0 <_ZN3NPC14setTransparentEbf+0x5e0>
  4a8744:	e3530000 	cmp	r3, #0	; 0x0
  4a8748:	0a000039 	beq	4a8834 <_ZN3NPC14setTransparentEbf+0x144>
  4a874c:	e5933010 	ldr	r3, [r3, #16]
  4a8750:	e5933020 	ldr	r3, [r3, #32]
  4a8754:	e5933064 	ldr	r3, [r3, #100]
  4a8758:	e1540003 	cmp	r4, r3
  4a875c:	aa00003f 	bge	4a8860 <_ZN3NPC14setTransparentEbf+0x170>
  4a8760:	e5963000 	ldr	r3, [r6]
  4a8764:	e28d0010 	add	r0, sp, #16	; 0x10
  4a8768:	e1a01006 	mov	r1, r6
  4a876c:	e1a02004 	mov	r2, r4
  4a8770:	e1a0e00f 	mov	lr, pc
  4a8774:	e593f08c 	ldr	pc, [r3, #140]
  4a8778:	e59d5010 	ldr	r5, [sp, #16]
  4a877c:	e3550000 	cmp	r5, #0	; 0x0
  4a8780:	0a000027 	beq	4a8824 <_ZN3NPC14setTransparentEbf+0x134>
  4a8784:	e595001c 	ldr	r0, [r5, #28]
  4a8788:	e1a01008 	mov	r1, r8
  4a878c:	e3500000 	cmp	r0, #0	; 0x0
  4a8790:	12800004 	addne	r0, r0, #4	; 0x4
  4a8794:	ebfb20a7 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  4a8798:	e3500000 	cmp	r0, #0	; 0x0
  4a879c:	0a000018 	beq	4a8804 <_ZN3NPC14setTransparentEbf+0x114>
  4a87a0:	e5950004 	ldr	r0, [r5, #4]
  4a87a4:	e3500000 	cmp	r0, #0	; 0x0
  4a87a8:	0a0000f2 	beq	4a8b78 <_ZN3NPC14setTransparentEbf+0x488>
  4a87ac:	e08f100a 	add	r1, pc, sl
  4a87b0:	e3a02000 	mov	r2, #0	; 0x0
  4a87b4:	eb0a97a6 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  4a87b8:	e30f3fff 	movw	r3, #65535	; 0xffff
  4a87bc:	e1500003 	cmp	r0, r3
  4a87c0:	e1a05000 	mov	r5, r0
  4a87c4:	0a000008 	beq	4a87ec <_ZN3NPC14setTransparentEbf+0xfc>
  4a87c8:	e59d0010 	ldr	r0, [sp, #16]
  4a87cc:	e3500000 	cmp	r0, #0	; 0x0
  4a87d0:	0a0000fc 	beq	4a8bc8 <_ZN3NPC14setTransparentEbf+0x4d8>
  4a87d4:	eef77a00 	fconsts	s15, #112
  4a87d8:	e28d3018 	add	r3, sp, #24	; 0x18
  4a87dc:	e1a01005 	mov	r1, r5
  4a87e0:	e3a02000 	mov	r2, #0	; 0x0
  4a87e4:	ed637a01 	fstmdbs	r3!, {s15}
  4a87e8:	eb0b6838 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  4a87ec:	e5d736e9 	ldrb	r3, [r7, #1769]
  4a87f0:	e3530000 	cmp	r3, #0	; 0x0
  4a87f4:	1a000099 	bne	4a8a60 <_ZN3NPC14setTransparentEbf+0x370>
  4a87f8:	e59d5010 	ldr	r5, [sp, #16]
  4a87fc:	e3550000 	cmp	r5, #0	; 0x0
  4a8800:	0a000007 	beq	4a8824 <_ZN3NPC14setTransparentEbf+0x134>
  4a8804:	e5953000 	ldr	r3, [r5]
  4a8808:	e3530002 	cmp	r3, #2	; 0x2
  4a880c:	0a0000b8 	beq	4a8af4 <_ZN3NPC14setTransparentEbf+0x404>
  4a8810:	e1a00005 	mov	r0, r5
  4a8814:	e3a01001 	mov	r1, #1	; 0x1
  4a8818:	ebfb7916 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a881c:	e3500000 	cmp	r0, #0	; 0x0
  4a8820:	0a000088 	beq	4a8a48 <_ZN3NPC14setTransparentEbf+0x358>
  4a8824:	e2844001 	add	r4, r4, #1	; 0x1
  4a8828:	e5963124 	ldr	r3, [r6, #292]
  4a882c:	e3530000 	cmp	r3, #0	; 0x0
  4a8830:	1affffc5 	bne	4a874c <_ZN3NPC14setTransparentEbf+0x5c>
  4a8834:	e59d3008 	ldr	r3, [sp, #8]
  4a8838:	e1a0000b 	mov	r0, fp
  4a883c:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8840:	e59d2004 	ldr	r2, [sp, #4]
  4a8844:	ebfb22cd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8848:	e5963124 	ldr	r3, [r6, #292]
  4a884c:	e5933010 	ldr	r3, [r3, #16]
  4a8850:	e5933020 	ldr	r3, [r3, #32]
  4a8854:	e5933064 	ldr	r3, [r3, #100]
  4a8858:	e1540003 	cmp	r4, r3
  4a885c:	baffffbf 	blt	4a8760 <_ZN3NPC14setTransparentEbf+0x70>
  4a8860:	e3a03000 	mov	r3, #0	; 0x0
  4a8864:	e5c736e9 	strb	r3, [r7, #1769]
  4a8868:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4a886c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4a8870:	eeb77a00 	fconsts	s14, #112
  4a8874:	ee072a90 	fmsr	s15, r2
  4a8878:	eef47ac7 	fcmpes	s15, s14
  4a887c:	eef1fa10 	fmstat
  4a8880:	cef07a47 	fcpysgt	s15, s14
  4a8884:	da000095 	ble	4a8ae0 <_ZN3NPC14setTransparentEbf+0x3f0>
  4a8888:	e59f3444 	ldr	r3, [pc, #1092]	; 4a8cd4 <_ZN3NPC14setTransparentEbf+0x5e4>
  4a888c:	edcd7a03 	fsts	s15, [sp, #12]
  4a8890:	e59f9440 	ldr	r9, [pc, #1088]	; 4a8cd8 <_ZN3NPC14setTransparentEbf+0x5e8>
  4a8894:	e3a04000 	mov	r4, #0	; 0x0
  4a8898:	e08f3003 	add	r3, pc, r3
  4a889c:	e58d3004 	str	r3, [sp, #4]
  4a88a0:	e5976024 	ldr	r6, [r7, #36]
  4a88a4:	e08f9009 	add	r9, pc, r9
  4a88a8:	e59fb42c 	ldr	fp, [pc, #1068]	; 4a8cdc <_ZN3NPC14setTransparentEbf+0x5ec>
  4a88ac:	e59f842c 	ldr	r8, [pc, #1068]	; 4a8ce0 <_ZN3NPC14setTransparentEbf+0x5f0>
  4a88b0:	e5963124 	ldr	r3, [r6, #292]
  4a88b4:	e08fb00b 	add	fp, pc, fp
  4a88b8:	e08f8008 	add	r8, pc, r8
  4a88bc:	e59fa420 	ldr	sl, [pc, #1056]	; 4a8ce4 <_ZN3NPC14setTransparentEbf+0x5f4>
  4a88c0:	e3530000 	cmp	r3, #0	; 0x0
  4a88c4:	0a000037 	beq	4a89a8 <_ZN3NPC14setTransparentEbf+0x2b8>
  4a88c8:	e5933010 	ldr	r3, [r3, #16]
  4a88cc:	e5933020 	ldr	r3, [r3, #32]
  4a88d0:	e5933064 	ldr	r3, [r3, #100]
  4a88d4:	e1540003 	cmp	r4, r3
  4a88d8:	aa00003d 	bge	4a89d4 <_ZN3NPC14setTransparentEbf+0x2e4>
  4a88dc:	e5963000 	ldr	r3, [r6]
  4a88e0:	e28d0010 	add	r0, sp, #16	; 0x10
  4a88e4:	e1a01006 	mov	r1, r6
  4a88e8:	e1a02004 	mov	r2, r4
  4a88ec:	e1a0e00f 	mov	lr, pc
  4a88f0:	e593f08c 	ldr	pc, [r3, #140]
  4a88f4:	e59d5010 	ldr	r5, [sp, #16]
  4a88f8:	e3550000 	cmp	r5, #0	; 0x0
  4a88fc:	0a000025 	beq	4a8998 <_ZN3NPC14setTransparentEbf+0x2a8>
  4a8900:	e595001c 	ldr	r0, [r5, #28]
  4a8904:	e1a01008 	mov	r1, r8
  4a8908:	e3500000 	cmp	r0, #0	; 0x0
  4a890c:	12800004 	addne	r0, r0, #4	; 0x4
  4a8910:	ebfb2048 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  4a8914:	e3500000 	cmp	r0, #0	; 0x0
  4a8918:	0a000016 	beq	4a8978 <_ZN3NPC14setTransparentEbf+0x288>
  4a891c:	e5950004 	ldr	r0, [r5, #4]
  4a8920:	e3500000 	cmp	r0, #0	; 0x0
  4a8924:	0a000089 	beq	4a8b50 <_ZN3NPC14setTransparentEbf+0x460>
  4a8928:	e08f100a 	add	r1, pc, sl
  4a892c:	e3a02000 	mov	r2, #0	; 0x0
  4a8930:	eb0a9747 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  4a8934:	e30f3fff 	movw	r3, #65535	; 0xffff
  4a8938:	e1500003 	cmp	r0, r3
  4a893c:	e1a05000 	mov	r5, r0
  4a8940:	0a000006 	beq	4a8960 <_ZN3NPC14setTransparentEbf+0x270>
  4a8944:	e59d0010 	ldr	r0, [sp, #16]
  4a8948:	e3500000 	cmp	r0, #0	; 0x0
  4a894c:	0a000093 	beq	4a8ba0 <_ZN3NPC14setTransparentEbf+0x4b0>
  4a8950:	e1a01005 	mov	r1, r5
  4a8954:	e3a02000 	mov	r2, #0	; 0x0
  4a8958:	e28d300c 	add	r3, sp, #12	; 0xc
  4a895c:	eb0b67db 	bl	7828d0 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  4a8960:	e5d736e9 	ldrb	r3, [r7, #1769]
  4a8964:	e3530000 	cmp	r3, #0	; 0x0
  4a8968:	0a000025 	beq	4a8a04 <_ZN3NPC14setTransparentEbf+0x314>
  4a896c:	e59d5010 	ldr	r5, [sp, #16]
  4a8970:	e3550000 	cmp	r5, #0	; 0x0
  4a8974:	0a000007 	beq	4a8998 <_ZN3NPC14setTransparentEbf+0x2a8>
  4a8978:	e5953000 	ldr	r3, [r5]
  4a897c:	e3530002 	cmp	r3, #2	; 0x2
  4a8980:	0a00001c 	beq	4a89f8 <_ZN3NPC14setTransparentEbf+0x308>
  4a8984:	e1a00005 	mov	r0, r5
  4a8988:	e3a01001 	mov	r1, #1	; 0x1
  4a898c:	ebfb78b9 	bl	386c78 <__aeabi_uwrite8+0x648>
  4a8990:	e3500000 	cmp	r0, #0	; 0x0
  4a8994:	0a000011 	beq	4a89e0 <_ZN3NPC14setTransparentEbf+0x2f0>
  4a8998:	e2844001 	add	r4, r4, #1	; 0x1
  4a899c:	e5963124 	ldr	r3, [r6, #292]
  4a89a0:	e3530000 	cmp	r3, #0	; 0x0
  4a89a4:	1affffc7 	bne	4a88c8 <_ZN3NPC14setTransparentEbf+0x1d8>
  4a89a8:	e59d3004 	ldr	r3, [sp, #4]
  4a89ac:	e1a00009 	mov	r0, r9
  4a89b0:	e3a010a6 	mov	r1, #166	; 0xa6
  4a89b4:	e1a0200b 	mov	r2, fp
  4a89b8:	ebfb2270 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a89bc:	e5963124 	ldr	r3, [r6, #292]
  4a89c0:	e5933010 	ldr	r3, [r3, #16]
  4a89c4:	e5933020 	ldr	r3, [r3, #32]
  4a89c8:	e5933064 	ldr	r3, [r3, #100]
  4a89cc:	e1540003 	cmp	r4, r3
  4a89d0:	baffffc1 	blt	4a88dc <_ZN3NPC14setTransparentEbf+0x1ec>
  4a89d4:	e3a03001 	mov	r3, #1	; 0x1
  4a89d8:	e5c736e9 	strb	r3, [r7, #1769]
  4a89dc:	eaffffa1 	b	4a8868 <_ZN3NPC14setTransparentEbf+0x178>
  4a89e0:	e1a00005 	mov	r0, r5
  4a89e4:	e2844001 	add	r4, r4, #1	; 0x1
  4a89e8:	eb0a8a75 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4a89ec:	e1a00005 	mov	r0, r5
  4a89f0:	ebfb8f1b 	bl	38c664 <_ZdlPv>
  4a89f4:	eaffffe8 	b	4a899c <_ZN3NPC14setTransparentEbf+0x2ac>
  4a89f8:	e1a00005 	mov	r0, r5
  4a89fc:	eb0a90fb 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4a8a00:	eaffffdf 	b	4a8984 <_ZN3NPC14setTransparentEbf+0x294>
  4a8a04:	e59d5010 	ldr	r5, [sp, #16]
  4a8a08:	e3550000 	cmp	r5, #0	; 0x0
  4a8a0c:	0a00003b 	beq	4a8b00 <_ZN3NPC14setTransparentEbf+0x410>
  4a8a10:	e5950004 	ldr	r0, [r5, #4]
  4a8a14:	e3500000 	cmp	r0, #0	; 0x0
  4a8a18:	0a000042 	beq	4a8b28 <_ZN3NPC14setTransparentEbf+0x438>
  4a8a1c:	e59f12c4 	ldr	r1, [pc, #708]	; 4a8ce8 <_ZN3NPC14setTransparentEbf+0x5f8>
  4a8a20:	e08f1001 	add	r1, pc, r1
  4a8a24:	eb0a95a8 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4a8a28:	e35000ff 	cmp	r0, #255	; 0xff
  4a8a2c:	e1a05000 	mov	r5, r0
  4a8a30:	0affffcd 	beq	4a896c <_ZN3NPC14setTransparentEbf+0x27c>
  4a8a34:	e59d3010 	ldr	r3, [sp, #16]
  4a8a38:	e3530000 	cmp	r3, #0	; 0x0
  4a8a3c:	0a00006b 	beq	4a8bf0 <_ZN3NPC14setTransparentEbf+0x500>
  4a8a40:	e5c35008 	strb	r5, [r3, #8]
  4a8a44:	eaffffc8 	b	4a896c <_ZN3NPC14setTransparentEbf+0x27c>
  4a8a48:	e1a00005 	mov	r0, r5
  4a8a4c:	e2844001 	add	r4, r4, #1	; 0x1
  4a8a50:	eb0a8a5b 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  4a8a54:	e1a00005 	mov	r0, r5
  4a8a58:	ebfb8f01 	bl	38c664 <_ZdlPv>
  4a8a5c:	eaffff71 	b	4a8828 <_ZN3NPC14setTransparentEbf+0x138>
  4a8a60:	e59d5010 	ldr	r5, [sp, #16]
  4a8a64:	e3550000 	cmp	r5, #0	; 0x0
  4a8a68:	0a000075 	beq	4a8c44 <_ZN3NPC14setTransparentEbf+0x554>
  4a8a6c:	e5950004 	ldr	r0, [r5, #4]
  4a8a70:	e3500000 	cmp	r0, #0	; 0x0
  4a8a74:	0a000068 	beq	4a8c1c <_ZN3NPC14setTransparentEbf+0x52c>
  4a8a78:	e59f126c 	ldr	r1, [pc, #620]	; 4a8cec <_ZN3NPC14setTransparentEbf+0x5fc>
  4a8a7c:	e08f1001 	add	r1, pc, r1
  4a8a80:	eb0a9591 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4a8a84:	e35000ff 	cmp	r0, #255	; 0xff
  4a8a88:	e1a09000 	mov	r9, r0
  4a8a8c:	0affff59 	beq	4a87f8 <_ZN3NPC14setTransparentEbf+0x108>
  4a8a90:	e59d5010 	ldr	r5, [sp, #16]
  4a8a94:	e3550000 	cmp	r5, #0	; 0x0
  4a8a98:	0a000073 	beq	4a8c6c <_ZN3NPC14setTransparentEbf+0x57c>
  4a8a9c:	e5d53008 	ldrb	r3, [r5, #8]
  4a8aa0:	e1530009 	cmp	r3, r9
  4a8aa4:	1affff54 	bne	4a87fc <_ZN3NPC14setTransparentEbf+0x10c>
  4a8aa8:	e5950004 	ldr	r0, [r5, #4]
  4a8aac:	e3500000 	cmp	r0, #0	; 0x0
  4a8ab0:	0a000077 	beq	4a8c94 <_ZN3NPC14setTransparentEbf+0x5a4>
  4a8ab4:	e59f1234 	ldr	r1, [pc, #564]	; 4a8cf0 <_ZN3NPC14setTransparentEbf+0x600>
  4a8ab8:	e08f1001 	add	r1, pc, r1
  4a8abc:	eb0a9582 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4a8ac0:	e5c50008 	strb	r0, [r5, #8]
  4a8ac4:	ebff8197 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  4a8ac8:	e5903004 	ldr	r3, [r0, #4]
  4a8acc:	e1a00007 	mov	r0, r7
  4a8ad0:	e59330e4 	ldr	r3, [r3, #228]
  4a8ad4:	e5d31008 	ldrb	r1, [r3, #8]
  4a8ad8:	ebfc94ee 	bl	3cde98 <_ZN11LevelObject21updateShaderTechniqueEb>
  4a8adc:	eaffff45 	b	4a87f8 <_ZN3NPC14setTransparentEbf+0x108>
  4a8ae0:	eef57a40 	fcmpzs	s15
  4a8ae4:	ed9f7a74 	flds	s14, [pc, #464]
  4a8ae8:	eef1fa10 	fmstat
  4a8aec:	4ef07a47 	fcpysmi	s15, s14
  4a8af0:	eaffff64 	b	4a8888 <_ZN3NPC14setTransparentEbf+0x198>
  4a8af4:	e1a00005 	mov	r0, r5
  4a8af8:	eb0a90bc 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  4a8afc:	eaffff43 	b	4a8810 <_ZN3NPC14setTransparentEbf+0x120>
  4a8b00:	e59f01ec 	ldr	r0, [pc, #492]	; 4a8cf4 <_ZN3NPC14setTransparentEbf+0x604>
  4a8b04:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8b08:	e59f21e8 	ldr	r2, [pc, #488]	; 4a8cf8 <_ZN3NPC14setTransparentEbf+0x608>
  4a8b0c:	e59f31e8 	ldr	r3, [pc, #488]	; 4a8cfc <_ZN3NPC14setTransparentEbf+0x60c>
  4a8b10:	e08f0000 	add	r0, pc, r0
  4a8b14:	e08f2002 	add	r2, pc, r2
  4a8b18:	e08f3003 	add	r3, pc, r3
  4a8b1c:	ebfb2217 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8b20:	e59d5010 	ldr	r5, [sp, #16]
  4a8b24:	eaffffb9 	b	4a8a10 <_ZN3NPC14setTransparentEbf+0x320>
  4a8b28:	e59f01d0 	ldr	r0, [pc, #464]	; 4a8d00 <_ZN3NPC14setTransparentEbf+0x610>
  4a8b2c:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8b30:	e59f21cc 	ldr	r2, [pc, #460]	; 4a8d04 <_ZN3NPC14setTransparentEbf+0x614>
  4a8b34:	e59f31cc 	ldr	r3, [pc, #460]	; 4a8d08 <_ZN3NPC14setTransparentEbf+0x618>
  4a8b38:	e08f0000 	add	r0, pc, r0
  4a8b3c:	e08f2002 	add	r2, pc, r2
  4a8b40:	e08f3003 	add	r3, pc, r3
  4a8b44:	ebfb220d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8b48:	e5950004 	ldr	r0, [r5, #4]
  4a8b4c:	eaffffb2 	b	4a8a1c <_ZN3NPC14setTransparentEbf+0x32c>
  4a8b50:	e59f01b4 	ldr	r0, [pc, #436]	; 4a8d0c <_ZN3NPC14setTransparentEbf+0x61c>
  4a8b54:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8b58:	e59f21b0 	ldr	r2, [pc, #432]	; 4a8d10 <_ZN3NPC14setTransparentEbf+0x620>
  4a8b5c:	e59f31b0 	ldr	r3, [pc, #432]	; 4a8d14 <_ZN3NPC14setTransparentEbf+0x624>
  4a8b60:	e08f0000 	add	r0, pc, r0
  4a8b64:	e08f2002 	add	r2, pc, r2
  4a8b68:	e08f3003 	add	r3, pc, r3
  4a8b6c:	ebfb2203 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8b70:	e5950004 	ldr	r0, [r5, #4]
  4a8b74:	eaffff6b 	b	4a8928 <_ZN3NPC14setTransparentEbf+0x238>
  4a8b78:	e59f0198 	ldr	r0, [pc, #408]	; 4a8d18 <_ZN3NPC14setTransparentEbf+0x628>
  4a8b7c:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8b80:	e59f2194 	ldr	r2, [pc, #404]	; 4a8d1c <_ZN3NPC14setTransparentEbf+0x62c>
  4a8b84:	e59f3194 	ldr	r3, [pc, #404]	; 4a8d20 <_ZN3NPC14setTransparentEbf+0x630>
  4a8b88:	e08f0000 	add	r0, pc, r0
  4a8b8c:	e08f2002 	add	r2, pc, r2
  4a8b90:	e08f3003 	add	r3, pc, r3
  4a8b94:	ebfb21f9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8b98:	e5950004 	ldr	r0, [r5, #4]
  4a8b9c:	eaffff02 	b	4a87ac <_ZN3NPC14setTransparentEbf+0xbc>
  4a8ba0:	e59f017c 	ldr	r0, [pc, #380]	; 4a8d24 <_ZN3NPC14setTransparentEbf+0x634>
  4a8ba4:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8ba8:	e59f2178 	ldr	r2, [pc, #376]	; 4a8d28 <_ZN3NPC14setTransparentEbf+0x638>
  4a8bac:	e59f3178 	ldr	r3, [pc, #376]	; 4a8d2c <_ZN3NPC14setTransparentEbf+0x63c>
  4a8bb0:	e08f0000 	add	r0, pc, r0
  4a8bb4:	e08f2002 	add	r2, pc, r2
  4a8bb8:	e08f3003 	add	r3, pc, r3
  4a8bbc:	ebfb21ef 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8bc0:	e59d0010 	ldr	r0, [sp, #16]
  4a8bc4:	eaffff61 	b	4a8950 <_ZN3NPC14setTransparentEbf+0x260>
  4a8bc8:	e59f0160 	ldr	r0, [pc, #352]	; 4a8d30 <_ZN3NPC14setTransparentEbf+0x640>
  4a8bcc:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8bd0:	e59f215c 	ldr	r2, [pc, #348]	; 4a8d34 <_ZN3NPC14setTransparentEbf+0x644>
  4a8bd4:	e59f315c 	ldr	r3, [pc, #348]	; 4a8d38 <_ZN3NPC14setTransparentEbf+0x648>
  4a8bd8:	e08f0000 	add	r0, pc, r0
  4a8bdc:	e08f2002 	add	r2, pc, r2
  4a8be0:	e08f3003 	add	r3, pc, r3
  4a8be4:	ebfb21e5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8be8:	e59d0010 	ldr	r0, [sp, #16]
  4a8bec:	eafffef8 	b	4a87d4 <_ZN3NPC14setTransparentEbf+0xe4>
  4a8bf0:	e59f0144 	ldr	r0, [pc, #324]	; 4a8d3c <_ZN3NPC14setTransparentEbf+0x64c>
  4a8bf4:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8bf8:	e59f2140 	ldr	r2, [pc, #320]	; 4a8d40 <_ZN3NPC14setTransparentEbf+0x650>
  4a8bfc:	e59f3140 	ldr	r3, [pc, #320]	; 4a8d44 <_ZN3NPC14setTransparentEbf+0x654>
  4a8c00:	e08f0000 	add	r0, pc, r0
  4a8c04:	e08f2002 	add	r2, pc, r2
  4a8c08:	e08f3003 	add	r3, pc, r3
  4a8c0c:	ebfb21db 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8c10:	e59d3010 	ldr	r3, [sp, #16]
  4a8c14:	e5c35008 	strb	r5, [r3, #8]
  4a8c18:	eaffff53 	b	4a896c <_ZN3NPC14setTransparentEbf+0x27c>
  4a8c1c:	e59f0124 	ldr	r0, [pc, #292]	; 4a8d48 <_ZN3NPC14setTransparentEbf+0x658>
  4a8c20:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8c24:	e59f2120 	ldr	r2, [pc, #288]	; 4a8d4c <_ZN3NPC14setTransparentEbf+0x65c>
  4a8c28:	e59f3120 	ldr	r3, [pc, #288]	; 4a8d50 <_ZN3NPC14setTransparentEbf+0x660>
  4a8c2c:	e08f0000 	add	r0, pc, r0
  4a8c30:	e08f2002 	add	r2, pc, r2
  4a8c34:	e08f3003 	add	r3, pc, r3
  4a8c38:	ebfb21d0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8c3c:	e5950004 	ldr	r0, [r5, #4]
  4a8c40:	eaffff8c 	b	4a8a78 <_ZN3NPC14setTransparentEbf+0x388>
  4a8c44:	e59f0108 	ldr	r0, [pc, #264]	; 4a8d54 <_ZN3NPC14setTransparentEbf+0x664>
  4a8c48:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8c4c:	e59f2104 	ldr	r2, [pc, #260]	; 4a8d58 <_ZN3NPC14setTransparentEbf+0x668>
  4a8c50:	e59f3104 	ldr	r3, [pc, #260]	; 4a8d5c <_ZN3NPC14setTransparentEbf+0x66c>
  4a8c54:	e08f0000 	add	r0, pc, r0
  4a8c58:	e08f2002 	add	r2, pc, r2
  4a8c5c:	e08f3003 	add	r3, pc, r3
  4a8c60:	ebfb21c6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8c64:	e59d5010 	ldr	r5, [sp, #16]
  4a8c68:	eaffff7f 	b	4a8a6c <_ZN3NPC14setTransparentEbf+0x37c>
  4a8c6c:	e59f00ec 	ldr	r0, [pc, #236]	; 4a8d60 <_ZN3NPC14setTransparentEbf+0x670>
  4a8c70:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8c74:	e59f20e8 	ldr	r2, [pc, #232]	; 4a8d64 <_ZN3NPC14setTransparentEbf+0x674>
  4a8c78:	e59f30e8 	ldr	r3, [pc, #232]	; 4a8d68 <_ZN3NPC14setTransparentEbf+0x678>
  4a8c7c:	e08f0000 	add	r0, pc, r0
  4a8c80:	e08f2002 	add	r2, pc, r2
  4a8c84:	e08f3003 	add	r3, pc, r3
  4a8c88:	ebfb21bc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8c8c:	e59d5010 	ldr	r5, [sp, #16]
  4a8c90:	eaffff81 	b	4a8a9c <_ZN3NPC14setTransparentEbf+0x3ac>
  4a8c94:	e59f00d0 	ldr	r0, [pc, #208]	; 4a8d6c <_ZN3NPC14setTransparentEbf+0x67c>
  4a8c98:	e3a010a6 	mov	r1, #166	; 0xa6
  4a8c9c:	e59f20cc 	ldr	r2, [pc, #204]	; 4a8d70 <_ZN3NPC14setTransparentEbf+0x680>
  4a8ca0:	e59f30cc 	ldr	r3, [pc, #204]	; 4a8d74 <_ZN3NPC14setTransparentEbf+0x684>
  4a8ca4:	e08f0000 	add	r0, pc, r0
  4a8ca8:	e08f2002 	add	r2, pc, r2
  4a8cac:	e08f3003 	add	r3, pc, r3
  4a8cb0:	ebfb21b2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a8cb4:	e5950004 	ldr	r0, [r5, #4]
  4a8cb8:	eaffff7d 	b	4a8ab4 <_ZN3NPC14setTransparentEbf+0x3c4>
  4a8cbc:	00000000 	.word	0x00000000
  4a8cc0:	0089c5cc 	.word	0x0089c5cc
  4a8cc4:	0088166c 	.word	0x0088166c
  4a8cc8:	008816a0 	.word	0x008816a0
  4a8ccc:	008c2aac 	.word	0x008c2aac
  4a8cd0:	00884260 	.word	0x00884260
  4a8cd4:	00881538 	.word	0x00881538
  4a8cd8:	008814f0 	.word	0x008814f0
  4a8cdc:	0089c434 	.word	0x0089c434
  4a8ce0:	008c2930 	.word	0x008c2930
  4a8ce4:	008840e4 	.word	0x008840e4
  4a8ce8:	00892298 	.word	0x00892298
  4a8cec:	0089223c 	.word	0x0089223c
  4a8cf0:	00884f0c 	.word	0x00884f0c
  4a8cf4:	00881284 	.word	0x00881284
  4a8cf8:	0089c068 	.word	0x0089c068
  4a8cfc:	008812b8 	.word	0x008812b8
  4a8d00:	0088125c 	.word	0x0088125c
  4a8d04:	0089c0e8 	.word	0x0089c0e8
  4a8d08:	00881290 	.word	0x00881290
  4a8d0c:	00881234 	.word	0x00881234
  4a8d10:	0089c0c0 	.word	0x0089c0c0
  4a8d14:	00881268 	.word	0x00881268
  4a8d18:	0088120c 	.word	0x0088120c
  4a8d1c:	0089c098 	.word	0x0089c098
  4a8d20:	00881240 	.word	0x00881240
  4a8d24:	008811e4 	.word	0x008811e4
  4a8d28:	0089bfc8 	.word	0x0089bfc8
  4a8d2c:	00881218 	.word	0x00881218
  4a8d30:	008811bc 	.word	0x008811bc
  4a8d34:	0089bfa0 	.word	0x0089bfa0
  4a8d38:	008811f0 	.word	0x008811f0
  4a8d3c:	00881194 	.word	0x00881194
  4a8d40:	0089bf78 	.word	0x0089bf78
  4a8d44:	008811c8 	.word	0x008811c8
  4a8d48:	00881168 	.word	0x00881168
  4a8d4c:	0089bff4 	.word	0x0089bff4
  4a8d50:	0088119c 	.word	0x0088119c
  4a8d54:	00881140 	.word	0x00881140
  4a8d58:	0089bf24 	.word	0x0089bf24
  4a8d5c:	00881174 	.word	0x00881174
  4a8d60:	00881118 	.word	0x00881118
  4a8d64:	0089befc 	.word	0x0089befc
  4a8d68:	0088114c 	.word	0x0088114c
  4a8d6c:	008810f0 	.word	0x008810f0
  4a8d70:	0089bf7c 	.word	0x0089bf7c
  4a8d74:	00881124 	.word	0x00881124

/* _ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb
 * CByteStream::SetDictionary(std::vector<std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> >, std::allocator<std::basic_string<char, std::char_traits<char>, glitch::core::SAllocator<char, (glitch::memory::E_MEMORY_HINT)0> > > >&, std::vector<std::basic_string<wchar_t, std::char_traits<wchar_t>, glitch::core::SAllocator<wchar_t, (glitch::memory::E_MEMORY_HINT)0> >, std::allocator<std::basic_string<wchar_t, std::char_traits<wchar_t>, glitch::core::SAllocator<wchar_t, (glitch::memory::E_MEMORY_HINT)0> > > >&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4488
 * Address: 0x00534880  Size: 0x3bc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4488
 * Status: analysis listing
 */

00534880 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb>:
  534880:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  534884:	e1a09002 	mov	r9, r2
  534888:	e5906020 	ldr	r6, [r0, #32]
  53488c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  534890:	e590201c 	ldr	r2, [r0, #28]
  534894:	e1a04000 	mov	r4, r0
  534898:	e59fc390 	ldr	ip, [pc, #912]	; 534c30 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x3b0>
  53489c:	e1a05001 	mov	r5, r1
  5348a0:	e1520006 	cmp	r2, r6
  5348a4:	e58d3010 	str	r3, [sp, #16]
  5348a8:	e08fc00c 	add	ip, pc, ip
  5348ac:	e3a03001 	mov	r3, #1	; 0x1
  5348b0:	e5c03034 	strb	r3, [r0, #52]
  5348b4:	0a000091 	beq	534b00 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x280>
  5348b8:	e59f3374 	ldr	r3, [pc, #884]	; 534c34 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x3b4>
  5348bc:	e1a07002 	mov	r7, r2
  5348c0:	e79ca003 	ldr	sl, [ip, r3]
  5348c4:	e58d300c 	str	r3, [sp, #12]
  5348c8:	e4978004 	ldr	r8, [r7], #4
  5348cc:	e248800c 	sub	r8, r8, #12	; 0xc
  5348d0:	e158000a 	cmp	r8, sl
  5348d4:	1a000097 	bne	534b38 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x2b8>
  5348d8:	e1560007 	cmp	r6, r7
  5348dc:	1afffff9 	bne	5348c8 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x48>
  5348e0:	e5943028 	ldr	r3, [r4, #40]
  5348e4:	e594b02c 	ldr	fp, [r4, #44]
  5348e8:	e5842020 	str	r2, [r4, #32]
  5348ec:	e153000b 	cmp	r3, fp
  5348f0:	0a00007e 	beq	534af0 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x270>
  5348f4:	e59f133c 	ldr	r1, [pc, #828]	; 534c38 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x3b8>
  5348f8:	e1a06003 	mov	r6, r3
  5348fc:	e79c8001 	ldr	r8, [ip, r1]
  534900:	e58d1008 	str	r1, [sp, #8]
  534904:	e4967004 	ldr	r7, [r6], #4
  534908:	e247700c 	sub	r7, r7, #12	; 0xc
  53490c:	e1570008 	cmp	r7, r8
  534910:	1a000096 	bne	534b70 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x2f0>
  534914:	e15b0006 	cmp	fp, r6
  534918:	1afffff9 	bne	534904 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x84>
  53491c:	e584302c 	str	r3, [r4, #44]
  534920:	e28d2028 	add	r2, sp, #40	; 0x28
  534924:	e59d600c 	ldr	r6, [sp, #12]
  534928:	e284001c 	add	r0, r4, #28	; 0x1c
  53492c:	e5951004 	ldr	r1, [r5, #4]
  534930:	e5953000 	ldr	r3, [r5]
  534934:	e79ce006 	ldr	lr, [ip, r6]
  534938:	e0631001 	rsb	r1, r3, r1
  53493c:	e28ee00c 	add	lr, lr, #12	; 0xc
  534940:	e522e008 	str	lr, [r2, #-8]!
  534944:	e1a01141 	asr	r1, r1, #2
  534948:	e58dc000 	str	ip, [sp]
  53494c:	eb004f1b 	bl	5485c0 <_ZNSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS2_6memory13E_MEMORY_HINTE0EEEESaIS8_EE6resizeEjS8_>
  534950:	e59d6020 	ldr	r6, [sp, #32]
  534954:	e59dc000 	ldr	ip, [sp]
  534958:	e246600c 	sub	r6, r6, #12	; 0xc
  53495c:	e156000a 	cmp	r6, sl
  534960:	1a0000a0 	bne	534be8 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x368>
  534964:	e59d6008 	ldr	r6, [sp, #8]
  534968:	e28d2028 	add	r2, sp, #40	; 0x28
  53496c:	e599e004 	ldr	lr, [r9, #4]
  534970:	e2840028 	add	r0, r4, #40	; 0x28
  534974:	e5991000 	ldr	r1, [r9]
  534978:	e79c3006 	ldr	r3, [ip, r6]
  53497c:	e061100e 	rsb	r1, r1, lr
  534980:	e283300c 	add	r3, r3, #12	; 0xc
  534984:	e522300c 	str	r3, [r2, #-12]!
  534988:	e1a01141 	asr	r1, r1, #2
  53498c:	eb004f2f 	bl	548650 <_ZNSt6vectorISbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS2_6memory13E_MEMORY_HINTE0EEEESaIS8_EE6resizeEjS8_>
  534990:	e59d601c 	ldr	r6, [sp, #28]
  534994:	e246600c 	sub	r6, r6, #12	; 0xc
  534998:	e1560008 	cmp	r6, r8
  53499c:	1a00009b 	bne	534c10 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x390>
  5349a0:	e5950004 	ldr	r0, [r5, #4]
  5349a4:	e5952000 	ldr	r2, [r5]
  5349a8:	e0623000 	rsb	r3, r2, r0
  5349ac:	e1b03123 	lsrs	r3, r3, #2
  5349b0:	0a00001d 	beq	534a2c <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x1ac>
  5349b4:	e3a06000 	mov	r6, #0	; 0x0
  5349b8:	e28d1024 	add	r1, sp, #36	; 0x24
  5349bc:	e58d800c 	str	r8, [sp, #12]
  5349c0:	e58d1008 	str	r1, [sp, #8]
  5349c4:	e58d9014 	str	r9, [sp, #20]
  5349c8:	e594701c 	ldr	r7, [r4, #28]
  5349cc:	e1a08106 	lsl	r8, r6, #2
  5349d0:	e792b106 	ldr	fp, [r2, r6, lsl #2]
  5349d4:	e7979106 	ldr	r9, [r7, r6, lsl #2]
  5349d8:	e159000b 	cmp	r9, fp
  5349dc:	0a00000c 	beq	534a14 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x194>
  5349e0:	e24bb00c 	sub	fp, fp, #12	; 0xc
  5349e4:	e59b3008 	ldr	r3, [fp, #8]
  5349e8:	e3530000 	cmp	r3, #0	; 0x0
  5349ec:	ba000031 	blt	534ab8 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x238>
  5349f0:	e15b000a 	cmp	fp, sl
  5349f4:	1a00004a 	bne	534b24 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x2a4>
  5349f8:	e28bb00c 	add	fp, fp, #12	; 0xc
  5349fc:	e249900c 	sub	r9, r9, #12	; 0xc
  534a00:	e159000a 	cmp	r9, sl
  534a04:	1a00006f 	bne	534bc8 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x348>
  534a08:	e787b008 	str	fp, [r7, r8]
  534a0c:	e5950004 	ldr	r0, [r5, #4]
  534a10:	e5952000 	ldr	r2, [r5]
  534a14:	e0623000 	rsb	r3, r2, r0
  534a18:	e2866001 	add	r6, r6, #1	; 0x1
  534a1c:	e1560143 	cmp	r6, r3, asr #2
  534a20:	3affffe8 	bcc	5349c8 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x148>
  534a24:	e59d800c 	ldr	r8, [sp, #12]
  534a28:	e59d9014 	ldr	r9, [sp, #20]
  534a2c:	e5992004 	ldr	r2, [r9, #4]
  534a30:	e5993000 	ldr	r3, [r9]
  534a34:	e0631002 	rsb	r1, r3, r2
  534a38:	e1b01121 	lsrs	r1, r1, #2
  534a3c:	0a000019 	beq	534aa8 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x228>
  534a40:	e3a05000 	mov	r5, #0	; 0x0
  534a44:	e28d6024 	add	r6, sp, #36	; 0x24
  534a48:	e58d6008 	str	r6, [sp, #8]
  534a4c:	e5946028 	ldr	r6, [r4, #40]
  534a50:	e1a07105 	lsl	r7, r5, #2
  534a54:	e793b105 	ldr	fp, [r3, r5, lsl #2]
  534a58:	e796a105 	ldr	sl, [r6, r5, lsl #2]
  534a5c:	e15a000b 	cmp	sl, fp
  534a60:	0a00000c 	beq	534a98 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x218>
  534a64:	e24bb00c 	sub	fp, fp, #12	; 0xc
  534a68:	e59b3008 	ldr	r3, [fp, #8]
  534a6c:	e3530000 	cmp	r3, #0	; 0x0
  534a70:	ba000017 	blt	534ad4 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x254>
  534a74:	e15b0008 	cmp	fp, r8
  534a78:	1a000024 	bne	534b10 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x290>
  534a7c:	e28bb00c 	add	fp, fp, #12	; 0xc
  534a80:	e24aa00c 	sub	sl, sl, #12	; 0xc
  534a84:	e15a0008 	cmp	sl, r8
  534a88:	1a000046 	bne	534ba8 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x328>
  534a8c:	e786b007 	str	fp, [r6, r7]
  534a90:	e5992004 	ldr	r2, [r9, #4]
  534a94:	e5993000 	ldr	r3, [r9]
  534a98:	e0631002 	rsb	r1, r3, r2
  534a9c:	e2855001 	add	r5, r5, #1	; 0x1
  534aa0:	e1550141 	cmp	r5, r1, asr #2
  534aa4:	3affffe8 	bcc	534a4c <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x1cc>
  534aa8:	e59d1010 	ldr	r1, [sp, #16]
  534aac:	e5c41035 	strb	r1, [r4, #53]
  534ab0:	e28dd02c 	add	sp, sp, #44	; 0x2c
  534ab4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  534ab8:	e1a0000b 	mov	r0, fp
  534abc:	e59d1008 	ldr	r1, [sp, #8]
  534ac0:	e3a02000 	mov	r2, #0	; 0x0
  534ac4:	ebff8f9a 	bl	518934 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep8_M_cloneERKS6_j>
  534ac8:	e7979008 	ldr	r9, [r7, r8]
  534acc:	e1a0b000 	mov	fp, r0
  534ad0:	eaffffc9 	b	5349fc <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x17c>
  534ad4:	e1a0000b 	mov	r0, fp
  534ad8:	e59d1008 	ldr	r1, [sp, #8]
  534adc:	e3a02000 	mov	r2, #0	; 0x0
  534ae0:	eb005194 	bl	549138 <_ZNSbIwSt11char_traitsIwEN6glitch4core10SAllocatorIwLNS1_6memory13E_MEMORY_HINTE0EEEE4_Rep8_M_cloneERKS6_j>
  534ae4:	e796a007 	ldr	sl, [r6, r7]
  534ae8:	e1a0b000 	mov	fp, r0
  534aec:	eaffffe3 	b	534a80 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x200>
  534af0:	e59f6140 	ldr	r6, [pc, #320]	; 534c38 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x3b8>
  534af4:	e58d6008 	str	r6, [sp, #8]
  534af8:	e79c8006 	ldr	r8, [ip, r6]
  534afc:	eaffff86 	b	53491c <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x9c>
  534b00:	e59f112c 	ldr	r1, [pc, #300]	; 534c34 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x3b4>
  534b04:	e58d100c 	str	r1, [sp, #12]
  534b08:	e79ca001 	ldr	sl, [ip, r1]
  534b0c:	eaffff73 	b	5348e0 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x60>
  534b10:	e28b0008 	add	r0, fp, #8	; 0x8
  534b14:	e3a01001 	mov	r1, #1	; 0x1
  534b18:	eb1d3d39 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  534b1c:	e796a007 	ldr	sl, [r6, r7]
  534b20:	eaffffd5 	b	534a7c <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x1fc>
  534b24:	e28b0008 	add	r0, fp, #8	; 0x8
  534b28:	e3a01001 	mov	r1, #1	; 0x1
  534b2c:	eb1d3d34 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  534b30:	e7979008 	ldr	r9, [r7, r8]
  534b34:	eaffffaf 	b	5349f8 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x178>
  534b38:	e3e01000 	mvn	r1, #0	; 0x0
  534b3c:	e2880008 	add	r0, r8, #8	; 0x8
  534b40:	e58d2004 	str	r2, [sp, #4]
  534b44:	e58dc000 	str	ip, [sp]
  534b48:	eb1d3ce4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534b4c:	e59d2004 	ldr	r2, [sp, #4]
  534b50:	e59dc000 	ldr	ip, [sp]
  534b54:	e3500000 	cmp	r0, #0	; 0x0
  534b58:	caffff5e 	bgt	5348d8 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x58>
  534b5c:	e1a00008 	mov	r0, r8
  534b60:	ebf95e65 	bl	38c4fc <_Z10GlitchFreePv>
  534b64:	e59dc000 	ldr	ip, [sp]
  534b68:	e59d2004 	ldr	r2, [sp, #4]
  534b6c:	eaffff59 	b	5348d8 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x58>
  534b70:	e3e01000 	mvn	r1, #0	; 0x0
  534b74:	e2870008 	add	r0, r7, #8	; 0x8
  534b78:	e58d3004 	str	r3, [sp, #4]
  534b7c:	e58dc000 	str	ip, [sp]
  534b80:	eb1d3cd6 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534b84:	e59d3004 	ldr	r3, [sp, #4]
  534b88:	e59dc000 	ldr	ip, [sp]
  534b8c:	e3500000 	cmp	r0, #0	; 0x0
  534b90:	caffff5f 	bgt	534914 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x94>
  534b94:	e1a00007 	mov	r0, r7
  534b98:	ebf95e57 	bl	38c4fc <_Z10GlitchFreePv>
  534b9c:	e59dc000 	ldr	ip, [sp]
  534ba0:	e59d3004 	ldr	r3, [sp, #4]
  534ba4:	eaffff5a 	b	534914 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x94>
  534ba8:	e28a0008 	add	r0, sl, #8	; 0x8
  534bac:	e3e01000 	mvn	r1, #0	; 0x0
  534bb0:	eb1d3cca 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534bb4:	e3500000 	cmp	r0, #0	; 0x0
  534bb8:	caffffb3 	bgt	534a8c <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x20c>
  534bbc:	e1a0000a 	mov	r0, sl
  534bc0:	ebf95e4d 	bl	38c4fc <_Z10GlitchFreePv>
  534bc4:	eaffffb0 	b	534a8c <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x20c>
  534bc8:	e2890008 	add	r0, r9, #8	; 0x8
  534bcc:	e3e01000 	mvn	r1, #0	; 0x0
  534bd0:	eb1d3cc2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534bd4:	e3500000 	cmp	r0, #0	; 0x0
  534bd8:	caffff8a 	bgt	534a08 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x188>
  534bdc:	e1a00009 	mov	r0, r9
  534be0:	ebf95e45 	bl	38c4fc <_Z10GlitchFreePv>
  534be4:	eaffff87 	b	534a08 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x188>
  534be8:	e2860008 	add	r0, r6, #8	; 0x8
  534bec:	e3e01000 	mvn	r1, #0	; 0x0
  534bf0:	eb1d3cba 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534bf4:	e59dc000 	ldr	ip, [sp]
  534bf8:	e3500000 	cmp	r0, #0	; 0x0
  534bfc:	caffff58 	bgt	534964 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0xe4>
  534c00:	e1a00006 	mov	r0, r6
  534c04:	ebf95e3c 	bl	38c4fc <_Z10GlitchFreePv>
  534c08:	e59dc000 	ldr	ip, [sp]
  534c0c:	eaffff54 	b	534964 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0xe4>
  534c10:	e2860008 	add	r0, r6, #8	; 0x8
  534c14:	e3e01000 	mvn	r1, #0	; 0x0
  534c18:	eb1d3cb0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  534c1c:	e3500000 	cmp	r0, #0	; 0x0
  534c20:	caffff5e 	bgt	5349a0 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x120>
  534c24:	e1a00006 	mov	r0, r6
  534c28:	ebf95e33 	bl	38c4fc <_Z10GlitchFreePv>
  534c2c:	eaffff5b 	b	5349a0 <_ZN11CByteStream13SetDictionaryERSt6vectorISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESaIS9_EERS0_ISbIwS1_IwENS5_IwLS7_0EEEESaISF_EEb+0x120>
  534c30:	00950bfc 	.word	0x00950bfc
  534c34:	00002a74 	.word	0x00002a74
  534c38:	00001f3c 	.word	0x00001f3c

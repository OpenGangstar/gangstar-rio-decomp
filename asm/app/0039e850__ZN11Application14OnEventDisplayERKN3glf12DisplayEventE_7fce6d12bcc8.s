/* _ZN11Application14OnEventDisplayERKN3glf12DisplayEventE
 * Application::OnEventDisplay(glf::DisplayEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7315
 * Address: 0x0039e850  Size: 0x103c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 7315
 * Status: analysis listing
 */

0039e850 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE>:
  39e850:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  39e854:	e59f40f8 	ldr	r4, [pc, #248]	; 39e954 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x104>
  39e858:	e5d13047 	ldrb	r3, [r1, #71]
  39e85c:	e24ddfc7 	sub	sp, sp, #796	; 0x31c
  39e860:	e1a05001 	mov	r5, r1
  39e864:	e1a07000 	mov	r7, r0
  39e868:	e08f4004 	add	r4, pc, r4
  39e86c:	e3530004 	cmp	r3, #4	; 0x4
  39e870:	908ff103 	addls	pc, pc, r3, lsl #2
  39e874:	ea00000d 	b	39e8b0 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x60>
  39e878:	ea00000e 	b	39e8b8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x68>
  39e87c:	ea000051 	b	39e9c8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x178>
  39e880:	ea00036a 	b	39f630 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xde0>
  39e884:	ea000000 	b	39e88c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x3c>
  39e888:	ea000005 	b	39e8a4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x54>
  39e88c:	e59f00c4 	ldr	r0, [pc, #196]	; 39e958 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x108>
  39e890:	e08f0000 	add	r0, pc, r0
  39e894:	ebff47cb 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  39e898:	e5d55045 	ldrb	r5, [r5, #69]
  39e89c:	e3550001 	cmp	r5, #1	; 0x1
  39e8a0:	0a000387 	beq	39f6c4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xe74>
  39e8a4:	e3a00001 	mov	r0, #1	; 0x1
  39e8a8:	e28ddfc7 	add	sp, sp, #796	; 0x31c
  39e8ac:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  39e8b0:	e3a00000 	mov	r0, #0	; 0x0
  39e8b4:	eafffffb 	b	39e8a8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x58>
  39e8b8:	e59f009c 	ldr	r0, [pc, #156]	; 39e95c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x10c>
  39e8bc:	e08f0000 	add	r0, pc, r0
  39e8c0:	ebff47c0 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  39e8c4:	e5d53045 	ldrb	r3, [r5, #69]
  39e8c8:	e3530001 	cmp	r3, #1	; 0x1
  39e8cc:	1afffff4 	bne	39e8a4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x54>
  39e8d0:	e5d53046 	ldrb	r3, [r5, #70]
  39e8d4:	e3530000 	cmp	r3, #0	; 0x0
  39e8d8:	0afffff1 	beq	39e8a4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x54>
  39e8dc:	e3a06000 	mov	r6, #0	; 0x0
  39e8e0:	e3e08000 	mvn	r8, #0	; 0x0
  39e8e4:	e1a04006 	mov	r4, r6
  39e8e8:	e0851104 	add	r1, r5, r4, lsl #2
  39e8ec:	e1a00007 	mov	r0, r7
  39e8f0:	e2811004 	add	r1, r1, #4	; 0x4
  39e8f4:	eb0003e5 	bl	39f890 <_ZN11Application21IsResolutionSupportedERKN3glf5PointItEE>
  39e8f8:	e0853006 	add	r3, r5, r6
  39e8fc:	e2866004 	add	r6, r6, #4	; 0x4
  39e900:	e3500000 	cmp	r0, #0	; 0x0
  39e904:	0a000009 	beq	39e930 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xe0>
  39e908:	e1d320b6 	ldrh	r2, [r3, #6]
  39e90c:	e0851108 	add	r1, r5, r8, lsl #2
  39e910:	e3520e2d 	cmp	r2, #720	; 0x2d0
  39e914:	0a000382 	beq	39f724 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xed4>
  39e918:	e3780001 	cmn	r8, #1	; 0x1
  39e91c:	0a000366 	beq	39f6bc <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xe6c>
  39e920:	e1d320b4 	ldrh	r2, [r3, #4]
  39e924:	e1d130b4 	ldrh	r3, [r1, #4]
  39e928:	e1520003 	cmp	r2, r3
  39e92c:	8a000362 	bhi	39f6bc <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xe6c>
  39e930:	e5d53046 	ldrb	r3, [r5, #70]
  39e934:	e2844001 	add	r4, r4, #1	; 0x1
  39e938:	e1530004 	cmp	r3, r4
  39e93c:	caffffe9 	bgt	39e8e8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x98>
  39e940:	e3780001 	cmn	r8, #1	; 0x1
  39e944:	0affffd6 	beq	39e8a4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x54>
  39e948:	e5c58044 	strb	r8, [r5, #68]
  39e94c:	e3a00001 	mov	r0, #1	; 0x1
  39e950:	eaffffd4 	b	39e8a8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x58>
  39e954:	00ae6c3c 	.word	0x00ae6c3c
  39e958:	0098c0a8 	.word	0x0098c0a8
  39e95c:	0098c054 	.word	0x0098c054
  39e960:	0098bf50 	.word	0x0098bf50
  39e964:	000037e0 	.word	0x000037e0
  39e968:	000010bc 	.word	0x000010bc
  39e96c:	00a1446c 	.word	0x00a1446c
  39e970:	009c62ac 	.word	0x009c62ac
  39e974:	0098b758 	.word	0x0098b758
  39e978:	0098b73c 	.word	0x0098b73c
  39e97c:	0098b738 	.word	0x0098b738
  39e980:	009f1afc 	.word	0x009f1afc
  39e984:	009fecb0 	.word	0x009fecb0
  39e988:	00004b4c 	.word	0x00004b4c
  39e98c:	0098b01c 	.word	0x0098b01c
  39e990:	009f1840 	.word	0x009f1840
  39e994:	0098afe0 	.word	0x0098afe0
  39e998:	0098af90 	.word	0x0098af90
  39e99c:	00a0f7f0 	.word	0x00a0f7f0
  39e9a0:	0098af28 	.word	0x0098af28
  39e9a4:	000012c8 	.word	0x000012c8
  39e9a8:	0098aef8 	.word	0x0098aef8
  39e9ac:	0098aed4 	.word	0x0098aed4
  39e9b0:	0098aeb0 	.word	0x0098aeb0
  39e9b4:	0098ae90 	.word	0x0098ae90
  39e9b8:	3ccccccd 	.word	0x3ccccccd
  39e9bc:	0098b2f4 	.word	0x0098b2f4
  39e9c0:	0000247c 	.word	0x0000247c
  39e9c4:	00001304 	.word	0x00001304
  39e9c8:	e51f0070 	ldr	r0, [pc, #-112]	; 39e960 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x110>
  39e9cc:	e08f0000 	add	r0, pc, r0
  39e9d0:	ebff477c 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  39e9d4:	e5d53045 	ldrb	r3, [r5, #69]
  39e9d8:	e3530001 	cmp	r3, #1	; 0x1
  39e9dc:	1affffb0 	bne	39e8a4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x54>
  39e9e0:	e51f3084 	ldr	r3, [pc, #-132]	; 39e964 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x114>
  39e9e4:	e7943003 	ldr	r3, [r4, r3]
  39e9e8:	e5d33000 	ldrb	r3, [r3]
  39e9ec:	e3530000 	cmp	r3, #0	; 0x0
  39e9f0:	0eb77a00 	fconstseq	s14, #112
  39e9f4:	151f3094 	ldrne	r3, [pc, #-148]	; 39e968 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x118>
  39e9f8:	17943003 	ldrne	r3, [r4, r3]
  39e9fc:	1d937a00 	fldsne	s14, [r3]
  39ea00:	e5d5e044 	ldrb	lr, [r5, #68]
  39ea04:	e307cb2c 	movw	ip, #31532	; 0x7b2c
  39ea08:	e340c001 	movt	ip, #1	; 0x1
  39ea0c:	ed5f7a17 	flds	s15, [pc, #-92]
  39ea10:	e3070b30 	movw	r0, #31536	; 0x7b30
  39ea14:	e3071b40 	movw	r1, #31552	; 0x7b40
  39ea18:	e085e10e 	add	lr, r5, lr, lsl #2
  39ea1c:	e3072b44 	movw	r2, #31556	; 0x7b44
  39ea20:	e3073b16 	movw	r3, #31510	; 0x7b16
  39ea24:	e3401001 	movt	r1, #1	; 0x1
  39ea28:	e1dee0b4 	ldrh	lr, [lr, #4]
  39ea2c:	ee06ea90 	fmsr	s13, lr
  39ea30:	eef86ae6 	fsitos	s13, s13
  39ea34:	e28de024 	add	lr, sp, #36	; 0x24
  39ea38:	e58de010 	str	lr, [sp, #16]
  39ea3c:	e3403001 	movt	r3, #1	; 0x1
  39ea40:	e3400001 	movt	r0, #1	; 0x1
  39ea44:	e3402001 	movt	r2, #1	; 0x1
  39ea48:	ee666a87 	fmuls	s13, s13, s14
  39ea4c:	eefd6ae6 	ftosizs	s13, s13
  39ea50:	ee16ea90 	fmrs	lr, s13
  39ea54:	e787e00c 	str	lr, [r7, ip]
  39ea58:	e5d5c044 	ldrb	ip, [r5, #68]
  39ea5c:	eef86ae6 	fsitos	s13, s13
  39ea60:	e085510c 	add	r5, r5, ip, lsl #2
  39ea64:	e1d550b6 	ldrh	r5, [r5, #6]
  39ea68:	ee065a10 	fmsr	s12, r5
  39ea6c:	eeb86ac6 	fsitos	s12, s12
  39ea70:	ee267a07 	fmuls	s14, s12, s14
  39ea74:	eebd7ac7 	ftosizs	s14, s14
  39ea78:	eeb86ac7 	fsitos	s12, s14
  39ea7c:	ee17ca10 	fmrs	ip, s14
  39ea80:	e787c000 	str	ip, [r7, r0]
  39ea84:	ee666aa7 	fmuls	s13, s13, s15
  39ea88:	ee667a27 	fmuls	s15, s12, s15
  39ea8c:	eebd7ae6 	ftosizs	s14, s13
  39ea90:	eefd7ae7 	ftosizs	s15, s15
  39ea94:	ee17ea10 	fmrs	lr, s14
  39ea98:	e787e001 	str	lr, [r7, r1]
  39ea9c:	ee170a90 	fmrs	r0, s15
  39eaa0:	e7870002 	str	r0, [r7, r2]
  39eaa4:	e3a02001 	mov	r2, #1	; 0x1
  39eaa8:	e7c72003 	strb	r2, [r7, r3]
  39eaac:	ebffb033 	bl	38ab80 <_ZN11Application7getTimeEv>
  39eab0:	e51f30f8 	ldr	r3, [pc, #-248]	; 39e9c0 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x170>
  39eab4:	e7943003 	ldr	r3, [r4, r3]
  39eab8:	ee050a10 	fmsr	s10, r0
  39eabc:	eeb87b45 	fuitod	d7, s10
  39eac0:	ed837b00 	vstr	d7, [r3]
  39eac4:	eb224855 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  39eac8:	e30531f1 	movw	r3, #20977	; 0x51f1
  39eacc:	e58d330c 	str	r3, [sp, #780]
  39ead0:	e51f3114 	ldr	r3, [pc, #-276]	; 39e9c4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x174>
  39ead4:	e7943003 	ldr	r3, [r4, r3]
  39ead8:	e5933000 	ldr	r3, [r3]
  39eadc:	e58d301c 	str	r3, [sp, #28]
  39eae0:	e1a06000 	mov	r6, r0
  39eae4:	e59d0010 	ldr	r0, [sp, #16]
  39eae8:	eb01ee4b 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  39eaec:	e286c058 	add	ip, r6, #88	; 0x58
  39eaf0:	e596305c 	ldr	r3, [r6, #92]
  39eaf4:	e1a0000c 	mov	r0, ip
  39eaf8:	e3530000 	cmp	r3, #0	; 0x0
  39eafc:	0a000007 	beq	39eb20 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x2d0>
  39eb00:	e59d130c 	ldr	r1, [sp, #780]
  39eb04:	e5932010 	ldr	r2, [r3, #16]
  39eb08:	e1520001 	cmp	r2, r1
  39eb0c:	a1a00003 	movge	r0, r3
  39eb10:	b593300c 	ldrlt	r3, [r3, #12]
  39eb14:	a5933008 	ldrge	r3, [r3, #8]
  39eb18:	e3530000 	cmp	r3, #0	; 0x0
  39eb1c:	1afffff8 	bne	39eb04 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x2b4>
  39eb20:	e15c0000 	cmp	ip, r0
  39eb24:	0a000003 	beq	39eb38 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x2e8>
  39eb28:	e5903010 	ldr	r3, [r0, #16]
  39eb2c:	e59d230c 	ldr	r2, [sp, #780]
  39eb30:	e1520003 	cmp	r2, r3
  39eb34:	aa000000 	bge	39eb3c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x2ec>
  39eb38:	e1a0000c 	mov	r0, ip
  39eb3c:	e15c0000 	cmp	ip, r0
  39eb40:	0a00031b 	beq	39f7b4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf64>
  39eb44:	e28d1fc3 	add	r1, sp, #780	; 0x30c
  39eb48:	e2860054 	add	r0, r6, #84	; 0x54
  39eb4c:	eb019a05 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  39eb50:	e28d3e29 	add	r3, sp, #656	; 0x290
  39eb54:	e58d3014 	str	r3, [sp, #20]
  39eb58:	e28d7e2f 	add	r7, sp, #752	; 0x2f0
  39eb5c:	e3a01007 	mov	r1, #7	; 0x7
  39eb60:	e28dbd0b 	add	fp, sp, #704	; 0x2c0
  39eb64:	e28d9e2b 	add	r9, sp, #688	; 0x2b0
  39eb68:	e28dae2a 	add	sl, sp, #672	; 0x2a0
  39eb6c:	e28d5e2e 	add	r5, sp, #736	; 0x2e0
  39eb70:	e5900000 	ldr	r0, [r0]
  39eb74:	e58d0018 	str	r0, [sp, #24]
  39eb78:	e1a00007 	mov	r0, r7
  39eb7c:	eb1bfc2f 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39eb80:	e51f121c 	ldr	r1, [pc, #-540]	; 39e96c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x11c>
  39eb84:	e1a00007 	mov	r0, r7
  39eb88:	e59d8018 	ldr	r8, [sp, #24]
  39eb8c:	e08f1001 	add	r1, pc, r1
  39eb90:	eb1c04c7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39eb94:	e59d130c 	ldr	r1, [sp, #780]
  39eb98:	e1a03000 	mov	r3, r0
  39eb9c:	e1a0000b 	mov	r0, fp
  39eba0:	e58d300c 	str	r3, [sp, #12]
  39eba4:	eb1bfc59 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39eba8:	e59d300c 	ldr	r3, [sp, #12]
  39ebac:	e1a0100b 	mov	r1, fp
  39ebb0:	e1a00003 	mov	r0, r3
  39ebb4:	eb1c0053 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ebb8:	e1a0000b 	mov	r0, fp
  39ebbc:	eb1bffa0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ebc0:	e51f1258 	ldr	r1, [pc, #-600]	; 39e970 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x120>
  39ebc4:	e1a00007 	mov	r0, r7
  39ebc8:	e08f1001 	add	r1, pc, r1
  39ebcc:	eb1c04b8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ebd0:	e51f1264 	ldr	r1, [pc, #-612]	; 39e974 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x124>
  39ebd4:	e08f1001 	add	r1, pc, r1
  39ebd8:	e1a0b000 	mov	fp, r0
  39ebdc:	e1a00009 	mov	r0, r9
  39ebe0:	eb1bfc9e 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  39ebe4:	e1a01009 	mov	r1, r9
  39ebe8:	e1a0000b 	mov	r0, fp
  39ebec:	eb1c0045 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ebf0:	e1a00009 	mov	r0, r9
  39ebf4:	eb1bff92 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ebf8:	e51f1288 	ldr	r1, [pc, #-648]	; 39e978 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x128>
  39ebfc:	e1a00007 	mov	r0, r7
  39ec00:	e08f1001 	add	r1, pc, r1
  39ec04:	eb1c04aa 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ec08:	e51f1294 	ldr	r1, [pc, #-660]	; 39e97c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x12c>
  39ec0c:	e08f1001 	add	r1, pc, r1
  39ec10:	e1a09000 	mov	r9, r0
  39ec14:	e1a0000a 	mov	r0, sl
  39ec18:	eb1bfc90 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  39ec1c:	e1a0100a 	mov	r1, sl
  39ec20:	e1a00009 	mov	r0, r9
  39ec24:	eb1c0037 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ec28:	e1a0000a 	mov	r0, sl
  39ec2c:	eb1bff84 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ec30:	e3a01007 	mov	r1, #7	; 0x7
  39ec34:	e1a00005 	mov	r0, r5
  39ec38:	eb1bfc00 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39ec3c:	e51f12c4 	ldr	r1, [pc, #-708]	; 39e980 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x130>
  39ec40:	e1a00005 	mov	r0, r5
  39ec44:	e08f1001 	add	r1, pc, r1
  39ec48:	eb1c0499 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ec4c:	e2861098 	add	r1, r6, #152	; 0x98
  39ec50:	e1a0a000 	mov	sl, r0
  39ec54:	e59d0014 	ldr	r0, [sp, #20]
  39ec58:	eb1bfd5a 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  39ec5c:	e1a0000a 	mov	r0, sl
  39ec60:	e59d1014 	ldr	r1, [sp, #20]
  39ec64:	eb1c0027 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ec68:	e59d0014 	ldr	r0, [sp, #20]
  39ec6c:	eb1bff74 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ec70:	e5b8a01c 	ldr	sl, [r8, #28]!
  39ec74:	e15a0008 	cmp	sl, r8
  39ec78:	0a000025 	beq	39ed14 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x4c4>
  39ec7c:	e59a3008 	ldr	r3, [sl, #8]
  39ec80:	e3530000 	cmp	r3, #0	; 0x0
  39ec84:	0a00000c 	beq	39ecbc <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x46c>
  39ec88:	e5931004 	ldr	r1, [r3, #4]
  39ec8c:	e1a00005 	mov	r0, r5
  39ec90:	eb1c0487 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ec94:	e28d9d0a 	add	r9, sp, #640	; 0x280
  39ec98:	e30511f2 	movw	r1, #20978	; 0x51f2
  39ec9c:	e1a0b000 	mov	fp, r0
  39eca0:	e1a00009 	mov	r0, r9
  39eca4:	eb1bfc19 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39eca8:	e1a0000b 	mov	r0, fp
  39ecac:	e1a01009 	mov	r1, r9
  39ecb0:	eb1c0014 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ecb4:	e1a00009 	mov	r0, r9
  39ecb8:	eb1bff61 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ecbc:	e15a0008 	cmp	sl, r8
  39ecc0:	0a000013 	beq	39ed14 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x4c4>
  39ecc4:	e59aa000 	ldr	sl, [sl]
  39ecc8:	e158000a 	cmp	r8, sl
  39eccc:	01a0a008 	moveq	sl, r8
  39ecd0:	0a00000f 	beq	39ed14 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x4c4>
  39ecd4:	e59a3008 	ldr	r3, [sl, #8]
  39ecd8:	e3530000 	cmp	r3, #0	; 0x0
  39ecdc:	0a00000c 	beq	39ed14 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x4c4>
  39ece0:	e5931004 	ldr	r1, [r3, #4]
  39ece4:	e1a00005 	mov	r0, r5
  39ece8:	eb1c0471 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ecec:	e28d9e27 	add	r9, sp, #624	; 0x270
  39ecf0:	e3a01000 	mov	r1, #0	; 0x0
  39ecf4:	e1a0b000 	mov	fp, r0
  39ecf8:	e1a00009 	mov	r0, r9
  39ecfc:	eb1bfc03 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39ed00:	e1a0000b 	mov	r0, fp
  39ed04:	e1a01009 	mov	r1, r9
  39ed08:	eb1bfffe 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ed0c:	e1a00009 	mov	r0, r9
  39ed10:	eb1bff4b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ed14:	e158000a 	cmp	r8, sl
  39ed18:	0a000293 	beq	39f76c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf1c>
  39ed1c:	e59aa000 	ldr	sl, [sl]
  39ed20:	e158000a 	cmp	r8, sl
  39ed24:	0a000290 	beq	39f76c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf1c>
  39ed28:	e59a3008 	ldr	r3, [sl, #8]
  39ed2c:	e3530000 	cmp	r3, #0	; 0x0
  39ed30:	0a00000c 	beq	39ed68 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x518>
  39ed34:	e5931004 	ldr	r1, [r3, #4]
  39ed38:	e1a00005 	mov	r0, r5
  39ed3c:	eb1c045c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ed40:	e28d9e26 	add	r9, sp, #608	; 0x260
  39ed44:	e59d101c 	ldr	r1, [sp, #28]
  39ed48:	e1a0b000 	mov	fp, r0
  39ed4c:	e1a00009 	mov	r0, r9
  39ed50:	eb1bfbfa 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  39ed54:	e1a0000b 	mov	r0, fp
  39ed58:	e1a01009 	mov	r1, r9
  39ed5c:	eb1bffe9 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ed60:	e1a00009 	mov	r0, r9
  39ed64:	eb1bff36 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ed68:	e158000a 	cmp	r8, sl
  39ed6c:	0a00027c 	beq	39f764 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf14>
  39ed70:	e59aa000 	ldr	sl, [sl]
  39ed74:	e158000a 	cmp	r8, sl
  39ed78:	0a000279 	beq	39f764 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf14>
  39ed7c:	e59a3008 	ldr	r3, [sl, #8]
  39ed80:	e3530000 	cmp	r3, #0	; 0x0
  39ed84:	0a00000c 	beq	39edbc <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x56c>
  39ed88:	e5931004 	ldr	r1, [r3, #4]
  39ed8c:	e1a00005 	mov	r0, r5
  39ed90:	eb1c0447 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ed94:	e28d9e25 	add	r9, sp, #592	; 0x250
  39ed98:	e3a01000 	mov	r1, #0	; 0x0
  39ed9c:	e1a0b000 	mov	fp, r0
  39eda0:	e1a00009 	mov	r0, r9
  39eda4:	eb1bfbd9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39eda8:	e1a0000b 	mov	r0, fp
  39edac:	e1a01009 	mov	r1, r9
  39edb0:	eb1bffd4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39edb4:	e1a00009 	mov	r0, r9
  39edb8:	eb1bff21 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39edbc:	e158000a 	cmp	r8, sl
  39edc0:	0a000265 	beq	39f75c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf0c>
  39edc4:	e59aa000 	ldr	sl, [sl]
  39edc8:	e158000a 	cmp	r8, sl
  39edcc:	0a000262 	beq	39f75c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf0c>
  39edd0:	e59a3008 	ldr	r3, [sl, #8]
  39edd4:	e3530000 	cmp	r3, #0	; 0x0
  39edd8:	0a00000c 	beq	39ee10 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x5c0>
  39eddc:	e5931004 	ldr	r1, [r3, #4]
  39ede0:	e1a00005 	mov	r0, r5
  39ede4:	eb1c0432 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ede8:	e28d9d09 	add	r9, sp, #576	; 0x240
  39edec:	e3a01000 	mov	r1, #0	; 0x0
  39edf0:	e1a0b000 	mov	fp, r0
  39edf4:	e1a00009 	mov	r0, r9
  39edf8:	eb1bfbc4 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39edfc:	e1a0000b 	mov	r0, fp
  39ee00:	e1a01009 	mov	r1, r9
  39ee04:	eb1bffbf 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ee08:	e1a00009 	mov	r0, r9
  39ee0c:	eb1bff0c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ee10:	e158000a 	cmp	r8, sl
  39ee14:	0a00024e 	beq	39f754 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf04>
  39ee18:	e59aa000 	ldr	sl, [sl]
  39ee1c:	e158000a 	cmp	r8, sl
  39ee20:	0a00024b 	beq	39f754 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf04>
  39ee24:	e59a3008 	ldr	r3, [sl, #8]
  39ee28:	e3530000 	cmp	r3, #0	; 0x0
  39ee2c:	0a00000c 	beq	39ee64 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x614>
  39ee30:	e5931004 	ldr	r1, [r3, #4]
  39ee34:	e1a00005 	mov	r0, r5
  39ee38:	eb1c041d 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ee3c:	e28d9e23 	add	r9, sp, #560	; 0x230
  39ee40:	e3a01000 	mov	r1, #0	; 0x0
  39ee44:	e1a0b000 	mov	fp, r0
  39ee48:	e1a00009 	mov	r0, r9
  39ee4c:	eb1bfbaf 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39ee50:	e1a0000b 	mov	r0, fp
  39ee54:	e1a01009 	mov	r1, r9
  39ee58:	eb1bffaa 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ee5c:	e1a00009 	mov	r0, r9
  39ee60:	eb1bfef7 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ee64:	e158000a 	cmp	r8, sl
  39ee68:	0a00024f 	beq	39f7ac <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf5c>
  39ee6c:	e59aa000 	ldr	sl, [sl]
  39ee70:	e158000a 	cmp	r8, sl
  39ee74:	0a00024c 	beq	39f7ac <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf5c>
  39ee78:	e59a3008 	ldr	r3, [sl, #8]
  39ee7c:	e3530000 	cmp	r3, #0	; 0x0
  39ee80:	0a00000c 	beq	39eeb8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x668>
  39ee84:	e5931004 	ldr	r1, [r3, #4]
  39ee88:	e1a00005 	mov	r0, r5
  39ee8c:	eb1c0408 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ee90:	e28d9e22 	add	r9, sp, #544	; 0x220
  39ee94:	e3a01000 	mov	r1, #0	; 0x0
  39ee98:	e1a0b000 	mov	fp, r0
  39ee9c:	e1a00009 	mov	r0, r9
  39eea0:	eb1bfb9a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39eea4:	e1a0000b 	mov	r0, fp
  39eea8:	e1a01009 	mov	r1, r9
  39eeac:	eb1bff95 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39eeb0:	e1a00009 	mov	r0, r9
  39eeb4:	eb1bfee2 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39eeb8:	e158000a 	cmp	r8, sl
  39eebc:	0a000238 	beq	39f7a4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf54>
  39eec0:	e59aa000 	ldr	sl, [sl]
  39eec4:	e158000a 	cmp	r8, sl
  39eec8:	0a000235 	beq	39f7a4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf54>
  39eecc:	e59a3008 	ldr	r3, [sl, #8]
  39eed0:	e3530000 	cmp	r3, #0	; 0x0
  39eed4:	0a00000c 	beq	39ef0c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x6bc>
  39eed8:	e5931004 	ldr	r1, [r3, #4]
  39eedc:	e1a00005 	mov	r0, r5
  39eee0:	eb1c03f3 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39eee4:	e28d9e21 	add	r9, sp, #528	; 0x210
  39eee8:	e3a01000 	mov	r1, #0	; 0x0
  39eeec:	e1a0b000 	mov	fp, r0
  39eef0:	e1a00009 	mov	r0, r9
  39eef4:	eb1bfb85 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39eef8:	e1a0000b 	mov	r0, fp
  39eefc:	e1a01009 	mov	r1, r9
  39ef00:	eb1bff80 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ef04:	e1a00009 	mov	r0, r9
  39ef08:	eb1bfecd 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ef0c:	e158000a 	cmp	r8, sl
  39ef10:	0a000221 	beq	39f79c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf4c>
  39ef14:	e59aa000 	ldr	sl, [sl]
  39ef18:	e158000a 	cmp	r8, sl
  39ef1c:	0a00021e 	beq	39f79c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf4c>
  39ef20:	e59a3008 	ldr	r3, [sl, #8]
  39ef24:	e3530000 	cmp	r3, #0	; 0x0
  39ef28:	0a00000c 	beq	39ef60 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x710>
  39ef2c:	e5931004 	ldr	r1, [r3, #4]
  39ef30:	e1a00005 	mov	r0, r5
  39ef34:	eb1c03de 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ef38:	e28d9c02 	add	r9, sp, #512	; 0x200
  39ef3c:	e3a01000 	mov	r1, #0	; 0x0
  39ef40:	e1a0b000 	mov	fp, r0
  39ef44:	e1a00009 	mov	r0, r9
  39ef48:	eb1bfb70 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39ef4c:	e1a0000b 	mov	r0, fp
  39ef50:	e1a01009 	mov	r1, r9
  39ef54:	eb1bff6b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39ef58:	e1a00009 	mov	r0, r9
  39ef5c:	eb1bfeb8 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39ef60:	e158000a 	cmp	r8, sl
  39ef64:	0a00020a 	beq	39f794 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf44>
  39ef68:	e59aa000 	ldr	sl, [sl]
  39ef6c:	e158000a 	cmp	r8, sl
  39ef70:	0a000207 	beq	39f794 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf44>
  39ef74:	e59a3008 	ldr	r3, [sl, #8]
  39ef78:	e3530000 	cmp	r3, #0	; 0x0
  39ef7c:	0a00000c 	beq	39efb4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x764>
  39ef80:	e5931004 	ldr	r1, [r3, #4]
  39ef84:	e1a00005 	mov	r0, r5
  39ef88:	eb1c03c9 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39ef8c:	e28d9e1f 	add	r9, sp, #496	; 0x1f0
  39ef90:	e3a01000 	mov	r1, #0	; 0x0
  39ef94:	e1a0b000 	mov	fp, r0
  39ef98:	e1a00009 	mov	r0, r9
  39ef9c:	eb1bfb5b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39efa0:	e1a0000b 	mov	r0, fp
  39efa4:	e1a01009 	mov	r1, r9
  39efa8:	eb1bff56 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39efac:	e1a00009 	mov	r0, r9
  39efb0:	eb1bfea3 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39efb4:	e158000a 	cmp	r8, sl
  39efb8:	0a0001f3 	beq	39f78c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf3c>
  39efbc:	e59aa000 	ldr	sl, [sl]
  39efc0:	e158000a 	cmp	r8, sl
  39efc4:	0a0001f0 	beq	39f78c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf3c>
  39efc8:	e59a3008 	ldr	r3, [sl, #8]
  39efcc:	e3530000 	cmp	r3, #0	; 0x0
  39efd0:	0a00000c 	beq	39f008 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x7b8>
  39efd4:	e5931004 	ldr	r1, [r3, #4]
  39efd8:	e1a00005 	mov	r0, r5
  39efdc:	eb1c03b4 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39efe0:	e28d9e1e 	add	r9, sp, #480	; 0x1e0
  39efe4:	e3a01000 	mov	r1, #0	; 0x0
  39efe8:	e1a0b000 	mov	fp, r0
  39efec:	e1a00009 	mov	r0, r9
  39eff0:	eb1bfb46 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39eff4:	e1a0000b 	mov	r0, fp
  39eff8:	e1a01009 	mov	r1, r9
  39effc:	eb1bff41 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f000:	e1a00009 	mov	r0, r9
  39f004:	eb1bfe8e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f008:	e158000a 	cmp	r8, sl
  39f00c:	0a0001dc 	beq	39f784 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf34>
  39f010:	e59aa000 	ldr	sl, [sl]
  39f014:	e158000a 	cmp	r8, sl
  39f018:	0a0001d9 	beq	39f784 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf34>
  39f01c:	e59a3008 	ldr	r3, [sl, #8]
  39f020:	e3530000 	cmp	r3, #0	; 0x0
  39f024:	0a00000c 	beq	39f05c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x80c>
  39f028:	e5931004 	ldr	r1, [r3, #4]
  39f02c:	e1a00005 	mov	r0, r5
  39f030:	eb1c039f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f034:	e28d9e1d 	add	r9, sp, #464	; 0x1d0
  39f038:	e3a01000 	mov	r1, #0	; 0x0
  39f03c:	e1a0b000 	mov	fp, r0
  39f040:	e1a00009 	mov	r0, r9
  39f044:	eb1bfb31 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f048:	e1a0000b 	mov	r0, fp
  39f04c:	e1a01009 	mov	r1, r9
  39f050:	eb1bff2c 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f054:	e1a00009 	mov	r0, r9
  39f058:	eb1bfe79 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f05c:	e158000a 	cmp	r8, sl
  39f060:	0a0001c5 	beq	39f77c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf2c>
  39f064:	e59aa000 	ldr	sl, [sl]
  39f068:	e158000a 	cmp	r8, sl
  39f06c:	0a0001c2 	beq	39f77c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf2c>
  39f070:	e59a3008 	ldr	r3, [sl, #8]
  39f074:	e3530000 	cmp	r3, #0	; 0x0
  39f078:	0a00000c 	beq	39f0b0 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x860>
  39f07c:	e5931004 	ldr	r1, [r3, #4]
  39f080:	e1a00005 	mov	r0, r5
  39f084:	eb1c038a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f088:	e28d9d07 	add	r9, sp, #448	; 0x1c0
  39f08c:	e3a01000 	mov	r1, #0	; 0x0
  39f090:	e1a0b000 	mov	fp, r0
  39f094:	e1a00009 	mov	r0, r9
  39f098:	eb1bfb1c 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f09c:	e1a0000b 	mov	r0, fp
  39f0a0:	e1a01009 	mov	r1, r9
  39f0a4:	eb1bff17 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f0a8:	e1a00009 	mov	r0, r9
  39f0ac:	eb1bfe64 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f0b0:	e158000a 	cmp	r8, sl
  39f0b4:	0a0001ae 	beq	39f774 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf24>
  39f0b8:	e59aa000 	ldr	sl, [sl]
  39f0bc:	e158000a 	cmp	r8, sl
  39f0c0:	0a0001ab 	beq	39f774 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf24>
  39f0c4:	e59a3008 	ldr	r3, [sl, #8]
  39f0c8:	e3530000 	cmp	r3, #0	; 0x0
  39f0cc:	0a00000c 	beq	39f104 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x8b4>
  39f0d0:	e5931004 	ldr	r1, [r3, #4]
  39f0d4:	e1a00005 	mov	r0, r5
  39f0d8:	eb1c0375 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f0dc:	e28d9e1b 	add	r9, sp, #432	; 0x1b0
  39f0e0:	e3a01000 	mov	r1, #0	; 0x0
  39f0e4:	e1a0b000 	mov	fp, r0
  39f0e8:	e1a00009 	mov	r0, r9
  39f0ec:	eb1bfb07 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f0f0:	e1a0000b 	mov	r0, fp
  39f0f4:	e1a01009 	mov	r1, r9
  39f0f8:	eb1bff02 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f0fc:	e1a00009 	mov	r0, r9
  39f100:	eb1bfe4f 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f104:	e158000a 	cmp	r8, sl
  39f108:	0a00018d 	beq	39f744 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xef4>
  39f10c:	e59aa000 	ldr	sl, [sl]
  39f110:	e158000a 	cmp	r8, sl
  39f114:	0a00018a 	beq	39f744 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xef4>
  39f118:	e59a3008 	ldr	r3, [sl, #8]
  39f11c:	e3530000 	cmp	r3, #0	; 0x0
  39f120:	0a00000c 	beq	39f158 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x908>
  39f124:	e5931004 	ldr	r1, [r3, #4]
  39f128:	e1a00005 	mov	r0, r5
  39f12c:	eb1c0360 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f130:	e28d9e1a 	add	r9, sp, #416	; 0x1a0
  39f134:	e3a01000 	mov	r1, #0	; 0x0
  39f138:	e1a0b000 	mov	fp, r0
  39f13c:	e1a00009 	mov	r0, r9
  39f140:	eb1bfaf2 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f144:	e1a0000b 	mov	r0, fp
  39f148:	e1a01009 	mov	r1, r9
  39f14c:	eb1bfeed 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f150:	e1a00009 	mov	r0, r9
  39f154:	eb1bfe3a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f158:	e158000a 	cmp	r8, sl
  39f15c:	0a000176 	beq	39f73c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xeec>
  39f160:	e59aa000 	ldr	sl, [sl]
  39f164:	e158000a 	cmp	r8, sl
  39f168:	0a000173 	beq	39f73c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xeec>
  39f16c:	e59a3008 	ldr	r3, [sl, #8]
  39f170:	e3530000 	cmp	r3, #0	; 0x0
  39f174:	0a00000c 	beq	39f1ac <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x95c>
  39f178:	e5931004 	ldr	r1, [r3, #4]
  39f17c:	e1a00005 	mov	r0, r5
  39f180:	eb1c034b 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f184:	e28d9e19 	add	r9, sp, #400	; 0x190
  39f188:	e3a01000 	mov	r1, #0	; 0x0
  39f18c:	e1a0b000 	mov	fp, r0
  39f190:	e1a00009 	mov	r0, r9
  39f194:	eb1bfadd 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f198:	e1a0000b 	mov	r0, fp
  39f19c:	e1a01009 	mov	r1, r9
  39f1a0:	eb1bfed8 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f1a4:	e1a00009 	mov	r0, r9
  39f1a8:	eb1bfe25 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f1ac:	e158000a 	cmp	r8, sl
  39f1b0:	0a00015f 	beq	39f734 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xee4>
  39f1b4:	e59aa000 	ldr	sl, [sl]
  39f1b8:	e158000a 	cmp	r8, sl
  39f1bc:	0a00015c 	beq	39f734 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xee4>
  39f1c0:	e59a3008 	ldr	r3, [sl, #8]
  39f1c4:	e3530000 	cmp	r3, #0	; 0x0
  39f1c8:	0a00000c 	beq	39f200 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x9b0>
  39f1cc:	e5931004 	ldr	r1, [r3, #4]
  39f1d0:	e1a00005 	mov	r0, r5
  39f1d4:	eb1c0336 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f1d8:	e28d9d06 	add	r9, sp, #384	; 0x180
  39f1dc:	e3a01000 	mov	r1, #0	; 0x0
  39f1e0:	e1a0b000 	mov	fp, r0
  39f1e4:	e1a00009 	mov	r0, r9
  39f1e8:	eb1bfac8 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f1ec:	e1a0000b 	mov	r0, fp
  39f1f0:	e1a01009 	mov	r1, r9
  39f1f4:	eb1bfec3 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f1f8:	e1a00009 	mov	r0, r9
  39f1fc:	eb1bfe10 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f200:	e158000a 	cmp	r8, sl
  39f204:	0a000148 	beq	39f72c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xedc>
  39f208:	e59aa000 	ldr	sl, [sl]
  39f20c:	e158000a 	cmp	r8, sl
  39f210:	0a000145 	beq	39f72c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xedc>
  39f214:	e59a3008 	ldr	r3, [sl, #8]
  39f218:	e3530000 	cmp	r3, #0	; 0x0
  39f21c:	0a00000c 	beq	39f254 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xa04>
  39f220:	e5931004 	ldr	r1, [r3, #4]
  39f224:	e1a00005 	mov	r0, r5
  39f228:	eb1c0321 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f22c:	e28d9e17 	add	r9, sp, #368	; 0x170
  39f230:	e3a01000 	mov	r1, #0	; 0x0
  39f234:	e1a0b000 	mov	fp, r0
  39f238:	e1a00009 	mov	r0, r9
  39f23c:	eb1bfab3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f240:	e1a0000b 	mov	r0, fp
  39f244:	e1a01009 	mov	r1, r9
  39f248:	eb1bfeae 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f24c:	e1a00009 	mov	r0, r9
  39f250:	eb1bfdfb 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f254:	e158000a 	cmp	r8, sl
  39f258:	0a00013b 	beq	39f74c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xefc>
  39f25c:	e59aa000 	ldr	sl, [sl]
  39f260:	e158000a 	cmp	r8, sl
  39f264:	0a000138 	beq	39f74c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xefc>
  39f268:	e59a3008 	ldr	r3, [sl, #8]
  39f26c:	e3530000 	cmp	r3, #0	; 0x0
  39f270:	0a00000c 	beq	39f2a8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xa58>
  39f274:	e5931004 	ldr	r1, [r3, #4]
  39f278:	e1a00005 	mov	r0, r5
  39f27c:	eb1c030c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f280:	e28d9e16 	add	r9, sp, #352	; 0x160
  39f284:	e3a01000 	mov	r1, #0	; 0x0
  39f288:	e1a0b000 	mov	fp, r0
  39f28c:	e1a00009 	mov	r0, r9
  39f290:	eb1bfa9e 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f294:	e1a0000b 	mov	r0, fp
  39f298:	e1a01009 	mov	r1, r9
  39f29c:	eb1bfe99 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f2a0:	e1a00009 	mov	r0, r9
  39f2a4:	eb1bfde6 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f2a8:	e158000a 	cmp	r8, sl
  39f2ac:	0a000012 	beq	39f2fc <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xaac>
  39f2b0:	e59a3000 	ldr	r3, [sl]
  39f2b4:	e1580003 	cmp	r8, r3
  39f2b8:	0a00000f 	beq	39f2fc <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xaac>
  39f2bc:	e5933008 	ldr	r3, [r3, #8]
  39f2c0:	e3530000 	cmp	r3, #0	; 0x0
  39f2c4:	0a00000c 	beq	39f2fc <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xaac>
  39f2c8:	e5931004 	ldr	r1, [r3, #4]
  39f2cc:	e1a00005 	mov	r0, r5
  39f2d0:	eb1c02f7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f2d4:	e28d8e15 	add	r8, sp, #336	; 0x150
  39f2d8:	e3a01000 	mov	r1, #0	; 0x0
  39f2dc:	e1a0a000 	mov	sl, r0
  39f2e0:	e1a00008 	mov	r0, r8
  39f2e4:	eb1bfa89 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f2e8:	e1a0000a 	mov	r0, sl
  39f2ec:	e1a01008 	mov	r1, r8
  39f2f0:	eb1bfe84 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f2f4:	e1a00008 	mov	r0, r8
  39f2f8:	eb1bfdd1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f2fc:	e51f1980 	ldr	r1, [pc, #-2432]	; 39e984 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x134>
  39f300:	e1a00007 	mov	r0, r7
  39f304:	e3a08000 	mov	r8, #0	; 0x0
  39f308:	e08f1001 	add	r1, pc, r1
  39f30c:	eb1c02e8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f310:	e1a01005 	mov	r1, r5
  39f314:	eb1bfe7b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f318:	e59dc010 	ldr	ip, [sp, #16]
  39f31c:	e1a01007 	mov	r1, r7
  39f320:	e28c0008 	add	r0, ip, #8	; 0x8
  39f324:	eb1c1dce 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  39f328:	e3a0000c 	mov	r0, #12	; 0xc
  39f32c:	ebffb4ca 	bl	38c65c <_Znwj>
  39f330:	e51f29b0 	ldr	r2, [pc, #-2480]	; 39e988 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x138>
  39f334:	e51f19b0 	ldr	r1, [pc, #-2480]	; 39e98c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x13c>
  39f338:	e7942002 	ldr	r2, [r4, r2]
  39f33c:	e08f1001 	add	r1, pc, r1
  39f340:	e282200c 	add	r2, r2, #12	; 0xc
  39f344:	e1a03000 	mov	r3, r0
  39f348:	e59d0018 	ldr	r0, [sp, #24]
  39f34c:	e5838000 	str	r8, [r3]
  39f350:	e5838004 	str	r8, [r3, #4]
  39f354:	e5832008 	str	r2, [r3, #8]
  39f358:	e58d3308 	str	r3, [sp, #776]
  39f35c:	eb1b3df3 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  39f360:	e51f19d8 	ldr	r1, [pc, #-2520]	; 39e990 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x140>
  39f364:	e08f1001 	add	r1, pc, r1
  39f368:	e590a004 	ldr	sl, [r0, #4]
  39f36c:	e1a0000a 	mov	r0, sl
  39f370:	ebff45b0 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  39f374:	e1500008 	cmp	r0, r8
  39f378:	0a0000e5 	beq	39f714 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xec4>
  39f37c:	e51f19f0 	ldr	r1, [pc, #-2544]	; 39e994 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x144>
  39f380:	e1a0000a 	mov	r0, sl
  39f384:	e08f1001 	add	r1, pc, r1
  39f388:	ebff45aa 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  39f38c:	e1500008 	cmp	r0, r8
  39f390:	0a0000df 	beq	39f714 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xec4>
  39f394:	e59d3308 	ldr	r3, [sp, #776]
  39f398:	e5838004 	str	r8, [r3, #4]
  39f39c:	e59d3308 	ldr	r3, [sp, #776]
  39f3a0:	e59d230c 	ldr	r2, [sp, #780]
  39f3a4:	e5832000 	str	r2, [r3]
  39f3a8:	e59d3308 	ldr	r3, [sp, #776]
  39f3ac:	e5933004 	ldr	r3, [r3, #4]
  39f3b0:	e3530002 	cmp	r3, #2	; 0x2
  39f3b4:	0a000102 	beq	39f7c4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf74>
  39f3b8:	e5d63120 	ldrb	r3, [r6, #288]
  39f3bc:	e3530000 	cmp	r3, #0	; 0x0
  39f3c0:	0a000071 	beq	39f58c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xd3c>
  39f3c4:	e28d8e2d 	add	r8, sp, #720	; 0x2d0
  39f3c8:	e3a01000 	mov	r1, #0	; 0x0
  39f3cc:	e1a00008 	mov	r0, r8
  39f3d0:	e28dbe13 	add	fp, sp, #304	; 0x130
  39f3d4:	eb1bfa19 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  39f3d8:	e51f1a48 	ldr	r1, [pc, #-2632]	; 39e998 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x148>
  39f3dc:	e1a00008 	mov	r0, r8
  39f3e0:	e28d9e12 	add	r9, sp, #288	; 0x120
  39f3e4:	e08f1001 	add	r1, pc, r1
  39f3e8:	e28dae11 	add	sl, sp, #272	; 0x110
  39f3ec:	eb1c02b0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f3f0:	e59d3308 	ldr	r3, [sp, #776]
  39f3f4:	e28dcc01 	add	ip, sp, #256	; 0x100
  39f3f8:	e28de0f0 	add	lr, sp, #240	; 0xf0
  39f3fc:	e58dc014 	str	ip, [sp, #20]
  39f400:	e28d10e0 	add	r1, sp, #224	; 0xe0
  39f404:	e58de018 	str	lr, [sp, #24]
  39f408:	e58d101c 	str	r1, [sp, #28]
  39f40c:	e5931004 	ldr	r1, [r3, #4]
  39f410:	e1a02000 	mov	r2, r0
  39f414:	e1a0000b 	mov	r0, fp
  39f418:	e58d200c 	str	r2, [sp, #12]
  39f41c:	eb1bfa3b 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f420:	e59d200c 	ldr	r2, [sp, #12]
  39f424:	e1a0100b 	mov	r1, fp
  39f428:	e1a00002 	mov	r0, r2
  39f42c:	eb1bfe35 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f430:	e1a0000b 	mov	r0, fp
  39f434:	eb1bfd82 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f438:	e51f1aa4 	ldr	r1, [pc, #-2724]	; 39e99c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x14c>
  39f43c:	e1a00008 	mov	r0, r8
  39f440:	e08f1001 	add	r1, pc, r1
  39f444:	eb1c029a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f448:	e1a01007 	mov	r1, r7
  39f44c:	eb1bfe2d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f450:	e51f1ab8 	ldr	r1, [pc, #-2744]	; 39e9a0 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x150>
  39f454:	e1a00008 	mov	r0, r8
  39f458:	e08f1001 	add	r1, pc, r1
  39f45c:	eb1c0294 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f460:	e51f3ac4 	ldr	r3, [pc, #-2756]	; 39e9a4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x154>
  39f464:	e7943003 	ldr	r3, [r4, r3]
  39f468:	e5931000 	ldr	r1, [r3]
  39f46c:	e1a0b000 	mov	fp, r0
  39f470:	e1a00009 	mov	r0, r9
  39f474:	eb1bfa25 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f478:	e1a01009 	mov	r1, r9
  39f47c:	e1a0000b 	mov	r0, fp
  39f480:	eb1bfe20 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f484:	e1a00009 	mov	r0, r9
  39f488:	eb1bfd6d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f48c:	e51f1aec 	ldr	r1, [pc, #-2796]	; 39e9a8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x158>
  39f490:	e1a00008 	mov	r0, r8
  39f494:	e08f1001 	add	r1, pc, r1
  39f498:	eb1c0285 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f49c:	e596108c 	ldr	r1, [r6, #140]
  39f4a0:	e1a04000 	mov	r4, r0
  39f4a4:	e1a0000a 	mov	r0, sl
  39f4a8:	eb1bfa18 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f4ac:	e1a0100a 	mov	r1, sl
  39f4b0:	e1a00004 	mov	r0, r4
  39f4b4:	eb1bfe13 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f4b8:	e1a0000a 	mov	r0, sl
  39f4bc:	eb1bfd60 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f4c0:	e51f1b1c 	ldr	r1, [pc, #-2844]	; 39e9ac <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x15c>
  39f4c4:	e1a00008 	mov	r0, r8
  39f4c8:	e08f1001 	add	r1, pc, r1
  39f4cc:	eb1c0278 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f4d0:	e1a04000 	mov	r4, r0
  39f4d4:	e2860008 	add	r0, r6, #8	; 0x8
  39f4d8:	eb01980d 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  39f4dc:	e1a01000 	mov	r1, r0
  39f4e0:	e59d0014 	ldr	r0, [sp, #20]
  39f4e4:	eb1bfa09 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f4e8:	e59d1014 	ldr	r1, [sp, #20]
  39f4ec:	e1a00004 	mov	r0, r4
  39f4f0:	eb1bfe04 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f4f4:	e59d0014 	ldr	r0, [sp, #20]
  39f4f8:	eb1bfd51 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f4fc:	e51f1b54 	ldr	r1, [pc, #-2900]	; 39e9b0 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x160>
  39f500:	e1a00008 	mov	r0, r8
  39f504:	e08f1001 	add	r1, pc, r1
  39f508:	eb1c0269 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f50c:	e1a04000 	mov	r4, r0
  39f510:	e2860014 	add	r0, r6, #20	; 0x14
  39f514:	eb0197fe 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  39f518:	e1a01000 	mov	r1, r0
  39f51c:	e59d0018 	ldr	r0, [sp, #24]
  39f520:	eb1bf9fa 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f524:	e59d1018 	ldr	r1, [sp, #24]
  39f528:	e1a00004 	mov	r0, r4
  39f52c:	eb1bfdf5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f530:	e59d0018 	ldr	r0, [sp, #24]
  39f534:	eb1bfd42 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f538:	e51f1b8c 	ldr	r1, [pc, #-2956]	; 39e9b4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x164>
  39f53c:	e1a00008 	mov	r0, r8
  39f540:	e08f1001 	add	r1, pc, r1
  39f544:	eb1c025a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f548:	e1a04000 	mov	r4, r0
  39f54c:	e2860020 	add	r0, r6, #32	; 0x20
  39f550:	eb0197f4 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  39f554:	e1a01000 	mov	r1, r0
  39f558:	e59d001c 	ldr	r0, [sp, #28]
  39f55c:	eb1bf9eb 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f560:	e59d101c 	ldr	r1, [sp, #28]
  39f564:	e1a00004 	mov	r0, r4
  39f568:	eb1bfde6 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f56c:	e59d001c 	ldr	r0, [sp, #28]
  39f570:	eb1bfd33 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f574:	e1a00006 	mov	r0, r6
  39f578:	e1a01008 	mov	r1, r8
  39f57c:	e3a02001 	mov	r2, #1	; 0x1
  39f580:	eb2245bd 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  39f584:	e1a00008 	mov	r0, r8
  39f588:	eb1bfd2d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f58c:	e59d3010 	ldr	r3, [sp, #16]
  39f590:	e28d0c03 	add	r0, sp, #768	; 0x300
  39f594:	e59d8308 	ldr	r8, [sp, #776]
  39f598:	e2864048 	add	r4, r6, #72	; 0x48
  39f59c:	e283100c 	add	r1, r3, #12	; 0xc
  39f5a0:	eb232edc 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  39f5a4:	e59da300 	ldr	sl, [sp, #768]
  39f5a8:	e2888008 	add	r8, r8, #8	; 0x8
  39f5ac:	e1a0000a 	mov	r0, sl
  39f5b0:	ebff43eb 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  39f5b4:	e1a0100a 	mov	r1, sl
  39f5b8:	e1a02000 	mov	r2, r0
  39f5bc:	e1a00008 	mov	r0, r8
  39f5c0:	eb2341f0 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  39f5c4:	e59d0300 	ldr	r0, [sp, #768]
  39f5c8:	e28d1e31 	add	r1, sp, #784	; 0x310
  39f5cc:	e240000c 	sub	r0, r0, #12	; 0xc
  39f5d0:	eb233a68 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  39f5d4:	e1a00004 	mov	r0, r4
  39f5d8:	eb155ceb 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  39f5dc:	e5962040 	ldr	r2, [r6, #64]
  39f5e0:	e5963038 	ldr	r3, [r6, #56]
  39f5e4:	e2422004 	sub	r2, r2, #4	; 0x4
  39f5e8:	e1530002 	cmp	r3, r2
  39f5ec:	0a00009d 	beq	39f868 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x1018>
  39f5f0:	e3530000 	cmp	r3, #0	; 0x0
  39f5f4:	159d2308 	ldrne	r2, [sp, #776]
  39f5f8:	15832000 	strne	r2, [r3]
  39f5fc:	15963038 	ldrne	r3, [r6, #56]
  39f600:	e2833004 	add	r3, r3, #4	; 0x4
  39f604:	e5863038 	str	r3, [r6, #56]
  39f608:	e1a00004 	mov	r0, r4
  39f60c:	eb155ce2 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  39f610:	e1a00005 	mov	r0, r5
  39f614:	eb1bfd0a 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f618:	e1a00007 	mov	r0, r7
  39f61c:	eb1bfd08 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f620:	e59d0010 	ldr	r0, [sp, #16]
  39f624:	eb23288d 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  39f628:	e3a00001 	mov	r0, #1	; 0x1
  39f62c:	eafffc9d 	b	39e8a8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x58>
  39f630:	e51f0c7c 	ldr	r0, [pc, #-3196]	; 39e9bc <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x16c>
  39f634:	e08f0000 	add	r0, pc, r0
  39f638:	ebff4462 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  39f63c:	e5d55045 	ldrb	r5, [r5, #69]
  39f640:	e3550001 	cmp	r5, #1	; 0x1
  39f644:	1afffc96 	bne	39e8a4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x54>
  39f648:	e307eb2c 	movw	lr, #31532	; 0x7b2c
  39f64c:	e307cb30 	movw	ip, #31536	; 0x7b30
  39f650:	e3070b40 	movw	r0, #31552	; 0x7b40
  39f654:	e3071b44 	movw	r1, #31556	; 0x7b44
  39f658:	e3072b16 	movw	r2, #31510	; 0x7b16
  39f65c:	e340e001 	movt	lr, #1	; 0x1
  39f660:	e340c001 	movt	ip, #1	; 0x1
  39f664:	e3401001 	movt	r1, #1	; 0x1
  39f668:	e3402001 	movt	r2, #1	; 0x1
  39f66c:	e3400001 	movt	r0, #1	; 0x1
  39f670:	e3a03000 	mov	r3, #0	; 0x0
  39f674:	e787300e 	str	r3, [r7, lr]
  39f678:	e787300c 	str	r3, [r7, ip]
  39f67c:	e7873000 	str	r3, [r7, r0]
  39f680:	e7873001 	str	r3, [r7, r1]
  39f684:	e7c73002 	strb	r3, [r7, r2]
  39f688:	eb224564 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  39f68c:	e1a06000 	mov	r6, r0
  39f690:	ebffad3a 	bl	38ab80 <_ZN11Application7getTimeEv>
  39f694:	e51f3cdc 	ldr	r3, [pc, #-3292]	; 39e9c0 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x170>
  39f698:	e7943003 	ldr	r3, [r4, r3]
  39f69c:	ed937b00 	vldr	d7, [r3]
  39f6a0:	e51f3ce4 	ldr	r3, [pc, #-3300]	; 39e9c4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x174>
  39f6a4:	e7943003 	ldr	r3, [r4, r3]
  39f6a8:	e5933000 	ldr	r3, [r3]
  39f6ac:	e58d3000 	str	r3, [sp]
  39f6b0:	ee050a10 	fmsr	s10, r0
  39f6b4:	eeb86b45 	fuitod	d6, s10
  39f6b8:	ea00000d 	b	39f6f4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xea4>
  39f6bc:	e1a08004 	mov	r8, r4
  39f6c0:	eafffc9a 	b	39e930 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xe0>
  39f6c4:	eb224555 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  39f6c8:	e1a06000 	mov	r6, r0
  39f6cc:	ebffad2b 	bl	38ab80 <_ZN11Application7getTimeEv>
  39f6d0:	e51f3d18 	ldr	r3, [pc, #-3352]	; 39e9c0 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x170>
  39f6d4:	e7943003 	ldr	r3, [r4, r3]
  39f6d8:	ed937b00 	vldr	d7, [r3]
  39f6dc:	e51f3d20 	ldr	r3, [pc, #-3360]	; 39e9c4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x174>
  39f6e0:	e7943003 	ldr	r3, [r4, r3]
  39f6e4:	e5933000 	ldr	r3, [r3]
  39f6e8:	e58d3000 	str	r3, [sp]
  39f6ec:	ee050a90 	fmsr	s11, r0
  39f6f0:	eeb86b65 	fuitod	d6, s11
  39f6f4:	ee366b47 	fsubd	d6, d6, d7
  39f6f8:	ed9f7b5e 	vldr	d7, [pc, #376]	; 39f878 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x1028>
  39f6fc:	e1a00006 	mov	r0, r6
  39f700:	ee865b07 	fdivd	d5, d6, d7
  39f704:	ec532b15 	vmov	r2, r3, d5
  39f708:	eb01eb85 	bl	41a524 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1d0c>
  39f70c:	e1a00005 	mov	r0, r5
  39f710:	eafffc64 	b	39e8a8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x58>
  39f714:	e59d3308 	ldr	r3, [sp, #776]
  39f718:	e3a02002 	mov	r2, #2	; 0x2
  39f71c:	e5832004 	str	r2, [r3, #4]
  39f720:	eaffff1d 	b	39f39c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xb4c>
  39f724:	e1a08004 	mov	r8, r4
  39f728:	eafffc86 	b	39e948 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xf8>
  39f72c:	e1a0a008 	mov	sl, r8
  39f730:	eafffec7 	b	39f254 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xa04>
  39f734:	e1a0a008 	mov	sl, r8
  39f738:	eafffeb0 	b	39f200 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x9b0>
  39f73c:	e1a0a008 	mov	sl, r8
  39f740:	eafffe99 	b	39f1ac <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x95c>
  39f744:	e1a0a008 	mov	sl, r8
  39f748:	eafffe82 	b	39f158 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x908>
  39f74c:	e1a0a008 	mov	sl, r8
  39f750:	eafffed4 	b	39f2a8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xa58>
  39f754:	e1a0a008 	mov	sl, r8
  39f758:	eafffdc1 	b	39ee64 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x614>
  39f75c:	e1a0a008 	mov	sl, r8
  39f760:	eafffdaa 	b	39ee10 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x5c0>
  39f764:	e1a0a008 	mov	sl, r8
  39f768:	eafffd93 	b	39edbc <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x56c>
  39f76c:	e1a0a008 	mov	sl, r8
  39f770:	eafffd7c 	b	39ed68 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x518>
  39f774:	e1a0a008 	mov	sl, r8
  39f778:	eafffe61 	b	39f104 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x8b4>
  39f77c:	e1a0a008 	mov	sl, r8
  39f780:	eafffe4a 	b	39f0b0 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x860>
  39f784:	e1a0a008 	mov	sl, r8
  39f788:	eafffe33 	b	39f05c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x80c>
  39f78c:	e1a0a008 	mov	sl, r8
  39f790:	eafffe1c 	b	39f008 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x7b8>
  39f794:	e1a0a008 	mov	sl, r8
  39f798:	eafffe05 	b	39efb4 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x764>
  39f79c:	e1a0a008 	mov	sl, r8
  39f7a0:	eafffdee 	b	39ef60 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x710>
  39f7a4:	e1a0a008 	mov	sl, r8
  39f7a8:	eafffdd7 	b	39ef0c <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x6bc>
  39f7ac:	e1a0a008 	mov	sl, r8
  39f7b0:	eafffdc0 	b	39eeb8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x668>
  39f7b4:	e59d0010 	ldr	r0, [sp, #16]
  39f7b8:	eb232828 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  39f7bc:	e3a00001 	mov	r0, #1	; 0x1
  39f7c0:	eafffc38 	b	39e8a8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x58>
  39f7c4:	e59f10b4 	ldr	r1, [pc, #180]	; 39f880 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x1030>
  39f7c8:	e1a00005 	mov	r0, r5
  39f7cc:	e28dad05 	add	sl, sp, #320	; 0x140
  39f7d0:	e28d8fc1 	add	r8, sp, #772	; 0x304
  39f7d4:	e08f1001 	add	r1, pc, r1
  39f7d8:	eb1c01b5 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f7dc:	e3a01000 	mov	r1, #0	; 0x0
  39f7e0:	e1a09000 	mov	r9, r0
  39f7e4:	e1a0000a 	mov	r0, sl
  39f7e8:	eb1bf948 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39f7ec:	e1a0100a 	mov	r1, sl
  39f7f0:	e1a00009 	mov	r0, r9
  39f7f4:	eb1bfd43 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f7f8:	e1a0000a 	mov	r0, sl
  39f7fc:	eb1bfc90 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39f800:	e59f107c 	ldr	r1, [pc, #124]	; 39f884 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x1034>
  39f804:	e1a00007 	mov	r0, r7
  39f808:	e08f1001 	add	r1, pc, r1
  39f80c:	eb1c01a8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39f810:	e1a01005 	mov	r1, r5
  39f814:	eb1bfd3b 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39f818:	e59f1068 	ldr	r1, [pc, #104]	; 39f888 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0x1038>
  39f81c:	e28d2fc5 	add	r2, sp, #788	; 0x314
  39f820:	e1a00008 	mov	r0, r8
  39f824:	e08f1001 	add	r1, pc, r1
  39f828:	eb233c3b 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  39f82c:	e59de010 	ldr	lr, [sp, #16]
  39f830:	e1a01008 	mov	r1, r8
  39f834:	e28e000c 	add	r0, lr, #12	; 0xc
  39f838:	eb231e37 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  39f83c:	e1a00008 	mov	r0, r8
  39f840:	eb233d0b 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  39f844:	e59d1010 	ldr	r1, [sp, #16]
  39f848:	e2810034 	add	r0, r1, #52	; 0x34
  39f84c:	e3a01000 	mov	r1, #0	; 0x0
  39f850:	eb22a3cf 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  39f854:	e59d3010 	ldr	r3, [sp, #16]
  39f858:	e1a01007 	mov	r1, r7
  39f85c:	e2830008 	add	r0, r3, #8	; 0x8
  39f860:	eb1c1c7f 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  39f864:	eafffed3 	b	39f3b8 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xb68>
  39f868:	e2860020 	add	r0, r6, #32	; 0x20
  39f86c:	e28d1fc2 	add	r1, sp, #776	; 0x308
  39f870:	eb01c1a5 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  39f874:	eaffff63 	b	39f608 <_ZN11Application14OnEventDisplayERKN3glf12DisplayEventE+0xdb8>
  39f878:	00000000 	.word	0x00000000
  39f87c:	408f4000 	.word	0x408f4000
  39f880:	0098ab98 	.word	0x0098ab98
  39f884:	009fe7b0 	.word	0x009fe7b0
  39f888:	009d4cc0 	.word	0x009d4cc0

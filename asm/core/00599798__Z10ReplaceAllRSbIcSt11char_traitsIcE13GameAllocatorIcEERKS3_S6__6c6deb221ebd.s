/* _Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_
 * ReplaceAll(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >&, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1923
 * Address: 0x00599798  Size: 0x2dc
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:ReplaceAll
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1923
 * Status: analysis listing
 */

00599798 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_>:
  599798:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  59979c:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5997a0:	e59f32bc 	ldr	r3, [pc, #700]	; 599a64 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x2cc>
  5997a4:	e58d0004 	str	r0, [sp, #4]
  5997a8:	e58d1010 	str	r1, [sp, #16]
  5997ac:	e08f3003 	add	r3, pc, r3
  5997b0:	e58d2008 	str	r2, [sp, #8]
  5997b4:	e5907000 	ldr	r7, [r0]
  5997b8:	e58d3014 	str	r3, [sp, #20]
  5997bc:	e517800c 	ldr	r8, [r7, #-12]
  5997c0:	e3580000 	cmp	r8, #0	; 0x0
  5997c4:	0a00004e 	beq	599904 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x16c>
  5997c8:	e591b000 	ldr	fp, [r1]
  5997cc:	e51b900c 	ldr	r9, [fp, #-12]
  5997d0:	e3590000 	cmp	r9, #0	; 0x0
  5997d4:	0a00004a 	beq	599904 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x16c>
  5997d8:	e59f1288 	ldr	r1, [pc, #648]	; 599a68 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x2d0>
  5997dc:	e3590000 	cmp	r9, #0	; 0x0
  5997e0:	e28d2024 	add	r2, sp, #36	; 0x24
  5997e4:	e3a04000 	mov	r4, #0	; 0x0
  5997e8:	e58d2018 	str	r2, [sp, #24]
  5997ec:	e58d101c 	str	r1, [sp, #28]
  5997f0:	0a000041 	beq	5998fc <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x164>
  5997f4:	e1590008 	cmp	r9, r8
  5997f8:	8a000041 	bhi	599904 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x16c>
  5997fc:	e069a008 	rsb	sl, r9, r8
  599800:	e154000a 	cmp	r4, sl
  599804:	8a00003e 	bhi	599904 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x16c>
  599808:	e2493001 	sub	r3, r9, #1	; 0x1
  59980c:	e58d300c 	str	r3, [sp, #12]
  599810:	e0db60d1 	ldrsb	r6, [fp], #1
  599814:	ea000002 	b	599824 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x8c>
  599818:	e15a0005 	cmp	sl, r5
  59981c:	3a000038 	bcc	599904 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x16c>
  599820:	e1a04005 	mov	r4, r5
  599824:	e19730d4 	ldrsb	r3, [r7, r4]
  599828:	e1530006 	cmp	r3, r6
  59982c:	12845001 	addne	r5, r4, #1	; 0x1
  599830:	1afffff8 	bne	599818 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x80>
  599834:	e2845001 	add	r5, r4, #1	; 0x1
  599838:	e1a0100b 	mov	r1, fp
  59983c:	e0870005 	add	r0, r7, r5
  599840:	e59d200c 	ldr	r2, [sp, #12]
  599844:	ebf75d32 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  599848:	e3500000 	cmp	r0, #0	; 0x0
  59984c:	1afffff1 	bne	599818 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x80>
  599850:	e3740001 	cmn	r4, #1	; 0x1
  599854:	0a00002a 	beq	599904 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x16c>
  599858:	e59d1008 	ldr	r1, [sp, #8]
  59985c:	e1540008 	cmp	r4, r8
  599860:	e5916000 	ldr	r6, [r1]
  599864:	e516500c 	ldr	r5, [r6, #-12]
  599868:	8a000077 	bhi	599a4c <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x2b4>
  59986c:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  599870:	e064a008 	rsb	sl, r4, r8
  599874:	e3433fff 	movt	r3, #16383	; 0x3fff
  599878:	e15a0009 	cmp	sl, r9
  59987c:	21a0a009 	movcs	sl, r9
  599880:	e0683003 	rsb	r3, r8, r3
  599884:	e083300a 	add	r3, r3, sl
  599888:	e1550003 	cmp	r5, r3
  59988c:	8a000071 	bhi	599a58 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x2c0>
  599890:	e1560007 	cmp	r6, r7
  599894:	3a000005 	bcc	5998b0 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x118>
  599898:	e0878008 	add	r8, r7, r8
  59989c:	e1560008 	cmp	r6, r8
  5998a0:	8a000002 	bhi	5998b0 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x118>
  5998a4:	e5173004 	ldr	r3, [r7, #-4]
  5998a8:	e3530000 	cmp	r3, #0	; 0x0
  5998ac:	da000017 	ble	599910 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x178>
  5998b0:	e1a0200a 	mov	r2, sl
  5998b4:	e59d0004 	ldr	r0, [sp, #4]
  5998b8:	e1a01004 	mov	r1, r4
  5998bc:	e1a03005 	mov	r3, r5
  5998c0:	ebfae9ae 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5998c4:	e3550000 	cmp	r5, #0	; 0x0
  5998c8:	1a000047 	bne	5999ec <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x254>
  5998cc:	e59d2010 	ldr	r2, [sp, #16]
  5998d0:	e59d1008 	ldr	r1, [sp, #8]
  5998d4:	e592b000 	ldr	fp, [r2]
  5998d8:	e5913000 	ldr	r3, [r1]
  5998dc:	e59d1004 	ldr	r1, [sp, #4]
  5998e0:	e51b900c 	ldr	r9, [fp, #-12]
  5998e4:	e513300c 	ldr	r3, [r3, #-12]
  5998e8:	e5917000 	ldr	r7, [r1]
  5998ec:	e3590000 	cmp	r9, #0	; 0x0
  5998f0:	e0844003 	add	r4, r4, r3
  5998f4:	e517800c 	ldr	r8, [r7, #-12]
  5998f8:	1affffbd 	bne	5997f4 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x5c>
  5998fc:	e1540008 	cmp	r4, r8
  599900:	9affffd2 	bls	599850 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0xb8>
  599904:	e59d0004 	ldr	r0, [sp, #4]
  599908:	e28dd02c 	add	sp, sp, #44	; 0x2c
  59990c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  599910:	e0861005 	add	r1, r6, r5
  599914:	e0873004 	add	r3, r7, r4
  599918:	e1510003 	cmp	r1, r3
  59991c:	90676006 	rsbls	r6, r7, r6
  599920:	9a000020 	bls	5999a8 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x210>
  599924:	e08a3004 	add	r3, sl, r4
  599928:	e0873003 	add	r3, r7, r3
  59992c:	e1560003 	cmp	r6, r3
  599930:	2a000019 	bcs	59999c <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x204>
  599934:	e1a00006 	mov	r0, r6
  599938:	e59d2018 	ldr	r2, [sp, #24]
  59993c:	ebfbdfe6 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  599940:	e1a01004 	mov	r1, r4
  599944:	e1a0200a 	mov	r2, sl
  599948:	e1a03005 	mov	r3, r5
  59994c:	e1a06000 	mov	r6, r0
  599950:	e59d0004 	ldr	r0, [sp, #4]
  599954:	ebfae989 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  599958:	e3550000 	cmp	r5, #0	; 0x0
  59995c:	1a00002b 	bne	599a10 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x278>
  599960:	e59d2014 	ldr	r2, [sp, #20]
  599964:	e246600c 	sub	r6, r6, #12	; 0xc
  599968:	e59d101c 	ldr	r1, [sp, #28]
  59996c:	e7923001 	ldr	r3, [r2, r1]
  599970:	e1560003 	cmp	r6, r3
  599974:	0affffd4 	beq	5998cc <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x134>
  599978:	e2860008 	add	r0, r6, #8	; 0x8
  59997c:	e3e01000 	mvn	r1, #0	; 0x0
  599980:	eb1ba956 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  599984:	e3500000 	cmp	r0, #0	; 0x0
  599988:	caffffcf 	bgt	5998cc <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x134>
  59998c:	e1a00006 	mov	r0, r6
  599990:	e3a01000 	mov	r1, #0	; 0x0
  599994:	ebf7ca79 	bl	38c380 <_Z10CustomFreePvi>
  599998:	eaffffcb 	b	5998cc <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x134>
  59999c:	e0676006 	rsb	r6, r7, r6
  5999a0:	e0866005 	add	r6, r6, r5
  5999a4:	e06a6006 	rsb	r6, sl, r6
  5999a8:	e59d0004 	ldr	r0, [sp, #4]
  5999ac:	e1a01004 	mov	r1, r4
  5999b0:	e1a03005 	mov	r3, r5
  5999b4:	e1a0200a 	mov	r2, sl
  5999b8:	ebfae970 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5999bc:	e59d1004 	ldr	r1, [sp, #4]
  5999c0:	e3550001 	cmp	r5, #1	; 0x1
  5999c4:	e5913000 	ldr	r3, [r1]
  5999c8:	e0830004 	add	r0, r3, r4
  5999cc:	e0831006 	add	r1, r3, r6
  5999d0:	0a000002 	beq	5999e0 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x248>
  5999d4:	e1a02005 	mov	r2, r5
  5999d8:	ebf75d75 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  5999dc:	eaffffba 	b	5998cc <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x134>
  5999e0:	e7d32006 	ldrb	r2, [r3, r6]
  5999e4:	e7c32004 	strb	r2, [r3, r4]
  5999e8:	eaffffb7 	b	5998cc <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x134>
  5999ec:	e59d2004 	ldr	r2, [sp, #4]
  5999f0:	e3550001 	cmp	r5, #1	; 0x1
  5999f4:	e5923000 	ldr	r3, [r2]
  5999f8:	e0830004 	add	r0, r3, r4
  5999fc:	0a00000c 	beq	599a34 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x29c>
  599a00:	e1a01006 	mov	r1, r6
  599a04:	e1a02005 	mov	r2, r5
  599a08:	ebf75d69 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  599a0c:	eaffffae 	b	5998cc <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x134>
  599a10:	e59d2004 	ldr	r2, [sp, #4]
  599a14:	e3550001 	cmp	r5, #1	; 0x1
  599a18:	e5923000 	ldr	r3, [r2]
  599a1c:	e0830004 	add	r0, r3, r4
  599a20:	0a000006 	beq	599a40 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x2a8>
  599a24:	e1a02005 	mov	r2, r5
  599a28:	e1a01006 	mov	r1, r6
  599a2c:	ebf75d60 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  599a30:	eaffffca 	b	599960 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x1c8>
  599a34:	e5d62000 	ldrb	r2, [r6]
  599a38:	e7c32004 	strb	r2, [r3, r4]
  599a3c:	eaffffa2 	b	5998cc <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x134>
  599a40:	e5d62000 	ldrb	r2, [r6]
  599a44:	e7c32004 	strb	r2, [r3, r4]
  599a48:	eaffffc4 	b	599960 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x1c8>
  599a4c:	e59f0018 	ldr	r0, [pc, #24]	; 599a6c <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x2d4>
  599a50:	e08f0000 	add	r0, pc, r0
  599a54:	eb1a7f81 	bl	c39860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1724>
  599a58:	e59f0010 	ldr	r0, [pc, #16]	; 599a70 <_Z10ReplaceAllRSbIcSt11char_traitsIcE13GameAllocatorIcEERKS3_S6_+0x2d8>
  599a5c:	e08f0000 	add	r0, pc, r0
  599a60:	eb1a7eb2 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  599a64:	008ebcf8 	.word	0x008ebcf8
  599a68:	000041b8 	.word	0x000041b8
  599a6c:	0079f654 	.word	0x0079f654
  599a70:	0079f648 	.word	0x0079f648

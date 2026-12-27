/* _ZN8SaveGame17LoadValueFromFileEPKcRiS2_
 * SaveGame::LoadValueFromFile(char const*, int&, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30083
 * Address: 0x00459790  Size: 0x81c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30083
 * Status: analysis listing
 */

00459790 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_>:
  459790:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  459794:	e24ddd29 	sub	sp, sp, #2624	; 0xa40
  459798:	e24dd00c 	sub	sp, sp, #12	; 0xc
  45979c:	e59f47c8 	ldr	r4, [pc, #1992]	; 459f6c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7dc>
  4597a0:	e3a06000 	mov	r6, #0	; 0x0
  4597a4:	e1a05001 	mov	r5, r1
  4597a8:	e58d300c 	str	r3, [sp, #12]
  4597ac:	e08f4004 	add	r4, pc, r4
  4597b0:	e59f37b8 	ldr	r3, [pc, #1976]	; 459f70 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7e0>
  4597b4:	e1a07000 	mov	r7, r0
  4597b8:	e58d2008 	str	r2, [sp, #8]
  4597bc:	e28d9078 	add	r9, sp, #120	; 0x78
  4597c0:	e59f07ac 	ldr	r0, [pc, #1964]	; 459f74 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7e4>
  4597c4:	e2499004 	sub	r9, r9, #4	; 0x4
  4597c8:	e58d3004 	str	r3, [sp, #4]
  4597cc:	e7943003 	ldr	r3, [r4, r3]
  4597d0:	e08f0000 	add	r0, pc, r0
  4597d4:	e5933000 	ldr	r3, [r3]
  4597d8:	e5826000 	str	r6, [r2]
  4597dc:	e3e02000 	mvn	r2, #0	; 0x0
  4597e0:	e59d100c 	ldr	r1, [sp, #12]
  4597e4:	e5812000 	str	r2, [r1]
  4597e8:	e58d3a44 	str	r3, [sp, #2628]
  4597ec:	eb12adc5 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4597f0:	e1a01005 	mov	r1, r5
  4597f4:	e3a02081 	mov	r2, #129	; 0x81
  4597f8:	e1a00009 	mov	r0, r9
  4597fc:	eb0370cf 	bl	535b40 <_ZN10FileStreamC1EPKci>
  459800:	e1a00009 	mov	r0, r9
  459804:	eb0371a6 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  459808:	e2505000 	subs	r5, r0, #0	; 0x0
  45980c:	1a00000b 	bne	459840 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0xb0>
  459810:	e1a00009 	mov	r0, r9
  459814:	eb0370f3 	bl	535be8 <_ZN10FileStreamD1Ev>
  459818:	e59d2004 	ldr	r2, [sp, #4]
  45981c:	e1a00005 	mov	r0, r5
  459820:	e7943002 	ldr	r3, [r4, r2]
  459824:	e59d2a44 	ldr	r2, [sp, #2628]
  459828:	e5933000 	ldr	r3, [r3]
  45982c:	e1520003 	cmp	r2, r3
  459830:	1a0001cc 	bne	459f68 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7d8>
  459834:	e28ddf93 	add	sp, sp, #588	; 0x24c
  459838:	e28ddb02 	add	sp, sp, #2048	; 0x800
  45983c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  459840:	e1a00009 	mov	r0, r9
  459844:	e28d5058 	add	r5, sp, #88	; 0x58
  459848:	eb0371e0 	bl	535fd0 <_ZN10FileStream4SizeEv>
  45984c:	e28d3e5f 	add	r3, sp, #1520	; 0x5f0
  459850:	e2833008 	add	r3, r3, #8	; 0x8
  459854:	e3a01003 	mov	r1, #3	; 0x3
  459858:	e2433008 	sub	r3, r3, #8	; 0x8
  45985c:	e58d3010 	str	r3, [sp, #16]
  459860:	e1a03006 	mov	r3, r6
  459864:	e1a02000 	mov	r2, r0
  459868:	e59d0010 	ldr	r0, [sp, #16]
  45986c:	eb036350 	bl	5325b4 <_ZN12BufferStreamC1EiiPv>
  459870:	e1a00009 	mov	r0, r9
  459874:	e59d89fc 	ldr	r8, [sp, #2556]
  459878:	eb0371d4 	bl	535fd0 <_ZN10FileStream4SizeEv>
  45987c:	e1a01008 	mov	r1, r8
  459880:	e1a02000 	mov	r2, r0
  459884:	e1a00009 	mov	r0, r9
  459888:	eb037152 	bl	535dd8 <_ZN10FileStream4ReadEPvi>
  45988c:	e1a00009 	mov	r0, r9
  459890:	eb037140 	bl	535d98 <_ZN10FileStream5CloseEv>
  459894:	e1a02006 	mov	r2, r6
  459898:	e1a00005 	mov	r0, r5
  45989c:	e59d1010 	ldr	r1, [sp, #16]
  4598a0:	eb036e71 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  4598a4:	e1a01005 	mov	r1, r5
  4598a8:	e1a00007 	mov	r0, r7
  4598ac:	ebffe303 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  4598b0:	e1a00009 	mov	r0, r9
  4598b4:	eb0371c5 	bl	535fd0 <_ZN10FileStream4SizeEv>
  4598b8:	e1500006 	cmp	r0, r6
  4598bc:	d1a05006 	movle	r5, r6
  4598c0:	da00003b 	ble	4599b4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x224>
  4598c4:	e59f66ac 	ldr	r6, [pc, #1708]	; 459f78 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7e8>
  4598c8:	e28dbd29 	add	fp, sp, #2624	; 0xa40
  4598cc:	e28bb008 	add	fp, fp, #8	; 0x8
  4598d0:	e59f26a4 	ldr	r2, [pc, #1700]	; 459f7c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7ec>
  4598d4:	e59f16a4 	ldr	r1, [pc, #1700]	; 459f80 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7f0>
  4598d8:	e28d8038 	add	r8, sp, #56	; 0x38
  4598dc:	e7943006 	ldr	r3, [r4, r6]
  4598e0:	e3a05001 	mov	r5, #1	; 0x1
  4598e4:	e58d2018 	str	r2, [sp, #24]
  4598e8:	e2488008 	sub	r8, r8, #8	; 0x8
  4598ec:	e2833008 	add	r3, r3, #8	; 0x8
  4598f0:	e52b39e0 	str	r3, [fp, #-2528]!
  4598f4:	e59f3688 	ldr	r3, [pc, #1672]	; 459f84 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7f4>
  4598f8:	e58d101c 	str	r1, [sp, #28]
  4598fc:	e59f2684 	ldr	r2, [pc, #1668]	; 459f88 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7f8>
  459900:	e58d3014 	str	r3, [sp, #20]
  459904:	e59f1680 	ldr	r1, [pc, #1664]	; 459f8c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7fc>
  459908:	e59f3680 	ldr	r3, [pc, #1664]	; 459f90 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x800>
  45990c:	e59fa680 	ldr	sl, [pc, #1664]	; 459f94 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x804>
  459910:	e58d2020 	str	r2, [sp, #32]
  459914:	e58d3024 	str	r3, [sp, #36]
  459918:	e58d1028 	str	r1, [sp, #40]
  45991c:	e1a00007 	mov	r0, r7
  459920:	e1a0100b 	mov	r1, fp
  459924:	ebffe30b 	bl	452558 <_ZN11Persistence9PeekBlockERNS_5BlockE>
  459928:	e3500000 	cmp	r0, #0	; 0x0
  45992c:	0a00001d 	beq	4599a8 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x218>
  459930:	e59d206c 	ldr	r2, [sp, #108]
  459934:	e3053553 	movw	r3, #21843	; 0x5553
  459938:	e3453043 	movt	r3, #20547	; 0x5043
  45993c:	e1520003 	cmp	r2, r3
  459940:	0a00004b 	beq	459a74 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2e4>
  459944:	ca000026 	bgt	4599e4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x254>
  459948:	e3043945 	movw	r3, #18757	; 0x4945
  45994c:	e3443344 	movt	r3, #17220	; 0x4344
  459950:	e1520003 	cmp	r2, r3
  459954:	0a000039 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459958:	da00005f 	ble	459adc <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x34c>
  45995c:	e3043f47 	movw	r3, #20295	; 0x4f47
  459960:	e3443641 	movt	r3, #17985	; 0x4641
  459964:	e1520003 	cmp	r2, r3
  459968:	0a000072 	beq	459b38 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x3a8>
  45996c:	da00007b 	ble	459b60 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x3d0>
  459970:	e3043c54 	movw	r3, #19540	; 0x4c54
  459974:	e3443f43 	movt	r3, #20291	; 0x4f43
  459978:	e1520003 	cmp	r2, r3
  45997c:	0a00002f 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459980:	ca00014f 	bgt	459ec4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x734>
  459984:	e3043c20 	movw	r3, #19488	; 0x4c20
  459988:	e3443c56 	movt	r3, #19542	; 0x4c56
  45998c:	e1520003 	cmp	r2, r3
  459990:	0a0000ea 	beq	459d40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x5b0>
  459994:	e3043f4e 	movw	r3, #20302	; 0x4f4e
  459998:	e3443d44 	movt	r3, #19780	; 0x4d44
  45999c:	e1520003 	cmp	r2, r3
  4599a0:	0a000026 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  4599a4:	e3a05000 	mov	r5, #0	; 0x0
  4599a8:	e7943006 	ldr	r3, [r4, r6]
  4599ac:	e2833008 	add	r3, r3, #8	; 0x8
  4599b0:	e58d3068 	str	r3, [sp, #104]
  4599b4:	e1a00007 	mov	r0, r7
  4599b8:	e3a01000 	mov	r1, #0	; 0x0
  4599bc:	ebffe2bf 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  4599c0:	e1a00009 	mov	r0, r9
  4599c4:	eb0370f3 	bl	535d98 <_ZN10FileStream5CloseEv>
  4599c8:	e59f35c8 	ldr	r3, [pc, #1480]	; 459f98 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x808>
  4599cc:	e59d0010 	ldr	r0, [sp, #16]
  4599d0:	e7943003 	ldr	r3, [r4, r3]
  4599d4:	e2833008 	add	r3, r3, #8	; 0x8
  4599d8:	e58d3058 	str	r3, [sp, #88]
  4599dc:	eb03631c 	bl	532654 <_ZN12BufferStreamD1Ev>
  4599e0:	eaffff8a 	b	459810 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x80>
  4599e4:	e304314d 	movw	r3, #16717	; 0x414d
  4599e8:	e3453443 	movt	r3, #21571	; 0x5443
  4599ec:	e1520003 	cmp	r2, r3
  4599f0:	0a000012 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  4599f4:	da000023 	ble	459a88 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2f8>
  4599f8:	e3043e49 	movw	r3, #20041	; 0x4e49
  4599fc:	e3453453 	movt	r3, #21587	; 0x5453
  459a00:	e1520003 	cmp	r2, r3
  459a04:	0a00000d 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459a08:	da00005f 	ble	459b8c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x3fc>
  459a0c:	e3043850 	movw	r3, #18512	; 0x4850
  459a10:	e3453553 	movt	r3, #21843	; 0x5553
  459a14:	e1520003 	cmp	r2, r3
  459a18:	0a0000d3 	beq	459d6c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x5dc>
  459a1c:	ca000131 	bgt	459ee8 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x758>
  459a20:	e304314e 	movw	r3, #16718	; 0x414e
  459a24:	e3453457 	movt	r3, #21591	; 0x5457
  459a28:	e1520003 	cmp	r2, r3
  459a2c:	0a000003 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459a30:	e3043550 	movw	r3, #17744	; 0x4550
  459a34:	e3453457 	movt	r3, #21591	; 0x5457
  459a38:	e1520003 	cmp	r2, r3
  459a3c:	1affffd8 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459a40:	e794300a 	ldr	r3, [r4, sl]
  459a44:	e1a00007 	mov	r0, r7
  459a48:	e1a01008 	mov	r1, r8
  459a4c:	e2833008 	add	r3, r3, #8	; 0x8
  459a50:	e58d3030 	str	r3, [sp, #48]
  459a54:	ebffe2ea 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459a58:	e1a05000 	mov	r5, r0
  459a5c:	e7943006 	ldr	r3, [r4, r6]
  459a60:	e2833008 	add	r3, r3, #8	; 0x8
  459a64:	e58d3030 	str	r3, [sp, #48]
  459a68:	e3550000 	cmp	r5, #0	; 0x0
  459a6c:	0affffcd 	beq	4599a8 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x218>
  459a70:	eaffffa9 	b	45991c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x18c>
  459a74:	e59f3520 	ldr	r3, [pc, #1312]	; 459f9c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x80c>
  459a78:	e1a00007 	mov	r0, r7
  459a7c:	e1a01008 	mov	r1, r8
  459a80:	e7943003 	ldr	r3, [r4, r3]
  459a84:	eafffff0 	b	459a4c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2bc>
  459a88:	e3043152 	movw	r3, #16722	; 0x4152
  459a8c:	e3453243 	movt	r3, #21059	; 0x5243
  459a90:	e1520003 	cmp	r2, r3
  459a94:	0affffe9 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459a98:	da000050 	ble	459be0 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x450>
  459a9c:	e3043950 	movw	r3, #18768	; 0x4950
  459aa0:	e345334b 	movt	r3, #21323	; 0x534b
  459aa4:	e1520003 	cmp	r2, r3
  459aa8:	0a000044 	beq	459bc0 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x430>
  459aac:	ca000119 	bgt	459f18 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x788>
  459ab0:	e3043f4e 	movw	r3, #20302	; 0x4f4e
  459ab4:	e3453244 	movt	r3, #21060	; 0x5244
  459ab8:	e1520003 	cmp	r2, r3
  459abc:	0affffdf 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459ac0:	e3053645 	movw	r3, #22085	; 0x5645
  459ac4:	e3453245 	movt	r3, #21061	; 0x5245
  459ac8:	e1520003 	cmp	r2, r3
  459acc:	1affffb4 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459ad0:	e59d201c 	ldr	r2, [sp, #28]
  459ad4:	e7943002 	ldr	r3, [r4, r2]
  459ad8:	ea000039 	b	459bc4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x434>
  459adc:	e3043d52 	movw	r3, #19794	; 0x4d52
  459ae0:	e3443152 	movt	r3, #16722	; 0x4152
  459ae4:	e1520003 	cmp	r2, r3
  459ae8:	0a00000f 	beq	459b2c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x39c>
  459aec:	da00004d 	ble	459c28 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x498>
  459af0:	e3053348 	movw	r3, #21320	; 0x5348
  459af4:	e3443341 	movt	r3, #17217	; 0x4341
  459af8:	e1520003 	cmp	r2, r3
  459afc:	0a000084 	beq	459d14 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x584>
  459b00:	ca0000e6 	bgt	459ea0 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x710>
  459b04:	e3043f4c 	movw	r3, #20300	; 0x4f4c
  459b08:	e3443243 	movt	r3, #16963	; 0x4243
  459b0c:	e1520003 	cmp	r2, r3
  459b10:	0affffca 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459b14:	e304334f 	movw	r3, #17231	; 0x434f
  459b18:	e3443341 	movt	r3, #17217	; 0x4341
  459b1c:	e1520003 	cmp	r2, r3
  459b20:	0affffc6 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459b24:	e3a05000 	mov	r5, #0	; 0x0
  459b28:	eaffff9e 	b	4599a8 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x218>
  459b2c:	e59d1014 	ldr	r1, [sp, #20]
  459b30:	e7943001 	ldr	r3, [r4, r1]
  459b34:	eaffffc2 	b	459a44 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b4>
  459b38:	e1a00008 	mov	r0, r8
  459b3c:	ebffe199 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  459b40:	e1a01008 	mov	r1, r8
  459b44:	e1a00007 	mov	r0, r7
  459b48:	ebffe2ad 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459b4c:	e1a05000 	mov	r5, r0
  459b50:	eb1f59fc 	bl	c30348 <_ZN4glot13GetDeviceUDIDEv>
  459b54:	e1a00008 	mov	r0, r8
  459b58:	ebffe1bc 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  459b5c:	eaffffc1 	b	459a68 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2d8>
  459b60:	e3053620 	movw	r3, #22048	; 0x5620
  459b64:	e3443446 	movt	r3, #17478	; 0x4446
  459b68:	e1520003 	cmp	r2, r3
  459b6c:	0a000087 	beq	459d90 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x600>
  459b70:	ca00009f 	bgt	459df4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x664>
  459b74:	e304314c 	movw	r3, #16716	; 0x414c
  459b78:	e3443346 	movt	r3, #17222	; 0x4346
  459b7c:	e1520003 	cmp	r2, r3
  459b80:	0affffae 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459b84:	e3a05000 	mov	r5, #0	; 0x0
  459b88:	eaffff86 	b	4599a8 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x218>
  459b8c:	e304354c 	movw	r3, #17740	; 0x454c
  459b90:	e3453448 	movt	r3, #21576	; 0x5448
  459b94:	e1520003 	cmp	r2, r3
  459b98:	0a000008 	beq	459bc0 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x430>
  459b9c:	ca0000e8 	bgt	459f44 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x7b4>
  459ba0:	e3043f4e 	movw	r3, #20302	; 0x4f4e
  459ba4:	e3453443 	movt	r3, #21571	; 0x5443
  459ba8:	e1520003 	cmp	r2, r3
  459bac:	0affffa3 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459bb0:	e3043f56 	movw	r3, #20310	; 0x4f56
  459bb4:	e3453443 	movt	r3, #21571	; 0x5443
  459bb8:	e1520003 	cmp	r2, r3
  459bbc:	1affff78 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459bc0:	e794300a 	ldr	r3, [r4, sl]
  459bc4:	e1a00007 	mov	r0, r7
  459bc8:	e1a01008 	mov	r1, r8
  459bcc:	e2833008 	add	r3, r3, #8	; 0x8
  459bd0:	e58d3030 	str	r3, [sp, #48]
  459bd4:	ebffe28a 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459bd8:	e1a05000 	mov	r5, r0
  459bdc:	eaffff9e 	b	459a5c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2cc>
  459be0:	e3043944 	movw	r3, #18756	; 0x4944
  459be4:	e345304e 	movt	r3, #20558	; 0x504e
  459be8:	e1520003 	cmp	r2, r3
  459bec:	0a000044 	beq	459d04 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x574>
  459bf0:	ca000088 	bgt	459e18 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x688>
  459bf4:	e304374f 	movw	r3, #18255	; 0x474f
  459bf8:	e3453045 	movt	r3, #20549	; 0x5045
  459bfc:	e1520003 	cmp	r2, r3
  459c00:	1affff67 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459c04:	e1a00008 	mov	r0, r8
  459c08:	ebffe166 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  459c0c:	e1a00007 	mov	r0, r7
  459c10:	e1a01008 	mov	r1, r8
  459c14:	ebffe27a 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459c18:	e1a05000 	mov	r5, r0
  459c1c:	e1a00008 	mov	r0, r8
  459c20:	ebffe18a 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  459c24:	eaffff8f 	b	459a68 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2d8>
  459c28:	e3720002 	cmn	r2, #2	; 0x2
  459c2c:	0a000022 	beq	459cbc <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x52c>
  459c30:	ca000087 	bgt	459e54 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x6c4>
  459c34:	e3720003 	cmn	r2, #3	; 0x3
  459c38:	1affff59 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459c3c:	e59d3028 	ldr	r3, [sp, #40]
  459c40:	e1a00007 	mov	r0, r7
  459c44:	e7942003 	ldr	r2, [r4, r3]
  459c48:	e28d3d29 	add	r3, sp, #2624	; 0xa40
  459c4c:	e2833008 	add	r3, r3, #8	; 0x8
  459c50:	e2822008 	add	r2, r2, #8	; 0x8
  459c54:	e5232038 	str	r2, [r3, #-56]!
  459c58:	e1a01003 	mov	r1, r3
  459c5c:	e58d3000 	str	r3, [sp]
  459c60:	ebffe267 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459c64:	e59d3000 	ldr	r3, [sp]
  459c68:	e2505000 	subs	r5, r0, #0	; 0x0
  459c6c:	0a00000e 	beq	459cac <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x51c>
  459c70:	e59dca08 	ldr	ip, [sp, #2568]
  459c74:	e2833020 	add	r3, r3, #32	; 0x20
  459c78:	e59d2a00 	ldr	r2, [sp, #2560]
  459c7c:	e59d09fc 	ldr	r0, [sp, #2556]
  459c80:	e052100c 	subs	r1, r2, ip
  459c84:	e59d2a20 	ldr	r2, [sp, #2592]
  459c88:	12811007 	addne	r1, r1, #7	; 0x7
  459c8c:	e080000c 	add	r0, r0, ip
  459c90:	13c11007 	bicne	r1, r1, #7	; 0x7
  459c94:	eb03615d 	bl	532210 <_Z7DecryptPciiPh>
  459c98:	e28d3ea3 	add	r3, sp, #2608	; 0xa30
  459c9c:	e59fc2fc 	ldr	ip, [pc, #764]	; 459fa0 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x810>
  459ca0:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  459ca4:	e794c00c 	ldr	ip, [r4, ip]
  459ca8:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  459cac:	e7943006 	ldr	r3, [r4, r6]
  459cb0:	e2833008 	add	r3, r3, #8	; 0x8
  459cb4:	e58d3a10 	str	r3, [sp, #2576]
  459cb8:	eaffff6a 	b	459a68 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2d8>
  459cbc:	e59f32e0 	ldr	r3, [pc, #736]	; 459fa4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x814>
  459cc0:	e1a00007 	mov	r0, r7
  459cc4:	e1a01008 	mov	r1, r8
  459cc8:	e7943003 	ldr	r3, [r4, r3]
  459ccc:	e2833008 	add	r3, r3, #8	; 0x8
  459cd0:	e58d3030 	str	r3, [sp, #48]
  459cd4:	ebffe24a 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459cd8:	e2505000 	subs	r5, r0, #0	; 0x0
  459cdc:	0affff5e 	beq	459a5c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2cc>
  459ce0:	e59dca08 	ldr	ip, [sp, #2568]
  459ce4:	e3a03000 	mov	r3, #0	; 0x0
  459ce8:	e59d09fc 	ldr	r0, [sp, #2556]
  459cec:	e59d1a00 	ldr	r1, [sp, #2560]
  459cf0:	e080000c 	add	r0, r0, ip
  459cf4:	e59d2040 	ldr	r2, [sp, #64]
  459cf8:	e06c1001 	rsb	r1, ip, r1
  459cfc:	eb036143 	bl	532210 <_Z7DecryptPciiPh>
  459d00:	eaffff55 	b	459a5c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2cc>
  459d04:	e794300a 	ldr	r3, [r4, sl]
  459d08:	e1a00007 	mov	r0, r7
  459d0c:	e1a01008 	mov	r1, r8
  459d10:	eaffff4d 	b	459a4c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2bc>
  459d14:	e794300a 	ldr	r3, [r4, sl]
  459d18:	e1a00007 	mov	r0, r7
  459d1c:	e1a01008 	mov	r1, r8
  459d20:	e2833008 	add	r3, r3, #8	; 0x8
  459d24:	e58d3030 	str	r3, [sp, #48]
  459d28:	ebffe235 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459d2c:	e2505000 	subs	r5, r0, #0	; 0x0
  459d30:	159d303c 	ldrne	r3, [sp, #60]
  459d34:	159d1008 	ldrne	r1, [sp, #8]
  459d38:	15813000 	strne	r3, [r1]
  459d3c:	eaffff46 	b	459a5c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2cc>
  459d40:	e794300a 	ldr	r3, [r4, sl]
  459d44:	e1a00007 	mov	r0, r7
  459d48:	e1a01008 	mov	r1, r8
  459d4c:	e2833008 	add	r3, r3, #8	; 0x8
  459d50:	e58d3030 	str	r3, [sp, #48]
  459d54:	ebffe22a 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459d58:	e2505000 	subs	r5, r0, #0	; 0x0
  459d5c:	159d303c 	ldrne	r3, [sp, #60]
  459d60:	159d200c 	ldrne	r2, [sp, #12]
  459d64:	15823000 	strne	r3, [r2]
  459d68:	eaffff3b 	b	459a5c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2cc>
  459d6c:	e1a00008 	mov	r0, r8
  459d70:	ebffe10c 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  459d74:	e1a00007 	mov	r0, r7
  459d78:	e1a01008 	mov	r1, r8
  459d7c:	ebffe220 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459d80:	e1a05000 	mov	r5, r0
  459d84:	e1a00008 	mov	r0, r8
  459d88:	ebffe130 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  459d8c:	eaffff35 	b	459a68 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2d8>
  459d90:	e1a00008 	mov	r0, r8
  459d94:	ebffe103 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  459d98:	e1a01008 	mov	r1, r8
  459d9c:	e1a00007 	mov	r0, r7
  459da0:	ebffe217 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459da4:	e59d103c 	ldr	r1, [sp, #60]
  459da8:	e58d102c 	str	r1, [sp, #44]
  459dac:	e1a05000 	mov	r5, r0
  459db0:	eb1f59a0 	bl	c30438 <_ZN4glot15GetDeviceHDIDFVEv>
  459db4:	e3550000 	cmp	r5, #0	; 0x0
  459db8:	e1a01000 	mov	r1, r0
  459dbc:	0affff96 	beq	459c1c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x48c>
  459dc0:	e59d002c 	ldr	r0, [sp, #44]
  459dc4:	ebfc5d4c 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  459dc8:	e3500000 	cmp	r0, #0	; 0x0
  459dcc:	1affff92 	bne	459c1c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x48c>
  459dd0:	eb00097d 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  459dd4:	e1a01000 	mov	r1, r0
  459dd8:	e1a00007 	mov	r0, r7
  459ddc:	eb0009fe 	bl	45c5dc <_ZN8SaveGame10DeleteFileEPKc>
  459de0:	eb00097d 	bl	45c3dc <_ZN8SaveGame25GetDefaultScriptsFilenameEv>
  459de4:	e1a01000 	mov	r1, r0
  459de8:	e1a00007 	mov	r0, r7
  459dec:	eb0009fa 	bl	45c5dc <_ZN8SaveGame10DeleteFileEPKc>
  459df0:	eaffff89 	b	459c1c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x48c>
  459df4:	e3043152 	movw	r3, #16722	; 0x4152
  459df8:	e3443543 	movt	r3, #17731	; 0x4543
  459dfc:	e1520003 	cmp	r2, r3
  459e00:	0affff0e 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459e04:	e3043458 	movw	r3, #17496	; 0x4458
  459e08:	e344354e 	movt	r3, #17742	; 0x454e
  459e0c:	e1520003 	cmp	r2, r3
  459e10:	13a05000 	movne	r5, #0	; 0x0
  459e14:	eafffee3 	b	4599a8 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x218>
  459e18:	e3043f53 	movw	r3, #20307	; 0x4f53
  459e1c:	e3453050 	movt	r3, #20560	; 0x5050
  459e20:	e1520003 	cmp	r2, r3
  459e24:	028d5038 	addeq	r5, sp, #56	; 0x38
  459e28:	02455008 	subeq	r5, r5, #8	; 0x8
  459e2c:	0a000016 	beq	459e8c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x6fc>
  459e30:	e3043b49 	movw	r3, #19273	; 0x4b49
  459e34:	e3453053 	movt	r3, #20563	; 0x5053
  459e38:	e1520003 	cmp	r2, r3
  459e3c:	1afffed8 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459e40:	e59d1020 	ldr	r1, [sp, #32]
  459e44:	e1a00007 	mov	r0, r7
  459e48:	e7943001 	ldr	r3, [r4, r1]
  459e4c:	e1a01008 	mov	r1, r8
  459e50:	eafffefd 	b	459a4c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2bc>
  459e54:	e3720001 	cmn	r2, #1	; 0x1
  459e58:	0affff58 	beq	459bc0 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x430>
  459e5c:	e3043d4f 	movw	r3, #19791	; 0x4d4f
  459e60:	e344314d 	movt	r3, #16717	; 0x414d
  459e64:	e1520003 	cmp	r2, r3
  459e68:	1afffecd 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459e6c:	e59d1024 	ldr	r1, [sp, #36]
  459e70:	e1a00007 	mov	r0, r7
  459e74:	e1a05008 	mov	r5, r8
  459e78:	e7943001 	ldr	r3, [r4, r1]
  459e7c:	e1a01008 	mov	r1, r8
  459e80:	e2833008 	add	r3, r3, #8	; 0x8
  459e84:	e58d3030 	str	r3, [sp, #48]
  459e88:	ebffe1dd 	bl	452604 <_ZN11Persistence9ReadBlockERNS_5BlockE>
  459e8c:	e59f3114 	ldr	r3, [pc, #276]	; 459fa8 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x818>
  459e90:	e1a01005 	mov	r1, r5
  459e94:	e1a00007 	mov	r0, r7
  459e98:	e7943003 	ldr	r3, [r4, r3]
  459e9c:	eafffeea 	b	459a4c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2bc>
  459ea0:	e3053553 	movw	r3, #21843	; 0x5553
  459ea4:	e3443342 	movt	r3, #17218	; 0x4342
  459ea8:	e1520003 	cmp	r2, r3
  459eac:	0afffee3 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459eb0:	e3043f4c 	movw	r3, #20300	; 0x4f4c
  459eb4:	e3443343 	movt	r3, #17219	; 0x4343
  459eb8:	e1520003 	cmp	r2, r3
  459ebc:	1afffeb8 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459ec0:	eafffede 	b	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459ec4:	e3043f4c 	movw	r3, #20300	; 0x4f4c
  459ec8:	e3453043 	movt	r3, #20547	; 0x5043
  459ecc:	e1520003 	cmp	r2, r3
  459ed0:	0afffeda 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459ed4:	e3043f4e 	movw	r3, #20302	; 0x4f4e
  459ed8:	e3453043 	movt	r3, #20547	; 0x5043
  459edc:	e1520003 	cmp	r2, r3
  459ee0:	1afffeaf 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459ee4:	eafffed5 	b	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459ee8:	e305304e 	movw	r3, #20558	; 0x504e
  459eec:	e3453745 	movt	r3, #22341	; 0x5745
  459ef0:	e1520003 	cmp	r2, r3
  459ef4:	0a000004 	beq	459f0c <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x77c>
  459ef8:	e304394d 	movw	r3, #18765	; 0x494d
  459efc:	e345374c 	movt	r3, #22348	; 0x574c
  459f00:	e1520003 	cmp	r2, r3
  459f04:	1afffea6 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459f08:	eafffecc 	b	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459f0c:	e59d2018 	ldr	r2, [sp, #24]
  459f10:	e7943002 	ldr	r3, [r4, r2]
  459f14:	eafffeca 	b	459a44 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b4>
  459f18:	e304344e 	movw	r3, #17486	; 0x444e
  459f1c:	e345334d 	movt	r3, #21325	; 0x534d
  459f20:	e1520003 	cmp	r2, r3
  459f24:	0afffec5 	beq	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459f28:	e3043154 	movw	r3, #16724	; 0x4154
  459f2c:	e3453354 	movt	r3, #21332	; 0x5354
  459f30:	e1520003 	cmp	r2, r3
  459f34:	1afffe9a 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459f38:	e59d2014 	ldr	r2, [sp, #20]
  459f3c:	e7943002 	ldr	r3, [r4, r2]
  459f40:	eafffebf 	b	459a44 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b4>
  459f44:	e3043f54 	movw	r3, #20308	; 0x4f54
  459f48:	e345344d 	movt	r3, #21581	; 0x544d
  459f4c:	e1520003 	cmp	r2, r3
  459f50:	0affff1a 	beq	459bc0 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x430>
  459f54:	e3043156 	movw	r3, #16726	; 0x4156
  459f58:	e3453453 	movt	r3, #21587	; 0x5453
  459f5c:	e1520003 	cmp	r2, r3
  459f60:	1afffe8f 	bne	4599a4 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x214>
  459f64:	eafffeb5 	b	459a40 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_+0x2b0>
  459f68:	ebfc5aaf 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  459f6c:	00a2bcf8 	.word	0x00a2bcf8
  459f70:	00004038 	.word	0x00004038
  459f74:	008de108 	.word	0x008de108
  459f78:	00003e40 	.word	0x00003e40
  459f7c:	00000638 	.word	0x00000638
  459f80:	0000216c 	.word	0x0000216c
  459f84:	00004aa8 	.word	0x00004aa8
  459f88:	00002424 	.word	0x00002424
  459f8c:	00002f78 	.word	0x00002f78
  459f90:	00002328 	.word	0x00002328
  459f94:	000009d8 	.word	0x000009d8
  459f98:	00003058 	.word	0x00003058
  459f9c:	00002c28 	.word	0x00002c28
  459fa0:	000040f0 	.word	0x000040f0
  459fa4:	0000448c 	.word	0x0000448c
  459fa8:	00004b3c 	.word	0x00004b3c

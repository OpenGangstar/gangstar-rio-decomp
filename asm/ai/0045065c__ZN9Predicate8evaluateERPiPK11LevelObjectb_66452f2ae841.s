/* _ZN9Predicate8evaluateERPiPK11LevelObjectb
 * Predicate::evaluate(int*&, LevelObject const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3761
 * Address: 0x0045065c  Size: 0x520
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Predicate
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3761
 * Status: analysis listing
 */

0045065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>:
  45065c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  450660:	e1a04000 	mov	r4, r0
  450664:	e1a05001 	mov	r5, r1
  450668:	e1a06002 	mov	r6, r2
  45066c:	e3a07000 	mov	r7, #0	; 0x0
  450670:	e3a08001 	mov	r8, #1	; 0x1
  450674:	e5943000 	ldr	r3, [r4]
  450678:	e4931004 	ldr	r1, [r3], #4
  45067c:	e3510000 	cmp	r1, #0	; 0x0
  450680:	e2412001 	sub	r2, r1, #1	; 0x1
  450684:	e5843000 	str	r3, [r4]
  450688:	ba00002e 	blt	450748 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xec>
  45068c:	e3510017 	cmp	r1, #23	; 0x17
  450690:	ca000137 	bgt	450b74 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x518>
  450694:	e3520015 	cmp	r2, #21	; 0x15
  450698:	908ff102 	addls	pc, pc, r2, lsl #2
  45069c:	ea00012a 	b	450b4c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x4f0>
  4506a0:	ea000116 	b	450b00 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x4a4>
  4506a4:	ea000104 	b	450abc <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x460>
  4506a8:	ea000012 	b	4506f8 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x9c>
  4506ac:	ea0000fa 	b	450a9c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x440>
  4506b0:	ea0000ed 	b	450a6c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x410>
  4506b4:	ea0000e0 	b	450a3c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x3e0>
  4506b8:	ea0000d3 	b	450a0c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x3b0>
  4506bc:	ea0000cb 	b	4509f0 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x394>
  4506c0:	ea0000bc 	b	4509b8 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x35c>
  4506c4:	ea0000ad 	b	450980 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x324>
  4506c8:	ea00009e 	b	450948 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x2ec>
  4506cc:	ea00008f 	b	450910 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x2b4>
  4506d0:	ea000080 	b	4508d8 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x27c>
  4506d4:	ea000079 	b	4508c0 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x264>
  4506d8:	ea00006c 	b	450890 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x234>
  4506dc:	ea000065 	b	450878 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x21c>
  4506e0:	ea000056 	b	450840 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x1e4>
  4506e4:	ea00004e 	b	450824 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x1c8>
  4506e8:	ea00003f 	b	4507ec <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x190>
  4506ec:	ea000031 	b	4507b8 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x15c>
  4506f0:	ea000024 	b	450788 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x12c>
  4506f4:	ea000016 	b	450754 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf8>
  4506f8:	e1a01005 	mov	r1, r5
  4506fc:	e1a02006 	mov	r2, r6
  450700:	e1a00004 	mov	r0, r4
  450704:	ebffffd4 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450708:	e1a01005 	mov	r1, r5
  45070c:	e1a02006 	mov	r2, r6
  450710:	e1a0a000 	mov	sl, r0
  450714:	e1a00004 	mov	r0, r4
  450718:	ebffffcf 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  45071c:	e2703001 	rsbs	r3, r0, #1	; 0x1
  450720:	33a03000 	movcc	r3, #0	; 0x0
  450724:	e35a0000 	cmp	sl, #0	; 0x0
  450728:	03a03000 	moveq	r3, #0	; 0x0
  45072c:	e3530000 	cmp	r3, #0	; 0x0
  450730:	13a01001 	movne	r1, #1	; 0x1
  450734:	1a000003 	bne	450748 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xec>
  450738:	e2501000 	subs	r1, r0, #0	; 0x0
  45073c:	13a01001 	movne	r1, #1	; 0x1
  450740:	e35a0000 	cmp	sl, #0	; 0x0
  450744:	13a01000 	movne	r1, #0	; 0x0
  450748:	e0000198 	mul	r0, r8, r1
  45074c:	e0870000 	add	r0, r7, r0
  450750:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  450754:	e4931004 	ldr	r1, [r3], #4
  450758:	e3560000 	cmp	r6, #0	; 0x0
  45075c:	e2411018 	sub	r1, r1, #24	; 0x18
  450760:	e5843000 	str	r3, [r4]
  450764:	1afffff7 	bne	450748 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xec>
  450768:	e3550000 	cmp	r5, #0	; 0x0
  45076c:	0afffff5 	beq	450748 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xec>
  450770:	e1a00005 	mov	r0, r5
  450774:	e5953000 	ldr	r3, [r5]
  450778:	e1a0e00f 	mov	lr, pc
  45077c:	e593f024 	ldr	pc, [r3, #36]
  450780:	e0000098 	mul	r0, r8, r0
  450784:	eafffff0 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450788:	e1a01005 	mov	r1, r5
  45078c:	e1a00004 	mov	r0, r4
  450790:	e1a02006 	mov	r2, r6
  450794:	ebffffb0 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450798:	e2400001 	sub	r0, r0, #1	; 0x1
  45079c:	e3500003 	cmp	r0, #3	; 0x3
  4507a0:	908ff100 	addls	pc, pc, r0, lsl #2
  4507a4:	eaffffb2 	b	450674 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x18>
  4507a8:	ea0000ed 	b	450b64 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x508>
  4507ac:	ea0000ea 	b	450b5c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x500>
  4507b0:	ea0000e7 	b	450b54 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x4f8>
  4507b4:	ea0000ec 	b	450b6c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x510>
  4507b8:	e1a00004 	mov	r0, r4
  4507bc:	e1a01005 	mov	r1, r5
  4507c0:	e1a02006 	mov	r2, r6
  4507c4:	ebffffa4 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  4507c8:	e3560000 	cmp	r6, #0	; 0x0
  4507cc:	e1a04000 	mov	r4, r0
  4507d0:	10000890 	mulne	r0, r0, r8
  4507d4:	1affffdc 	bne	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  4507d8:	ebfc8342 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4507dc:	e1a01004 	mov	r1, r4
  4507e0:	ebfcc389 	bl	38160c <__aeabi_idivmod>
  4507e4:	e0000198 	mul	r0, r8, r1
  4507e8:	eaffffd7 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  4507ec:	e1a01005 	mov	r1, r5
  4507f0:	e1a02006 	mov	r2, r6
  4507f4:	e1a00004 	mov	r0, r4
  4507f8:	ebffff97 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  4507fc:	e1a01005 	mov	r1, r5
  450800:	e1a02006 	mov	r2, r6
  450804:	e1a0a000 	mov	sl, r0
  450808:	e1a00004 	mov	r0, r4
  45080c:	ebffff92 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450810:	e1a01000 	mov	r1, r0
  450814:	e1a0000a 	mov	r0, sl
  450818:	ebfcc37b 	bl	38160c <__aeabi_idivmod>
  45081c:	e0000198 	mul	r0, r8, r1
  450820:	eaffffc9 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450824:	e1a00004 	mov	r0, r4
  450828:	e1a01005 	mov	r1, r5
  45082c:	e1a02006 	mov	r2, r6
  450830:	ebffff89 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450834:	e2600000 	rsb	r0, r0, #0	; 0x0
  450838:	e0000098 	mul	r0, r8, r0
  45083c:	eaffffc2 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450840:	e1a01005 	mov	r1, r5
  450844:	e1a02006 	mov	r2, r6
  450848:	e1a00004 	mov	r0, r4
  45084c:	ebffff82 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450850:	e1a01005 	mov	r1, r5
  450854:	e1a02006 	mov	r2, r6
  450858:	e1a0a000 	mov	sl, r0
  45085c:	e1a00004 	mov	r0, r4
  450860:	ebffff7d 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450864:	e1a01000 	mov	r1, r0
  450868:	e1a0000a 	mov	r0, sl
  45086c:	ebfcc32f 	bl	381530 <__aeabi_idiv>
  450870:	e0000098 	mul	r0, r8, r0
  450874:	eaffffb4 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450878:	e1a00004 	mov	r0, r4
  45087c:	e1a01005 	mov	r1, r5
  450880:	e1a02006 	mov	r2, r6
  450884:	ebffff74 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450888:	e0080890 	mul	r8, r0, r8
  45088c:	eaffff78 	b	450674 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x18>
  450890:	e1a01005 	mov	r1, r5
  450894:	e1a02006 	mov	r2, r6
  450898:	e1a00004 	mov	r0, r4
  45089c:	ebffff6e 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  4508a0:	e1a01005 	mov	r1, r5
  4508a4:	e1a02006 	mov	r2, r6
  4508a8:	e1a0a000 	mov	sl, r0
  4508ac:	e1a00004 	mov	r0, r4
  4508b0:	ebffff69 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  4508b4:	e060000a 	rsb	r0, r0, sl
  4508b8:	e0000098 	mul	r0, r8, r0
  4508bc:	eaffffa2 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  4508c0:	e1a00004 	mov	r0, r4
  4508c4:	e1a01005 	mov	r1, r5
  4508c8:	e1a02006 	mov	r2, r6
  4508cc:	ebffff62 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  4508d0:	e0277098 	mla	r7, r8, r0, r7
  4508d4:	eaffff66 	b	450674 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x18>
  4508d8:	e1a01005 	mov	r1, r5
  4508dc:	e1a02006 	mov	r2, r6
  4508e0:	e1a00004 	mov	r0, r4
  4508e4:	ebffff5c 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  4508e8:	e1a01005 	mov	r1, r5
  4508ec:	e1a02006 	mov	r2, r6
  4508f0:	e1a0a000 	mov	sl, r0
  4508f4:	e1a00004 	mov	r0, r4
  4508f8:	ebffff57 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  4508fc:	e15a0000 	cmp	sl, r0
  450900:	d3a00000 	movle	r0, #0	; 0x0
  450904:	c3a00001 	movgt	r0, #1	; 0x1
  450908:	e0000098 	mul	r0, r8, r0
  45090c:	eaffff8e 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450910:	e1a01005 	mov	r1, r5
  450914:	e1a02006 	mov	r2, r6
  450918:	e1a00004 	mov	r0, r4
  45091c:	ebffff4e 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450920:	e1a01005 	mov	r1, r5
  450924:	e1a02006 	mov	r2, r6
  450928:	e1a0a000 	mov	sl, r0
  45092c:	e1a00004 	mov	r0, r4
  450930:	ebffff49 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450934:	e15a0000 	cmp	sl, r0
  450938:	b3a00000 	movlt	r0, #0	; 0x0
  45093c:	a3a00001 	movge	r0, #1	; 0x1
  450940:	e0000098 	mul	r0, r8, r0
  450944:	eaffff80 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450948:	e1a01005 	mov	r1, r5
  45094c:	e1a02006 	mov	r2, r6
  450950:	e1a00004 	mov	r0, r4
  450954:	ebffff40 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450958:	e1a01005 	mov	r1, r5
  45095c:	e1a02006 	mov	r2, r6
  450960:	e1a0a000 	mov	sl, r0
  450964:	e1a00004 	mov	r0, r4
  450968:	ebffff3b 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  45096c:	e15a0000 	cmp	sl, r0
  450970:	13a00000 	movne	r0, #0	; 0x0
  450974:	03a00001 	moveq	r0, #1	; 0x1
  450978:	e0000098 	mul	r0, r8, r0
  45097c:	eaffff72 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450980:	e1a01005 	mov	r1, r5
  450984:	e1a02006 	mov	r2, r6
  450988:	e1a00004 	mov	r0, r4
  45098c:	ebffff32 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450990:	e1a01005 	mov	r1, r5
  450994:	e1a02006 	mov	r2, r6
  450998:	e1a0a000 	mov	sl, r0
  45099c:	e1a00004 	mov	r0, r4
  4509a0:	ebffff2d 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  4509a4:	e15a0000 	cmp	sl, r0
  4509a8:	c3a00000 	movgt	r0, #0	; 0x0
  4509ac:	d3a00001 	movle	r0, #1	; 0x1
  4509b0:	e0000098 	mul	r0, r8, r0
  4509b4:	eaffff64 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  4509b8:	e1a01005 	mov	r1, r5
  4509bc:	e1a02006 	mov	r2, r6
  4509c0:	e1a00004 	mov	r0, r4
  4509c4:	ebffff24 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  4509c8:	e1a01005 	mov	r1, r5
  4509cc:	e1a02006 	mov	r2, r6
  4509d0:	e1a0a000 	mov	sl, r0
  4509d4:	e1a00004 	mov	r0, r4
  4509d8:	ebffff1f 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  4509dc:	e15a0000 	cmp	sl, r0
  4509e0:	a3a00000 	movge	r0, #0	; 0x0
  4509e4:	b3a00001 	movlt	r0, #1	; 0x1
  4509e8:	e0000098 	mul	r0, r8, r0
  4509ec:	eaffff56 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  4509f0:	e1a00004 	mov	r0, r4
  4509f4:	e1a01005 	mov	r1, r5
  4509f8:	e1a02006 	mov	r2, r6
  4509fc:	ebffff16 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450a00:	e1e00000 	mvn	r0, r0
  450a04:	e0000098 	mul	r0, r8, r0
  450a08:	eaffff4f 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450a0c:	e1a01005 	mov	r1, r5
  450a10:	e1a02006 	mov	r2, r6
  450a14:	e1a00004 	mov	r0, r4
  450a18:	ebffff0f 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450a1c:	e1a01005 	mov	r1, r5
  450a20:	e1a02006 	mov	r2, r6
  450a24:	e1a0a000 	mov	sl, r0
  450a28:	e1a00004 	mov	r0, r4
  450a2c:	ebffff0a 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450a30:	e020000a 	eor	r0, r0, sl
  450a34:	e0000098 	mul	r0, r8, r0
  450a38:	eaffff43 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450a3c:	e1a01005 	mov	r1, r5
  450a40:	e1a02006 	mov	r2, r6
  450a44:	e1a00004 	mov	r0, r4
  450a48:	ebffff03 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450a4c:	e1a01005 	mov	r1, r5
  450a50:	e1a02006 	mov	r2, r6
  450a54:	e1a0a000 	mov	sl, r0
  450a58:	e1a00004 	mov	r0, r4
  450a5c:	ebfffefe 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450a60:	e180000a 	orr	r0, r0, sl
  450a64:	e0000098 	mul	r0, r8, r0
  450a68:	eaffff37 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450a6c:	e1a01005 	mov	r1, r5
  450a70:	e1a02006 	mov	r2, r6
  450a74:	e1a00004 	mov	r0, r4
  450a78:	ebfffef7 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450a7c:	e1a01005 	mov	r1, r5
  450a80:	e1a02006 	mov	r2, r6
  450a84:	e1a0a000 	mov	sl, r0
  450a88:	e1a00004 	mov	r0, r4
  450a8c:	ebfffef2 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450a90:	e000000a 	and	r0, r0, sl
  450a94:	e0000098 	mul	r0, r8, r0
  450a98:	eaffff2b 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450a9c:	e1a00004 	mov	r0, r4
  450aa0:	e1a01005 	mov	r1, r5
  450aa4:	e1a02006 	mov	r2, r6
  450aa8:	ebfffeeb 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450aac:	e3500000 	cmp	r0, #0	; 0x0
  450ab0:	01a00008 	moveq	r0, r8
  450ab4:	13a00000 	movne	r0, #0	; 0x0
  450ab8:	eaffff23 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450abc:	e1a02006 	mov	r2, r6
  450ac0:	e1a00004 	mov	r0, r4
  450ac4:	e1a01005 	mov	r1, r5
  450ac8:	ebfffee3 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450acc:	e3560000 	cmp	r6, #0	; 0x0
  450ad0:	13a02001 	movne	r2, #1	; 0x1
  450ad4:	e1a0a000 	mov	sl, r0
  450ad8:	1a000001 	bne	450ae4 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x488>
  450adc:	e2502000 	subs	r2, r0, #0	; 0x0
  450ae0:	13a02001 	movne	r2, #1	; 0x1
  450ae4:	e1a00004 	mov	r0, r4
  450ae8:	e1a01005 	mov	r1, r5
  450aec:	ebfffeda 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450af0:	e190a00a 	orrs	sl, r0, sl
  450af4:	11a00008 	movne	r0, r8
  450af8:	03a00000 	moveq	r0, #0	; 0x0
  450afc:	eaffff12 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450b00:	e1a02006 	mov	r2, r6
  450b04:	e1a00004 	mov	r0, r4
  450b08:	e1a01005 	mov	r1, r5
  450b0c:	ebfffed2 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450b10:	e3560000 	cmp	r6, #0	; 0x0
  450b14:	13a02001 	movne	r2, #1	; 0x1
  450b18:	e1a0a000 	mov	sl, r0
  450b1c:	1a000001 	bne	450b28 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x4cc>
  450b20:	e2702001 	rsbs	r2, r0, #1	; 0x1
  450b24:	33a02000 	movcc	r2, #0	; 0x0
  450b28:	e1a00004 	mov	r0, r4
  450b2c:	e1a01005 	mov	r1, r5
  450b30:	ebfffec9 	bl	45065c <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  450b34:	e3500000 	cmp	r0, #0	; 0x0
  450b38:	135a0000 	cmpne	sl, #0	; 0x0
  450b3c:	03a00000 	moveq	r0, #0	; 0x0
  450b40:	13a00001 	movne	r0, #1	; 0x1
  450b44:	e0000098 	mul	r0, r8, r0
  450b48:	eafffeff 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450b4c:	e3a00000 	mov	r0, #0	; 0x0
  450b50:	eafffefd 	b	45074c <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xf0>
  450b54:	e5955960 	ldr	r5, [r5, #2400]
  450b58:	eafffec5 	b	450674 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x18>
  450b5c:	e5955838 	ldr	r5, [r5, #2104]
  450b60:	eafffec3 	b	450674 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x18>
  450b64:	e5955834 	ldr	r5, [r5, #2100]
  450b68:	eafffec1 	b	450674 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x18>
  450b6c:	e595583c 	ldr	r5, [r5, #2108]
  450b70:	eafffebf 	b	450674 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0x18>
  450b74:	e2411018 	sub	r1, r1, #24	; 0x18
  450b78:	eafffef2 	b	450748 <_ZN9Predicate8evaluateERPiPK11LevelObjectb+0xec>

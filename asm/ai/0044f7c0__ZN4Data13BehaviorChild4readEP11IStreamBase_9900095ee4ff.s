/* _ZN4Data13BehaviorChild4readEP11IStreamBase
 * Data::BehaviorChild::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27085
 * Address: 0x0044f7c0  Size: 0x298
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: reviewed record responsibility:Data::BehaviorChild
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27085
 * Status: analysis listing
 */

0044f7c0 <_ZN4Data13BehaviorChild4readEP11IStreamBase>:
  44f7c0:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  44f7c4:	e1a06001 	mov	r6, r1
  44f7c8:	e24dd008 	sub	sp, sp, #8	; 0x8
  44f7cc:	e2801004 	add	r1, r0, #4	; 0x4
  44f7d0:	e3a03000 	mov	r3, #0	; 0x0
  44f7d4:	e1a04000 	mov	r4, r0
  44f7d8:	e596c000 	ldr	ip, [r6]
  44f7dc:	e1a00006 	mov	r0, r6
  44f7e0:	e3a02004 	mov	r2, #4	; 0x4
  44f7e4:	e1a0e00f 	mov	lr, pc
  44f7e8:	e59cf014 	ldr	pc, [ip, #20]
  44f7ec:	e3a03001 	mov	r3, #1	; 0x1
  44f7f0:	e3530000 	cmp	r3, #0	; 0x0
  44f7f4:	e58d3004 	str	r3, [sp, #4]
  44f7f8:	1a00000f 	bne	44f83c <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x7c>
  44f7fc:	e2843005 	add	r3, r4, #5	; 0x5
  44f800:	e2842006 	add	r2, r4, #6	; 0x6
  44f804:	e5d20001 	ldrb	r0, [r2, #1]
  44f808:	e1530002 	cmp	r3, r2
  44f80c:	e5531001 	ldrb	r1, [r3, #-1]
  44f810:	e0201001 	eor	r1, r0, r1
  44f814:	e5431001 	strb	r1, [r3, #-1]
  44f818:	e5d20001 	ldrb	r0, [r2, #1]
  44f81c:	e0211000 	eor	r1, r1, r0
  44f820:	e5c21001 	strb	r1, [r2, #1]
  44f824:	e5530001 	ldrb	r0, [r3, #-1]
  44f828:	e2422001 	sub	r2, r2, #1	; 0x1
  44f82c:	e0211000 	eor	r1, r1, r0
  44f830:	e5431001 	strb	r1, [r3, #-1]
  44f834:	e2833001 	add	r3, r3, #1	; 0x1
  44f838:	3afffff1 	bcc	44f804 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x44>
  44f83c:	e3a03000 	mov	r3, #0	; 0x0
  44f840:	e596c000 	ldr	ip, [r6]
  44f844:	e1a00006 	mov	r0, r6
  44f848:	e2841008 	add	r1, r4, #8	; 0x8
  44f84c:	e3a02004 	mov	r2, #4	; 0x4
  44f850:	e1a0e00f 	mov	lr, pc
  44f854:	e59cf014 	ldr	pc, [ip, #20]
  44f858:	e3a03001 	mov	r3, #1	; 0x1
  44f85c:	e3530000 	cmp	r3, #0	; 0x0
  44f860:	e58d3004 	str	r3, [sp, #4]
  44f864:	1a00000f 	bne	44f8a8 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0xe8>
  44f868:	e2843009 	add	r3, r4, #9	; 0x9
  44f86c:	e284200a 	add	r2, r4, #10	; 0xa
  44f870:	e5d20001 	ldrb	r0, [r2, #1]
  44f874:	e1530002 	cmp	r3, r2
  44f878:	e5531001 	ldrb	r1, [r3, #-1]
  44f87c:	e0201001 	eor	r1, r0, r1
  44f880:	e5431001 	strb	r1, [r3, #-1]
  44f884:	e5d20001 	ldrb	r0, [r2, #1]
  44f888:	e0211000 	eor	r1, r1, r0
  44f88c:	e5c21001 	strb	r1, [r2, #1]
  44f890:	e5530001 	ldrb	r0, [r3, #-1]
  44f894:	e2422001 	sub	r2, r2, #1	; 0x1
  44f898:	e0211000 	eor	r1, r1, r0
  44f89c:	e5431001 	strb	r1, [r3, #-1]
  44f8a0:	e2833001 	add	r3, r3, #1	; 0x1
  44f8a4:	3afffff1 	bcc	44f870 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0xb0>
  44f8a8:	e594000c 	ldr	r0, [r4, #12]
  44f8ac:	e3500000 	cmp	r0, #0	; 0x0
  44f8b0:	0a000000 	beq	44f8b8 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0xf8>
  44f8b4:	ebfcf36c 	bl	38c66c <_ZdaPv>
  44f8b8:	e5940008 	ldr	r0, [r4, #8]
  44f8bc:	e3a03002 	mov	r3, #2	; 0x2
  44f8c0:	e59f118c 	ldr	r1, [pc, #396]	; 44fa54 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x294>
  44f8c4:	e3a02015 	mov	r2, #21	; 0x15
  44f8c8:	e1a00310 	lsl	r0, r0, r3
  44f8cc:	e08f1001 	add	r1, pc, r1
  44f8d0:	ebfcf275 	bl	38c2ac <_Z11CustomAllocjPKcii>
  44f8d4:	e5943008 	ldr	r3, [r4, #8]
  44f8d8:	e3530000 	cmp	r3, #0	; 0x0
  44f8dc:	e584000c 	str	r0, [r4, #12]
  44f8e0:	0a000023 	beq	44f974 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x1b4>
  44f8e4:	e3a05000 	mov	r5, #0	; 0x0
  44f8e8:	e3a08001 	mov	r8, #1	; 0x1
  44f8ec:	e1a07105 	lsl	r7, r5, #2
  44f8f0:	e3a03000 	mov	r3, #0	; 0x0
  44f8f4:	e0801007 	add	r1, r0, r7
  44f8f8:	e596c000 	ldr	ip, [r6]
  44f8fc:	e1a00006 	mov	r0, r6
  44f900:	e3a02004 	mov	r2, #4	; 0x4
  44f904:	e1a0e00f 	mov	lr, pc
  44f908:	e59cf014 	ldr	pc, [ip, #20]
  44f90c:	e3580000 	cmp	r8, #0	; 0x0
  44f910:	e58d8004 	str	r8, [sp, #4]
  44f914:	e594300c 	ldr	r3, [r4, #12]
  44f918:	1a000010 	bne	44f960 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x1a0>
  44f91c:	e0837007 	add	r7, r3, r7
  44f920:	e2873002 	add	r3, r7, #2	; 0x2
  44f924:	e2877001 	add	r7, r7, #1	; 0x1
  44f928:	e5d31001 	ldrb	r1, [r3, #1]
  44f92c:	e1570003 	cmp	r7, r3
  44f930:	e5572001 	ldrb	r2, [r7, #-1]
  44f934:	e0212002 	eor	r2, r1, r2
  44f938:	e5472001 	strb	r2, [r7, #-1]
  44f93c:	e5d31001 	ldrb	r1, [r3, #1]
  44f940:	e0222001 	eor	r2, r2, r1
  44f944:	e5c32001 	strb	r2, [r3, #1]
  44f948:	e5571001 	ldrb	r1, [r7, #-1]
  44f94c:	e2433001 	sub	r3, r3, #1	; 0x1
  44f950:	e0222001 	eor	r2, r2, r1
  44f954:	e5472001 	strb	r2, [r7, #-1]
  44f958:	e2877001 	add	r7, r7, #1	; 0x1
  44f95c:	3afffff1 	bcc	44f928 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x168>
  44f960:	e5943008 	ldr	r3, [r4, #8]
  44f964:	e2855001 	add	r5, r5, #1	; 0x1
  44f968:	e1530005 	cmp	r3, r5
  44f96c:	8594000c 	ldrhi	r0, [r4, #12]
  44f970:	8affffdd 	bhi	44f8ec <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x12c>
  44f974:	e3a03000 	mov	r3, #0	; 0x0
  44f978:	e596c000 	ldr	ip, [r6]
  44f97c:	e1a00006 	mov	r0, r6
  44f980:	e2841010 	add	r1, r4, #16	; 0x10
  44f984:	e3a02004 	mov	r2, #4	; 0x4
  44f988:	e1a0e00f 	mov	lr, pc
  44f98c:	e59cf014 	ldr	pc, [ip, #20]
  44f990:	e3a03001 	mov	r3, #1	; 0x1
  44f994:	e3530000 	cmp	r3, #0	; 0x0
  44f998:	e58d3004 	str	r3, [sp, #4]
  44f99c:	1a00000f 	bne	44f9e0 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x220>
  44f9a0:	e2843011 	add	r3, r4, #17	; 0x11
  44f9a4:	e2842012 	add	r2, r4, #18	; 0x12
  44f9a8:	e5d20001 	ldrb	r0, [r2, #1]
  44f9ac:	e1530002 	cmp	r3, r2
  44f9b0:	e5531001 	ldrb	r1, [r3, #-1]
  44f9b4:	e0201001 	eor	r1, r0, r1
  44f9b8:	e5431001 	strb	r1, [r3, #-1]
  44f9bc:	e5d20001 	ldrb	r0, [r2, #1]
  44f9c0:	e0211000 	eor	r1, r1, r0
  44f9c4:	e5c21001 	strb	r1, [r2, #1]
  44f9c8:	e5530001 	ldrb	r0, [r3, #-1]
  44f9cc:	e2422001 	sub	r2, r2, #1	; 0x1
  44f9d0:	e0211000 	eor	r1, r1, r0
  44f9d4:	e5431001 	strb	r1, [r3, #-1]
  44f9d8:	e2833001 	add	r3, r3, #1	; 0x1
  44f9dc:	3afffff1 	bcc	44f9a8 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x1e8>
  44f9e0:	e3a03000 	mov	r3, #0	; 0x0
  44f9e4:	e1a00006 	mov	r0, r6
  44f9e8:	e596c000 	ldr	ip, [r6]
  44f9ec:	e2841014 	add	r1, r4, #20	; 0x14
  44f9f0:	e3a02004 	mov	r2, #4	; 0x4
  44f9f4:	e1a0e00f 	mov	lr, pc
  44f9f8:	e59cf014 	ldr	pc, [ip, #20]
  44f9fc:	e3a03001 	mov	r3, #1	; 0x1
  44fa00:	e3530000 	cmp	r3, #0	; 0x0
  44fa04:	e58d3004 	str	r3, [sp, #4]
  44fa08:	1a00000f 	bne	44fa4c <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x28c>
  44fa0c:	e2843016 	add	r3, r4, #22	; 0x16
  44fa10:	e2844015 	add	r4, r4, #21	; 0x15
  44fa14:	e5d31001 	ldrb	r1, [r3, #1]
  44fa18:	e1530004 	cmp	r3, r4
  44fa1c:	e5542001 	ldrb	r2, [r4, #-1]
  44fa20:	e0212002 	eor	r2, r1, r2
  44fa24:	e5442001 	strb	r2, [r4, #-1]
  44fa28:	e5d31001 	ldrb	r1, [r3, #1]
  44fa2c:	e0222001 	eor	r2, r2, r1
  44fa30:	e5c32001 	strb	r2, [r3, #1]
  44fa34:	e5541001 	ldrb	r1, [r4, #-1]
  44fa38:	e2433001 	sub	r3, r3, #1	; 0x1
  44fa3c:	e0222001 	eor	r2, r2, r1
  44fa40:	e5442001 	strb	r2, [r4, #-1]
  44fa44:	e2844001 	add	r4, r4, #1	; 0x1
  44fa48:	8afffff1 	bhi	44fa14 <_ZN4Data13BehaviorChild4readEP11IStreamBase+0x254>
  44fa4c:	e28dd008 	add	sp, sp, #8	; 0x8
  44fa50:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  44fa54:	008e7474 	.word	0x008e7474

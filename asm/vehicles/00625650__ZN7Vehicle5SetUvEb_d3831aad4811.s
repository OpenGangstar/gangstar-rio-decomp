/* _ZN7Vehicle5SetUvEb
 * Vehicle::SetUv(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18335
 * Address: 0x00625650  Size: 0x6f0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 18335
 * Status: analysis listing
 */

00625650 <_ZN7Vehicle5SetUvEb>:
  625650:	e59f2648 	ldr	r2, [pc, #1608]	; 625ca0 <_ZN7Vehicle5SetUvEb+0x650>
  625654:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  625658:	e08f2002 	add	r2, pc, r2
  62565c:	e590c024 	ldr	ip, [r0, #36]
  625660:	e1a04000 	mov	r4, r0
  625664:	e1a09001 	mov	r9, r1
  625668:	e24dd034 	sub	sp, sp, #52	; 0x34
  62566c:	e8920007 	ldm	r2, {r0, r1, r2}
  625670:	e28d3018 	add	r3, sp, #24	; 0x18
  625674:	e35c0000 	cmp	ip, #0	; 0x0
  625678:	e8830007 	stm	r3, {r0, r1, r2}
  62567c:	0a000115 	beq	625ad8 <_ZN7Vehicle5SetUvEb+0x488>
  625680:	e28d502c 	add	r5, sp, #44	; 0x2c
  625684:	e1a0100c 	mov	r1, ip
  625688:	e1a00005 	mov	r0, r5
  62568c:	e59d2018 	ldr	r2, [sp, #24]
  625690:	eb01ccca 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  625694:	e59d602c 	ldr	r6, [sp, #44]
  625698:	e3560000 	cmp	r6, #0	; 0x0
  62569c:	0a0000fa 	beq	625a8c <_ZN7Vehicle5SetUvEb+0x43c>
  6256a0:	e5963000 	ldr	r3, [r6]
  6256a4:	e3a01001 	mov	r1, #1	; 0x1
  6256a8:	e513500c 	ldr	r5, [r3, #-12]
  6256ac:	e0864005 	add	r4, r6, r5
  6256b0:	e2840004 	add	r0, r4, #4	; 0x4
  6256b4:	ebf5856f 	bl	386c78 <__aeabi_uwrite8+0x648>
  6256b8:	e3500000 	cmp	r0, #0	; 0x0
  6256bc:	1a000007 	bne	6256e0 <_ZN7Vehicle5SetUvEb+0x90>
  6256c0:	e1a00004 	mov	r0, r4
  6256c4:	e7963005 	ldr	r3, [r6, r5]
  6256c8:	e1a0e00f 	mov	lr, pc
  6256cc:	e593f008 	ldr	pc, [r3, #8]
  6256d0:	e7963005 	ldr	r3, [r6, r5]
  6256d4:	e1a00004 	mov	r0, r4
  6256d8:	e1a0e00f 	mov	lr, pc
  6256dc:	e593f004 	ldr	pc, [r3, #4]
  6256e0:	e5963000 	ldr	r3, [r6]
  6256e4:	e1a01006 	mov	r1, r6
  6256e8:	e28d0028 	add	r0, sp, #40	; 0x28
  6256ec:	e1a0e00f 	mov	lr, pc
  6256f0:	e593f0f8 	ldr	pc, [r3, #248]
  6256f4:	e59d3028 	ldr	r3, [sp, #40]
  6256f8:	e3530000 	cmp	r3, #0	; 0x0
  6256fc:	0a000153 	beq	625c50 <_ZN7Vehicle5SetUvEb+0x600>
  625700:	e1a00003 	mov	r0, r3
  625704:	e5933000 	ldr	r3, [r3]
  625708:	e1a0e00f 	mov	lr, pc
  62570c:	e593f010 	ldr	pc, [r3, #16]
  625710:	e59f358c 	ldr	r3, [pc, #1420]	; 625ca4 <_ZN7Vehicle5SetUvEb+0x654>
  625714:	e59f158c 	ldr	r1, [pc, #1420]	; 625ca8 <_ZN7Vehicle5SetUvEb+0x658>
  625718:	e08f3003 	add	r3, pc, r3
  62571c:	e58d3004 	str	r3, [sp, #4]
  625720:	e59f3584 	ldr	r3, [pc, #1412]	; 625cac <_ZN7Vehicle5SetUvEb+0x65c>
  625724:	e58d1014 	str	r1, [sp, #20]
  625728:	e08f3003 	add	r3, pc, r3
  62572c:	e58d3008 	str	r3, [sp, #8]
  625730:	e59f3578 	ldr	r3, [pc, #1400]	; 625cb0 <_ZN7Vehicle5SetUvEb+0x660>
  625734:	e08f3003 	add	r3, pc, r3
  625738:	e58d300c 	str	r3, [sp, #12]
  62573c:	e59f3570 	ldr	r3, [pc, #1392]	; 625cb4 <_ZN7Vehicle5SetUvEb+0x664>
  625740:	e08f3003 	add	r3, pc, r3
  625744:	e58d3010 	str	r3, [sp, #16]
  625748:	e1a08000 	mov	r8, r0
  62574c:	e2588001 	subs	r8, r8, #1	; 0x1
  625750:	4a000078 	bmi	625938 <_ZN7Vehicle5SetUvEb+0x2e8>
  625754:	e59d3028 	ldr	r3, [sp, #40]
  625758:	e3530000 	cmp	r3, #0	; 0x0
  62575c:	0a00010f 	beq	625ba0 <_ZN7Vehicle5SetUvEb+0x550>
  625760:	e1a01003 	mov	r1, r3
  625764:	e28d0024 	add	r0, sp, #36	; 0x24
  625768:	e5933000 	ldr	r3, [r3]
  62576c:	e1a02008 	mov	r2, r8
  625770:	e1a0e00f 	mov	lr, pc
  625774:	e593f014 	ldr	pc, [r3, #20]
  625778:	e59d7024 	ldr	r7, [sp, #36]
  62577c:	e3570000 	cmp	r7, #0	; 0x0
  625780:	0a00010c 	beq	625bb8 <_ZN7Vehicle5SetUvEb+0x568>
  625784:	e5974008 	ldr	r4, [r7, #8]
  625788:	e3540000 	cmp	r4, #0	; 0x0
  62578c:	0a0000b4 	beq	625a64 <_ZN7Vehicle5SetUvEb+0x414>
  625790:	e5d4500c 	ldrb	r5, [r4, #12]
  625794:	e5946008 	ldr	r6, [r4, #8]
  625798:	e3550001 	cmp	r5, #1	; 0x1
  62579c:	9a000053 	bls	6258f0 <_ZN7Vehicle5SetUvEb+0x2a0>
  6257a0:	e3590000 	cmp	r9, #0	; 0x0
  6257a4:	03a0a020 	moveq	sl, #32	; 0x20
  6257a8:	1a00009b 	bne	625a1c <_ZN7Vehicle5SetUvEb+0x3cc>
  6257ac:	e3540000 	cmp	r4, #0	; 0x0
  6257b0:	0a0000f0 	beq	625b78 <_ZN7Vehicle5SetUvEb+0x528>
  6257b4:	e2844014 	add	r4, r4, #20	; 0x14
  6257b8:	e084500a 	add	r5, r4, sl
  6257bc:	e794000a 	ldr	r0, [r4, sl]
  6257c0:	e3500000 	cmp	r0, #0	; 0x0
  6257c4:	0a0000cd 	beq	625b00 <_ZN7Vehicle5SetUvEb+0x4b0>
  6257c8:	e3a01003 	mov	r1, #3	; 0x3
  6257cc:	e3a02000 	mov	r2, #0	; 0x0
  6257d0:	e3e03000 	mvn	r3, #0	; 0x0
  6257d4:	eb046e6a 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  6257d8:	e597a008 	ldr	sl, [r7, #8]
  6257dc:	e5954004 	ldr	r4, [r5, #4]
  6257e0:	e35a0000 	cmp	sl, #0	; 0x0
  6257e4:	e0804004 	add	r4, r0, r4
  6257e8:	0a0000ce 	beq	625b28 <_ZN7Vehicle5SetUvEb+0x4d8>
  6257ec:	e59a7024 	ldr	r7, [sl, #36]
  6257f0:	e28ab024 	add	fp, sl, #36	; 0x24
  6257f4:	e3570000 	cmp	r7, #0	; 0x0
  6257f8:	0a0000d4 	beq	625b50 <_ZN7Vehicle5SetUvEb+0x500>
  6257fc:	e2870004 	add	r0, r7, #4	; 0x4
  625800:	e3a01001 	mov	r1, #1	; 0x1
  625804:	ebf5850d 	bl	386c40 <__aeabi_uwrite8+0x610>
  625808:	e59a0024 	ldr	r0, [sl, #36]
  62580c:	e3500000 	cmp	r0, #0	; 0x0
  625810:	0a0000ce 	beq	625b50 <_ZN7Vehicle5SetUvEb+0x500>
  625814:	e3a01004 	mov	r1, #4	; 0x4
  625818:	e3a02000 	mov	r2, #0	; 0x0
  62581c:	e3e03000 	mvn	r3, #0	; 0x0
  625820:	eb046e57 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  625824:	e3560000 	cmp	r6, #0	; 0x0
  625828:	0a000010 	beq	625870 <_ZN7Vehicle5SetUvEb+0x220>
  62582c:	e3a03000 	mov	r3, #0	; 0x0
  625830:	e1d510be 	ldrh	r1, [r5, #14]
  625834:	e1a02003 	mov	r2, r3
  625838:	ea000000 	b	625840 <_ZN7Vehicle5SetUvEb+0x1f0>
  62583c:	e1d510be 	ldrh	r1, [r5, #14]
  625840:	e0010193 	mul	r1, r3, r1
  625844:	e2822001 	add	r2, r2, #1	; 0x1
  625848:	e1520006 	cmp	r2, r6
  62584c:	e080c183 	add	ip, r0, r3, lsl #3
  625850:	e084a001 	add	sl, r4, r1
  625854:	edda7a00 	flds	s15, [sl]
  625858:	ee171a90 	fmrs	r1, s15
  62585c:	e7801183 	str	r1, [r0, r3, lsl #3]
  625860:	e1a03002 	mov	r3, r2
  625864:	edda7a01 	flds	s15, [sl, #4]
  625868:	edcc7a01 	fsts	s15, [ip, #4]
  62586c:	1afffff2 	bne	62583c <_ZN7Vehicle5SetUvEb+0x1ec>
  625870:	e3500000 	cmp	r0, #0	; 0x0
  625874:	0a000009 	beq	6258a0 <_ZN7Vehicle5SetUvEb+0x250>
  625878:	e3570000 	cmp	r7, #0	; 0x0
  62587c:	0a0000d6 	beq	625bdc <_ZN7Vehicle5SetUvEb+0x58c>
  625880:	e5d7201b 	ldrb	r2, [r7, #27]
  625884:	e202301f 	and	r3, r2, #31	; 0x1f
  625888:	e3530001 	cmp	r3, #1	; 0x1
  62588c:	9a000038 	bls	625974 <_ZN7Vehicle5SetUvEb+0x324>
  625890:	e2433001 	sub	r3, r3, #1	; 0x1
  625894:	e3c2201f 	bic	r2, r2, #31	; 0x1f
  625898:	e1833002 	orr	r3, r3, r2
  62589c:	e5c7301b 	strb	r3, [r7, #27]
  6258a0:	e3570000 	cmp	r7, #0	; 0x0
  6258a4:	0a000004 	beq	6258bc <_ZN7Vehicle5SetUvEb+0x26c>
  6258a8:	e2870004 	add	r0, r7, #4	; 0x4
  6258ac:	e3a01001 	mov	r1, #1	; 0x1
  6258b0:	ebf584f0 	bl	386c78 <__aeabi_uwrite8+0x648>
  6258b4:	e3500000 	cmp	r0, #0	; 0x0
  6258b8:	0a000024 	beq	625950 <_ZN7Vehicle5SetUvEb+0x300>
  6258bc:	e3540000 	cmp	r4, #0	; 0x0
  6258c0:	0a00000a 	beq	6258f0 <_ZN7Vehicle5SetUvEb+0x2a0>
  6258c4:	e5954000 	ldr	r4, [r5]
  6258c8:	e3540000 	cmp	r4, #0	; 0x0
  6258cc:	0a0000cb 	beq	625c00 <_ZN7Vehicle5SetUvEb+0x5b0>
  6258d0:	e5d4301b 	ldrb	r3, [r4, #27]
  6258d4:	e203201f 	and	r2, r3, #31	; 0x1f
  6258d8:	e3520001 	cmp	r2, #1	; 0x1
  6258dc:	9a00003a 	bls	6259cc <_ZN7Vehicle5SetUvEb+0x37c>
  6258e0:	e2422001 	sub	r2, r2, #1	; 0x1
  6258e4:	e3c3301f 	bic	r3, r3, #31	; 0x1f
  6258e8:	e1823003 	orr	r3, r2, r3
  6258ec:	e5c4301b 	strb	r3, [r4, #27]
  6258f0:	e59d4024 	ldr	r4, [sp, #36]
  6258f4:	e3540000 	cmp	r4, #0	; 0x0
  6258f8:	0affff93 	beq	62574c <_ZN7Vehicle5SetUvEb+0xfc>
  6258fc:	e2840004 	add	r0, r4, #4	; 0x4
  625900:	e3a01001 	mov	r1, #1	; 0x1
  625904:	ebf584db 	bl	386c78 <__aeabi_uwrite8+0x648>
  625908:	e3500000 	cmp	r0, #0	; 0x0
  62590c:	1affff8e 	bne	62574c <_ZN7Vehicle5SetUvEb+0xfc>
  625910:	e1a00004 	mov	r0, r4
  625914:	e5943000 	ldr	r3, [r4]
  625918:	e1a0e00f 	mov	lr, pc
  62591c:	e593f008 	ldr	pc, [r3, #8]
  625920:	e1a00004 	mov	r0, r4
  625924:	e5943000 	ldr	r3, [r4]
  625928:	e1a0e00f 	mov	lr, pc
  62592c:	e593f004 	ldr	pc, [r3, #4]
  625930:	e2588001 	subs	r8, r8, #1	; 0x1
  625934:	5affff86 	bpl	625754 <_ZN7Vehicle5SetUvEb+0x104>
  625938:	e59d0028 	ldr	r0, [sp, #40]
  62593c:	e3500000 	cmp	r0, #0	; 0x0
  625940:	0a000000 	beq	625948 <_ZN7Vehicle5SetUvEb+0x2f8>
  625944:	ebf58f24 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  625948:	e28dd034 	add	sp, sp, #52	; 0x34
  62594c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  625950:	e1a00007 	mov	r0, r7
  625954:	e5973000 	ldr	r3, [r7]
  625958:	e1a0e00f 	mov	lr, pc
  62595c:	e593f008 	ldr	pc, [r3, #8]
  625960:	e1a00007 	mov	r0, r7
  625964:	e5973000 	ldr	r3, [r7]
  625968:	e1a0e00f 	mov	lr, pc
  62596c:	e593f004 	ldr	pc, [r3, #4]
  625970:	eaffffd1 	b	6258bc <_ZN7Vehicle5SetUvEb+0x26c>
  625974:	e5d7301a 	ldrb	r3, [r7, #26]
  625978:	e3130040 	tst	r3, #64	; 0x40
  62597c:	1a000033 	bne	625a50 <_ZN7Vehicle5SetUvEb+0x400>
  625980:	e1a022a2 	lsr	r2, r2, #5
  625984:	e3520002 	cmp	r2, #2	; 0x2
  625988:	9a00000c 	bls	6259c0 <_ZN7Vehicle5SetUvEb+0x370>
  62598c:	e5d72019 	ldrb	r2, [r7, #25]
  625990:	e3520004 	cmp	r2, #4	; 0x4
  625994:	0a000009 	beq	6259c0 <_ZN7Vehicle5SetUvEb+0x370>
  625998:	e5971008 	ldr	r1, [r7, #8]
  62599c:	e3130010 	tst	r3, #16	; 0x10
  6259a0:	13a02000 	movne	r2, #0	; 0x0
  6259a4:	03a02004 	moveq	r2, #4	; 0x4
  6259a8:	e3510000 	cmp	r1, #0	; 0x0
  6259ac:	13833002 	orrne	r3, r3, #2	; 0x2
  6259b0:	01823003 	orreq	r3, r2, r3
  6259b4:	11822003 	orrne	r2, r2, r3
  6259b8:	05c7301a 	strbeq	r3, [r7, #26]
  6259bc:	15c7201a 	strbne	r2, [r7, #26]
  6259c0:	e3a03000 	mov	r3, #0	; 0x0
  6259c4:	e5c7301b 	strb	r3, [r7, #27]
  6259c8:	eaffffb4 	b	6258a0 <_ZN7Vehicle5SetUvEb+0x250>
  6259cc:	e5d4201a 	ldrb	r2, [r4, #26]
  6259d0:	e3120040 	tst	r2, #64	; 0x40
  6259d4:	1a000018 	bne	625a3c <_ZN7Vehicle5SetUvEb+0x3ec>
  6259d8:	e1a032a3 	lsr	r3, r3, #5
  6259dc:	e3530002 	cmp	r3, #2	; 0x2
  6259e0:	9a00000a 	bls	625a10 <_ZN7Vehicle5SetUvEb+0x3c0>
  6259e4:	e5d43019 	ldrb	r3, [r4, #25]
  6259e8:	e3530004 	cmp	r3, #4	; 0x4
  6259ec:	0a000007 	beq	625a10 <_ZN7Vehicle5SetUvEb+0x3c0>
  6259f0:	e5941008 	ldr	r1, [r4, #8]
  6259f4:	e3120010 	tst	r2, #16	; 0x10
  6259f8:	13a03000 	movne	r3, #0	; 0x0
  6259fc:	03a03004 	moveq	r3, #4	; 0x4
  625a00:	e3510000 	cmp	r1, #0	; 0x0
  625a04:	13822002 	orrne	r2, r2, #2	; 0x2
  625a08:	e1833002 	orr	r3, r3, r2
  625a0c:	e5c4301a 	strb	r3, [r4, #26]
  625a10:	e3a03000 	mov	r3, #0	; 0x0
  625a14:	e5c4301b 	strb	r3, [r4, #27]
  625a18:	eaffffb4 	b	6258f0 <_ZN7Vehicle5SetUvEb+0x2a0>
  625a1c:	ebf52eb1 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  625a20:	e2451001 	sub	r1, r5, #1	; 0x1
  625a24:	ebf56ebb 	bl	381518 <__aeabi_uidivmod>
  625a28:	e5974008 	ldr	r4, [r7, #8]
  625a2c:	e281a002 	add	sl, r1, #2	; 0x2
  625a30:	e20aa0ff 	and	sl, sl, #255	; 0xff
  625a34:	e1a0a20a 	lsl	sl, sl, #4
  625a38:	eaffff5b 	b	6257ac <_ZN7Vehicle5SetUvEb+0x15c>
  625a3c:	e5943000 	ldr	r3, [r4]
  625a40:	e1a00004 	mov	r0, r4
  625a44:	e1a0e00f 	mov	lr, pc
  625a48:	e593f01c 	ldr	pc, [r3, #28]
  625a4c:	eaffffef 	b	625a10 <_ZN7Vehicle5SetUvEb+0x3c0>
  625a50:	e5973000 	ldr	r3, [r7]
  625a54:	e1a00007 	mov	r0, r7
  625a58:	e1a0e00f 	mov	lr, pc
  625a5c:	e593f01c 	ldr	pc, [r3, #28]
  625a60:	eaffffd6 	b	6259c0 <_ZN7Vehicle5SetUvEb+0x370>
  625a64:	e59f024c 	ldr	r0, [pc, #588]	; 625cb8 <_ZN7Vehicle5SetUvEb+0x668>
  625a68:	e3a010a6 	mov	r1, #166	; 0xa6
  625a6c:	e59f2248 	ldr	r2, [pc, #584]	; 625cbc <_ZN7Vehicle5SetUvEb+0x66c>
  625a70:	e59f3248 	ldr	r3, [pc, #584]	; 625cc0 <_ZN7Vehicle5SetUvEb+0x670>
  625a74:	e08f0000 	add	r0, pc, r0
  625a78:	e08f2002 	add	r2, pc, r2
  625a7c:	e08f3003 	add	r3, pc, r3
  625a80:	ebf52e3e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625a84:	e5974008 	ldr	r4, [r7, #8]
  625a88:	eaffff40 	b	625790 <_ZN7Vehicle5SetUvEb+0x140>
  625a8c:	e5941024 	ldr	r1, [r4, #36]
  625a90:	e3510000 	cmp	r1, #0	; 0x0
  625a94:	0a000063 	beq	625c28 <_ZN7Vehicle5SetUvEb+0x5d8>
  625a98:	e1a00005 	mov	r0, r5
  625a9c:	e59d201c 	ldr	r2, [sp, #28]
  625aa0:	eb01cbc6 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  625aa4:	e59d602c 	ldr	r6, [sp, #44]
  625aa8:	e3560000 	cmp	r6, #0	; 0x0
  625aac:	1afffefb 	bne	6256a0 <_ZN7Vehicle5SetUvEb+0x50>
  625ab0:	e5941024 	ldr	r1, [r4, #36]
  625ab4:	e3510000 	cmp	r1, #0	; 0x0
  625ab8:	0a00006e 	beq	625c78 <_ZN7Vehicle5SetUvEb+0x628>
  625abc:	e1a00005 	mov	r0, r5
  625ac0:	e59d2020 	ldr	r2, [sp, #32]
  625ac4:	eb01cbbd 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  625ac8:	e59d602c 	ldr	r6, [sp, #44]
  625acc:	e3560000 	cmp	r6, #0	; 0x0
  625ad0:	1afffef2 	bne	6256a0 <_ZN7Vehicle5SetUvEb+0x50>
  625ad4:	eaffff9b 	b	625948 <_ZN7Vehicle5SetUvEb+0x2f8>
  625ad8:	e59f01e4 	ldr	r0, [pc, #484]	; 625cc4 <_ZN7Vehicle5SetUvEb+0x674>
  625adc:	e3a010a6 	mov	r1, #166	; 0xa6
  625ae0:	e59f21e0 	ldr	r2, [pc, #480]	; 625cc8 <_ZN7Vehicle5SetUvEb+0x678>
  625ae4:	e59f31e0 	ldr	r3, [pc, #480]	; 625ccc <_ZN7Vehicle5SetUvEb+0x67c>
  625ae8:	e08f0000 	add	r0, pc, r0
  625aec:	e08f2002 	add	r2, pc, r2
  625af0:	e08f3003 	add	r3, pc, r3
  625af4:	ebf52e21 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625af8:	e594c024 	ldr	ip, [r4, #36]
  625afc:	eafffedf 	b	625680 <_ZN7Vehicle5SetUvEb+0x30>
  625b00:	e59f01c8 	ldr	r0, [pc, #456]	; 625cd0 <_ZN7Vehicle5SetUvEb+0x680>
  625b04:	e3a010a6 	mov	r1, #166	; 0xa6
  625b08:	e59f21c4 	ldr	r2, [pc, #452]	; 625cd4 <_ZN7Vehicle5SetUvEb+0x684>
  625b0c:	e59f31c4 	ldr	r3, [pc, #452]	; 625cd8 <_ZN7Vehicle5SetUvEb+0x688>
  625b10:	e08f0000 	add	r0, pc, r0
  625b14:	e08f2002 	add	r2, pc, r2
  625b18:	e08f3003 	add	r3, pc, r3
  625b1c:	ebf52e17 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625b20:	e794000a 	ldr	r0, [r4, sl]
  625b24:	eaffff27 	b	6257c8 <_ZN7Vehicle5SetUvEb+0x178>
  625b28:	e59f01ac 	ldr	r0, [pc, #428]	; 625cdc <_ZN7Vehicle5SetUvEb+0x68c>
  625b2c:	e3a010a6 	mov	r1, #166	; 0xa6
  625b30:	e59f21a8 	ldr	r2, [pc, #424]	; 625ce0 <_ZN7Vehicle5SetUvEb+0x690>
  625b34:	e59f31a8 	ldr	r3, [pc, #424]	; 625ce4 <_ZN7Vehicle5SetUvEb+0x694>
  625b38:	e08f0000 	add	r0, pc, r0
  625b3c:	e08f2002 	add	r2, pc, r2
  625b40:	e08f3003 	add	r3, pc, r3
  625b44:	ebf52e0d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625b48:	e597a008 	ldr	sl, [r7, #8]
  625b4c:	eaffff26 	b	6257ec <_ZN7Vehicle5SetUvEb+0x19c>
  625b50:	e59f0190 	ldr	r0, [pc, #400]	; 625ce8 <_ZN7Vehicle5SetUvEb+0x698>
  625b54:	e3a010a6 	mov	r1, #166	; 0xa6
  625b58:	e59f218c 	ldr	r2, [pc, #396]	; 625cec <_ZN7Vehicle5SetUvEb+0x69c>
  625b5c:	e59f318c 	ldr	r3, [pc, #396]	; 625cf0 <_ZN7Vehicle5SetUvEb+0x6a0>
  625b60:	e08f0000 	add	r0, pc, r0
  625b64:	e08f2002 	add	r2, pc, r2
  625b68:	e08f3003 	add	r3, pc, r3
  625b6c:	ebf52e03 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625b70:	e59b0000 	ldr	r0, [fp]
  625b74:	eaffff26 	b	625814 <_ZN7Vehicle5SetUvEb+0x1c4>
  625b78:	e59f0174 	ldr	r0, [pc, #372]	; 625cf4 <_ZN7Vehicle5SetUvEb+0x6a4>
  625b7c:	e3a010a6 	mov	r1, #166	; 0xa6
  625b80:	e59f2170 	ldr	r2, [pc, #368]	; 625cf8 <_ZN7Vehicle5SetUvEb+0x6a8>
  625b84:	e59f3170 	ldr	r3, [pc, #368]	; 625cfc <_ZN7Vehicle5SetUvEb+0x6ac>
  625b88:	e08f0000 	add	r0, pc, r0
  625b8c:	e08f2002 	add	r2, pc, r2
  625b90:	e08f3003 	add	r3, pc, r3
  625b94:	ebf52df9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625b98:	e5974008 	ldr	r4, [r7, #8]
  625b9c:	eaffff04 	b	6257b4 <_ZN7Vehicle5SetUvEb+0x164>
  625ba0:	e59d300c 	ldr	r3, [sp, #12]
  625ba4:	e3a010a6 	mov	r1, #166	; 0xa6
  625ba8:	e99d0005 	ldmib	sp, {r0, r2}
  625bac:	ebf52df3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625bb0:	e59d3028 	ldr	r3, [sp, #40]
  625bb4:	eafffee9 	b	625760 <_ZN7Vehicle5SetUvEb+0x110>
  625bb8:	e59d3014 	ldr	r3, [sp, #20]
  625bbc:	e3a010a6 	mov	r1, #166	; 0xa6
  625bc0:	e59d0010 	ldr	r0, [sp, #16]
  625bc4:	e08f2003 	add	r2, pc, r3
  625bc8:	e59f3130 	ldr	r3, [pc, #304]	; 625d00 <_ZN7Vehicle5SetUvEb+0x6b0>
  625bcc:	e08f3003 	add	r3, pc, r3
  625bd0:	ebf52dea 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625bd4:	e59d7024 	ldr	r7, [sp, #36]
  625bd8:	eafffee9 	b	625784 <_ZN7Vehicle5SetUvEb+0x134>
  625bdc:	e59f0120 	ldr	r0, [pc, #288]	; 625d04 <_ZN7Vehicle5SetUvEb+0x6b4>
  625be0:	e3a010a6 	mov	r1, #166	; 0xa6
  625be4:	e59f211c 	ldr	r2, [pc, #284]	; 625d08 <_ZN7Vehicle5SetUvEb+0x6b8>
  625be8:	e59f311c 	ldr	r3, [pc, #284]	; 625d0c <_ZN7Vehicle5SetUvEb+0x6bc>
  625bec:	e08f0000 	add	r0, pc, r0
  625bf0:	e08f2002 	add	r2, pc, r2
  625bf4:	e08f3003 	add	r3, pc, r3
  625bf8:	ebf52de0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625bfc:	eaffff1f 	b	625880 <_ZN7Vehicle5SetUvEb+0x230>
  625c00:	e59f0108 	ldr	r0, [pc, #264]	; 625d10 <_ZN7Vehicle5SetUvEb+0x6c0>
  625c04:	e3a010a6 	mov	r1, #166	; 0xa6
  625c08:	e59f2104 	ldr	r2, [pc, #260]	; 625d14 <_ZN7Vehicle5SetUvEb+0x6c4>
  625c0c:	e59f3104 	ldr	r3, [pc, #260]	; 625d18 <_ZN7Vehicle5SetUvEb+0x6c8>
  625c10:	e08f0000 	add	r0, pc, r0
  625c14:	e08f2002 	add	r2, pc, r2
  625c18:	e08f3003 	add	r3, pc, r3
  625c1c:	ebf52dd7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625c20:	e5954000 	ldr	r4, [r5]
  625c24:	eaffff29 	b	6258d0 <_ZN7Vehicle5SetUvEb+0x280>
  625c28:	e59f00ec 	ldr	r0, [pc, #236]	; 625d1c <_ZN7Vehicle5SetUvEb+0x6cc>
  625c2c:	e3a010a6 	mov	r1, #166	; 0xa6
  625c30:	e59f20e8 	ldr	r2, [pc, #232]	; 625d20 <_ZN7Vehicle5SetUvEb+0x6d0>
  625c34:	e59f30e8 	ldr	r3, [pc, #232]	; 625d24 <_ZN7Vehicle5SetUvEb+0x6d4>
  625c38:	e08f0000 	add	r0, pc, r0
  625c3c:	e08f2002 	add	r2, pc, r2
  625c40:	e08f3003 	add	r3, pc, r3
  625c44:	ebf52dcd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625c48:	e5941024 	ldr	r1, [r4, #36]
  625c4c:	eaffff91 	b	625a98 <_ZN7Vehicle5SetUvEb+0x448>
  625c50:	e59f00d0 	ldr	r0, [pc, #208]	; 625d28 <_ZN7Vehicle5SetUvEb+0x6d8>
  625c54:	e3a010a6 	mov	r1, #166	; 0xa6
  625c58:	e59f20cc 	ldr	r2, [pc, #204]	; 625d2c <_ZN7Vehicle5SetUvEb+0x6dc>
  625c5c:	e59f30cc 	ldr	r3, [pc, #204]	; 625d30 <_ZN7Vehicle5SetUvEb+0x6e0>
  625c60:	e08f0000 	add	r0, pc, r0
  625c64:	e08f2002 	add	r2, pc, r2
  625c68:	e08f3003 	add	r3, pc, r3
  625c6c:	ebf52dc3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625c70:	e59d3028 	ldr	r3, [sp, #40]
  625c74:	eafffea1 	b	625700 <_ZN7Vehicle5SetUvEb+0xb0>
  625c78:	e59f00b4 	ldr	r0, [pc, #180]	; 625d34 <_ZN7Vehicle5SetUvEb+0x6e4>
  625c7c:	e28110a6 	add	r1, r1, #166	; 0xa6
  625c80:	e59f20b0 	ldr	r2, [pc, #176]	; 625d38 <_ZN7Vehicle5SetUvEb+0x6e8>
  625c84:	e59f30b0 	ldr	r3, [pc, #176]	; 625d3c <_ZN7Vehicle5SetUvEb+0x6ec>
  625c88:	e08f0000 	add	r0, pc, r0
  625c8c:	e08f2002 	add	r2, pc, r2
  625c90:	e08f3003 	add	r3, pc, r3
  625c94:	ebf52db9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  625c98:	e5941024 	ldr	r1, [r4, #36]
  625c9c:	eaffff86 	b	625abc <_ZN7Vehicle5SetUvEb+0x46c>
  625ca0:	008041a4 	.word	0x008041a4
  625ca4:	0070467c 	.word	0x0070467c
  625ca8:	00730380 	.word	0x00730380
  625cac:	007307cc 	.word	0x007307cc
  625cb0:	0070469c 	.word	0x0070469c
  625cb4:	00704654 	.word	0x00704654
  625cb8:	00704320 	.word	0x00704320
  625cbc:	00730578 	.word	0x00730578
  625cc0:	00704354 	.word	0x00704354
  625cc4:	007042ac 	.word	0x007042ac
  625cc8:	007301e4 	.word	0x007301e4
  625ccc:	007042e0 	.word	0x007042e0
  625cd0:	00704284 	.word	0x00704284
  625cd4:	00730488 	.word	0x00730488
  625cd8:	007042b8 	.word	0x007042b8
  625cdc:	0070425c 	.word	0x0070425c
  625ce0:	007304b4 	.word	0x007304b4
  625ce4:	00704290 	.word	0x00704290
  625ce8:	00704234 	.word	0x00704234
  625cec:	00730438 	.word	0x00730438
  625cf0:	00704268 	.word	0x00704268
  625cf4:	0070420c 	.word	0x0070420c
  625cf8:	00730464 	.word	0x00730464
  625cfc:	00704240 	.word	0x00704240
  625d00:	00704204 	.word	0x00704204
  625d04:	007041a8 	.word	0x007041a8
  625d08:	007303ac 	.word	0x007303ac
  625d0c:	007041dc 	.word	0x007041dc
  625d10:	00704184 	.word	0x00704184
  625d14:	00730388 	.word	0x00730388
  625d18:	007041b8 	.word	0x007041b8
  625d1c:	0070415c 	.word	0x0070415c
  625d20:	00730094 	.word	0x00730094
  625d24:	00704190 	.word	0x00704190
  625d28:	00704134 	.word	0x00704134
  625d2c:	00730290 	.word	0x00730290
  625d30:	00704168 	.word	0x00704168
  625d34:	0070410c 	.word	0x0070410c
  625d38:	00730044 	.word	0x00730044
  625d3c:	00704140 	.word	0x00704140

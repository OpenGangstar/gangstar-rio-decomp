/* _ZN7Vehicle8onSetLodEh
 * Vehicle::onSetLod(unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5489
 * Address: 0x0062b840  Size: 0x2a4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 5489
 * Status: analysis listing
 */

0062b840 <_ZN7Vehicle8onSetLodEh>:
  62b840:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62b844:	e590204c 	ldr	r2, [r0, #76]
  62b848:	e5d0356d 	ldrb	r3, [r0, #1389]
  62b84c:	e1a06000 	mov	r6, r0
  62b850:	e5927010 	ldr	r7, [r2, #16]
  62b854:	e3570005 	cmp	r7, #5	; 0x5
  62b858:	11a07001 	movne	r7, r1
  62b85c:	03a07000 	moveq	r7, #0	; 0x0
  62b860:	e3530000 	cmp	r3, #0	; 0x0
  62b864:	1a000002 	bne	62b874 <_ZN7Vehicle8onSetLodEh+0x34>
  62b868:	e5903374 	ldr	r3, [r0, #884]
  62b86c:	e3530000 	cmp	r3, #0	; 0x0
  62b870:	0a000018 	beq	62b8d8 <_ZN7Vehicle8onSetLodEh+0x98>
  62b874:	e2865e71 	add	r5, r6, #1808	; 0x710
  62b878:	e3a04000 	mov	r4, #0	; 0x0
  62b87c:	e2855004 	add	r5, r5, #4	; 0x4
  62b880:	e5b53004 	ldr	r3, [r5, #4]!
  62b884:	e3a01000 	mov	r1, #0	; 0x0
  62b888:	e2844001 	add	r4, r4, #1	; 0x1
  62b88c:	e1530001 	cmp	r3, r1
  62b890:	e1a00003 	mov	r0, r3
  62b894:	0a000002 	beq	62b8a4 <_ZN7Vehicle8onSetLodEh+0x64>
  62b898:	e5933000 	ldr	r3, [r3]
  62b89c:	e1a0e00f 	mov	lr, pc
  62b8a0:	e593f054 	ldr	pc, [r3, #84]
  62b8a4:	e354000a 	cmp	r4, #10	; 0xa
  62b8a8:	1afffff4 	bne	62b880 <_ZN7Vehicle8onSetLodEh+0x40>
  62b8ac:	e5963740 	ldr	r3, [r6, #1856]
  62b8b0:	e3530000 	cmp	r3, #0	; 0x0
  62b8b4:	0a000004 	beq	62b8cc <_ZN7Vehicle8onSetLodEh+0x8c>
  62b8b8:	e1a00003 	mov	r0, r3
  62b8bc:	e3a01000 	mov	r1, #0	; 0x0
  62b8c0:	e5933000 	ldr	r3, [r3]
  62b8c4:	e1a0e00f 	mov	lr, pc
  62b8c8:	e593f054 	ldr	pc, [r3, #84]
  62b8cc:	e5d67054 	ldrb	r7, [r6, #84]
  62b8d0:	e1a00007 	mov	r0, r7
  62b8d4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62b8d8:	e5d03790 	ldrb	r3, [r0, #1936]
  62b8dc:	e3530000 	cmp	r3, #0	; 0x0
  62b8e0:	1a000048 	bne	62ba08 <_ZN7Vehicle8onSetLodEh+0x1c8>
  62b8e4:	e2865c07 	add	r5, r6, #1792	; 0x700
  62b8e8:	e3a04000 	mov	r4, #0	; 0x0
  62b8ec:	e285500c 	add	r5, r5, #12	; 0xc
  62b8f0:	e5b53004 	ldr	r3, [r5, #4]!
  62b8f4:	e3a01000 	mov	r1, #0	; 0x0
  62b8f8:	e2844001 	add	r4, r4, #1	; 0x1
  62b8fc:	e1530001 	cmp	r3, r1
  62b900:	e1a00003 	mov	r0, r3
  62b904:	0a000002 	beq	62b914 <_ZN7Vehicle8onSetLodEh+0xd4>
  62b908:	e5933000 	ldr	r3, [r3]
  62b90c:	e1a0e00f 	mov	lr, pc
  62b910:	e593f054 	ldr	pc, [r3, #84]
  62b914:	e3540020 	cmp	r4, #32	; 0x20
  62b918:	1afffff4 	bne	62b8f0 <_ZN7Vehicle8onSetLodEh+0xb0>
  62b91c:	e3570003 	cmp	r7, #3	; 0x3
  62b920:	0a00004c 	beq	62ba58 <_ZN7Vehicle8onSetLodEh+0x218>
  62b924:	e3570002 	cmp	r7, #2	; 0x2
  62b928:	0a00004d 	beq	62ba64 <_ZN7Vehicle8onSetLodEh+0x224>
  62b92c:	e3a04000 	mov	r4, #0	; 0x0
  62b930:	e1a00006 	mov	r0, r6
  62b934:	e5c641a9 	strb	r4, [r6, #425]
  62b938:	ebffe445 	bl	624a54 <_ZNK7Vehicle15isAnyDoorOpenedEv>
  62b93c:	e1500004 	cmp	r0, r4
  62b940:	11a07004 	movne	r7, r4
  62b944:	0a000034 	beq	62ba1c <_ZN7Vehicle8onSetLodEh+0x1dc>
  62b948:	e5963710 	ldr	r3, [r6, #1808]
  62b94c:	e3a01001 	mov	r1, #1	; 0x1
  62b950:	e1a00003 	mov	r0, r3
  62b954:	e5933000 	ldr	r3, [r3]
  62b958:	e1a0e00f 	mov	lr, pc
  62b95c:	e593f054 	ldr	pc, [r3, #84]
  62b960:	e596374c 	ldr	r3, [r6, #1868]
  62b964:	e3530000 	cmp	r3, #0	; 0x0
  62b968:	0a000004 	beq	62b980 <_ZN7Vehicle8onSetLodEh+0x140>
  62b96c:	e1a00003 	mov	r0, r3
  62b970:	e3a01001 	mov	r1, #1	; 0x1
  62b974:	e5933000 	ldr	r3, [r3]
  62b978:	e1a0e00f 	mov	lr, pc
  62b97c:	e593f054 	ldr	pc, [r3, #84]
  62b980:	e5963750 	ldr	r3, [r6, #1872]
  62b984:	e3530000 	cmp	r3, #0	; 0x0
  62b988:	0a000004 	beq	62b9a0 <_ZN7Vehicle8onSetLodEh+0x160>
  62b98c:	e1a00003 	mov	r0, r3
  62b990:	e3a01001 	mov	r1, #1	; 0x1
  62b994:	e5933000 	ldr	r3, [r3]
  62b998:	e1a0e00f 	mov	lr, pc
  62b99c:	e593f054 	ldr	pc, [r3, #84]
  62b9a0:	e3570000 	cmp	r7, #0	; 0x0
  62b9a4:	1a000037 	bne	62ba88 <_ZN7Vehicle8onSetLodEh+0x248>
  62b9a8:	e5963714 	ldr	r3, [r6, #1812]
  62b9ac:	e3530000 	cmp	r3, #0	; 0x0
  62b9b0:	0a000004 	beq	62b9c8 <_ZN7Vehicle8onSetLodEh+0x188>
  62b9b4:	e1a00003 	mov	r0, r3
  62b9b8:	e3a01001 	mov	r1, #1	; 0x1
  62b9bc:	e5933000 	ldr	r3, [r3]
  62b9c0:	e1a0e00f 	mov	lr, pc
  62b9c4:	e593f054 	ldr	pc, [r3, #84]
  62b9c8:	e2865e71 	add	r5, r6, #1808	; 0x710
  62b9cc:	e3a04000 	mov	r4, #0	; 0x0
  62b9d0:	e2855004 	add	r5, r5, #4	; 0x4
  62b9d4:	e5b53004 	ldr	r3, [r5, #4]!
  62b9d8:	e3a01001 	mov	r1, #1	; 0x1
  62b9dc:	e0844001 	add	r4, r4, r1
  62b9e0:	e2530000 	subs	r0, r3, #0	; 0x0
  62b9e4:	0a000002 	beq	62b9f4 <_ZN7Vehicle8onSetLodEh+0x1b4>
  62b9e8:	e5933000 	ldr	r3, [r3]
  62b9ec:	e1a0e00f 	mov	lr, pc
  62b9f0:	e593f054 	ldr	pc, [r3, #84]
  62b9f4:	e354000a 	cmp	r4, #10	; 0xa
  62b9f8:	1afffff5 	bne	62b9d4 <_ZN7Vehicle8onSetLodEh+0x194>
  62b9fc:	e3a03001 	mov	r3, #1	; 0x1
  62ba00:	e5c631a9 	strb	r3, [r6, #425]
  62ba04:	eaffffb1 	b	62b8d0 <_ZN7Vehicle8onSetLodEh+0x90>
  62ba08:	e5d03054 	ldrb	r3, [r0, #84]
  62ba0c:	e3530000 	cmp	r3, #0	; 0x0
  62ba10:	01a07003 	moveq	r7, r3
  62ba14:	0affffad 	beq	62b8d0 <_ZN7Vehicle8onSetLodEh+0x90>
  62ba18:	eaffffb1 	b	62b8e4 <_ZN7Vehicle8onSetLodEh+0xa4>
  62ba1c:	e3570001 	cmp	r7, #1	; 0x1
  62ba20:	9affffc8 	bls	62b948 <_ZN7Vehicle8onSetLodEh+0x108>
  62ba24:	e3570002 	cmp	r7, #2	; 0x2
  62ba28:	0a000012 	beq	62ba78 <_ZN7Vehicle8onSetLodEh+0x238>
  62ba2c:	e3570003 	cmp	r7, #3	; 0x3
  62ba30:	1affffa6 	bne	62b8d0 <_ZN7Vehicle8onSetLodEh+0x90>
  62ba34:	e5963748 	ldr	r3, [r6, #1864]
  62ba38:	e3530000 	cmp	r3, #0	; 0x0
  62ba3c:	0affffa3 	beq	62b8d0 <_ZN7Vehicle8onSetLodEh+0x90>
  62ba40:	e1a00003 	mov	r0, r3
  62ba44:	e3a01001 	mov	r1, #1	; 0x1
  62ba48:	e5933000 	ldr	r3, [r3]
  62ba4c:	e1a0e00f 	mov	lr, pc
  62ba50:	e593f054 	ldr	pc, [r3, #84]
  62ba54:	eaffff9d 	b	62b8d0 <_ZN7Vehicle8onSetLodEh+0x90>
  62ba58:	e5963748 	ldr	r3, [r6, #1864]
  62ba5c:	e3530000 	cmp	r3, #0	; 0x0
  62ba60:	1affffb1 	bne	62b92c <_ZN7Vehicle8onSetLodEh+0xec>
  62ba64:	e5967744 	ldr	r7, [r6, #1860]
  62ba68:	e3570000 	cmp	r7, #0	; 0x0
  62ba6c:	13a07002 	movne	r7, #2	; 0x2
  62ba70:	03a07001 	moveq	r7, #1	; 0x1
  62ba74:	eaffffac 	b	62b92c <_ZN7Vehicle8onSetLodEh+0xec>
  62ba78:	e5963744 	ldr	r3, [r6, #1860]
  62ba7c:	e3530000 	cmp	r3, #0	; 0x0
  62ba80:	1affffee 	bne	62ba40 <_ZN7Vehicle8onSetLodEh+0x200>
  62ba84:	eaffff91 	b	62b8d0 <_ZN7Vehicle8onSetLodEh+0x90>
  62ba88:	e5963740 	ldr	r3, [r6, #1856]
  62ba8c:	e3530000 	cmp	r3, #0	; 0x0
  62ba90:	0a000004 	beq	62baa8 <_ZN7Vehicle8onSetLodEh+0x268>
  62ba94:	e1a00003 	mov	r0, r3
  62ba98:	e3a01001 	mov	r1, #1	; 0x1
  62ba9c:	e5933000 	ldr	r3, [r3]
  62baa0:	e1a0e00f 	mov	lr, pc
  62baa4:	e593f054 	ldr	pc, [r3, #84]
  62baa8:	e5d631a8 	ldrb	r3, [r6, #424]
  62baac:	e3530000 	cmp	r3, #0	; 0x0
  62bab0:	0a000009 	beq	62badc <_ZN7Vehicle8onSetLodEh+0x29c>
  62bab4:	e5963714 	ldr	r3, [r6, #1812]
  62bab8:	e3530000 	cmp	r3, #0	; 0x0
  62babc:	0a000006 	beq	62badc <_ZN7Vehicle8onSetLodEh+0x29c>
  62bac0:	e1a00003 	mov	r0, r3
  62bac4:	e3a01001 	mov	r1, #1	; 0x1
  62bac8:	e5933000 	ldr	r3, [r3]
  62bacc:	e1a07001 	mov	r7, r1
  62bad0:	e1a0e00f 	mov	lr, pc
  62bad4:	e593f054 	ldr	pc, [r3, #84]
  62bad8:	eaffff7c 	b	62b8d0 <_ZN7Vehicle8onSetLodEh+0x90>
  62badc:	e3a07001 	mov	r7, #1	; 0x1
  62bae0:	eaffff7a 	b	62b8d0 <_ZN7Vehicle8onSetLodEh+0x90>

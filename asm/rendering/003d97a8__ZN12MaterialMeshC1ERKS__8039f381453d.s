/* _ZN12MaterialMeshC1ERKS_
 * MaterialMesh::MaterialMesh(MaterialMesh const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28760
 * Address: 0x003d97a8  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MaterialMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28760
 * Status: analysis listing
 */

003d97a8 <_ZN12MaterialMeshC1ERKS_>:
  3d97a8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3d97ac:	e8910084 	ldm	r1, {r2, r7}
  3d97b0:	e3a03000 	mov	r3, #0	; 0x0
  3d97b4:	e1a05001 	mov	r5, r1
  3d97b8:	e1a04000 	mov	r4, r0
  3d97bc:	e0627007 	rsb	r7, r2, r7
  3d97c0:	e5803008 	str	r3, [r0, #8]
  3d97c4:	e5803000 	str	r3, [r0]
  3d97c8:	e1b072c7 	asrs	r7, r7, #5
  3d97cc:	e5803004 	str	r3, [r0, #4]
  3d97d0:	01a06007 	moveq	r6, r7
  3d97d4:	1a00004d 	bne	3d9910 <_ZN12MaterialMeshC1ERKS_+0x168>
  3d97d8:	e5846000 	str	r6, [r4]
  3d97dc:	e0867007 	add	r7, r6, r7
  3d97e0:	e98400c0 	stmib	r4, {r6, r7}
  3d97e4:	e8951080 	ldm	r5, {r7, ip}
  3d97e8:	e157000c 	cmp	r7, ip
  3d97ec:	0a000022 	beq	3d987c <_ZN12MaterialMeshC1ERKS_+0xd4>
  3d97f0:	e1a02007 	mov	r2, r7
  3d97f4:	e1a03006 	mov	r3, r6
  3d97f8:	e3530000 	cmp	r3, #0	; 0x0
  3d97fc:	e1a00002 	mov	r0, r2
  3d9800:	e1a01003 	mov	r1, r3
  3d9804:	e282800c 	add	r8, r2, #12	; 0xc
  3d9808:	0a000012 	beq	3d9858 <_ZN12MaterialMeshC1ERKS_+0xb0>
  3d980c:	e490a004 	ldr	sl, [r0], #4
  3d9810:	e481a004 	str	sl, [r1], #4
  3d9814:	e592a004 	ldr	sl, [r2, #4]
  3d9818:	e583a004 	str	sl, [r3, #4]
  3d981c:	e5900004 	ldr	r0, [r0, #4]
  3d9820:	e5810004 	str	r0, [r1, #4]
  3d9824:	e8980003 	ldm	r8, {r0, r1}
  3d9828:	e583000c 	str	r0, [r3, #12]
  3d982c:	e1c311b0 	strh	r1, [r3, #16]
  3d9830:	e5d21012 	ldrb	r1, [r2, #18]
  3d9834:	e5c31012 	strb	r1, [r3, #18]
  3d9838:	e5d21013 	ldrb	r1, [r2, #19]
  3d983c:	e5c31013 	strb	r1, [r3, #19]
  3d9840:	e5921014 	ldr	r1, [r2, #20]
  3d9844:	e5831014 	str	r1, [r3, #20]
  3d9848:	e5921018 	ldr	r1, [r2, #24]
  3d984c:	e5831018 	str	r1, [r3, #24]
  3d9850:	e1d211bc 	ldrh	r1, [r2, #28]
  3d9854:	e1c311bc 	strh	r1, [r3, #28]
  3d9858:	e2822020 	add	r2, r2, #32	; 0x20
  3d985c:	e2833020 	add	r3, r3, #32	; 0x20
  3d9860:	e15c0002 	cmp	ip, r2
  3d9864:	1affffe3 	bne	3d97f8 <_ZN12MaterialMeshC1ERKS_+0x50>
  3d9868:	e2873020 	add	r3, r7, #32	; 0x20
  3d986c:	e063300c 	rsb	r3, r3, ip
  3d9870:	e3c3301f 	bic	r3, r3, #31	; 0x1f
  3d9874:	e2833020 	add	r3, r3, #32	; 0x20
  3d9878:	e0866003 	add	r6, r6, r3
  3d987c:	e5846004 	str	r6, [r4, #4]
  3d9880:	e3a03000 	mov	r3, #0	; 0x0
  3d9884:	e5956010 	ldr	r6, [r5, #16]
  3d9888:	e595200c 	ldr	r2, [r5, #12]
  3d988c:	e5843014 	str	r3, [r4, #20]
  3d9890:	e0626006 	rsb	r6, r2, r6
  3d9894:	e584300c 	str	r3, [r4, #12]
  3d9898:	e5843010 	str	r3, [r4, #16]
  3d989c:	e1b060c6 	asrs	r6, r6, #1
  3d98a0:	01a00006 	moveq	r0, r6
  3d98a4:	1a00001e 	bne	3d9924 <_ZN12MaterialMeshC1ERKS_+0x17c>
  3d98a8:	e584000c 	str	r0, [r4, #12]
  3d98ac:	e0806006 	add	r6, r0, r6
  3d98b0:	e5840010 	str	r0, [r4, #16]
  3d98b4:	e5846014 	str	r6, [r4, #20]
  3d98b8:	e595100c 	ldr	r1, [r5, #12]
  3d98bc:	e5952010 	ldr	r2, [r5, #16]
  3d98c0:	e1510002 	cmp	r1, r2
  3d98c4:	0a00000c 	beq	3d98fc <_ZN12MaterialMeshC1ERKS_+0x154>
  3d98c8:	e281c002 	add	ip, r1, #2	; 0x2
  3d98cc:	e3a03000 	mov	r3, #0	; 0x0
  3d98d0:	e06cc002 	rsb	ip, ip, r2
  3d98d4:	e3ccc001 	bic	ip, ip, #1	; 0x1
  3d98d8:	e28cc002 	add	ip, ip, #2	; 0x2
  3d98dc:	e0802003 	add	r2, r0, r3
  3d98e0:	e3520000 	cmp	r2, #0	; 0x0
  3d98e4:	119120b3 	ldrhne	r2, [r1, r3]
  3d98e8:	118020b3 	strhne	r2, [r0, r3]
  3d98ec:	e2833002 	add	r3, r3, #2	; 0x2
  3d98f0:	e153000c 	cmp	r3, ip
  3d98f4:	1afffff8 	bne	3d98dc <_ZN12MaterialMeshC1ERKS_+0x134>
  3d98f8:	e0800003 	add	r0, r0, r3
  3d98fc:	e5840010 	str	r0, [r4, #16]
  3d9900:	e1a00004 	mov	r0, r4
  3d9904:	e5d53018 	ldrb	r3, [r5, #24]
  3d9908:	e5c43018 	strb	r3, [r4, #24]
  3d990c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3d9910:	e1a07287 	lsl	r7, r7, #5
  3d9914:	e1a00007 	mov	r0, r7
  3d9918:	ebfeca92 	bl	38c368 <_Z11CustomAllocj>
  3d991c:	e1a06000 	mov	r6, r0
  3d9920:	eaffffac 	b	3d97d8 <_ZN12MaterialMeshC1ERKS_+0x30>
  3d9924:	e1a06086 	lsl	r6, r6, #1
  3d9928:	e1a00006 	mov	r0, r6
  3d992c:	ebfeca8d 	bl	38c368 <_Z11CustomAllocj>
  3d9930:	eaffffdc 	b	3d98a8 <_ZN12MaterialMeshC1ERKS_+0x100>

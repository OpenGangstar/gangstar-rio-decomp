/* _Z11AreaFromTriR11TriangleUID
 * AreaFromTri(TriangleUID&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14729
 * Address: 0x004c3870  Size: 0x194
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:AreaFromTri
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14729
 * Status: analysis listing
 */

004c3870 <_Z11AreaFromTriR11TriangleUID>:
  4c3870:	e92d4070 	push	{r4, r5, r6, lr}
  4c3874:	eddf7a60 	flds	s15, [pc, #384]
  4c3878:	e24dd030 	sub	sp, sp, #48	; 0x30
  4c387c:	edcd7a05 	fsts	s15, [sp, #20]
  4c3880:	e1d030b2 	ldrh	r3, [r0, #2]
  4c3884:	e1a0c000 	mov	ip, r0
  4c3888:	e59f2170 	ldr	r2, [pc, #368]	; 4c3a00 <_Z11AreaFromTriR11TriangleUID+0x190>
  4c388c:	e28de00c 	add	lr, sp, #12	; 0xc
  4c3890:	e5d06002 	ldrb	r6, [r0, #2]
  4c3894:	e28d5024 	add	r5, sp, #36	; 0x24
  4c3898:	e79f2002 	ldr	r2, [pc, r2]
  4c389c:	e1a031a3 	lsr	r3, r3, #3
  4c38a0:	e2066007 	and	r6, r6, #7	; 0x7
  4c38a4:	edcd7a09 	fsts	s15, [sp, #36]
  4c38a8:	e592100c 	ldr	r1, [r2, #12]
  4c38ac:	e0833183 	add	r3, r3, r3, lsl #3
  4c38b0:	e1a02286 	lsl	r2, r6, #5
  4c38b4:	edcd7a0a 	fsts	s15, [sp, #40]
  4c38b8:	e0813103 	add	r3, r1, r3, lsl #2
  4c38bc:	edcd7a0b 	fsts	s15, [sp, #44]
  4c38c0:	edcd7a06 	fsts	s15, [sp, #24]
  4c38c4:	edcd7a07 	fsts	s15, [sp, #28]
  4c38c8:	edcd7a08 	fsts	s15, [sp, #32]
  4c38cc:	edcd7a03 	fsts	s15, [sp, #12]
  4c38d0:	edcd7a04 	fsts	s15, [sp, #16]
  4c38d4:	e58d5000 	str	r5, [sp]
  4c38d8:	e58de008 	str	lr, [sp, #8]
  4c38dc:	e28d4018 	add	r4, sp, #24	; 0x18
  4c38e0:	e0426106 	sub	r6, r2, r6, lsl #2
  4c38e4:	e58d4004 	str	r4, [sp, #4]
  4c38e8:	e1a0200e 	mov	r2, lr
  4c38ec:	e1dce0b0 	ldrh	lr, [ip]
  4c38f0:	e593c008 	ldr	ip, [r3, #8]
  4c38f4:	e1a01004 	mov	r1, r4
  4c38f8:	e1a00005 	mov	r0, r5
  4c38fc:	e5935014 	ldr	r5, [r3, #20]
  4c3900:	e1a0e0ae 	lsr	lr, lr, #1
  4c3904:	e79cc006 	ldr	ip, [ip, r6]
  4c3908:	e08ce28e 	add	lr, ip, lr, lsl #5
  4c390c:	e28ec00c 	add	ip, lr, #12	; 0xc
  4c3910:	e1de40bc 	ldrh	r4, [lr, #12]
  4c3914:	e0844084 	add	r4, r4, r4, lsl #1
  4c3918:	e1a04084 	lsl	r4, r4, #1
  4c391c:	e085e004 	add	lr, r5, r4
  4c3920:	e19550f4 	ldrsh	r5, [r5, r4]
  4c3924:	e1de40f2 	ldrsh	r4, [lr, #2]
  4c3928:	e1dee0f4 	ldrsh	lr, [lr, #4]
  4c392c:	ee06ea90 	fmsr	s13, lr
  4c3930:	e1a05105 	lsl	r5, r5, #2
  4c3934:	eef86ae6 	fsitos	s13, s13
  4c3938:	ee075a90 	fmsr	s15, r5
  4c393c:	e1a04104 	lsl	r4, r4, #2
  4c3940:	ee074a10 	fmsr	s14, r4
  4c3944:	eef87ae7 	fsitos	s15, s15
  4c3948:	edcd6a0b 	fsts	s13, [sp, #44]
  4c394c:	eeb87ac7 	fsitos	s14, s14
  4c3950:	edcd7a09 	fsts	s15, [sp, #36]
  4c3954:	ed8d7a0a 	fsts	s14, [sp, #40]
  4c3958:	e1dc40b2 	ldrh	r4, [ip, #2]
  4c395c:	e5935014 	ldr	r5, [r3, #20]
  4c3960:	e0844084 	add	r4, r4, r4, lsl #1
  4c3964:	e1a04084 	lsl	r4, r4, #1
  4c3968:	e085e004 	add	lr, r5, r4
  4c396c:	e19550f4 	ldrsh	r5, [r5, r4]
  4c3970:	e1de40f2 	ldrsh	r4, [lr, #2]
  4c3974:	e1dee0f4 	ldrsh	lr, [lr, #4]
  4c3978:	ee07ea90 	fmsr	s15, lr
  4c397c:	e1a05105 	lsl	r5, r5, #2
  4c3980:	eef87ae7 	fsitos	s15, s15
  4c3984:	ee065a90 	fmsr	s13, r5
  4c3988:	e1a04104 	lsl	r4, r4, #2
  4c398c:	ee074a10 	fmsr	s14, r4
  4c3990:	eef86ae6 	fsitos	s13, s13
  4c3994:	eeb87ac7 	fsitos	s14, s14
  4c3998:	edcd6a06 	fsts	s13, [sp, #24]
  4c399c:	edcd7a08 	fsts	s15, [sp, #32]
  4c39a0:	ed8d7a07 	fsts	s14, [sp, #28]
  4c39a4:	e1dcc0b4 	ldrh	ip, [ip, #4]
  4c39a8:	e593e014 	ldr	lr, [r3, #20]
  4c39ac:	e08cc08c 	add	ip, ip, ip, lsl #1
  4c39b0:	e1a0c08c 	lsl	ip, ip, #1
  4c39b4:	e08e300c 	add	r3, lr, ip
  4c39b8:	e19ee0fc 	ldrsh	lr, [lr, ip]
  4c39bc:	e1d3c0f2 	ldrsh	ip, [r3, #2]
  4c39c0:	e1d330f4 	ldrsh	r3, [r3, #4]
  4c39c4:	ee063a90 	fmsr	s13, r3
  4c39c8:	e1a0e10e 	lsl	lr, lr, #2
  4c39cc:	eef86ae6 	fsitos	s13, s13
  4c39d0:	ee07ea90 	fmsr	s15, lr
  4c39d4:	e1a0c10c 	lsl	ip, ip, #2
  4c39d8:	ee07ca10 	fmsr	s14, ip
  4c39dc:	eef87ae7 	fsitos	s15, s15
  4c39e0:	edcd6a05 	fsts	s13, [sp, #20]
  4c39e4:	eeb87ac7 	fsitos	s14, s14
  4c39e8:	edcd7a03 	fsts	s15, [sp, #12]
  4c39ec:	ed8d7a04 	fsts	s14, [sp, #16]
  4c39f0:	ebffff81 	bl	4c37fc <_Z7GetAreaRKN6glitch4core8vector3dIfEES4_S4_>
  4c39f4:	e28dd030 	add	sp, sp, #48	; 0x30
  4c39f8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c39fc:	00000000 	.word	0x00000000
  4c3a00:	009c628c 	.word	0x009c628c

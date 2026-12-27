/* _ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi
 * PhysicAttributes::SetHeightAttributes(glitch::core::vector3d<float> const&, PhysicInfo&, float, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9419
 * Address: 0x003d87b8  Size: 0xbb8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 9419
 * Status: analysis listing
 */

003d87b8 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi>:
  3d87b8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d87bc:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  3d87c0:	e24ddf4b 	sub	sp, sp, #300	; 0x12c
  3d87c4:	eddf7aa8 	flds	s15, [pc, #672]
  3d87c8:	e1a0b003 	mov	fp, r3
  3d87cc:	e59f528c 	ldr	r5, [pc, #652]	; 3d8a60 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x2a8>
  3d87d0:	e59d7180 	ldr	r7, [sp, #384]
  3d87d4:	ed9f7aa0 	flds	s14, [pc, #640]
  3d87d8:	e08f5005 	add	r5, pc, r5
  3d87dc:	e1a04002 	mov	r4, r2
  3d87e0:	e1a0a000 	mov	sl, r0
  3d87e4:	e1a06001 	mov	r6, r1
  3d87e8:	e5973000 	ldr	r3, [r7]
  3d87ec:	edcd7a39 	fsts	s15, [sp, #228]
  3d87f0:	e2833001 	add	r3, r3, #1	; 0x1
  3d87f4:	e5873000 	str	r3, [r7]
  3d87f8:	e5923000 	ldr	r3, [r2]
  3d87fc:	ed8d7a49 	fsts	s14, [sp, #292]
  3d8800:	edcd7a3d 	fsts	s15, [sp, #244]
  3d8804:	edcd7a3e 	fsts	s15, [sp, #248]
  3d8808:	e3730001 	cmn	r3, #1	; 0x1
  3d880c:	edcd7a3f 	fsts	s15, [sp, #252]
  3d8810:	edcd7a3a 	fsts	s15, [sp, #232]
  3d8814:	edcd7a3b 	fsts	s15, [sp, #236]
  3d8818:	edcd7a3c 	fsts	s15, [sp, #240]
  3d881c:	edcd7a37 	fsts	s15, [sp, #220]
  3d8820:	edcd7a38 	fsts	s15, [sp, #224]
  3d8824:	e58d3120 	str	r3, [sp, #288]
  3d8828:	0a000091 	beq	3d8a74 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x2bc>
  3d882c:	e59f8234 	ldr	r8, [pc, #564]	; 3d8a68 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x2b0>
  3d8830:	e1d210b2 	ldrh	r1, [r2, #2]
  3d8834:	e5d22002 	ldrb	r2, [r2, #2]
  3d8838:	e7953008 	ldr	r3, [r5, r8]
  3d883c:	e1a011a1 	lsr	r1, r1, #3
  3d8840:	e2022007 	and	r2, r2, #7	; 0x7
  3d8844:	e1d4e0b0 	ldrh	lr, [r4]
  3d8848:	e0811181 	add	r1, r1, r1, lsl #3
  3d884c:	e593000c 	ldr	r0, [r3, #12]
  3d8850:	e1a0c282 	lsl	ip, r2, #5
  3d8854:	e0800101 	add	r0, r0, r1, lsl #2
  3d8858:	e1a0e0ae 	lsr	lr, lr, #1
  3d885c:	e04c2102 	sub	r2, ip, r2, lsl #2
  3d8860:	e59fc1fc 	ldr	ip, [pc, #508]	; 3d8a64 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x2ac>
  3d8864:	e5900008 	ldr	r0, [r0, #8]
  3d8868:	e593102c 	ldr	r1, [r3, #44]
  3d886c:	e795900c 	ldr	r9, [r5, ip]
  3d8870:	e7900002 	ldr	r0, [r0, r2]
  3d8874:	e080228e 	add	r2, r0, lr, lsl #5
  3d8878:	e1d9c0b0 	ldrh	ip, [r9]
  3d887c:	e5922014 	ldr	r2, [r2, #20]
  3d8880:	e1a02082 	lsl	r2, r2, #1
  3d8884:	e19100b2 	ldrh	r0, [r1, r2]
  3d8888:	e7cf031c 	bfi	r0, ip, #6, #10
  3d888c:	e18100b2 	strh	r0, [r1, r2]
  3d8890:	edd46a01 	flds	s13, [r4, #4]
  3d8894:	ed947a02 	flds	s14, [r4, #8]
  3d8898:	edd64a00 	flds	s9, [r6]
  3d889c:	ed946a05 	flds	s12, [r4, #20]
  3d88a0:	ee747ae6 	fsubs	s15, s9, s13
  3d88a4:	ed965a01 	flds	s10, [r6, #4]
  3d88a8:	edd45a04 	flds	s11, [r4, #16]
  3d88ac:	edd41a03 	flds	s3, [r4, #12]
  3d88b0:	edd40a06 	flds	s1, [r4, #24]
  3d88b4:	edd43a07 	flds	s7, [r4, #28]
  3d88b8:	ed944a08 	flds	s8, [r4, #32]
  3d88bc:	ed941a09 	flds	s2, [r4, #36]
  3d88c0:	ee762a47 	fsubs	s5, s12, s14
  3d88c4:	ee677aa2 	fmuls	s15, s15, s5
  3d88c8:	ee352a47 	fsubs	s4, s10, s14
  3d88cc:	ee353ae6 	fsubs	s6, s11, s13
  3d88d0:	ee527a03 	fmscs	s15, s4, s6
  3d88d4:	eef57ac0 	fcmpezs	s15
  3d88d8:	eef1fa10 	fmstat
  3d88dc:	5a000031 	bpl	3d89a8 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x1f0>
  3d88e0:	e28dcc01 	add	ip, sp, #256	; 0x100
  3d88e4:	e5dd1122 	ldrb	r1, [sp, #290]
  3d88e8:	e28d0c01 	add	r0, sp, #256	; 0x100
  3d88ec:	e1dc22b2 	ldrh	r2, [ip, #34]
  3d88f0:	e593c00c 	ldr	ip, [r3, #12]
  3d88f4:	e2013007 	and	r3, r1, #7	; 0x7
  3d88f8:	e1d012b0 	ldrh	r1, [r0, #32]
  3d88fc:	e1a021a2 	lsr	r2, r2, #3
  3d8900:	e1a00283 	lsl	r0, r3, #5
  3d8904:	e0822182 	add	r2, r2, r2, lsl #3
  3d8908:	e0403103 	sub	r3, r0, r3, lsl #2
  3d890c:	e1a010a1 	lsr	r1, r1, #1
  3d8910:	e08c2102 	add	r2, ip, r2, lsl #2
  3d8914:	e5922008 	ldr	r2, [r2, #8]
  3d8918:	e7923003 	ldr	r3, [r2, r3]
  3d891c:	e7933281 	ldr	r3, [r3, r1, lsl #5]
  3d8920:	e3730001 	cmn	r3, #1	; 0x1
  3d8924:	e58d3118 	str	r3, [sp, #280]
  3d8928:	0a000005 	beq	3d8944 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x18c>
  3d892c:	e28d5f46 	add	r5, sp, #280	; 0x118
  3d8930:	e1a00005 	mov	r0, r5
  3d8934:	ebff1d5f 	bl	39feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>
  3d8938:	e5d03000 	ldrb	r3, [r0]
  3d893c:	e3130006 	tst	r3, #6	; 0x6
  3d8940:	0a000246 	beq	3d9260 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0xaa8>
  3d8944:	e28d0f45 	add	r0, sp, #276	; 0x114
  3d8948:	e1a01006 	mov	r1, r6
  3d894c:	e28d2f49 	add	r2, sp, #292	; 0x124
  3d8950:	ebfffe56 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  3d8954:	ed9d7a49 	flds	s14, [sp, #292]
  3d8958:	eddf7a44 	flds	s15, [pc, #272]
  3d895c:	eeb47a67 	fcmps	s14, s15
  3d8960:	e59dc114 	ldr	ip, [sp, #276]
  3d8964:	eef1fa10 	fmstat
  3d8968:	e58dc118 	str	ip, [sp, #280]
  3d896c:	128d5f46 	addne	r5, sp, #280	; 0x118
  3d8970:	0a000035 	beq	3d8a4c <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x294>
  3d8974:	e1a01004 	mov	r1, r4
  3d8978:	e1a00005 	mov	r0, r5
  3d897c:	e2842010 	add	r2, r4, #16	; 0x10
  3d8980:	e284301c 	add	r3, r4, #28	; 0x1c
  3d8984:	e481c004 	str	ip, [r1], #4
  3d8988:	ebff1d8a 	bl	39ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>
  3d898c:	e1a0000a 	mov	r0, sl
  3d8990:	e1a01006 	mov	r1, r6
  3d8994:	e1a02004 	mov	r2, r4
  3d8998:	e1a0300b 	mov	r3, fp
  3d899c:	e58d7000 	str	r7, [sp]
  3d89a0:	ebffff84 	bl	3d87b8 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi>
  3d89a4:	ea000029 	b	3d8a50 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x298>
  3d89a8:	ee342ae5 	fsubs	s4, s9, s11
  3d89ac:	ee747a46 	fsubs	s15, s8, s12
  3d89b0:	ee627a27 	fmuls	s15, s4, s15
  3d89b4:	ee350a46 	fsubs	s0, s10, s12
  3d89b8:	ee338ae5 	fsubs	s16, s7, s11
  3d89bc:	ee507a08 	fmscs	s15, s0, s16
  3d89c0:	eef57ac0 	fcmpezs	s15
  3d89c4:	eef1fa10 	fmstat
  3d89c8:	5a0000b0 	bpl	3d8c90 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x4d8>
  3d89cc:	e28d1c01 	add	r1, sp, #256	; 0x100
  3d89d0:	e593c00c 	ldr	ip, [r3, #12]
  3d89d4:	e1d122b2 	ldrh	r2, [r1, #34]
  3d89d8:	e5dd1122 	ldrb	r1, [sp, #290]
  3d89dc:	e1a021a2 	lsr	r2, r2, #3
  3d89e0:	e2013007 	and	r3, r1, #7	; 0x7
  3d89e4:	e28d1c01 	add	r1, sp, #256	; 0x100
  3d89e8:	e0822182 	add	r2, r2, r2, lsl #3
  3d89ec:	e1d102b0 	ldrh	r0, [r1, #32]
  3d89f0:	e1a01283 	lsl	r1, r3, #5
  3d89f4:	e08c2102 	add	r2, ip, r2, lsl #2
  3d89f8:	e0411103 	sub	r1, r1, r3, lsl #2
  3d89fc:	e5922008 	ldr	r2, [r2, #8]
  3d8a00:	e1a030a0 	lsr	r3, r0, #1
  3d8a04:	e7922001 	ldr	r2, [r2, r1]
  3d8a08:	e0823283 	add	r3, r2, r3, lsl #5
  3d8a0c:	e5933004 	ldr	r3, [r3, #4]
  3d8a10:	e3730001 	cmn	r3, #1	; 0x1
  3d8a14:	e58d3110 	str	r3, [sp, #272]
  3d8a18:	1a000121 	bne	3d8ea4 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x6ec>
  3d8a1c:	e28d0f43 	add	r0, sp, #268	; 0x10c
  3d8a20:	e1a01006 	mov	r1, r6
  3d8a24:	e28d2f49 	add	r2, sp, #292	; 0x124
  3d8a28:	ebfffe20 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  3d8a2c:	ed9d7a49 	flds	s14, [sp, #292]
  3d8a30:	eddf7a0e 	flds	s15, [pc, #56]
  3d8a34:	eeb47a67 	fcmps	s14, s15
  3d8a38:	e59dc10c 	ldr	ip, [sp, #268]
  3d8a3c:	eef1fa10 	fmstat
  3d8a40:	e58dc110 	str	ip, [sp, #272]
  3d8a44:	128d5e11 	addne	r5, sp, #272	; 0x110
  3d8a48:	1affffc9 	bne	3d8974 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x1bc>
  3d8a4c:	e5960008 	ldr	r0, [r6, #8]
  3d8a50:	e28ddf4b 	add	sp, sp, #300	; 0x12c
  3d8a54:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  3d8a58:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d8a5c:	c97423f0 	.word	0xc97423f0
  3d8a60:	00aacccc 	.word	0x00aacccc
  3d8a64:	000037ec 	.word	0x000037ec
  3d8a68:	00004680 	.word	0x00004680
  3d8a6c:	00000000 	.word	0x00000000
  3d8a70:	497423f0 	.word	0x497423f0
  3d8a74:	e28d0f47 	add	r0, sp, #284	; 0x11c
  3d8a78:	e28d2f49 	add	r2, sp, #292	; 0x124
  3d8a7c:	ebfffe0b 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  3d8a80:	ed9d7a49 	flds	s14, [sp, #292]
  3d8a84:	ed5f7a07 	flds	s15, [pc, #-28]
  3d8a88:	eeb47a67 	fcmps	s14, s15
  3d8a8c:	e59d311c 	ldr	r3, [sp, #284]
  3d8a90:	eef1fa10 	fmstat
  3d8a94:	e58d3120 	str	r3, [sp, #288]
  3d8a98:	0affffeb 	beq	3d8a4c <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x294>
  3d8a9c:	e1a02004 	mov	r2, r4
  3d8aa0:	e2840010 	add	r0, r4, #16	; 0x10
  3d8aa4:	e284101c 	add	r1, r4, #28	; 0x1c
  3d8aa8:	e58d0010 	str	r0, [sp, #16]
  3d8aac:	e58d1018 	str	r1, [sp, #24]
  3d8ab0:	e28d0e12 	add	r0, sp, #288	; 0x120
  3d8ab4:	e4823004 	str	r3, [r2], #4
  3d8ab8:	e58d200c 	str	r2, [sp, #12]
  3d8abc:	e59d100c 	ldr	r1, [sp, #12]
  3d8ac0:	e59d2010 	ldr	r2, [sp, #16]
  3d8ac4:	e59d3018 	ldr	r3, [sp, #24]
  3d8ac8:	ebff1d3a 	bl	39ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>
  3d8acc:	e51f806c 	ldr	r8, [pc, #-108]	; 3d8a68 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x2b0>
  3d8ad0:	e28d0c01 	add	r0, sp, #256	; 0x100
  3d8ad4:	e5dd3122 	ldrb	r3, [sp, #290]
  3d8ad8:	ed5f7a1d 	flds	s15, [pc, #-116]
  3d8adc:	e7951008 	ldr	r1, [r5, r8]
  3d8ae0:	e1d022b2 	ldrh	r2, [r0, #34]
  3d8ae4:	edc47a97 	fsts	s15, [r4, #604]
  3d8ae8:	edc47a96 	fsts	s15, [r4, #600]
  3d8aec:	ed5f7a21 	flds	s15, [pc, #-132]
  3d8af0:	edc47a95 	fsts	s15, [r4, #596]
  3d8af4:	eeff7a00 	fconsts	s15, #240
  3d8af8:	e2033007 	and	r3, r3, #7	; 0x7
  3d8afc:	e1a021a2 	lsr	r2, r2, #3
  3d8b00:	e1d002b0 	ldrh	r0, [r0, #32]
  3d8b04:	e3e0900b 	mvn	r9, #11	; 0xb
  3d8b08:	e1a0c283 	lsl	ip, r3, #5
  3d8b0c:	e0822182 	add	r2, r2, r2, lsl #3
  3d8b10:	e3a07000 	mov	r7, #0	; 0x0
  3d8b14:	e04c3103 	sub	r3, ip, r3, lsl #2
  3d8b18:	e1a000a0 	lsr	r0, r0, #1
  3d8b1c:	edc47a98 	fsts	s15, [r4, #608]
  3d8b20:	e591c00c 	ldr	ip, [r1, #12]
  3d8b24:	eeb68a00 	fconsts	s16, #96
  3d8b28:	e08c2102 	add	r2, ip, r2, lsl #2
  3d8b2c:	e5922008 	ldr	r2, [r2, #8]
  3d8b30:	e7923003 	ldr	r3, [r2, r3]
  3d8b34:	e0832280 	add	r2, r3, r0, lsl #5
  3d8b38:	e28d00d0 	add	r0, sp, #208	; 0xd0
  3d8b3c:	e1d231bc 	ldrh	r3, [r2, #28]
  3d8b40:	e3530000 	cmp	r3, #0	; 0x0
  3d8b44:	e283c003 	add	ip, r3, #3	; 0x3
  3d8b48:	e58dc008 	str	ip, [sp, #8]
  3d8b4c:	e28dc0a0 	add	ip, sp, #160	; 0xa0
  3d8b50:	15922018 	ldrne	r2, [r2, #24]
  3d8b54:	15913020 	ldrne	r3, [r1, #32]
  3d8b58:	e28d10c4 	add	r1, sp, #196	; 0xc4
  3d8b5c:	e58db03c 	str	fp, [sp, #60]
  3d8b60:	e1a0b004 	mov	fp, r4
  3d8b64:	10833102 	addne	r3, r3, r2, lsl #2
  3d8b68:	e58d0024 	str	r0, [sp, #36]
  3d8b6c:	e28d20b8 	add	r2, sp, #184	; 0xb8
  3d8b70:	e58d301c 	str	r3, [sp, #28]
  3d8b74:	e58d1028 	str	r1, [sp, #40]
  3d8b78:	e28d30ac 	add	r3, sp, #172	; 0xac
  3d8b7c:	e58d202c 	str	r2, [sp, #44]
  3d8b80:	e28d0094 	add	r0, sp, #148	; 0x94
  3d8b84:	e58d3030 	str	r3, [sp, #48]
  3d8b88:	e28d1088 	add	r1, sp, #136	; 0x88
  3d8b8c:	e28d207c 	add	r2, sp, #124	; 0x7c
  3d8b90:	e3e03000 	mvn	r3, #0	; 0x0
  3d8b94:	e58dc034 	str	ip, [sp, #52]
  3d8b98:	e58d0038 	str	r0, [sp, #56]
  3d8b9c:	e58d1040 	str	r1, [sp, #64]
  3d8ba0:	e58d2044 	str	r2, [sp, #68]
  3d8ba4:	e58d3100 	str	r3, [sp, #256]
  3d8ba8:	e58d6020 	str	r6, [sp, #32]
  3d8bac:	e3570002 	cmp	r7, #2	; 0x2
  3d8bb0:	ca0000ab 	bgt	3d8e64 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x6ac>
  3d8bb4:	e28d3c01 	add	r3, sp, #256	; 0x100
  3d8bb8:	e7951008 	ldr	r1, [r5, r8]
  3d8bbc:	e28d0c01 	add	r0, sp, #256	; 0x100
  3d8bc0:	e1d3c2b2 	ldrh	ip, [r3, #34]
  3d8bc4:	e5dd3122 	ldrb	r3, [sp, #290]
  3d8bc8:	e1d022b0 	ldrh	r2, [r0, #32]
  3d8bcc:	e1a0c1ac 	lsr	ip, ip, #3
  3d8bd0:	e591000c 	ldr	r0, [r1, #12]
  3d8bd4:	e2033007 	and	r3, r3, #7	; 0x7
  3d8bd8:	e08cc18c 	add	ip, ip, ip, lsl #3
  3d8bdc:	e1a020a2 	lsr	r2, r2, #1
  3d8be0:	e1a01283 	lsl	r1, r3, #5
  3d8be4:	e080010c 	add	r0, r0, ip, lsl #2
  3d8be8:	e0413103 	sub	r3, r1, r3, lsl #2
  3d8bec:	e5901008 	ldr	r1, [r0, #8]
  3d8bf0:	e7913003 	ldr	r3, [r1, r3]
  3d8bf4:	e0832282 	add	r2, r3, r2, lsl #5
  3d8bf8:	e7923107 	ldr	r3, [r2, r7, lsl #2]
  3d8bfc:	e58d3100 	str	r3, [sp, #256]
  3d8c00:	e3730001 	cmn	r3, #1	; 0x1
  3d8c04:	1a000051 	bne	3d8d50 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x598>
  3d8c08:	e3570002 	cmp	r7, #2	; 0x2
  3d8c0c:	ca00009a 	bgt	3d8e7c <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x6c4>
  3d8c10:	e59d0008 	ldr	r0, [sp, #8]
  3d8c14:	e2877001 	add	r7, r7, #1	; 0x1
  3d8c18:	e2899004 	add	r9, r9, #4	; 0x4
  3d8c1c:	e1500007 	cmp	r0, r7
  3d8c20:	caffffe1 	bgt	3d8bac <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x3f4>
  3d8c24:	e28d6064 	add	r6, sp, #100	; 0x64
  3d8c28:	e59d1018 	ldr	r1, [sp, #24]
  3d8c2c:	e1a00006 	mov	r0, r6
  3d8c30:	e59d2010 	ldr	r2, [sp, #16]
  3d8c34:	e28d7058 	add	r7, sp, #88	; 0x58
  3d8c38:	eb006f0c 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d8c3c:	e28d504c 	add	r5, sp, #76	; 0x4c
  3d8c40:	e59d100c 	ldr	r1, [sp, #12]
  3d8c44:	e59d2010 	ldr	r2, [sp, #16]
  3d8c48:	e1a00007 	mov	r0, r7
  3d8c4c:	eb006f07 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d8c50:	e1a01006 	mov	r1, r6
  3d8c54:	e1a02007 	mov	r2, r7
  3d8c58:	e1a00005 	mov	r0, r5
  3d8c5c:	eb006ebd 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3d8c60:	e1a00005 	mov	r0, r5
  3d8c64:	eb006edb 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d8c68:	e1a0400b 	mov	r4, fp
  3d8c6c:	e1a03000 	mov	r3, r0
  3d8c70:	e59d0124 	ldr	r0, [sp, #292]
  3d8c74:	edd37a00 	flds	s15, [r3]
  3d8c78:	edcb7a0a 	fsts	s15, [fp, #40]
  3d8c7c:	edd37a01 	flds	s15, [r3, #4]
  3d8c80:	edcb7a0b 	fsts	s15, [fp, #44]
  3d8c84:	edd37a02 	flds	s15, [r3, #8]
  3d8c88:	edcb7a0c 	fsts	s15, [fp, #48]
  3d8c8c:	eaffff6f 	b	3d8a50 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x298>
  3d8c90:	ee744ae3 	fsubs	s9, s9, s7
  3d8c94:	ee378a44 	fsubs	s16, s14, s8
  3d8c98:	ee647a88 	fmuls	s15, s9, s16
  3d8c9c:	ee355a44 	fsubs	s10, s10, s8
  3d8ca0:	ee768ae3 	fsubs	s17, s13, s7
  3d8ca4:	ee557a28 	fmscs	s15, s10, s17
  3d8ca8:	eef57ac0 	fcmpezs	s15
  3d8cac:	eef1fa10 	fmstat
  3d8cb0:	5a000089 	bpl	3d8edc <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x724>
  3d8cb4:	e28dcc01 	add	ip, sp, #256	; 0x100
  3d8cb8:	e5dd1122 	ldrb	r1, [sp, #290]
  3d8cbc:	e1dc22b2 	ldrh	r2, [ip, #34]
  3d8cc0:	e593c00c 	ldr	ip, [r3, #12]
  3d8cc4:	e2013007 	and	r3, r1, #7	; 0x7
  3d8cc8:	e28d1c01 	add	r1, sp, #256	; 0x100
  3d8ccc:	e1a021a2 	lsr	r2, r2, #3
  3d8cd0:	e1d102b0 	ldrh	r0, [r1, #32]
  3d8cd4:	e1a01283 	lsl	r1, r3, #5
  3d8cd8:	e0822182 	add	r2, r2, r2, lsl #3
  3d8cdc:	e0411103 	sub	r1, r1, r3, lsl #2
  3d8ce0:	e08c2102 	add	r2, ip, r2, lsl #2
  3d8ce4:	e1a030a0 	lsr	r3, r0, #1
  3d8ce8:	e5922008 	ldr	r2, [r2, #8]
  3d8cec:	e7922001 	ldr	r2, [r2, r1]
  3d8cf0:	e0823283 	add	r3, r2, r3, lsl #5
  3d8cf4:	e5933008 	ldr	r3, [r3, #8]
  3d8cf8:	e3730001 	cmn	r3, #1	; 0x1
  3d8cfc:	e58d3108 	str	r3, [sp, #264]
  3d8d00:	0a000005 	beq	3d8d1c <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x564>
  3d8d04:	e28d5f42 	add	r5, sp, #264	; 0x108
  3d8d08:	e1a00005 	mov	r0, r5
  3d8d0c:	ebff1c69 	bl	39feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>
  3d8d10:	e5d03000 	ldrb	r3, [r0]
  3d8d14:	e3130006 	tst	r3, #6	; 0x6
  3d8d18:	0a000161 	beq	3d92a4 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0xaec>
  3d8d1c:	e28d0f41 	add	r0, sp, #260	; 0x104
  3d8d20:	e1a01006 	mov	r1, r6
  3d8d24:	e28d2f49 	add	r2, sp, #292	; 0x124
  3d8d28:	ebfffd60 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  3d8d2c:	ed9d7a49 	flds	s14, [sp, #292]
  3d8d30:	ed5f7ab2 	flds	s15, [pc, #-712]
  3d8d34:	eeb47a67 	fcmps	s14, s15
  3d8d38:	e59dc104 	ldr	ip, [sp, #260]
  3d8d3c:	eef1fa10 	fmstat
  3d8d40:	e58dc108 	str	ip, [sp, #264]
  3d8d44:	128d5f42 	addne	r5, sp, #264	; 0x108
  3d8d48:	1affff09 	bne	3d8974 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x1bc>
  3d8d4c:	eaffff3e 	b	3d8a4c <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x294>
  3d8d50:	e28d2c01 	add	r2, sp, #256	; 0x100
  3d8d54:	e28dcc01 	add	ip, sp, #256	; 0x100
  3d8d58:	e5dd3102 	ldrb	r3, [sp, #258]
  3d8d5c:	e1d2e0b2 	ldrh	lr, [r2, #2]
  3d8d60:	e7952008 	ldr	r2, [r5, r8]
  3d8d64:	e2033007 	and	r3, r3, #7	; 0x7
  3d8d68:	e1dc10b0 	ldrh	r1, [ip]
  3d8d6c:	e1a0e1ae 	lsr	lr, lr, #3
  3d8d70:	e1a00283 	lsl	r0, r3, #5
  3d8d74:	e592c00c 	ldr	ip, [r2, #12]
  3d8d78:	e08ee18e 	add	lr, lr, lr, lsl #3
  3d8d7c:	e0403103 	sub	r3, r0, r3, lsl #2
  3d8d80:	e1a010a1 	lsr	r1, r1, #1
  3d8d84:	e592202c 	ldr	r2, [r2, #44]
  3d8d88:	e08cc10e 	add	ip, ip, lr, lsl #2
  3d8d8c:	e59c0008 	ldr	r0, [ip, #8]
  3d8d90:	e7903003 	ldr	r3, [r0, r3]
  3d8d94:	e0831281 	add	r1, r3, r1, lsl #5
  3d8d98:	e5913014 	ldr	r3, [r1, #20]
  3d8d9c:	e7d23083 	ldrb	r3, [r2, r3, lsl #1]
  3d8da0:	e3130006 	tst	r3, #6	; 0x6
  3d8da4:	0affff97 	beq	3d8c08 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x450>
  3d8da8:	e28d1c01 	add	r1, sp, #256	; 0x100
  3d8dac:	e28d40f4 	add	r4, sp, #244	; 0xf4
  3d8db0:	e28da0dc 	add	sl, sp, #220	; 0xdc
  3d8db4:	e28d60e8 	add	r6, sp, #232	; 0xe8
  3d8db8:	e58d1014 	str	r1, [sp, #20]
  3d8dbc:	e1a00001 	mov	r0, r1
  3d8dc0:	e1a0200a 	mov	r2, sl
  3d8dc4:	e1a01004 	mov	r1, r4
  3d8dc8:	e1a03006 	mov	r3, r6
  3d8dcc:	ebff1c79 	bl	39ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>
  3d8dd0:	eddd7a3d 	flds	s15, [sp, #244]
  3d8dd4:	ed9d7a3a 	flds	s14, [sp, #232]
  3d8dd8:	eef47a47 	fcmps	s15, s14
  3d8ddc:	eef1fa10 	fmstat
  3d8de0:	1a000009 	bne	3d8e0c <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x654>
  3d8de4:	eddd6a3b 	flds	s13, [sp, #236]
  3d8de8:	ed9d6a3e 	flds	s12, [sp, #248]
  3d8dec:	eeb46a66 	fcmps	s12, s13
  3d8df0:	eef1fa10 	fmstat
  3d8df4:	1a000004 	bne	3d8e0c <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x654>
  3d8df8:	eddd6a3c 	flds	s13, [sp, #240]
  3d8dfc:	ed9d6a3f 	flds	s12, [sp, #252]
  3d8e00:	eeb46a66 	fcmps	s12, s13
  3d8e04:	eef1fa10 	fmstat
  3d8e08:	0affff80 	beq	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d8e0c:	eddd6a37 	flds	s13, [sp, #220]
  3d8e10:	eef47a66 	fcmps	s15, s13
  3d8e14:	eef1fa10 	fmstat
  3d8e18:	1a000015 	bne	3d8e74 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x6bc>
  3d8e1c:	ed9d6a38 	flds	s12, [sp, #224]
  3d8e20:	eddd5a3e 	flds	s11, [sp, #248]
  3d8e24:	eef45a46 	fcmps	s11, s12
  3d8e28:	eef1fa10 	fmstat
  3d8e2c:	0a000113 	beq	3d9280 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0xac8>
  3d8e30:	eeb47a66 	fcmps	s14, s13
  3d8e34:	eef1fa10 	fmstat
  3d8e38:	1a000044 	bne	3d8f50 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x798>
  3d8e3c:	eddd5a3b 	flds	s11, [sp, #236]
  3d8e40:	eef45a46 	fcmps	s11, s12
  3d8e44:	eef1fa10 	fmstat
  3d8e48:	1a000041 	bne	3d8f54 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x79c>
  3d8e4c:	ed9d5a39 	flds	s10, [sp, #228]
  3d8e50:	eddd4a3c 	flds	s9, [sp, #240]
  3d8e54:	eef44a45 	fcmps	s9, s10
  3d8e58:	eef1fa10 	fmstat
  3d8e5c:	0affff6b 	beq	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d8e60:	ea00003b 	b	3d8f54 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x79c>
  3d8e64:	e59d101c 	ldr	r1, [sp, #28]
  3d8e68:	e7913009 	ldr	r3, [r1, r9]
  3d8e6c:	e58d3100 	str	r3, [sp, #256]
  3d8e70:	eaffff62 	b	3d8c00 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x448>
  3d8e74:	ed9d6a38 	flds	s12, [sp, #224]
  3d8e78:	eaffffec 	b	3d8e30 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x678>
  3d8e7c:	e28d40f4 	add	r4, sp, #244	; 0xf4
  3d8e80:	e28d60e8 	add	r6, sp, #232	; 0xe8
  3d8e84:	e28da0dc 	add	sl, sp, #220	; 0xdc
  3d8e88:	e28d0c01 	add	r0, sp, #256	; 0x100
  3d8e8c:	e1a01004 	mov	r1, r4
  3d8e90:	e1a02006 	mov	r2, r6
  3d8e94:	e1a0300a 	mov	r3, sl
  3d8e98:	e58d0014 	str	r0, [sp, #20]
  3d8e9c:	ebff1c45 	bl	39ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>
  3d8ea0:	eaffffca 	b	3d8dd0 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x618>
  3d8ea4:	e28d5e11 	add	r5, sp, #272	; 0x110
  3d8ea8:	e1a00005 	mov	r0, r5
  3d8eac:	ebff1c01 	bl	39feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>
  3d8eb0:	e5d03000 	ldrb	r3, [r0]
  3d8eb4:	e3130006 	tst	r3, #6	; 0x6
  3d8eb8:	1afffed7 	bne	3d8a1c <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x264>
  3d8ebc:	e1a00005 	mov	r0, r5
  3d8ec0:	ebff1bfc 	bl	39feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>
  3d8ec4:	e1d930b0 	ldrh	r3, [r9]
  3d8ec8:	e1d020b0 	ldrh	r2, [r0]
  3d8ecc:	e1530322 	cmp	r3, r2, lsr #6
  3d8ed0:	159dc110 	ldrne	ip, [sp, #272]
  3d8ed4:	1afffea6 	bne	3d8974 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x1bc>
  3d8ed8:	eafffecf 	b	3d8a1c <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x264>
  3d8edc:	ee622aa8 	fmuls	s5, s5, s17
  3d8ee0:	e2842004 	add	r2, r4, #4	; 0x4
  3d8ee4:	e2843010 	add	r3, r4, #16	; 0x10
  3d8ee8:	e284c01c 	add	ip, r4, #28	; 0x1c
  3d8eec:	e58d200c 	str	r2, [sp, #12]
  3d8ef0:	e58d3010 	str	r3, [sp, #16]
  3d8ef4:	e58dc018 	str	ip, [sp, #24]
  3d8ef8:	ee482a43 	fnmacs	s5, s16, s6
  3d8efc:	eef77a00 	fconsts	s15, #112
  3d8f00:	ee736ae6 	fsubs	s13, s7, s13
  3d8f04:	ee873aa2 	fdivs	s6, s15, s5
  3d8f08:	ee666a85 	fmuls	s13, s13, s10
  3d8f0c:	ee347a47 	fsubs	s14, s8, s14
  3d8f10:	ee755ae3 	fsubs	s11, s11, s7
  3d8f14:	ee576a24 	fmscs	s13, s14, s9
  3d8f18:	ee257a80 	fmuls	s14, s11, s0
  3d8f1c:	ee366a44 	fsubs	s12, s12, s8
  3d8f20:	ee666a83 	fmuls	s13, s13, s6
  3d8f24:	ee167a02 	fmscs	s14, s12, s4
  3d8f28:	ee777ae6 	fsubs	s15, s15, s13
  3d8f2c:	ee700ae1 	fsubs	s1, s1, s3
  3d8f30:	ee477a43 	fnmacs	s15, s14, s6
  3d8f34:	eeb07a61 	fcpys	s14, s3
  3d8f38:	ee067aa0 	fmacs	s14, s13, s1
  3d8f3c:	ee711ac1 	fsubs	s3, s3, s2
  3d8f40:	eef00a47 	fcpys	s1, s14
  3d8f44:	ee470ae1 	fnmacs	s1, s15, s3
  3d8f48:	edcd0a49 	fsts	s1, [sp, #292]
  3d8f4c:	eafffedf 	b	3d8ad0 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x318>
  3d8f50:	eddd5a3b 	flds	s11, [sp, #236]
  3d8f54:	eeb47ae6 	fcmpes	s14, s13
  3d8f58:	eef1fa10 	fmstat
  3d8f5c:	deb05a47 	fcpysle	s10, s14
  3d8f60:	d1a03006 	movle	r3, r6
  3d8f64:	ca0000cb 	bgt	3d9298 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0xae0>
  3d8f68:	eef47ac5 	fcmpes	s15, s10
  3d8f6c:	ed9d5a3e 	flds	s10, [sp, #248]
  3d8f70:	e59d1020 	ldr	r1, [sp, #32]
  3d8f74:	eef1fa10 	fmstat
  3d8f78:	eef45ac6 	fcmpes	s11, s12
  3d8f7c:	d1a03004 	movle	r3, r4
  3d8f80:	edd34a00 	flds	s9, [r3]
  3d8f84:	eef1fa10 	fmstat
  3d8f88:	deb04a65 	fcpysle	s8, s11
  3d8f8c:	c28a3004 	addgt	r3, sl, #4	; 0x4
  3d8f90:	d2863004 	addle	r3, r6, #4	; 0x4
  3d8f94:	ceb04a46 	fcpysgt	s8, s12
  3d8f98:	eeb44ac5 	fcmpes	s8, s10
  3d8f9c:	eef1fa10 	fmstat
  3d8fa0:	eeb47ae6 	fcmpes	s14, s13
  3d8fa4:	52843004 	addpl	r3, r4, #4	; 0x4
  3d8fa8:	ed934a00 	flds	s8, [r3]
  3d8fac:	eef1fa10 	fmstat
  3d8fb0:	4eb07a66 	fcpysmi	s14, s13
  3d8fb4:	41a0300a 	movmi	r3, sl
  3d8fb8:	51a03006 	movpl	r3, r6
  3d8fbc:	eef47ac7 	fcmpes	s15, s14
  3d8fc0:	edd17a00 	flds	s15, [r1]
  3d8fc4:	eef1fa10 	fmstat
  3d8fc8:	eef45ac6 	fcmpes	s11, s12
  3d8fcc:	51a03004 	movpl	r3, r4
  3d8fd0:	ed937a00 	flds	s14, [r3]
  3d8fd4:	eef1fa10 	fmstat
  3d8fd8:	4ef05a46 	fcpysmi	s11, s12
  3d8fdc:	428a3004 	addmi	r3, sl, #4	; 0x4
  3d8fe0:	52863004 	addpl	r3, r6, #4	; 0x4
  3d8fe4:	eeb45ae5 	fcmpes	s10, s11
  3d8fe8:	eef1fa10 	fmstat
  3d8fec:	eef44ae7 	fcmpes	s9, s15
  3d8ff0:	52843004 	addpl	r3, r4, #4	; 0x4
  3d8ff4:	edd36a00 	flds	s13, [r3]
  3d8ff8:	eef1fa10 	fmstat
  3d8ffc:	caffff03 	bgt	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d9000:	eeb47ae7 	fcmpes	s14, s15
  3d9004:	eef1fa10 	fmstat
  3d9008:	4affff00 	bmi	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d900c:	edd17a01 	flds	s15, [r1, #4]
  3d9010:	eeb44ae7 	fcmpes	s8, s15
  3d9014:	eef1fa10 	fmstat
  3d9018:	cafffefc 	bgt	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d901c:	eef46ae7 	fcmpes	s13, s15
  3d9020:	eef1fa10 	fmstat
  3d9024:	4afffef9 	bmi	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d9028:	e59d0024 	ldr	r0, [sp, #36]
  3d902c:	e1a02004 	mov	r2, r4
  3d9030:	e59d1020 	ldr	r1, [sp, #32]
  3d9034:	eb006e0d 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d9038:	e59d0028 	ldr	r0, [sp, #40]
  3d903c:	e59d1020 	ldr	r1, [sp, #32]
  3d9040:	e1a02006 	mov	r2, r6
  3d9044:	edddca34 	flds	s25, [sp, #208]
  3d9048:	ed9dda35 	flds	s26, [sp, #212]
  3d904c:	eb006e07 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d9050:	e59d002c 	ldr	r0, [sp, #44]
  3d9054:	e59d1020 	ldr	r1, [sp, #32]
  3d9058:	e1a0200a 	mov	r2, sl
  3d905c:	eddd8a31 	flds	s17, [sp, #196]
  3d9060:	ed9d9a32 	flds	s18, [sp, #200]
  3d9064:	eb006e01 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d9068:	e59d0030 	ldr	r0, [sp, #48]
  3d906c:	e1a01006 	mov	r1, r6
  3d9070:	e1a02004 	mov	r2, r4
  3d9074:	edddba2e 	flds	s23, [sp, #184]
  3d9078:	ed9dca2f 	flds	s24, [sp, #188]
  3d907c:	eb006dfb 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d9080:	e59d0034 	ldr	r0, [sp, #52]
  3d9084:	e1a0100a 	mov	r1, sl
  3d9088:	e1a02006 	mov	r2, r6
  3d908c:	ed9dba2c 	flds	s22, [sp, #176]
  3d9090:	edddaa2b 	flds	s21, [sp, #172]
  3d9094:	edddda2d 	flds	s27, [sp, #180]
  3d9098:	eb006df4 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d909c:	e59d0038 	ldr	r0, [sp, #56]
  3d90a0:	e1a01004 	mov	r1, r4
  3d90a4:	e1a0200a 	mov	r2, sl
  3d90a8:	eddd9a28 	flds	s19, [sp, #160]
  3d90ac:	ed9daa29 	flds	s20, [sp, #164]
  3d90b0:	eb006dee 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d90b4:	ee6c7a8b 	fmuls	s15, s25, s22
  3d90b8:	eddd6a25 	flds	s13, [sp, #148]
  3d90bc:	ed9d7a26 	flds	s14, [sp, #152]
  3d90c0:	ed9d6a27 	flds	s12, [sp, #156]
  3d90c4:	ee5d7a2a 	fmscs	s15, s26, s21
  3d90c8:	eef57ac0 	fcmpezs	s15
  3d90cc:	eef1fa10 	fmstat
  3d90d0:	4afffece 	bmi	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d90d4:	ee687a8a 	fmuls	s15, s17, s20
  3d90d8:	ee597a29 	fmscs	s15, s18, s19
  3d90dc:	eef57ac0 	fcmpezs	s15
  3d90e0:	eef1fa10 	fmstat
  3d90e4:	4afffec9 	bmi	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d90e8:	ee6b7a87 	fmuls	s15, s23, s14
  3d90ec:	ee5c7a26 	fmscs	s15, s24, s13
  3d90f0:	eef57ac0 	fcmpezs	s15
  3d90f4:	eef1fa10 	fmstat
  3d90f8:	4afffec4 	bmi	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d90fc:	ee6b7a26 	fmuls	s15, s22, s13
  3d9100:	ee477a6a 	fnmacs	s15, s14, s21
  3d9104:	eef57a40 	fcmpzs	s15
  3d9108:	eef1fa10 	fmstat
  3d910c:	0afffebf 	beq	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d9110:	eef74a00 	fconsts	s9, #112
  3d9114:	eddd5a38 	flds	s11, [sp, #224]
  3d9118:	ed9d7a37 	flds	s14, [sp, #220]
  3d911c:	e59d2020 	ldr	r2, [sp, #32]
  3d9120:	ed9d2a3d 	flds	s4, [sp, #244]
  3d9124:	edd22a01 	flds	s5, [r2, #4]
  3d9128:	ed923a00 	flds	s6, [r2]
  3d912c:	eddd3a3a 	flds	s7, [sp, #232]
  3d9130:	ed9d4a3b 	flds	s8, [sp, #236]
  3d9134:	eddd8a3f 	flds	s17, [sp, #252]
  3d9138:	e59d0014 	ldr	r0, [sp, #20]
  3d913c:	ed929a02 	flds	s18, [r2, #8]
  3d9140:	ee372a42 	fsubs	s4, s14, s4
  3d9144:	ee726ae5 	fsubs	s13, s5, s11
  3d9148:	ee845aa7 	fdivs	s10, s9, s15
  3d914c:	eddd7a3e 	flds	s15, [sp, #248]
  3d9150:	ee626a26 	fmuls	s13, s4, s13
  3d9154:	ee757ae7 	fsubs	s15, s11, s15
  3d9158:	ee332a47 	fsubs	s4, s6, s14
  3d915c:	ee722ac4 	fsubs	s5, s5, s8
  3d9160:	ee526a27 	fmscs	s13, s4, s15
  3d9164:	ee337ac7 	fsubs	s14, s7, s14
  3d9168:	ee277a22 	fmuls	s14, s14, s5
  3d916c:	ee733a63 	fsubs	s7, s6, s7
  3d9170:	ee745a65 	fsubs	s11, s8, s11
  3d9174:	ee666a85 	fmuls	s13, s13, s10
  3d9178:	ee137aa5 	fmscs	s14, s7, s11
  3d917c:	ee747ae6 	fsubs	s15, s9, s13
  3d9180:	ee468aad 	fmacs	s17, s13, s27
  3d9184:	eddd6a0f 	flds	s13, [sp, #60]
  3d9188:	ee477a45 	fnmacs	s15, s14, s10
  3d918c:	ee369a89 	fadds	s18, s13, s18
  3d9190:	ee478ac6 	fnmacs	s17, s15, s12
  3d9194:	ebff1b47 	bl	39feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>
  3d9198:	ee399a68 	fsubs	s18, s18, s17
  3d919c:	e5d03000 	ldrb	r3, [r0]
  3d91a0:	e3130006 	tst	r3, #6	; 0x6
  3d91a4:	1a000046 	bne	3d92c4 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0xb0c>
  3d91a8:	eeb59ac0 	fcmpezs	s18
  3d91ac:	e59d0020 	ldr	r0, [sp, #32]
  3d91b0:	eddd7a49 	flds	s15, [sp, #292]
  3d91b4:	ed907a02 	flds	s14, [r0, #8]
  3d91b8:	eef1fa10 	fmstat
  3d91bc:	dafffe93 	ble	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d91c0:	eddd6a0f 	flds	s13, [sp, #60]
  3d91c4:	ee377a26 	fadds	s14, s14, s13
  3d91c8:	ee777a67 	fsubs	s15, s14, s15
  3d91cc:	eeb49ae7 	fcmpes	s18, s15
  3d91d0:	eef1fa10 	fmstat
  3d91d4:	4a000002 	bmi	3d91e4 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0xa2c>
  3d91d8:	eef57ac0 	fcmpezs	s15
  3d91dc:	eef1fa10 	fmstat
  3d91e0:	5afffe8a 	bpl	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d91e4:	e59d3100 	ldr	r3, [sp, #256]
  3d91e8:	edcd8a49 	fsts	s17, [sp, #292]
  3d91ec:	e3a02001 	mov	r2, #1	; 0x1
  3d91f0:	e5cb2034 	strb	r2, [fp, #52]
  3d91f4:	e58b3000 	str	r3, [fp]
  3d91f8:	eddd7a3d 	flds	s15, [sp, #244]
  3d91fc:	edcb7a01 	fsts	s15, [fp, #4]
  3d9200:	eddd7a3e 	flds	s15, [sp, #248]
  3d9204:	edcb7a02 	fsts	s15, [fp, #8]
  3d9208:	eddd7a3f 	flds	s15, [sp, #252]
  3d920c:	edcb7a03 	fsts	s15, [fp, #12]
  3d9210:	eddd7a3a 	flds	s15, [sp, #232]
  3d9214:	edcb7a04 	fsts	s15, [fp, #16]
  3d9218:	eddd7a3b 	flds	s15, [sp, #236]
  3d921c:	edcb7a05 	fsts	s15, [fp, #20]
  3d9220:	eddd7a3c 	flds	s15, [sp, #240]
  3d9224:	edcb7a06 	fsts	s15, [fp, #24]
  3d9228:	eddd7a37 	flds	s15, [sp, #220]
  3d922c:	edcb7a07 	fsts	s15, [fp, #28]
  3d9230:	eddd7a38 	flds	s15, [sp, #224]
  3d9234:	edcb7a08 	fsts	s15, [fp, #32]
  3d9238:	eddd7a39 	flds	s15, [sp, #228]
  3d923c:	edcb7a09 	fsts	s15, [fp, #36]
  3d9240:	e59d0020 	ldr	r0, [sp, #32]
  3d9244:	edd07a00 	flds	s15, [r0]
  3d9248:	edcb7a0e 	fsts	s15, [fp, #56]
  3d924c:	edd07a01 	flds	s15, [r0, #4]
  3d9250:	edcb7a0f 	fsts	s15, [fp, #60]
  3d9254:	edd07a02 	flds	s15, [r0, #8]
  3d9258:	edcb7a10 	fsts	s15, [fp, #64]
  3d925c:	eafffe6b 	b	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d9260:	e1a00005 	mov	r0, r5
  3d9264:	ebff1b13 	bl	39feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>
  3d9268:	e1d930b0 	ldrh	r3, [r9]
  3d926c:	e1d020b0 	ldrh	r2, [r0]
  3d9270:	e1530322 	cmp	r3, r2, lsr #6
  3d9274:	159dc118 	ldrne	ip, [sp, #280]
  3d9278:	1afffdbd 	bne	3d8974 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x1bc>
  3d927c:	eafffdb0 	b	3d8944 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x18c>
  3d9280:	eddd5a39 	flds	s11, [sp, #228]
  3d9284:	ed9d5a3f 	flds	s10, [sp, #252]
  3d9288:	eeb45a65 	fcmps	s10, s11
  3d928c:	eef1fa10 	fmstat
  3d9290:	0afffe5e 	beq	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d9294:	eafffee5 	b	3d8e30 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x678>
  3d9298:	e1a0300a 	mov	r3, sl
  3d929c:	eeb05a66 	fcpys	s10, s13
  3d92a0:	eaffff30 	b	3d8f68 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x7b0>
  3d92a4:	e1a00005 	mov	r0, r5
  3d92a8:	ebff1b02 	bl	39feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>
  3d92ac:	e1d930b0 	ldrh	r3, [r9]
  3d92b0:	e1d020b0 	ldrh	r2, [r0]
  3d92b4:	e1530322 	cmp	r3, r2, lsr #6
  3d92b8:	159dc108 	ldrne	ip, [sp, #264]
  3d92bc:	1afffdac 	bne	3d8974 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x1bc>
  3d92c0:	eafffe95 	b	3d8d1c <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x564>
  3d92c4:	ed9d7a0f 	flds	s14, [sp, #60]
  3d92c8:	ee676a08 	fmuls	s13, s14, s16
  3d92cc:	e59d0020 	ldr	r0, [sp, #32]
  3d92d0:	eddb7a95 	flds	s15, [fp, #596]
  3d92d4:	ed907a02 	flds	s14, [r0, #8]
  3d92d8:	eef46ac9 	fcmpes	s13, s18
  3d92dc:	eef1fa10 	fmstat
  3d92e0:	dafffe4a 	ble	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d92e4:	eddd6a0f 	flds	s13, [sp, #60]
  3d92e8:	ee377a26 	fadds	s14, s14, s13
  3d92ec:	ee777a67 	fsubs	s15, s14, s15
  3d92f0:	eeb49ae7 	fcmpes	s18, s15
  3d92f4:	eef1fa10 	fmstat
  3d92f8:	ca000002 	bgt	3d9308 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0xb50>
  3d92fc:	eef57ac0 	fcmpezs	s15
  3d9300:	eef1fa10 	fmstat
  3d9304:	5afffe41 	bpl	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>
  3d9308:	edcb8a95 	fsts	s17, [fp, #596]
  3d930c:	e1a0100a 	mov	r1, sl
  3d9310:	e59d0040 	ldr	r0, [sp, #64]
  3d9314:	e1a02006 	mov	r2, r6
  3d9318:	eb006d54 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d931c:	e1a01004 	mov	r1, r4
  3d9320:	e59d0044 	ldr	r0, [sp, #68]
  3d9324:	e1a02006 	mov	r2, r6
  3d9328:	e28d4070 	add	r4, sp, #112	; 0x70
  3d932c:	eb006d4f 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3d9330:	e59d1040 	ldr	r1, [sp, #64]
  3d9334:	e1a00004 	mov	r0, r4
  3d9338:	e59d2044 	ldr	r2, [sp, #68]
  3d933c:	eb006d05 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3d9340:	e1a00004 	mov	r0, r4
  3d9344:	eb006d23 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d9348:	edd06a00 	flds	s13, [r0]
  3d934c:	ed907a01 	flds	s14, [r0, #4]
  3d9350:	edd07a02 	flds	s15, [r0, #8]
  3d9354:	eef16a66 	fnegs	s13, s13
  3d9358:	eeb17a47 	fnegs	s14, s14
  3d935c:	edcb6a96 	fsts	s13, [fp, #600]
  3d9360:	eef17a67 	fnegs	s15, s15
  3d9364:	ed8b7a97 	fsts	s14, [fp, #604]
  3d9368:	edcb7a98 	fsts	s15, [fp, #608]
  3d936c:	eafffe27 	b	3d8c10 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi+0x458>

/* _ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_
 * CollisionMesh::intersectRayTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, unsigned int, float&, glitch::core::vector3d<float>&, glitch::core::vector3d<float>*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28728
 * Address: 0x003e470c  Size: 0x274
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28728
 * Status: analysis listing
 */

003e470c <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_>:
  3e470c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  3e4710:	eddf7a98 	flds	s15, [pc, #608]
  3e4714:	ed2d8b02 	vstmdb	sp!, {d8}
  3e4718:	e0833083 	add	r3, r3, r3, lsl #1
  3e471c:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  3e4720:	edcd7a0f 	fsts	s15, [sp, #60]
  3e4724:	e590c018 	ldr	ip, [r0, #24]
  3e4728:	e1a04002 	mov	r4, r2
  3e472c:	edcd7a13 	fsts	s15, [sp, #76]
  3e4730:	edd23a00 	flds	s7, [r2]
  3e4734:	e08c2103 	add	r2, ip, r3, lsl #2
  3e4738:	edcd7a14 	fsts	s15, [sp, #80]
  3e473c:	edcd7a15 	fsts	s15, [sp, #84]
  3e4740:	ed947a02 	flds	s14, [r4, #8]
  3e4744:	edcd7a10 	fsts	s15, [sp, #64]
  3e4748:	edd42a01 	flds	s5, [r4, #4]
  3e474c:	edcd7a11 	fsts	s15, [sp, #68]
  3e4750:	edcd7a12 	fsts	s15, [sp, #72]
  3e4754:	edcd7a0d 	fsts	s15, [sp, #52]
  3e4758:	edcd7a0e 	fsts	s15, [sp, #56]
  3e475c:	e79cc103 	ldr	ip, [ip, r3, lsl #2]
  3e4760:	e1a05001 	mov	r5, r1
  3e4764:	e5926008 	ldr	r6, [r2, #8]
  3e4768:	e590300c 	ldr	r3, [r0, #12]
  3e476c:	e08cc08c 	add	ip, ip, ip, lsl #1
  3e4770:	e5921004 	ldr	r1, [r2, #4]
  3e4774:	e0866086 	add	r6, r6, r6, lsl #1
  3e4778:	e59d7084 	ldr	r7, [sp, #132]
  3e477c:	e083010c 	add	r0, r3, ip, lsl #2
  3e4780:	ed905a02 	flds	s10, [r0, #8]
  3e4784:	e0832106 	add	r2, r3, r6, lsl #2
  3e4788:	edd25a02 	flds	s11, [r2, #8]
  3e478c:	ee755ac5 	fsubs	s11, s11, s10
  3e4790:	edd27a00 	flds	s15, [r2]
  3e4794:	edd04a00 	flds	s9, [r0]
  3e4798:	ed904a01 	flds	s8, [r0, #4]
  3e479c:	ed926a01 	flds	s12, [r2, #4]
  3e47a0:	e0811081 	add	r1, r1, r1, lsl #1
  3e47a4:	e59d6088 	ldr	r6, [sp, #136]
  3e47a8:	e0832101 	add	r2, r3, r1, lsl #2
  3e47ac:	ed923a01 	flds	s6, [r2, #4]
  3e47b0:	edd21a00 	flds	s3, [r2]
  3e47b4:	ed922a02 	flds	s4, [r2, #8]
  3e47b8:	ee656aa3 	fmuls	s13, s11, s7
  3e47bc:	edcd5a12 	fsts	s11, [sp, #72]
  3e47c0:	ee366a44 	fsubs	s12, s12, s8
  3e47c4:	ee777ae4 	fsubs	s15, s15, s9
  3e47c8:	ed8d6a11 	fsts	s12, [sp, #68]
  3e47cc:	ee576a87 	fmscs	s13, s15, s14
  3e47d0:	edcd7a10 	fsts	s15, [sp, #64]
  3e47d4:	ee267a07 	fmuls	s14, s12, s14
  3e47d8:	ee333a44 	fsubs	s6, s6, s8
  3e47dc:	ee157aa2 	fmscs	s14, s11, s5
  3e47e0:	ed8d3a14 	fsts	s6, [sp, #80]
  3e47e4:	ee677aa2 	fmuls	s15, s15, s5
  3e47e8:	ee238a26 	fmuls	s16, s6, s13
  3e47ec:	ee715ae4 	fsubs	s11, s3, s9
  3e47f0:	ee567a23 	fmscs	s15, s12, s7
  3e47f4:	edcd5a13 	fsts	s11, [sp, #76]
  3e47f8:	ee058a87 	fmacs	s16, s11, s14
  3e47fc:	ee326a45 	fsubs	s12, s4, s10
  3e4800:	ee068a27 	fmacs	s16, s12, s15
  3e4804:	ed8d6a15 	fsts	s12, [sp, #84]
  3e4808:	ed9f6a5b 	flds	s12, [pc, #364]
  3e480c:	eeb48ac6 	fcmpes	s16, s12
  3e4810:	eef1fa10 	fmstat
  3e4814:	ca000003 	bgt	3e4828 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_+0x11c>
  3e4818:	e3a00000 	mov	r0, #0	; 0x0
  3e481c:	e28dd05c 	add	sp, sp, #92	; 0x5c
  3e4820:	ecbd8b02 	vldmia	sp!, {d8}
  3e4824:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  3e4828:	ed956a01 	flds	s12, [r5, #4]
  3e482c:	ee364a44 	fsubs	s8, s12, s8
  3e4830:	edd55a00 	flds	s11, [r5]
  3e4834:	ed956a02 	flds	s12, [r5, #8]
  3e4838:	ee668a84 	fmuls	s17, s13, s8
  3e483c:	ee754ae4 	fsubs	s9, s11, s9
  3e4840:	ee478a24 	fmacs	s17, s14, s9
  3e4844:	ee365a45 	fsubs	s10, s12, s10
  3e4848:	ee478a85 	fmacs	s17, s15, s10
  3e484c:	eef58ac0 	fcmpezs	s17
  3e4850:	eef1fa10 	fmstat
  3e4854:	4affffef 	bmi	3e4818 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_+0x10c>
  3e4858:	eeb48ae8 	fcmpes	s16, s17
  3e485c:	eef1fa10 	fmstat
  3e4860:	4affffec 	bmi	3e4818 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_+0x10c>
  3e4864:	e28d804c 	add	r8, sp, #76	; 0x4c
  3e4868:	e28d0028 	add	r0, sp, #40	; 0x28
  3e486c:	e28d1034 	add	r1, sp, #52	; 0x34
  3e4870:	e1a02008 	mov	r2, r8
  3e4874:	ed8d5a0f 	fsts	s10, [sp, #60]
  3e4878:	edcd4a0d 	fsts	s9, [sp, #52]
  3e487c:	ed8d4a0e 	fsts	s8, [sp, #56]
  3e4880:	eb003fb4 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3e4884:	ed9d6a0b 	flds	s12, [sp, #44]
  3e4888:	edd47a01 	flds	s15, [r4, #4]
  3e488c:	ee667a27 	fmuls	s15, s12, s15
  3e4890:	eddd6a0a 	flds	s13, [sp, #40]
  3e4894:	ed945a00 	flds	s10, [r4]
  3e4898:	ed9d7a0c 	flds	s14, [sp, #48]
  3e489c:	edd45a02 	flds	s11, [r4, #8]
  3e48a0:	ee467a85 	fmacs	s15, s13, s10
  3e48a4:	ee477a25 	fmacs	s15, s14, s11
  3e48a8:	eef57ac0 	fcmpezs	s15
  3e48ac:	eef1fa10 	fmstat
  3e48b0:	4affffd8 	bmi	3e4818 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_+0x10c>
  3e48b4:	ee787aa7 	fadds	s15, s17, s15
  3e48b8:	eef47ac8 	fcmpes	s15, s16
  3e48bc:	eef1fa10 	fmstat
  3e48c0:	caffffd4 	bgt	3e4818 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_+0x10c>
  3e48c4:	eddd7a11 	flds	s15, [sp, #68]
  3e48c8:	ee667a27 	fmuls	s15, s12, s15
  3e48cc:	ed9d6a10 	flds	s12, [sp, #64]
  3e48d0:	e28da01c 	add	sl, sp, #28	; 0x1c
  3e48d4:	e59d3080 	ldr	r3, [sp, #128]
  3e48d8:	e1a01004 	mov	r1, r4
  3e48dc:	e1a0000a 	mov	r0, sl
  3e48e0:	ee467a86 	fmacs	s15, s13, s12
  3e48e4:	ed9d6a12 	flds	s12, [sp, #72]
  3e48e8:	eef76a00 	fconsts	s13, #112
  3e48ec:	eec66a88 	fdivs	s13, s13, s16
  3e48f0:	ee477a06 	fmacs	s15, s14, s12
  3e48f4:	ee667aa7 	fmuls	s15, s13, s15
  3e48f8:	ee172a90 	fmrs	r2, s15
  3e48fc:	edc37a00 	fsts	s15, [r3]
  3e4900:	eb003fcd 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3e4904:	e28d0010 	add	r0, sp, #16	; 0x10
  3e4908:	e1a01005 	mov	r1, r5
  3e490c:	e1a0200a 	mov	r2, sl
  3e4910:	eb003fa0 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3e4914:	eddd7a04 	flds	s15, [sp, #16]
  3e4918:	e3560000 	cmp	r6, #0	; 0x0
  3e491c:	edc77a00 	fsts	s15, [r7]
  3e4920:	eddd7a05 	flds	s15, [sp, #20]
  3e4924:	edc77a01 	fsts	s15, [r7, #4]
  3e4928:	eddd7a06 	flds	s15, [sp, #24]
  3e492c:	03a00001 	moveq	r0, #1	; 0x1
  3e4930:	edc77a02 	fsts	s15, [r7, #8]
  3e4934:	0affffb8 	beq	3e481c <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_+0x110>
  3e4938:	e28d4004 	add	r4, sp, #4	; 0x4
  3e493c:	e1a01008 	mov	r1, r8
  3e4940:	e28d2040 	add	r2, sp, #64	; 0x40
  3e4944:	e1a00004 	mov	r0, r4
  3e4948:	eb003f82 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3e494c:	e1a00004 	mov	r0, r4
  3e4950:	eb003fa0 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3e4954:	e1a03000 	mov	r3, r0
  3e4958:	e3a00001 	mov	r0, #1	; 0x1
  3e495c:	edd37a00 	flds	s15, [r3]
  3e4960:	edc67a00 	fsts	s15, [r6]
  3e4964:	edd37a01 	flds	s15, [r3, #4]
  3e4968:	edc67a01 	fsts	s15, [r6, #4]
  3e496c:	edd37a02 	flds	s15, [r3, #8]
  3e4970:	edc67a02 	fsts	s15, [r6, #8]
  3e4974:	eaffffa8 	b	3e481c <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_PS3_+0x110>
  3e4978:	00000000 	.word	0x00000000
  3e497c:	358637bd 	.word	0x358637bd

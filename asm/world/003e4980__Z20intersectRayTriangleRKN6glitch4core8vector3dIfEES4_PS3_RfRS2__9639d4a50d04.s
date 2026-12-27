/* _Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_
 * intersectRayTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const*, float&, glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34788
 * Address: 0x003e4980  Size: 0x1bc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:intersectRayTriangle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34788
 * Status: analysis listing
 */

003e4980 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_>:
  3e4980:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  3e4984:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  3e4988:	e282c018 	add	ip, r2, #24	; 0x18
  3e498c:	ed926a02 	flds	s12, [r2, #8]
  3e4990:	ed9caa02 	flds	s20, [ip, #8]
  3e4994:	ee3aaa46 	fsubs	s20, s20, s12
  3e4998:	edd13a00 	flds	s7, [r1]
  3e499c:	edd25a00 	flds	s11, [r2]
  3e49a0:	ed925a01 	flds	s10, [r2, #4]
  3e49a4:	edd29a06 	flds	s19, [r2, #24]
  3e49a8:	ed9c9a01 	flds	s18, [ip, #4]
  3e49ac:	ed917a02 	flds	s14, [r1, #8]
  3e49b0:	e1a04001 	mov	r4, r1
  3e49b4:	e282100c 	add	r1, r2, #12	; 0xc
  3e49b8:	ed913a01 	flds	s6, [r1, #4]
  3e49bc:	edd47a01 	flds	s15, [r4, #4]
  3e49c0:	ed924a03 	flds	s8, [r2, #12]
  3e49c4:	edd14a02 	flds	s9, [r1, #8]
  3e49c8:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  3e49cc:	e1a05000 	mov	r5, r0
  3e49d0:	e59d6078 	ldr	r6, [sp, #120]
  3e49d4:	ee6a6a23 	fmuls	s13, s20, s7
  3e49d8:	ee799ae5 	fsubs	s19, s19, s11
  3e49dc:	ee399a45 	fsubs	s18, s18, s10
  3e49e0:	ee596a87 	fmscs	s13, s19, s14
  3e49e4:	ee297a07 	fmuls	s14, s18, s14
  3e49e8:	ee333a45 	fsubs	s6, s6, s10
  3e49ec:	ee1a7a27 	fmscs	s14, s20, s15
  3e49f0:	ed8d3a10 	fsts	s6, [sp, #64]
  3e49f4:	ee697aa7 	fmuls	s15, s19, s15
  3e49f8:	ee238a26 	fmuls	s16, s6, s13
  3e49fc:	ee344a65 	fsubs	s8, s8, s11
  3e4a00:	ee597a23 	fmscs	s15, s18, s7
  3e4a04:	ed8d4a0f 	fsts	s8, [sp, #60]
  3e4a08:	ee048a07 	fmacs	s16, s8, s14
  3e4a0c:	ee744ac6 	fsubs	s9, s9, s12
  3e4a10:	ee048aa7 	fmacs	s16, s9, s15
  3e4a14:	edcd4a11 	fsts	s9, [sp, #68]
  3e4a18:	eddf4a46 	flds	s9, [pc, #280]
  3e4a1c:	eeb48ae4 	fcmpes	s16, s9
  3e4a20:	eef1fa10 	fmstat
  3e4a24:	ca000003 	bgt	3e4a38 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0xb8>
  3e4a28:	e3a00000 	mov	r0, #0	; 0x0
  3e4a2c:	e28dd04c 	add	sp, sp, #76	; 0x4c
  3e4a30:	ecbd8b06 	vldmia	sp!, {d8-d10}
  3e4a34:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  3e4a38:	edd04a01 	flds	s9, [r0, #4]
  3e4a3c:	ee345ac5 	fsubs	s10, s9, s10
  3e4a40:	ed904a00 	flds	s8, [r0]
  3e4a44:	edd04a02 	flds	s9, [r0, #8]
  3e4a48:	ee668a85 	fmuls	s17, s13, s10
  3e4a4c:	ee745a65 	fsubs	s11, s8, s11
  3e4a50:	ee478a25 	fmacs	s17, s14, s11
  3e4a54:	ee346ac6 	fsubs	s12, s9, s12
  3e4a58:	ee478a86 	fmacs	s17, s15, s12
  3e4a5c:	eef58ac0 	fcmpezs	s17
  3e4a60:	eef1fa10 	fmstat
  3e4a64:	4affffef 	bmi	3e4a28 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0xa8>
  3e4a68:	eeb48ae8 	fcmpes	s16, s17
  3e4a6c:	eef1fa10 	fmstat
  3e4a70:	4affffec 	bmi	3e4a28 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0xa8>
  3e4a74:	e28d0024 	add	r0, sp, #36	; 0x24
  3e4a78:	e28d1030 	add	r1, sp, #48	; 0x30
  3e4a7c:	e28d203c 	add	r2, sp, #60	; 0x3c
  3e4a80:	edcd5a0c 	fsts	s11, [sp, #48]
  3e4a84:	ed8d5a0d 	fsts	s10, [sp, #52]
  3e4a88:	ed8d6a0e 	fsts	s12, [sp, #56]
  3e4a8c:	e58d3004 	str	r3, [sp, #4]
  3e4a90:	eb003f30 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3e4a94:	ed9d6a0a 	flds	s12, [sp, #40]
  3e4a98:	edd47a01 	flds	s15, [r4, #4]
  3e4a9c:	ee667a27 	fmuls	s15, s12, s15
  3e4aa0:	eddd6a09 	flds	s13, [sp, #36]
  3e4aa4:	ed945a00 	flds	s10, [r4]
  3e4aa8:	ed9d7a0b 	flds	s14, [sp, #44]
  3e4aac:	edd45a02 	flds	s11, [r4, #8]
  3e4ab0:	e59d3004 	ldr	r3, [sp, #4]
  3e4ab4:	ee467a85 	fmacs	s15, s13, s10
  3e4ab8:	ee477a25 	fmacs	s15, s14, s11
  3e4abc:	eef57ac0 	fcmpezs	s15
  3e4ac0:	eef1fa10 	fmstat
  3e4ac4:	4affffd7 	bmi	3e4a28 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0xa8>
  3e4ac8:	ee787aa7 	fadds	s15, s17, s15
  3e4acc:	eef47ac8 	fcmpes	s15, s16
  3e4ad0:	eef1fa10 	fmstat
  3e4ad4:	caffffd3 	bgt	3e4a28 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0xa8>
  3e4ad8:	ee667a09 	fmuls	s15, s12, s18
  3e4adc:	e28d7018 	add	r7, sp, #24	; 0x18
  3e4ae0:	e1a01004 	mov	r1, r4
  3e4ae4:	e1a00007 	mov	r0, r7
  3e4ae8:	ee467aa9 	fmacs	s15, s13, s19
  3e4aec:	eef76a00 	fconsts	s13, #112
  3e4af0:	eec66a88 	fdivs	s13, s13, s16
  3e4af4:	ee477a0a 	fmacs	s15, s14, s20
  3e4af8:	ee667aa7 	fmuls	s15, s13, s15
  3e4afc:	ee172a90 	fmrs	r2, s15
  3e4b00:	edc37a00 	fsts	s15, [r3]
  3e4b04:	eb003f4c 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3e4b08:	e28d000c 	add	r0, sp, #12	; 0xc
  3e4b0c:	e1a01005 	mov	r1, r5
  3e4b10:	e1a02007 	mov	r2, r7
  3e4b14:	eb003f1f 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3e4b18:	eddd7a03 	flds	s15, [sp, #12]
  3e4b1c:	edc67a00 	fsts	s15, [r6]
  3e4b20:	e3a00001 	mov	r0, #1	; 0x1
  3e4b24:	eddd7a04 	flds	s15, [sp, #16]
  3e4b28:	edc67a01 	fsts	s15, [r6, #4]
  3e4b2c:	eddd7a05 	flds	s15, [sp, #20]
  3e4b30:	edc67a02 	fsts	s15, [r6, #8]
  3e4b34:	eaffffbc 	b	3e4a2c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0xac>
  3e4b38:	358637bd 	.word	0x358637bd

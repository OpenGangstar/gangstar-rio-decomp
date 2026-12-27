/* _ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb
 * PhysicAttributes::GetHeightForTriangleUID(int, TriangleUID, PhysicInfo*, glitch::core::vector3d<float> const&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34577
 * Address: 0x003d7748  Size: 0x5f4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 34577
 * Status: analysis listing
 */

003d7748 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb>:
  3d7748:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d774c:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  3d7750:	e1a07002 	mov	r7, r2
  3d7754:	e24dd0b4 	sub	sp, sp, #180	; 0xb4
  3d7758:	e59f25cc 	ldr	r2, [pc, #1484]	; 3d7d2c <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x5e4>
  3d775c:	e1a04003 	mov	r4, r3
  3d7760:	e58d0038 	str	r0, [sp, #56]
  3d7764:	e08f2002 	add	r2, pc, r2
  3d7768:	e58d1034 	str	r1, [sp, #52]
  3d776c:	e597c000 	ldr	ip, [r7]
  3d7770:	e59db0f8 	ldr	fp, [sp, #248]
  3d7774:	e37c0001 	cmn	ip, #1	; 0x1
  3d7778:	e58d2018 	str	r2, [sp, #24]
  3d777c:	e5dd50fc 	ldrb	r5, [sp, #252]
  3d7780:	0a00004e 	beq	3d78c0 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x178>
  3d7784:	e59f85a4 	ldr	r8, [pc, #1444]	; 3d7d30 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x5e8>
  3d7788:	e1a00002 	mov	r0, r2
  3d778c:	e58d801c 	str	r8, [sp, #28]
  3d7790:	e1d760b2 	ldrh	r6, [r7, #2]
  3d7794:	e7903008 	ldr	r3, [r0, r8]
  3d7798:	e5d72002 	ldrb	r2, [r7, #2]
  3d779c:	e1a061a6 	lsr	r6, r6, #3
  3d77a0:	e1d710b0 	ldrh	r1, [r7]
  3d77a4:	e593a00c 	ldr	sl, [r3, #12]
  3d77a8:	e2022007 	and	r2, r2, #7	; 0x7
  3d77ac:	e0866186 	add	r6, r6, r6, lsl #3
  3d77b0:	e59f057c 	ldr	r0, [pc, #1404]	; 3d7d34 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x5ec>
  3d77b4:	e1a08282 	lsl	r8, r2, #5
  3d77b8:	e1a010a1 	lsr	r1, r1, #1
  3d77bc:	e08a6106 	add	r6, sl, r6, lsl #2
  3d77c0:	e593302c 	ldr	r3, [r3, #44]
  3d77c4:	e0482102 	sub	r2, r8, r2, lsl #2
  3d77c8:	e59d8018 	ldr	r8, [sp, #24]
  3d77cc:	e5966008 	ldr	r6, [r6, #8]
  3d77d0:	e7980000 	ldr	r0, [r8, r0]
  3d77d4:	e7962002 	ldr	r2, [r6, r2]
  3d77d8:	e0822281 	add	r2, r2, r1, lsl #5
  3d77dc:	e1d000b0 	ldrh	r0, [r0]
  3d77e0:	e5922014 	ldr	r2, [r2, #20]
  3d77e4:	e1a02082 	lsl	r2, r2, #1
  3d77e8:	e19330b2 	ldrh	r3, [r3, r2]
  3d77ec:	e1500323 	cmp	r0, r3, lsr #6
  3d77f0:	0a000034 	beq	3d78c8 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x180>
  3d77f4:	e1a01004 	mov	r1, r4
  3d77f8:	e284301c 	add	r3, r4, #28	; 0x1c
  3d77fc:	e1a00004 	mov	r0, r4
  3d7800:	e2842010 	add	r2, r4, #16	; 0x10
  3d7804:	e481c004 	str	ip, [r1], #4
  3d7808:	e28d6040 	add	r6, sp, #64	; 0x40
  3d780c:	ebff21e9 	bl	39ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>
  3d7810:	edd46a04 	flds	s13, [r4, #16]
  3d7814:	edd43a01 	flds	s7, [r4, #4]
  3d7818:	ed944a07 	flds	s8, [r4, #28]
  3d781c:	ee344a66 	fsubs	s8, s8, s13
  3d7820:	ed947a05 	flds	s14, [r4, #20]
  3d7824:	edd47a06 	flds	s15, [r4, #24]
  3d7828:	edd45a08 	flds	s11, [r4, #32]
  3d782c:	ed946a09 	flds	s12, [r4, #36]
  3d7830:	edd44a03 	flds	s9, [r4, #12]
  3d7834:	ed945a02 	flds	s10, [r4, #8]
  3d7838:	e28d1058 	add	r1, sp, #88	; 0x58
  3d783c:	e28d204c 	add	r2, sp, #76	; 0x4c
  3d7840:	e1a00006 	mov	r0, r6
  3d7844:	ee736ae6 	fsubs	s13, s7, s13
  3d7848:	ed8d4a16 	fsts	s8, [sp, #88]
  3d784c:	ee355a47 	fsubs	s10, s10, s14
  3d7850:	edcd6a13 	fsts	s13, [sp, #76]
  3d7854:	ee357ac7 	fsubs	s14, s11, s14
  3d7858:	ed8d5a14 	fsts	s10, [sp, #80]
  3d785c:	ee746ae7 	fsubs	s13, s9, s15
  3d7860:	ed8d7a17 	fsts	s14, [sp, #92]
  3d7864:	ee767a67 	fsubs	s15, s12, s15
  3d7868:	edcd6a15 	fsts	s13, [sp, #84]
  3d786c:	edcd7a18 	fsts	s15, [sp, #96]
  3d7870:	eb0073b8 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3d7874:	e1a00006 	mov	r0, r6
  3d7878:	eb0073d6 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3d787c:	e59d1034 	ldr	r1, [sp, #52]
  3d7880:	e1a0200b 	mov	r2, fp
  3d7884:	e1a03005 	mov	r3, r5
  3d7888:	e1a0c000 	mov	ip, r0
  3d788c:	e59d0038 	ldr	r0, [sp, #56]
  3d7890:	eddc7a00 	flds	s15, [ip]
  3d7894:	edc47a0a 	fsts	s15, [r4, #40]
  3d7898:	eddc7a01 	flds	s15, [ip, #4]
  3d789c:	edc47a0b 	fsts	s15, [r4, #44]
  3d78a0:	eddc7a02 	flds	s15, [ip, #8]
  3d78a4:	e3a0c001 	mov	ip, #1	; 0x1
  3d78a8:	edc47a0c 	fsts	s15, [r4, #48]
  3d78ac:	e5c4c034 	strb	ip, [r4, #52]
  3d78b0:	e3a0c000 	mov	ip, #0	; 0x0
  3d78b4:	e58dc000 	str	ip, [sp]
  3d78b8:	eb00011f 	bl	3d7d3c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb>
  3d78bc:	ea00008f 	b	3d7b00 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x3b8>
  3d78c0:	e59f3468 	ldr	r3, [pc, #1128]	; 3d7d30 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x5e8>
  3d78c4:	e58d301c 	str	r3, [sp, #28]
  3d78c8:	e59d0018 	ldr	r0, [sp, #24]
  3d78cc:	e59dc01c 	ldr	ip, [sp, #28]
  3d78d0:	e5943000 	ldr	r3, [r4]
  3d78d4:	e790600c 	ldr	r6, [r0, ip]
  3d78d8:	e7ee20d3 	ubfx	r2, r3, #1, #15
  3d78dc:	e1a009a3 	lsr	r0, r3, #19
  3d78e0:	e5873000 	str	r3, [r7]
  3d78e4:	e5d73002 	ldrb	r3, [r7, #2]
  3d78e8:	e1a02282 	lsl	r2, r2, #5
  3d78ec:	e0800180 	add	r0, r0, r0, lsl #3
  3d78f0:	e596100c 	ldr	r1, [r6, #12]
  3d78f4:	e2033007 	and	r3, r3, #7	; 0x7
  3d78f8:	e0811100 	add	r1, r1, r0, lsl #2
  3d78fc:	e1a0c283 	lsl	ip, r3, #5
  3d7900:	e5911008 	ldr	r1, [r1, #8]
  3d7904:	e04c3103 	sub	r3, ip, r3, lsl #2
  3d7908:	e7911003 	ldr	r1, [r1, r3]
  3d790c:	e0813002 	add	r3, r1, r2
  3d7910:	e1d331bc 	ldrh	r3, [r3, #28]
  3d7914:	e3530000 	cmp	r3, #0	; 0x0
  3d7918:	0a0000c3 	beq	3d7c2c <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x4e4>
  3d791c:	e2848004 	add	r8, r4, #4	; 0x4
  3d7920:	e59f040c 	ldr	r0, [pc, #1036]	; 3d7d34 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x5ec>
  3d7924:	e58d8030 	str	r8, [sp, #48]
  3d7928:	e2848038 	add	r8, r4, #56	; 0x38
  3d792c:	e58d8028 	str	r8, [sp, #40]
  3d7930:	e3a05000 	mov	r5, #0	; 0x0
  3d7934:	e59d8018 	ldr	r8, [sp, #24]
  3d7938:	e284c010 	add	ip, r4, #16	; 0x10
  3d793c:	e58dc02c 	str	ip, [sp, #44]
  3d7940:	e284c01c 	add	ip, r4, #28	; 0x1c
  3d7944:	e58dc03c 	str	ip, [sp, #60]
  3d7948:	e243c001 	sub	ip, r3, #1	; 0x1
  3d794c:	e7980000 	ldr	r0, [r8, r0]
  3d7950:	e58dc024 	str	ip, [sp, #36]
  3d7954:	e58d0020 	str	r0, [sp, #32]
  3d7958:	e3530000 	cmp	r3, #0	; 0x0
  3d795c:	0a000006 	beq	3d797c <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x234>
  3d7960:	e0812002 	add	r2, r1, r2
  3d7964:	e59d001c 	ldr	r0, [sp, #28]
  3d7968:	e59d1018 	ldr	r1, [sp, #24]
  3d796c:	e5922018 	ldr	r2, [r2, #24]
  3d7970:	e7913000 	ldr	r3, [r1, r0]
  3d7974:	e5933020 	ldr	r3, [r3, #32]
  3d7978:	e0833102 	add	r3, r3, r2, lsl #2
  3d797c:	e7933105 	ldr	r3, [r3, r5, lsl #2]
  3d7980:	e1a0c9a3 	lsr	ip, r3, #19
  3d7984:	e5843000 	str	r3, [r4]
  3d7988:	e5d43002 	ldrb	r3, [r4, #2]
  3d798c:	e596200c 	ldr	r2, [r6, #12]
  3d7990:	e08cc18c 	add	ip, ip, ip, lsl #3
  3d7994:	e2033007 	and	r3, r3, #7	; 0x7
  3d7998:	e59d0020 	ldr	r0, [sp, #32]
  3d799c:	e082c10c 	add	ip, r2, ip, lsl #2
  3d79a0:	e1d490b0 	ldrh	r9, [r4]
  3d79a4:	e1a08283 	lsl	r8, r3, #5
  3d79a8:	e596102c 	ldr	r1, [r6, #44]
  3d79ac:	e1d020b0 	ldrh	r2, [r0]
  3d79b0:	e59c0008 	ldr	r0, [ip, #8]
  3d79b4:	e0483103 	sub	r3, r8, r3, lsl #2
  3d79b8:	e1a090a9 	lsr	r9, r9, #1
  3d79bc:	e7903003 	ldr	r3, [r0, r3]
  3d79c0:	e0839289 	add	r9, r3, r9, lsl #5
  3d79c4:	e5993014 	ldr	r3, [r9, #20]
  3d79c8:	e1a03083 	lsl	r3, r3, #1
  3d79cc:	e19130b3 	ldrh	r3, [r1, r3]
  3d79d0:	e1520323 	cmp	r2, r3, lsr #6
  3d79d4:	0a000063 	beq	3d7b68 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x420>
  3d79d8:	e1d9e0bc 	ldrh	lr, [r9, #12]
  3d79dc:	e289900c 	add	r9, r9, #12	; 0xc
  3d79e0:	e59ca014 	ldr	sl, [ip, #20]
  3d79e4:	e1a0100b 	mov	r1, fp
  3d79e8:	e59d0028 	ldr	r0, [sp, #40]
  3d79ec:	e08ee08e 	add	lr, lr, lr, lsl #1
  3d79f0:	e59d2030 	ldr	r2, [sp, #48]
  3d79f4:	e59d302c 	ldr	r3, [sp, #44]
  3d79f8:	e1a0e08e 	lsl	lr, lr, #1
  3d79fc:	e08a800e 	add	r8, sl, lr
  3d7a00:	e19aa0fe 	ldrsh	sl, [sl, lr]
  3d7a04:	e1d8e0f2 	ldrsh	lr, [r8, #2]
  3d7a08:	e1d880f4 	ldrsh	r8, [r8, #4]
  3d7a0c:	ee078a90 	fmsr	s15, r8
  3d7a10:	e1a0a10a 	lsl	sl, sl, #2
  3d7a14:	eef87ae7 	fsitos	s15, s15
  3d7a18:	ee0aaa90 	fmsr	s21, sl
  3d7a1c:	e1a0e10e 	lsl	lr, lr, #2
  3d7a20:	ee0aea10 	fmsr	s20, lr
  3d7a24:	eef8aaea 	fsitos	s21, s21
  3d7a28:	edc47a03 	fsts	s15, [r4, #12]
  3d7a2c:	eeb8aaca 	fsitos	s20, s20
  3d7a30:	edc4aa01 	fsts	s21, [r4, #4]
  3d7a34:	ed84aa02 	fsts	s20, [r4, #8]
  3d7a38:	e1d9e0b2 	ldrh	lr, [r9, #2]
  3d7a3c:	e59ca014 	ldr	sl, [ip, #20]
  3d7a40:	e08ee08e 	add	lr, lr, lr, lsl #1
  3d7a44:	e1a0e08e 	lsl	lr, lr, #1
  3d7a48:	e08a800e 	add	r8, sl, lr
  3d7a4c:	e19aa0fe 	ldrsh	sl, [sl, lr]
  3d7a50:	e1d8e0f2 	ldrsh	lr, [r8, #2]
  3d7a54:	e1d880f4 	ldrsh	r8, [r8, #4]
  3d7a58:	ee078a90 	fmsr	s15, r8
  3d7a5c:	e1a0a10a 	lsl	sl, sl, #2
  3d7a60:	eef87ae7 	fsitos	s15, s15
  3d7a64:	e1a0e10e 	lsl	lr, lr, #2
  3d7a68:	ee08aa90 	fmsr	s17, sl
  3d7a6c:	ee08ea10 	fmsr	s16, lr
  3d7a70:	eef88ae8 	fsitos	s17, s17
  3d7a74:	edc47a06 	fsts	s15, [r4, #24]
  3d7a78:	eeb88ac8 	fsitos	s16, s16
  3d7a7c:	edc48a04 	fsts	s17, [r4, #16]
  3d7a80:	ed848a05 	fsts	s16, [r4, #20]
  3d7a84:	e1d9e0b4 	ldrh	lr, [r9, #4]
  3d7a88:	e59cc014 	ldr	ip, [ip, #20]
  3d7a8c:	e08ee08e 	add	lr, lr, lr, lsl #1
  3d7a90:	e1a0e08e 	lsl	lr, lr, #1
  3d7a94:	e08c800e 	add	r8, ip, lr
  3d7a98:	e19ce0fe 	ldrsh	lr, [ip, lr]
  3d7a9c:	e1d8c0f2 	ldrsh	ip, [r8, #2]
  3d7aa0:	e1d880f4 	ldrsh	r8, [r8, #4]
  3d7aa4:	ee078a90 	fmsr	s15, r8
  3d7aa8:	e1a0e10e 	lsl	lr, lr, #2
  3d7aac:	eef87ae7 	fsitos	s15, s15
  3d7ab0:	ee09ea10 	fmsr	s18, lr
  3d7ab4:	e1a0c10c 	lsl	ip, ip, #2
  3d7ab8:	ee09ca90 	fmsr	s19, ip
  3d7abc:	eeb89ac9 	fsitos	s18, s18
  3d7ac0:	edc47a09 	fsts	s15, [r4, #36]
  3d7ac4:	eef89ae9 	fsitos	s19, s19
  3d7ac8:	ed849a07 	fsts	s18, [r4, #28]
  3d7acc:	edc49a08 	fsts	s19, [r4, #32]
  3d7ad0:	ed9bba00 	flds	s22, [fp]
  3d7ad4:	eddbba01 	flds	s23, [fp, #4]
  3d7ad8:	eb000624 	bl	3d9370 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  3d7adc:	e3500000 	cmp	r0, #0	; 0x0
  3d7ae0:	0a000009 	beq	3d7b0c <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x3c4>
  3d7ae4:	e59d0038 	ldr	r0, [sp, #56]
  3d7ae8:	e1a0200b 	mov	r2, fp
  3d7aec:	e59d1034 	ldr	r1, [sp, #52]
  3d7af0:	e3a03001 	mov	r3, #1	; 0x1
  3d7af4:	e3a0c000 	mov	ip, #0	; 0x0
  3d7af8:	e58dc000 	str	ip, [sp]
  3d7afc:	eb00008e 	bl	3d7d3c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb>
  3d7b00:	e28dd0b4 	add	sp, sp, #180	; 0xb4
  3d7b04:	ecbd8b08 	vldmia	sp!, {d8-d11}
  3d7b08:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d7b0c:	e59d0028 	ldr	r0, [sp, #40]
  3d7b10:	e1a0100b 	mov	r1, fp
  3d7b14:	e59d202c 	ldr	r2, [sp, #44]
  3d7b18:	e59d303c 	ldr	r3, [sp, #60]
  3d7b1c:	eb000613 	bl	3d9370 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  3d7b20:	e3500000 	cmp	r0, #0	; 0x0
  3d7b24:	1affffee 	bne	3d7ae4 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x39c>
  3d7b28:	e59d0028 	ldr	r0, [sp, #40]
  3d7b2c:	e1a0100b 	mov	r1, fp
  3d7b30:	e59d203c 	ldr	r2, [sp, #60]
  3d7b34:	e59d3030 	ldr	r3, [sp, #48]
  3d7b38:	eb00060c 	bl	3d9370 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  3d7b3c:	e250c000 	subs	ip, r0, #0	; 0x0
  3d7b40:	1affffe7 	bne	3d7ae4 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x39c>
  3d7b44:	ee3b7a6a 	fsubs	s14, s22, s21
  3d7b48:	ee787a4a 	fsubs	s15, s16, s20
  3d7b4c:	ee677a27 	fmuls	s15, s14, s15
  3d7b50:	ee7b6aca 	fsubs	s13, s23, s20
  3d7b54:	ee387aea 	fsubs	s14, s17, s21
  3d7b58:	ee567a87 	fmscs	s15, s13, s14
  3d7b5c:	eef57ac0 	fcmpezs	s15
  3d7b60:	eef1fa10 	fmstat
  3d7b64:	aa000017 	bge	3d7bc8 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x480>
  3d7b68:	e59d1024 	ldr	r1, [sp, #36]
  3d7b6c:	e1550001 	cmp	r5, r1
  3d7b70:	0a00002d 	beq	3d7c2c <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x4e4>
  3d7b74:	e59d3018 	ldr	r3, [sp, #24]
  3d7b78:	e2855001 	add	r5, r5, #1	; 0x1
  3d7b7c:	e59d201c 	ldr	r2, [sp, #28]
  3d7b80:	e1d7c0b2 	ldrh	ip, [r7, #2]
  3d7b84:	e7931002 	ldr	r1, [r3, r2]
  3d7b88:	e1a0c1ac 	lsr	ip, ip, #3
  3d7b8c:	e5d73002 	ldrb	r3, [r7, #2]
  3d7b90:	e1d720b0 	ldrh	r2, [r7]
  3d7b94:	e591000c 	ldr	r0, [r1, #12]
  3d7b98:	e2033007 	and	r3, r3, #7	; 0x7
  3d7b9c:	e08cc18c 	add	ip, ip, ip, lsl #3
  3d7ba0:	e1a01283 	lsl	r1, r3, #5
  3d7ba4:	e1a020a2 	lsr	r2, r2, #1
  3d7ba8:	e080010c 	add	r0, r0, ip, lsl #2
  3d7bac:	e0413103 	sub	r3, r1, r3, lsl #2
  3d7bb0:	e1a02282 	lsl	r2, r2, #5
  3d7bb4:	e5901008 	ldr	r1, [r0, #8]
  3d7bb8:	e7911003 	ldr	r1, [r1, r3]
  3d7bbc:	e0813002 	add	r3, r1, r2
  3d7bc0:	e1d331bc 	ldrh	r3, [r3, #28]
  3d7bc4:	eaffff63 	b	3d7958 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x210>
  3d7bc8:	ee3b7a68 	fsubs	s14, s22, s17
  3d7bcc:	ee797ac8 	fsubs	s15, s19, s16
  3d7bd0:	ee677a27 	fmuls	s15, s14, s15
  3d7bd4:	ee3b8ac8 	fsubs	s16, s23, s16
  3d7bd8:	ee798a68 	fsubs	s17, s18, s17
  3d7bdc:	ee587a28 	fmscs	s15, s16, s17
  3d7be0:	eef57ac0 	fcmpezs	s15
  3d7be4:	eef1fa10 	fmstat
  3d7be8:	baffffde 	blt	3d7b68 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x420>
  3d7bec:	ee3bba49 	fsubs	s22, s22, s18
  3d7bf0:	ee3aaa69 	fsubs	s20, s20, s19
  3d7bf4:	ee6b7a0a 	fmuls	s15, s22, s20
  3d7bf8:	ee7b9ae9 	fsubs	s19, s23, s19
  3d7bfc:	ee3a9ac9 	fsubs	s18, s21, s18
  3d7c00:	ee597a89 	fmscs	s15, s19, s18
  3d7c04:	eef57ac0 	fcmpezs	s15
  3d7c08:	eef1fa10 	fmstat
  3d7c0c:	baffffd5 	blt	3d7b68 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x420>
  3d7c10:	e59d0038 	ldr	r0, [sp, #56]
  3d7c14:	e1a0200b 	mov	r2, fp
  3d7c18:	e59d1034 	ldr	r1, [sp, #52]
  3d7c1c:	e1a0300c 	mov	r3, ip
  3d7c20:	e58dc000 	str	ip, [sp]
  3d7c24:	eb000044 	bl	3d7d3c <_ZN16PhysicAttributes9GetHeightEiRKN6glitch4core8vector3dIfEEbb>
  3d7c28:	eaffffb4 	b	3d7b00 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x3b8>
  3d7c2c:	e59d8034 	ldr	r8, [sp, #52]
  3d7c30:	e3580000 	cmp	r8, #0	; 0x0
  3d7c34:	0a000002 	beq	3d7c44 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x4fc>
  3d7c38:	e30203f0 	movw	r0, #9200	; 0x23f0
  3d7c3c:	e3440974 	movt	r0, #18804	; 0x4974
  3d7c40:	eaffffae 	b	3d7b00 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x3b8>
  3d7c44:	e28d5094 	add	r5, sp, #148	; 0x94
  3d7c48:	e28d6088 	add	r6, sp, #136	; 0x88
  3d7c4c:	e1a02008 	mov	r2, r8
  3d7c50:	e1a01007 	mov	r1, r7
  3d7c54:	e1a00005 	mov	r0, r5
  3d7c58:	e28d807c 	add	r8, sp, #124	; 0x7c
  3d7c5c:	ebff20ac 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3d7c60:	e1a00006 	mov	r0, r6
  3d7c64:	e1a01007 	mov	r1, r7
  3d7c68:	e3a02001 	mov	r2, #1	; 0x1
  3d7c6c:	ebff20a8 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3d7c70:	e1a01005 	mov	r1, r5
  3d7c74:	e1a02006 	mov	r2, r6
  3d7c78:	e1a00008 	mov	r0, r8
  3d7c7c:	e28d6070 	add	r6, sp, #112	; 0x70
  3d7c80:	eb0072c4 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d7c84:	e28d5064 	add	r5, sp, #100	; 0x64
  3d7c88:	e1a00006 	mov	r0, r6
  3d7c8c:	e1a01007 	mov	r1, r7
  3d7c90:	e3a02002 	mov	r2, #2	; 0x2
  3d7c94:	ebff209e 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3d7c98:	e1a01008 	mov	r1, r8
  3d7c9c:	e1a02006 	mov	r2, r6
  3d7ca0:	e1a00005 	mov	r0, r5
  3d7ca4:	eb0072bb 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3d7ca8:	e3002000 	movw	r2, #0	; 0x0
  3d7cac:	e1a01005 	mov	r1, r5
  3d7cb0:	e28d00a0 	add	r0, sp, #160	; 0xa0
  3d7cb4:	e3442040 	movt	r2, #16448	; 0x4040
  3d7cb8:	eb007a7a 	bl	3f66a8 <_ZNK6glitch4core8vector3dIfEdvEf>
  3d7cbc:	ed9d7a28 	flds	s14, [sp, #160]
  3d7cc0:	eeb77ac7 	fcvtds	d7, s14
  3d7cc4:	e1d730b0 	ldrh	r3, [r7]
  3d7cc8:	e1d710b2 	ldrh	r1, [r7, #2]
  3d7ccc:	ed9d6a29 	flds	s12, [sp, #164]
  3d7cd0:	e5d72002 	ldrb	r2, [r7, #2]
  3d7cd4:	e59f005c 	ldr	r0, [pc, #92]	; 3d7d38 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x5f0>
  3d7cd8:	e1a030a3 	lsr	r3, r3, #1
  3d7cdc:	e1a011a1 	lsr	r1, r1, #3
  3d7ce0:	e2022007 	and	r2, r2, #7	; 0x7
  3d7ce4:	e08f0000 	add	r0, pc, r0
  3d7ce8:	ed8d7b00 	vstr	d7, [sp]
  3d7cec:	eeb76ac6 	fcvtds	d6, s12
  3d7cf0:	ed9d7a2a 	flds	s14, [sp, #168]
  3d7cf4:	eeb77ac7 	fcvtds	d7, s14
  3d7cf8:	ed8d6b02 	vstr	d6, [sp, #8]
  3d7cfc:	ed8d7b04 	vstr	d7, [sp, #16]
  3d7d00:	eb14b480 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3d7d04:	e59de034 	ldr	lr, [sp, #52]
  3d7d08:	e28dc0b0 	add	ip, sp, #176	; 0xb0
  3d7d0c:	e59d0038 	ldr	r0, [sp, #56]
  3d7d10:	e1a0100b 	mov	r1, fp
  3d7d14:	e1a02004 	mov	r2, r4
  3d7d18:	e3a03000 	mov	r3, #0	; 0x0
  3d7d1c:	e52ce004 	str	lr, [ip, #-4]!
  3d7d20:	e58dc000 	str	ip, [sp]
  3d7d24:	eb0002a3 	bl	3d87b8 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi>
  3d7d28:	eaffffc2 	b	3d7c38 <_ZN16PhysicAttributes23GetHeightForTriangleUIDEi11TriangleUIDP10PhysicInfoRKN6glitch4core8vector3dIfEEb+0x4f0>
  3d7d2c:	00aadd40 	.word	0x00aadd40
  3d7d30:	00004680 	.word	0x00004680
  3d7d34:	000037ec 	.word	0x000037ec
  3d7d38:	00955e90 	.word	0x00955e90

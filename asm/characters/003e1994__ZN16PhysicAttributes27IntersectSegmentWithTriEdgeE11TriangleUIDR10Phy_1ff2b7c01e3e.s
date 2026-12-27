/* _ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_
 * PhysicAttributes::IntersectSegmentWithTriEdge(TriangleUID, PhysicInfo&, glitch::core::plane3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float>*, glitch::core::vector3d<float>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12914
 * Address: 0x003e1994  Size: 0x574
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 12914
 * Status: analysis listing
 */

003e1994 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_>:
  3e1994:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e1998:	ed2d8b08 	vstmdb	sp!, {d8-d11}
  3e199c:	e24dd09c 	sub	sp, sp, #156	; 0x9c
  3e19a0:	e59f6554 	ldr	r6, [pc, #1364]	; 3e1efc <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x568>
  3e19a4:	e1a04002 	mov	r4, r2
  3e19a8:	e58d0024 	str	r0, [sp, #36]
  3e19ac:	e591c000 	ldr	ip, [r1]
  3e19b0:	e08f6006 	add	r6, pc, r6
  3e19b4:	e58d3028 	str	r3, [sp, #40]
  3e19b8:	e37c0001 	cmn	ip, #1	; 0x1
  3e19bc:	e58d6014 	str	r6, [sp, #20]
  3e19c0:	e59d90e4 	ldr	r9, [sp, #228]
  3e19c4:	0a00004f 	beq	3e1b08 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x174>
  3e19c8:	e59fe530 	ldr	lr, [pc, #1328]	; 3e1f00 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x56c>
  3e19cc:	e58de01c 	str	lr, [sp, #28]
  3e19d0:	e59d201c 	ldr	r2, [sp, #28]
  3e19d4:	e1d150b2 	ldrh	r5, [r1, #2]
  3e19d8:	e5d1e002 	ldrb	lr, [r1, #2]
  3e19dc:	e7960002 	ldr	r0, [r6, r2]
  3e19e0:	e1a051a5 	lsr	r5, r5, #3
  3e19e4:	e20ee007 	and	lr, lr, #7	; 0x7
  3e19e8:	e1d110b0 	ldrh	r1, [r1]
  3e19ec:	e590300c 	ldr	r3, [r0, #12]
  3e19f0:	e0855185 	add	r5, r5, r5, lsl #3
  3e19f4:	e1a0628e 	lsl	r6, lr, #5
  3e19f8:	e59f2504 	ldr	r2, [pc, #1284]	; 3e1f04 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x570>
  3e19fc:	e0835105 	add	r5, r3, r5, lsl #2
  3e1a00:	e1a010a1 	lsr	r1, r1, #1
  3e1a04:	e046e10e 	sub	lr, r6, lr, lsl #2
  3e1a08:	e59d6014 	ldr	r6, [sp, #20]
  3e1a0c:	e5955008 	ldr	r5, [r5, #8]
  3e1a10:	e590002c 	ldr	r0, [r0, #44]
  3e1a14:	e7962002 	ldr	r2, [r6, r2]
  3e1a18:	e795e00e 	ldr	lr, [r5, lr]
  3e1a1c:	e08e1281 	add	r1, lr, r1, lsl #5
  3e1a20:	e1d220b0 	ldrh	r2, [r2]
  3e1a24:	e5911014 	ldr	r1, [r1, #20]
  3e1a28:	e1a01081 	lsl	r1, r1, #1
  3e1a2c:	e19010b1 	ldrh	r1, [r0, r1]
  3e1a30:	e1520321 	cmp	r2, r1, lsr #6
  3e1a34:	0a000037 	beq	3e1b18 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x184>
  3e1a38:	e1a01004 	mov	r1, r4
  3e1a3c:	e284301c 	add	r3, r4, #28	; 0x1c
  3e1a40:	e1a00004 	mov	r0, r4
  3e1a44:	e2842010 	add	r2, r4, #16	; 0x10
  3e1a48:	e481c004 	str	ip, [r1], #4
  3e1a4c:	e28d5034 	add	r5, sp, #52	; 0x34
  3e1a50:	ebfef958 	bl	39ffb8 <_ZNK11TriangleUID21getHeightmapPositionsERN6glitch4core8vector3dIfEES4_S4_>
  3e1a54:	edd46a04 	flds	s13, [r4, #16]
  3e1a58:	edd43a01 	flds	s7, [r4, #4]
  3e1a5c:	ed944a07 	flds	s8, [r4, #28]
  3e1a60:	ee344a66 	fsubs	s8, s8, s13
  3e1a64:	ed947a05 	flds	s14, [r4, #20]
  3e1a68:	edd47a06 	flds	s15, [r4, #24]
  3e1a6c:	edd45a08 	flds	s11, [r4, #32]
  3e1a70:	ed946a09 	flds	s12, [r4, #36]
  3e1a74:	edd44a03 	flds	s9, [r4, #12]
  3e1a78:	ed945a02 	flds	s10, [r4, #8]
  3e1a7c:	e28d104c 	add	r1, sp, #76	; 0x4c
  3e1a80:	e28d2040 	add	r2, sp, #64	; 0x40
  3e1a84:	e1a00005 	mov	r0, r5
  3e1a88:	ee736ae6 	fsubs	s13, s7, s13
  3e1a8c:	ed8d4a13 	fsts	s8, [sp, #76]
  3e1a90:	ee355a47 	fsubs	s10, s10, s14
  3e1a94:	edcd6a10 	fsts	s13, [sp, #64]
  3e1a98:	ee357ac7 	fsubs	s14, s11, s14
  3e1a9c:	ed8d5a11 	fsts	s10, [sp, #68]
  3e1aa0:	ee746ae7 	fsubs	s13, s9, s15
  3e1aa4:	ed8d7a14 	fsts	s14, [sp, #80]
  3e1aa8:	ee767a67 	fsubs	s15, s12, s15
  3e1aac:	edcd6a12 	fsts	s13, [sp, #72]
  3e1ab0:	edcd7a15 	fsts	s15, [sp, #84]
  3e1ab4:	eb004b27 	bl	3f4758 <_ZNK6glitch4core8vector3dIfE12crossProductERKS2_>
  3e1ab8:	e1a00005 	mov	r0, r5
  3e1abc:	eb004b45 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3e1ac0:	e59d2028 	ldr	r2, [sp, #40]
  3e1ac4:	e59d30e0 	ldr	r3, [sp, #224]
  3e1ac8:	e1a01004 	mov	r1, r4
  3e1acc:	e1a0c000 	mov	ip, r0
  3e1ad0:	e59d0024 	ldr	r0, [sp, #36]
  3e1ad4:	eddc7a00 	flds	s15, [ip]
  3e1ad8:	edc47a0a 	fsts	s15, [r4, #40]
  3e1adc:	eddc7a01 	flds	s15, [ip, #4]
  3e1ae0:	edc47a0b 	fsts	s15, [r4, #44]
  3e1ae4:	eddc7a02 	flds	s15, [ip, #8]
  3e1ae8:	e3a0c001 	mov	ip, #1	; 0x1
  3e1aec:	edc47a0c 	fsts	s15, [r4, #48]
  3e1af0:	e5c4c034 	strb	ip, [r4, #52]
  3e1af4:	e59dc0e8 	ldr	ip, [sp, #232]
  3e1af8:	e59de0ec 	ldr	lr, [sp, #236]
  3e1afc:	e88d5200 	stm	sp, {r9, ip, lr}
  3e1b00:	eb000100 	bl	3e1f08 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_>
  3e1b04:	ea00008e 	b	3e1d44 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x3b0>
  3e1b08:	e59fc3f0 	ldr	ip, [pc, #1008]	; 3e1f00 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x56c>
  3e1b0c:	e796300c 	ldr	r3, [r6, ip]
  3e1b10:	e58dc01c 	str	ip, [sp, #28]
  3e1b14:	e593300c 	ldr	r3, [r3, #12]
  3e1b18:	e5941000 	ldr	r1, [r4]
  3e1b1c:	e7e7b851 	ubfx	fp, r1, #16, #8
  3e1b20:	e1a08821 	lsr	r8, r1, #16
  3e1b24:	e58d1094 	str	r1, [sp, #148]
  3e1b28:	e20b2007 	and	r2, fp, #7	; 0x7
  3e1b2c:	e1dd79b4 	ldrh	r7, [sp, #148]
  3e1b30:	e1a011a8 	lsr	r1, r8, #3
  3e1b34:	e1a00282 	lsl	r0, r2, #5
  3e1b38:	e0811181 	add	r1, r1, r1, lsl #3
  3e1b3c:	e0402102 	sub	r2, r0, r2, lsl #2
  3e1b40:	e1a000a7 	lsr	r0, r7, #1
  3e1b44:	e0831101 	add	r1, r3, r1, lsl #2
  3e1b48:	e5913008 	ldr	r3, [r1, #8]
  3e1b4c:	e7931002 	ldr	r1, [r3, r2]
  3e1b50:	e0811280 	add	r1, r1, r0, lsl #5
  3e1b54:	e1d131bc 	ldrh	r3, [r1, #28]
  3e1b58:	e3530000 	cmp	r3, #0	; 0x0
  3e1b5c:	0a0000a4 	beq	3e1df4 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x460>
  3e1b60:	e59d0014 	ldr	r0, [sp, #20]
  3e1b64:	e3a05000 	mov	r5, #0	; 0x0
  3e1b68:	e59f2394 	ldr	r2, [pc, #916]	; 3e1f04 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x570>
  3e1b6c:	e284c004 	add	ip, r4, #4	; 0x4
  3e1b70:	e59de01c 	ldr	lr, [sp, #28]
  3e1b74:	e58dc020 	str	ip, [sp, #32]
  3e1b78:	e284c010 	add	ip, r4, #16	; 0x10
  3e1b7c:	e7902002 	ldr	r2, [r0, r2]
  3e1b80:	e790600e 	ldr	r6, [r0, lr]
  3e1b84:	e284e01c 	add	lr, r4, #28	; 0x1c
  3e1b88:	e58dc018 	str	ip, [sp, #24]
  3e1b8c:	e58de02c 	str	lr, [sp, #44]
  3e1b90:	e58d2010 	str	r2, [sp, #16]
  3e1b94:	e3530000 	cmp	r3, #0	; 0x0
  3e1b98:	0a000005 	beq	3e1bb4 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x220>
  3e1b9c:	e59d3014 	ldr	r3, [sp, #20]
  3e1ba0:	e59d001c 	ldr	r0, [sp, #28]
  3e1ba4:	e7932000 	ldr	r2, [r3, r0]
  3e1ba8:	e5913018 	ldr	r3, [r1, #24]
  3e1bac:	e5922020 	ldr	r2, [r2, #32]
  3e1bb0:	e0823103 	add	r3, r2, r3, lsl #2
  3e1bb4:	e7933105 	ldr	r3, [r3, r5, lsl #2]
  3e1bb8:	e5843000 	str	r3, [r4]
  3e1bbc:	e1d4c0b2 	ldrh	ip, [r4, #2]
  3e1bc0:	e5d40002 	ldrb	r0, [r4, #2]
  3e1bc4:	e596300c 	ldr	r3, [r6, #12]
  3e1bc8:	e1a0c1ac 	lsr	ip, ip, #3
  3e1bcc:	e2000007 	and	r0, r0, #7	; 0x7
  3e1bd0:	e59de010 	ldr	lr, [sp, #16]
  3e1bd4:	e08cc18c 	add	ip, ip, ip, lsl #3
  3e1bd8:	e1a02280 	lsl	r2, r0, #5
  3e1bdc:	e1d4a0b0 	ldrh	sl, [r4]
  3e1be0:	e083c10c 	add	ip, r3, ip, lsl #2
  3e1be4:	e0420100 	sub	r0, r2, r0, lsl #2
  3e1be8:	e1de20b0 	ldrh	r2, [lr]
  3e1bec:	e59ce008 	ldr	lr, [ip, #8]
  3e1bf0:	e1a0a0aa 	lsr	sl, sl, #1
  3e1bf4:	e596102c 	ldr	r1, [r6, #44]
  3e1bf8:	e79e0000 	ldr	r0, [lr, r0]
  3e1bfc:	e080a28a 	add	sl, r0, sl, lsl #5
  3e1c00:	e59a0014 	ldr	r0, [sl, #20]
  3e1c04:	e1a00080 	lsl	r0, r0, #1
  3e1c08:	e19110b0 	ldrh	r1, [r1, r0]
  3e1c0c:	e1520321 	cmp	r2, r1, lsr #6
  3e1c10:	0a000069 	beq	3e1dbc <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x428>
  3e1c14:	e1dae0bc 	ldrh	lr, [sl, #12]
  3e1c18:	e28aa00c 	add	sl, sl, #12	; 0xc
  3e1c1c:	e59c8014 	ldr	r8, [ip, #20]
  3e1c20:	e1a01009 	mov	r1, r9
  3e1c24:	e59d00e0 	ldr	r0, [sp, #224]
  3e1c28:	e08ee08e 	add	lr, lr, lr, lsl #1
  3e1c2c:	e59d2020 	ldr	r2, [sp, #32]
  3e1c30:	e59d3018 	ldr	r3, [sp, #24]
  3e1c34:	e1a0e08e 	lsl	lr, lr, #1
  3e1c38:	e088700e 	add	r7, r8, lr
  3e1c3c:	e19880fe 	ldrsh	r8, [r8, lr]
  3e1c40:	e1d7e0f2 	ldrsh	lr, [r7, #2]
  3e1c44:	e1d770f4 	ldrsh	r7, [r7, #4]
  3e1c48:	ee077a90 	fmsr	s15, r7
  3e1c4c:	e1a08108 	lsl	r8, r8, #2
  3e1c50:	eef87ae7 	fsitos	s15, s15
  3e1c54:	ee0a8a90 	fmsr	s21, r8
  3e1c58:	e1a0e10e 	lsl	lr, lr, #2
  3e1c5c:	ee0aea10 	fmsr	s20, lr
  3e1c60:	eef8aaea 	fsitos	s21, s21
  3e1c64:	edc47a03 	fsts	s15, [r4, #12]
  3e1c68:	eeb8aaca 	fsitos	s20, s20
  3e1c6c:	edc4aa01 	fsts	s21, [r4, #4]
  3e1c70:	ed84aa02 	fsts	s20, [r4, #8]
  3e1c74:	e1dae0b2 	ldrh	lr, [sl, #2]
  3e1c78:	e59c8014 	ldr	r8, [ip, #20]
  3e1c7c:	e08ee08e 	add	lr, lr, lr, lsl #1
  3e1c80:	e1a0e08e 	lsl	lr, lr, #1
  3e1c84:	e088700e 	add	r7, r8, lr
  3e1c88:	e19880fe 	ldrsh	r8, [r8, lr]
  3e1c8c:	e1d7e0f2 	ldrsh	lr, [r7, #2]
  3e1c90:	e1d770f4 	ldrsh	r7, [r7, #4]
  3e1c94:	ee077a90 	fmsr	s15, r7
  3e1c98:	e1a08108 	lsl	r8, r8, #2
  3e1c9c:	eef87ae7 	fsitos	s15, s15
  3e1ca0:	e1a0e10e 	lsl	lr, lr, #2
  3e1ca4:	ee088a90 	fmsr	s17, r8
  3e1ca8:	ee08ea10 	fmsr	s16, lr
  3e1cac:	eef88ae8 	fsitos	s17, s17
  3e1cb0:	edc47a06 	fsts	s15, [r4, #24]
  3e1cb4:	eeb88ac8 	fsitos	s16, s16
  3e1cb8:	edc48a04 	fsts	s17, [r4, #16]
  3e1cbc:	ed848a05 	fsts	s16, [r4, #20]
  3e1cc0:	e1dae0b4 	ldrh	lr, [sl, #4]
  3e1cc4:	e59c7014 	ldr	r7, [ip, #20]
  3e1cc8:	e08ee08e 	add	lr, lr, lr, lsl #1
  3e1ccc:	e1a0e08e 	lsl	lr, lr, #1
  3e1cd0:	e087c00e 	add	ip, r7, lr
  3e1cd4:	e19770fe 	ldrsh	r7, [r7, lr]
  3e1cd8:	e1dce0f2 	ldrsh	lr, [ip, #2]
  3e1cdc:	e1dcc0f4 	ldrsh	ip, [ip, #4]
  3e1ce0:	ee07ca90 	fmsr	s15, ip
  3e1ce4:	e1a07107 	lsl	r7, r7, #2
  3e1ce8:	eef87ae7 	fsitos	s15, s15
  3e1cec:	e1a0e10e 	lsl	lr, lr, #2
  3e1cf0:	ee097a10 	fmsr	s18, r7
  3e1cf4:	ee09ea90 	fmsr	s19, lr
  3e1cf8:	eeb89ac9 	fsitos	s18, s18
  3e1cfc:	edc47a09 	fsts	s15, [r4, #36]
  3e1d00:	eef89ae9 	fsitos	s19, s19
  3e1d04:	ed849a07 	fsts	s18, [r4, #28]
  3e1d08:	edc49a08 	fsts	s19, [r4, #32]
  3e1d0c:	ed99ba00 	flds	s22, [r9]
  3e1d10:	edd9ba01 	flds	s23, [r9, #4]
  3e1d14:	ebffdd95 	bl	3d9370 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  3e1d18:	e3500000 	cmp	r0, #0	; 0x0
  3e1d1c:	0a00000b 	beq	3e1d50 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x3bc>
  3e1d20:	e59d60e8 	ldr	r6, [sp, #232]
  3e1d24:	e1a01004 	mov	r1, r4
  3e1d28:	e59dc0ec 	ldr	ip, [sp, #236]
  3e1d2c:	e59d0024 	ldr	r0, [sp, #36]
  3e1d30:	e59d2028 	ldr	r2, [sp, #40]
  3e1d34:	e59d30e0 	ldr	r3, [sp, #224]
  3e1d38:	e58d9000 	str	r9, [sp]
  3e1d3c:	e98d1040 	stmib	sp, {r6, ip}
  3e1d40:	eb000070 	bl	3e1f08 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_>
  3e1d44:	e28dd09c 	add	sp, sp, #156	; 0x9c
  3e1d48:	ecbd8b08 	vldmia	sp!, {d8-d11}
  3e1d4c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e1d50:	e59d00e0 	ldr	r0, [sp, #224]
  3e1d54:	e1a01009 	mov	r1, r9
  3e1d58:	e59d2018 	ldr	r2, [sp, #24]
  3e1d5c:	e59d302c 	ldr	r3, [sp, #44]
  3e1d60:	ebffdd82 	bl	3d9370 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  3e1d64:	e3500000 	cmp	r0, #0	; 0x0
  3e1d68:	1affffec 	bne	3e1d20 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x38c>
  3e1d6c:	e59d00e0 	ldr	r0, [sp, #224]
  3e1d70:	e1a01009 	mov	r1, r9
  3e1d74:	e59d202c 	ldr	r2, [sp, #44]
  3e1d78:	e59d3020 	ldr	r3, [sp, #32]
  3e1d7c:	ebffdd7b 	bl	3d9370 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  3e1d80:	e3500000 	cmp	r0, #0	; 0x0
  3e1d84:	1affffe5 	bne	3e1d20 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x38c>
  3e1d88:	ee3b7a6a 	fsubs	s14, s22, s21
  3e1d8c:	ee787a4a 	fsubs	s15, s16, s20
  3e1d90:	ee677a27 	fmuls	s15, s14, s15
  3e1d94:	ee7b6aca 	fsubs	s13, s23, s20
  3e1d98:	ee387aea 	fsubs	s14, s17, s21
  3e1d9c:	ee567a87 	fmscs	s15, s13, s14
  3e1da0:	eef57ac0 	fcmpezs	s15
  3e1da4:	eef1fa10 	fmstat
  3e1da8:	aa000037 	bge	3e1e8c <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x4f8>
  3e1dac:	e596300c 	ldr	r3, [r6, #12]
  3e1db0:	e1dd89b6 	ldrh	r8, [sp, #150]
  3e1db4:	e5ddb096 	ldrb	fp, [sp, #150]
  3e1db8:	e1dd79b4 	ldrh	r7, [sp, #148]
  3e1dbc:	e1a0c1a8 	lsr	ip, r8, #3
  3e1dc0:	e20b2007 	and	r2, fp, #7	; 0x7
  3e1dc4:	e1a010a7 	lsr	r1, r7, #1
  3e1dc8:	e2855001 	add	r5, r5, #1	; 0x1
  3e1dcc:	e08cc18c 	add	ip, ip, ip, lsl #3
  3e1dd0:	e1a00282 	lsl	r0, r2, #5
  3e1dd4:	e083310c 	add	r3, r3, ip, lsl #2
  3e1dd8:	e0402102 	sub	r2, r0, r2, lsl #2
  3e1ddc:	e5933008 	ldr	r3, [r3, #8]
  3e1de0:	e7933002 	ldr	r3, [r3, r2]
  3e1de4:	e0831281 	add	r1, r3, r1, lsl #5
  3e1de8:	e1d131bc 	ldrh	r3, [r1, #28]
  3e1dec:	e1530005 	cmp	r3, r5
  3e1df0:	caffff67 	bgt	3e1b94 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x200>
  3e1df4:	e28d4094 	add	r4, sp, #148	; 0x94
  3e1df8:	e28d007c 	add	r0, sp, #124	; 0x7c
  3e1dfc:	e1a01004 	mov	r1, r4
  3e1e00:	e3a02000 	mov	r2, #0	; 0x0
  3e1e04:	ebfef842 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3e1e08:	e28d0070 	add	r0, sp, #112	; 0x70
  3e1e0c:	e1a01004 	mov	r1, r4
  3e1e10:	e3a02001 	mov	r2, #1	; 0x1
  3e1e14:	ebfef83e 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3e1e18:	eddd7a1c 	flds	s15, [sp, #112]
  3e1e1c:	ed9d8a1f 	flds	s16, [sp, #124]
  3e1e20:	eddd8a20 	flds	s17, [sp, #128]
  3e1e24:	ee388a27 	fadds	s16, s16, s15
  3e1e28:	ed9d9a21 	flds	s18, [sp, #132]
  3e1e2c:	eddd7a1d 	flds	s15, [sp, #116]
  3e1e30:	e1a01004 	mov	r1, r4
  3e1e34:	e28d0064 	add	r0, sp, #100	; 0x64
  3e1e38:	e3a02002 	mov	r2, #2	; 0x2
  3e1e3c:	ee788aa7 	fadds	s17, s17, s15
  3e1e40:	eddd7a1e 	flds	s15, [sp, #120]
  3e1e44:	ee399a27 	fadds	s18, s18, s15
  3e1e48:	ebfef831 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3e1e4c:	eddd7a19 	flds	s15, [sp, #100]
  3e1e50:	e3002000 	movw	r2, #0	; 0x0
  3e1e54:	e28d0088 	add	r0, sp, #136	; 0x88
  3e1e58:	e28d1058 	add	r1, sp, #88	; 0x58
  3e1e5c:	e3442040 	movt	r2, #16448	; 0x4040
  3e1e60:	ee388a27 	fadds	s16, s16, s15
  3e1e64:	eddd7a1a 	flds	s15, [sp, #104]
  3e1e68:	ee788aa7 	fadds	s17, s17, s15
  3e1e6c:	eddd7a1b 	flds	s15, [sp, #108]
  3e1e70:	ed8d8a16 	fsts	s16, [sp, #88]
  3e1e74:	ee399a27 	fadds	s18, s18, s15
  3e1e78:	edcd8a17 	fsts	s17, [sp, #92]
  3e1e7c:	ed8d9a18 	fsts	s18, [sp, #96]
  3e1e80:	eb005208 	bl	3f66a8 <_ZNK6glitch4core8vector3dIfEdvEf>
  3e1e84:	e3a00002 	mov	r0, #2	; 0x2
  3e1e88:	eaffffad 	b	3e1d44 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x3b0>
  3e1e8c:	ee3b7a68 	fsubs	s14, s22, s17
  3e1e90:	ee797ac8 	fsubs	s15, s19, s16
  3e1e94:	ee677a27 	fmuls	s15, s14, s15
  3e1e98:	ee3b8ac8 	fsubs	s16, s23, s16
  3e1e9c:	ee798a68 	fsubs	s17, s18, s17
  3e1ea0:	ee587a28 	fmscs	s15, s16, s17
  3e1ea4:	eef57ac0 	fcmpezs	s15
  3e1ea8:	eef1fa10 	fmstat
  3e1eac:	baffffbe 	blt	3e1dac <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x418>
  3e1eb0:	ee3bba49 	fsubs	s22, s22, s18
  3e1eb4:	ee3aaa69 	fsubs	s20, s20, s19
  3e1eb8:	ee6b7a0a 	fmuls	s15, s22, s20
  3e1ebc:	ee7b9ae9 	fsubs	s19, s23, s19
  3e1ec0:	ee3a9ac9 	fsubs	s18, s21, s18
  3e1ec4:	ee597a89 	fmscs	s15, s19, s18
  3e1ec8:	eef57ac0 	fcmpezs	s15
  3e1ecc:	eef1fa10 	fmstat
  3e1ed0:	baffffb5 	blt	3e1dac <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x418>
  3e1ed4:	e59de0e8 	ldr	lr, [sp, #232]
  3e1ed8:	e1a01004 	mov	r1, r4
  3e1edc:	e59d60ec 	ldr	r6, [sp, #236]
  3e1ee0:	e59d0024 	ldr	r0, [sp, #36]
  3e1ee4:	e59d2028 	ldr	r2, [sp, #40]
  3e1ee8:	e59d30e0 	ldr	r3, [sp, #224]
  3e1eec:	e88d4200 	stm	sp, {r9, lr}
  3e1ef0:	e58d6008 	str	r6, [sp, #8]
  3e1ef4:	eb000003 	bl	3e1f08 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_>
  3e1ef8:	eaffff91 	b	3e1d44 <_ZN16PhysicAttributes27IntersectSegmentWithTriEdgeE11TriangleUIDR10PhysicInfoRKN6glitch4core7plane3dIfEERKNS4_8vector3dIfEESC_PSA_SD_+0x3b0>
  3e1efc:	00aa3af4 	.word	0x00aa3af4
  3e1f00:	00004680 	.word	0x00004680
  3e1f04:	000037ec 	.word	0x000037ec

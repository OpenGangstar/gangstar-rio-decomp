/* _ZN4BoatC2Eb
 * Boat::Boat(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14517
 * Address: 0x004d7b9c  Size: 0x39c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 14517
 * Status: analysis listing
 */

004d7b9c <_ZN4BoatC2Eb>:
  4d7b9c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4d7ba0:	e59f5370 	ldr	r5, [pc, #880]	; 4d7f18 <_ZN4BoatC2Eb+0x37c>
  4d7ba4:	e24dd028 	sub	sp, sp, #40	; 0x28
  4d7ba8:	e1a04000 	mov	r4, r0
  4d7bac:	eb050886 	bl	619dcc <_ZN7VehicleC2Eb>
  4d7bb0:	e59f2364 	ldr	r2, [pc, #868]	; 4d7f1c <_ZN4BoatC2Eb+0x380>
  4d7bb4:	e08f5005 	add	r5, pc, r5
  4d7bb8:	e59f6360 	ldr	r6, [pc, #864]	; 4d7f20 <_ZN4BoatC2Eb+0x384>
  4d7bbc:	e59f1360 	ldr	r1, [pc, #864]	; 4d7f24 <_ZN4BoatC2Eb+0x388>
  4d7bc0:	eddf7ad2 	flds	s15, [pc, #840]
  4d7bc4:	e7952002 	ldr	r2, [r5, r2]
  4d7bc8:	ee17ca90 	fmrs	ip, s15
  4d7bcc:	e7950006 	ldr	r0, [r5, r6]
  4d7bd0:	e3a03000 	mov	r3, #0	; 0x0
  4d7bd4:	e584c844 	str	ip, [r4, #2116]
  4d7bd8:	e282cf79 	add	ip, r2, #484	; 0x1e4
  4d7bdc:	e7951001 	ldr	r1, [r5, r1]
  4d7be0:	e2822008 	add	r2, r2, #8	; 0x8
  4d7be4:	e584c004 	str	ip, [r4, #4]
  4d7be8:	e300c858 	movw	ip, #2136	; 0x858
  4d7bec:	e5843870 	str	r3, [r4, #2160]
  4d7bf0:	eddf7ac7 	flds	s15, [pc, #796]
  4d7bf4:	e2811008 	add	r1, r1, #8	; 0x8
  4d7bf8:	ee17ea90 	fmrs	lr, s15
  4d7bfc:	e3e08000 	mvn	r8, #0	; 0x0
  4d7c00:	e584e84c 	str	lr, [r4, #2124]
  4d7c04:	e3e09000 	mvn	r9, #0	; 0x0
  4d7c08:	e18480fc 	strd	r8, [r4, ip]
  4d7c0c:	e5842000 	str	r2, [r4]
  4d7c10:	e5841850 	str	r1, [r4, #2128]
  4d7c14:	e5843848 	str	r3, [r4, #2120]
  4d7c18:	e5843860 	str	r3, [r4, #2144]
  4d7c1c:	e5843864 	str	r3, [r4, #2148]
  4d7c20:	e5843868 	str	r3, [r4, #2152]
  4d7c24:	e584386c 	str	r3, [r4, #2156]
  4d7c28:	e5902000 	ldr	r2, [r0]
  4d7c2c:	e1520003 	cmp	r2, r3
  4d7c30:	0a000083 	beq	4d7e44 <_ZN4BoatC2Eb+0x2a8>
  4d7c34:	e59f12ec 	ldr	r1, [pc, #748]	; 4d7f28 <_ZN4BoatC2Eb+0x38c>
  4d7c38:	e3a03004 	mov	r3, #4	; 0x4
  4d7c3c:	e3a02042 	mov	r2, #66	; 0x42
  4d7c40:	e58432dc 	str	r3, [r4, #732]
  4d7c44:	e08f1001 	add	r1, pc, r1
  4d7c48:	e3a03002 	mov	r3, #2	; 0x2
  4d7c4c:	e3a00d05 	mov	r0, #320	; 0x140
  4d7c50:	ebfad195 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d7c54:	eddf7aae 	flds	s15, [pc, #696]
  4d7c58:	e3a01000 	mov	r1, #0	; 0x0
  4d7c5c:	e28030f0 	add	r3, r0, #240	; 0xf0
  4d7c60:	e280c050 	add	ip, r0, #80	; 0x50
  4d7c64:	e28020a0 	add	r2, r0, #160	; 0xa0
  4d7c68:	edc07a03 	fsts	s15, [r0, #12]
  4d7c6c:	edc07a04 	fsts	s15, [r0, #16]
  4d7c70:	edc07a05 	fsts	s15, [r0, #20]
  4d7c74:	edc07a06 	fsts	s15, [r0, #24]
  4d7c78:	edc07a07 	fsts	s15, [r0, #28]
  4d7c7c:	edc07a08 	fsts	s15, [r0, #32]
  4d7c80:	edc07a09 	fsts	s15, [r0, #36]
  4d7c84:	edc07a0a 	fsts	s15, [r0, #40]
  4d7c88:	edc07a0b 	fsts	s15, [r0, #44]
  4d7c8c:	edc07a0c 	fsts	s15, [r0, #48]
  4d7c90:	edc07a0e 	fsts	s15, [r0, #56]
  4d7c94:	edc07a0f 	fsts	s15, [r0, #60]
  4d7c98:	edc07a10 	fsts	s15, [r0, #64]
  4d7c9c:	edc07a13 	fsts	s15, [r0, #76]
  4d7ca0:	e5801000 	str	r1, [r0]
  4d7ca4:	e5801004 	str	r1, [r0, #4]
  4d7ca8:	e5c01008 	strb	r1, [r0, #8]
  4d7cac:	e5c01034 	strb	r1, [r0, #52]
  4d7cb0:	e5801044 	str	r1, [r0, #68]
  4d7cb4:	e5c01048 	strb	r1, [r0, #72]
  4d7cb8:	e5801050 	str	r1, [r0, #80]
  4d7cbc:	edcc7a03 	fsts	s15, [ip, #12]
  4d7cc0:	e58c1004 	str	r1, [ip, #4]
  4d7cc4:	edcc7a04 	fsts	s15, [ip, #16]
  4d7cc8:	e5cc1008 	strb	r1, [ip, #8]
  4d7ccc:	edcc7a05 	fsts	s15, [ip, #20]
  4d7cd0:	edcc7a06 	fsts	s15, [ip, #24]
  4d7cd4:	edcc7a07 	fsts	s15, [ip, #28]
  4d7cd8:	edcc7a08 	fsts	s15, [ip, #32]
  4d7cdc:	edcc7a09 	fsts	s15, [ip, #36]
  4d7ce0:	edcc7a0a 	fsts	s15, [ip, #40]
  4d7ce4:	edcc7a0b 	fsts	s15, [ip, #44]
  4d7ce8:	edcc7a0c 	fsts	s15, [ip, #48]
  4d7cec:	e5cc1034 	strb	r1, [ip, #52]
  4d7cf0:	edcc7a13 	fsts	s15, [ip, #76]
  4d7cf4:	edcc7a0e 	fsts	s15, [ip, #56]
  4d7cf8:	edcc7a0f 	fsts	s15, [ip, #60]
  4d7cfc:	edcc7a10 	fsts	s15, [ip, #64]
  4d7d00:	e58c1044 	str	r1, [ip, #68]
  4d7d04:	e5cc1048 	strb	r1, [ip, #72]
  4d7d08:	e58010a0 	str	r1, [r0, #160]
  4d7d0c:	edc27a13 	fsts	s15, [r2, #76]
  4d7d10:	e5821004 	str	r1, [r2, #4]
  4d7d14:	edc27a03 	fsts	s15, [r2, #12]
  4d7d18:	e5c21008 	strb	r1, [r2, #8]
  4d7d1c:	edc27a04 	fsts	s15, [r2, #16]
  4d7d20:	edc27a05 	fsts	s15, [r2, #20]
  4d7d24:	edc27a06 	fsts	s15, [r2, #24]
  4d7d28:	edc27a07 	fsts	s15, [r2, #28]
  4d7d2c:	edc27a08 	fsts	s15, [r2, #32]
  4d7d30:	edc27a09 	fsts	s15, [r2, #36]
  4d7d34:	edc27a0a 	fsts	s15, [r2, #40]
  4d7d38:	edc27a0b 	fsts	s15, [r2, #44]
  4d7d3c:	edc27a0c 	fsts	s15, [r2, #48]
  4d7d40:	e5c21034 	strb	r1, [r2, #52]
  4d7d44:	edc27a0e 	fsts	s15, [r2, #56]
  4d7d48:	edc27a0f 	fsts	s15, [r2, #60]
  4d7d4c:	edc27a10 	fsts	s15, [r2, #64]
  4d7d50:	e5821044 	str	r1, [r2, #68]
  4d7d54:	e5c21048 	strb	r1, [r2, #72]
  4d7d58:	e58010f0 	str	r1, [r0, #240]
  4d7d5c:	edc37a03 	fsts	s15, [r3, #12]
  4d7d60:	e5831004 	str	r1, [r3, #4]
  4d7d64:	edc37a04 	fsts	s15, [r3, #16]
  4d7d68:	e5c31008 	strb	r1, [r3, #8]
  4d7d6c:	edc37a05 	fsts	s15, [r3, #20]
  4d7d70:	edc37a06 	fsts	s15, [r3, #24]
  4d7d74:	edc37a07 	fsts	s15, [r3, #28]
  4d7d78:	edc37a13 	fsts	s15, [r3, #76]
  4d7d7c:	edc37a08 	fsts	s15, [r3, #32]
  4d7d80:	edc37a09 	fsts	s15, [r3, #36]
  4d7d84:	edc37a0a 	fsts	s15, [r3, #40]
  4d7d88:	edc37a0b 	fsts	s15, [r3, #44]
  4d7d8c:	edc37a0c 	fsts	s15, [r3, #48]
  4d7d90:	e5c31034 	strb	r1, [r3, #52]
  4d7d94:	edc37a0e 	fsts	s15, [r3, #56]
  4d7d98:	edc37a0f 	fsts	s15, [r3, #60]
  4d7d9c:	edc37a10 	fsts	s15, [r3, #64]
  4d7da0:	e5831044 	str	r1, [r3, #68]
  4d7da4:	e5c31048 	strb	r1, [r3, #72]
  4d7da8:	e59432dc 	ldr	r3, [r4, #732]
  4d7dac:	e58402e0 	str	r0, [r4, #736]
  4d7db0:	e1530001 	cmp	r3, r1
  4d7db4:	da00001d 	ble	4d7e30 <_ZN4BoatC2Eb+0x294>
  4d7db8:	e1a0c001 	mov	ip, r1
  4d7dbc:	e1a02001 	mov	r2, r1
  4d7dc0:	ea000000 	b	4d7dc8 <_ZN4BoatC2Eb+0x22c>
  4d7dc4:	e59402e0 	ldr	r0, [r4, #736]
  4d7dc8:	e0803001 	add	r3, r0, r1
  4d7dcc:	e7802001 	str	r2, [r0, r1]
  4d7dd0:	edc37a13 	fsts	s15, [r3, #76]
  4d7dd4:	edc37a03 	fsts	s15, [r3, #12]
  4d7dd8:	e5832004 	str	r2, [r3, #4]
  4d7ddc:	edc37a04 	fsts	s15, [r3, #16]
  4d7de0:	e5c32008 	strb	r2, [r3, #8]
  4d7de4:	edc37a05 	fsts	s15, [r3, #20]
  4d7de8:	edc37a06 	fsts	s15, [r3, #24]
  4d7dec:	edc37a07 	fsts	s15, [r3, #28]
  4d7df0:	edc37a08 	fsts	s15, [r3, #32]
  4d7df4:	edc37a09 	fsts	s15, [r3, #36]
  4d7df8:	edc37a0a 	fsts	s15, [r3, #40]
  4d7dfc:	edc37a0b 	fsts	s15, [r3, #44]
  4d7e00:	edc37a0c 	fsts	s15, [r3, #48]
  4d7e04:	e5c32034 	strb	r2, [r3, #52]
  4d7e08:	edc37a10 	fsts	s15, [r3, #64]
  4d7e0c:	edc37a0f 	fsts	s15, [r3, #60]
  4d7e10:	edc37a0e 	fsts	s15, [r3, #56]
  4d7e14:	e5832044 	str	r2, [r3, #68]
  4d7e18:	e5c32048 	strb	r2, [r3, #72]
  4d7e1c:	e28cc001 	add	ip, ip, #1	; 0x1
  4d7e20:	e59432dc 	ldr	r3, [r4, #732]
  4d7e24:	e2811050 	add	r1, r1, #80	; 0x50
  4d7e28:	e153000c 	cmp	r3, ip
  4d7e2c:	caffffe4 	bgt	4d7dc4 <_ZN4BoatC2Eb+0x228>
  4d7e30:	e3a03001 	mov	r3, #1	; 0x1
  4d7e34:	e1a00004 	mov	r0, r4
  4d7e38:	e5c43795 	strb	r3, [r4, #1941]
  4d7e3c:	e28dd028 	add	sp, sp, #40	; 0x28
  4d7e40:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4d7e44:	e59f10e0 	ldr	r1, [pc, #224]	; 4d7f2c <_ZN4BoatC2Eb+0x390>
  4d7e48:	e28da008 	add	sl, sp, #8	; 0x8
  4d7e4c:	e1a0000a 	mov	r0, sl
  4d7e50:	e28d8024 	add	r8, sp, #36	; 0x24
  4d7e54:	e08f1001 	add	r1, pc, r1
  4d7e58:	e28d7020 	add	r7, sp, #32	; 0x20
  4d7e5c:	eb0b6478 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  4d7e60:	ebfae5d8 	bl	3915c8 <_Z14GetVideoDriverv>
  4d7e64:	e1a09000 	mov	r9, r0
  4d7e68:	e1a00008 	mov	r0, r8
  4d7e6c:	eb011535 	bl	51d348 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x248c>
  4d7e70:	e59f30b8 	ldr	r3, [pc, #184]	; 4d7f30 <_ZN4BoatC2Eb+0x394>
  4d7e74:	e1a02009 	mov	r2, r9
  4d7e78:	e1a00007 	mov	r0, r7
  4d7e7c:	e08f3003 	add	r3, pc, r3
  4d7e80:	e1a0100a 	mov	r1, sl
  4d7e84:	e58d8000 	str	r8, [sp]
  4d7e88:	eb0b6d54 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  4d7e8c:	e59d3024 	ldr	r3, [sp, #36]
  4d7e90:	e3530000 	cmp	r3, #0	; 0x0
  4d7e94:	0a000003 	beq	4d7ea8 <_ZN4BoatC2Eb+0x30c>
  4d7e98:	e5932000 	ldr	r2, [r3]
  4d7e9c:	e512000c 	ldr	r0, [r2, #-12]
  4d7ea0:	e0830000 	add	r0, r3, r0
  4d7ea4:	ebfac5cc 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4d7ea8:	e3a02000 	mov	r2, #0	; 0x0
  4d7eac:	e28d801c 	add	r8, sp, #28	; 0x1c
  4d7eb0:	e1a03002 	mov	r3, r2
  4d7eb4:	e1a00008 	mov	r0, r8
  4d7eb8:	e1a01007 	mov	r1, r7
  4d7ebc:	eb09ce15 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  4d7ec0:	e7955006 	ldr	r5, [r5, r6]
  4d7ec4:	e1a01008 	mov	r1, r8
  4d7ec8:	e1a00005 	mov	r0, r5
  4d7ecc:	ebfc7332 	bl	3f4b9c <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  4d7ed0:	e1a00008 	mov	r0, r8
  4d7ed4:	ebfc72d2 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  4d7ed8:	e1a00005 	mov	r0, r5
  4d7edc:	ebfc72e6 	bl	3f4a7c <_ZNK5boost13intrusive_ptrIN6glitch5video9CMaterialEEptEv>
  4d7ee0:	e1a05000 	mov	r5, r0
  4d7ee4:	e1a00007 	mov	r0, r7
  4d7ee8:	ebfed146 	bl	48c408 <_ZNK5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEEptEv>
  4d7eec:	e59f1040 	ldr	r1, [pc, #64]	; 4d7f34 <_ZN4BoatC2Eb+0x398>
  4d7ef0:	e08f1001 	add	r1, pc, r1
  4d7ef4:	eb09d874 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  4d7ef8:	e5c50008 	strb	r0, [r5, #8]
  4d7efc:	e1a00007 	mov	r0, r7
  4d7f00:	ebfc7338 	bl	3f4be8 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  4d7f04:	e1a0000a 	mov	r0, sl
  4d7f08:	eb0b6593 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  4d7f0c:	eaffff48 	b	4d7c34 <_ZN4BoatC2Eb+0x98>
  4d7f10:	3cf5c28f 	.word	0x3cf5c28f
  4d7f14:	00000000 	.word	0x00000000
  4d7f18:	009ad8f0 	.word	0x009ad8f0
  4d7f1c:	00004788 	.word	0x00004788
  4d7f20:	00002640 	.word	0x00002640
  4d7f24:	00002e28 	.word	0x00002e28
  4d7f28:	0086ba5c 	.word	0x0086ba5c
  4d7f2c:	00854b80 	.word	0x00854b80
  4d7f30:	0086b800 	.word	0x0086b800
  4d7f34:	008ecfe8 	.word	0x008ecfe8

/* _ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE
 * CLightFactory::createGeometry(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SGeometry*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8263
 * Address: 0x0046c8a0  Size: 0x408
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLightFactory
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8263
 * Status: analysis listing
 */

0046c8a0 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE>:
  46c8a0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  46c8a4:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  46c8a8:	e1a08000 	mov	r8, r0
  46c8ac:	e59d4070 	ldr	r4, [sp, #112]
  46c8b0:	e58d4000 	str	r4, [sp]
  46c8b4:	eb0e8b41 	bl	80f5c0 <_ZN6glitch7collada15CColladaFactory14createGeometryERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverEPNS0_9SGeometryE>
  46c8b8:	e59f1388 	ldr	r1, [pc, #904]	; 46cc48 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3a8>
  46c8bc:	e5940004 	ldr	r0, [r4, #4]
  46c8c0:	e08f1001 	add	r1, pc, r1
  46c8c4:	ebfc128c 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  46c8c8:	e3500000 	cmp	r0, #0	; 0x0
  46c8cc:	0a000094 	beq	46cb24 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x284>
  46c8d0:	e5983000 	ldr	r3, [r8]
  46c8d4:	e3530000 	cmp	r3, #0	; 0x0
  46c8d8:	0a0000a8 	beq	46cb80 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x2e0>
  46c8dc:	e1a01003 	mov	r1, r3
  46c8e0:	e28d0044 	add	r0, sp, #68	; 0x44
  46c8e4:	e5933000 	ldr	r3, [r3]
  46c8e8:	e3a02000 	mov	r2, #0	; 0x0
  46c8ec:	e1a0e00f 	mov	lr, pc
  46c8f0:	e593f014 	ldr	pc, [r3, #20]
  46c8f4:	e59d7044 	ldr	r7, [sp, #68]
  46c8f8:	e3570000 	cmp	r7, #0	; 0x0
  46c8fc:	0a00008b 	beq	46cb30 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x290>
  46c900:	e5974008 	ldr	r4, [r7, #8]
  46c904:	e3540000 	cmp	r4, #0	; 0x0
  46c908:	0a000092 	beq	46cb58 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x2b8>
  46c90c:	e5d4300c 	ldrb	r3, [r4, #12]
  46c910:	e3530001 	cmp	r3, #1	; 0x1
  46c914:	9a00007e 	bls	46cb14 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x274>
  46c918:	e2845024 	add	r5, r4, #36	; 0x24
  46c91c:	e5946008 	ldr	r6, [r4, #8]
  46c920:	e59f3324 	ldr	r3, [pc, #804]	; 46cc4c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3ac>
  46c924:	e1d590bc 	ldrh	r9, [r5, #12]
  46c928:	e1d510ba 	ldrh	r1, [r5, #10]
  46c92c:	e79f3003 	ldr	r3, [pc, r3]
  46c930:	e0020996 	mul	r2, r6, r9
  46c934:	e7d33001 	ldrb	r3, [r3, r1]
  46c938:	e58d101c 	str	r1, [sp, #28]
  46c93c:	e5940024 	ldr	r0, [r4, #36]
  46c940:	e0010399 	mul	r1, r9, r3
  46c944:	e3500000 	cmp	r0, #0	; 0x0
  46c948:	e0020293 	mul	r2, r3, r2
  46c94c:	e58d1024 	str	r1, [sp, #36]
  46c950:	e58d2018 	str	r2, [sp, #24]
  46c954:	0a00009d 	beq	46cbd0 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x330>
  46c958:	e3a01003 	mov	r1, #3	; 0x3
  46c95c:	e3e03000 	mvn	r3, #0	; 0x0
  46c960:	e3a02000 	mov	r2, #0	; 0x0
  46c964:	eb0b5206 	bl	741184 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSEjj>
  46c968:	e5954004 	ldr	r4, [r5, #4]
  46c96c:	e28d2040 	add	r2, sp, #64	; 0x40
  46c970:	e58d2020 	str	r2, [sp, #32]
  46c974:	e0804004 	add	r4, r0, r4
  46c978:	ebfc9312 	bl	3915c8 <_Z14GetVideoDriverv>
  46c97c:	e3a0c000 	mov	ip, #0	; 0x0
  46c980:	e3a03001 	mov	r3, #1	; 0x1
  46c984:	e1a0200c 	mov	r2, ip
  46c988:	e590a000 	ldr	sl, [r0]
  46c98c:	e1a01000 	mov	r1, r0
  46c990:	e58d3008 	str	r3, [sp, #8]
  46c994:	e1a0300c 	mov	r3, ip
  46c998:	e59d0020 	ldr	r0, [sp, #32]
  46c99c:	e58dc000 	str	ip, [sp]
  46c9a0:	e58dc004 	str	ip, [sp, #4]
  46c9a4:	e1a0e00f 	mov	lr, pc
  46c9a8:	e59af058 	ldr	pc, [sl, #88]
  46c9ac:	e59da040 	ldr	sl, [sp, #64]
  46c9b0:	e35a0000 	cmp	sl, #0	; 0x0
  46c9b4:	0a00008f 	beq	46cbf8 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x358>
  46c9b8:	e59ac000 	ldr	ip, [sl]
  46c9bc:	e3a03002 	mov	r3, #2	; 0x2
  46c9c0:	e59f1288 	ldr	r1, [pc, #648]	; 46cc50 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3b0>
  46c9c4:	e3002125 	movw	r2, #293	; 0x125
  46c9c8:	e59d0018 	ldr	r0, [sp, #24]
  46c9cc:	e28db038 	add	fp, sp, #56	; 0x38
  46c9d0:	e59cc00c 	ldr	ip, [ip, #12]
  46c9d4:	e08f1001 	add	r1, pc, r1
  46c9d8:	e58dc014 	str	ip, [sp, #20]
  46c9dc:	ebfc7e32 	bl	38c2ac <_Z11CustomAllocjPKcii>
  46c9e0:	e59d1018 	ldr	r1, [sp, #24]
  46c9e4:	e3a03001 	mov	r3, #1	; 0x1
  46c9e8:	e59dc014 	ldr	ip, [sp, #20]
  46c9ec:	e1a02000 	mov	r2, r0
  46c9f0:	e1a0000a 	mov	r0, sl
  46c9f4:	e12fff3c 	blx	ip
  46c9f8:	e59d1020 	ldr	r1, [sp, #32]
  46c9fc:	e1a0000b 	mov	r0, fp
  46ca00:	e3a02004 	mov	r2, #4	; 0x4
  46ca04:	ebff9fb4 	bl	4548dc <_ZN6glitch5video15SMapBufferWriteC1ERKN5boost13intrusive_ptrINS0_7IBufferEEENS0_19E_BUFFER_MAP_ACCESSE>
  46ca08:	e3560000 	cmp	r6, #0	; 0x0
  46ca0c:	e59d103c 	ldr	r1, [sp, #60]
  46ca10:	da00000e 	ble	46ca50 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1b0>
  46ca14:	e1d520be 	ldrh	r2, [r5, #14]
  46ca18:	e3a03000 	mov	r3, #0	; 0x0
  46ca1c:	ea000000 	b	46ca24 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x184>
  46ca20:	e1d520be 	ldrh	r2, [r5, #14]
  46ca24:	e0020293 	mul	r2, r3, r2
  46ca28:	e0810183 	add	r0, r1, r3, lsl #3
  46ca2c:	e084c002 	add	ip, r4, r2
  46ca30:	eddc7a00 	flds	s15, [ip]
  46ca34:	ee172a90 	fmrs	r2, s15
  46ca38:	e7812183 	str	r2, [r1, r3, lsl #3]
  46ca3c:	e2833001 	add	r3, r3, #1	; 0x1
  46ca40:	eddc7a01 	flds	s15, [ip, #4]
  46ca44:	e1560003 	cmp	r6, r3
  46ca48:	edc07a01 	fsts	s15, [r0, #4]
  46ca4c:	1afffff3 	bne	46ca20 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x180>
  46ca50:	e3540000 	cmp	r4, #0	; 0x0
  46ca54:	0a000003 	beq	46ca68 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1c8>
  46ca58:	e5950000 	ldr	r0, [r5]
  46ca5c:	e3500000 	cmp	r0, #0	; 0x0
  46ca60:	0a000050 	beq	46cba8 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x308>
  46ca64:	ebfc72ec 	bl	38961c <_ZNK6glitch5video7IBuffer5unmapEv>
  46ca68:	e59d0040 	ldr	r0, [sp, #64]
  46ca6c:	e59d3024 	ldr	r3, [sp, #36]
  46ca70:	e3500000 	cmp	r0, #0	; 0x0
  46ca74:	e58d0028 	str	r0, [sp, #40]
  46ca78:	e6ff4073 	uxth	r4, r3
  46ca7c:	0a000002 	beq	46ca8c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1ec>
  46ca80:	e2800004 	add	r0, r0, #4	; 0x4
  46ca84:	e3a01001 	mov	r1, #1	; 0x1
  46ca88:	ebfc686c 	bl	386c40 <__aeabi_uwrite8+0x610>
  46ca8c:	e59d101c 	ldr	r1, [sp, #28]
  46ca90:	e3a03000 	mov	r3, #0	; 0x0
  46ca94:	e1cd93b4 	strh	r9, [sp, #52]
  46ca98:	e58d302c 	str	r3, [sp, #44]
  46ca9c:	e58d1030 	str	r1, [sp, #48]
  46caa0:	e1cd43b6 	strh	r4, [sp, #54]
  46caa4:	e5975008 	ldr	r5, [r7, #8]
  46caa8:	e1550003 	cmp	r5, r3
  46caac:	0a00005b 	beq	46cc20 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x380>
  46cab0:	e2854024 	add	r4, r5, #36	; 0x24
  46cab4:	e28d1028 	add	r1, sp, #40	; 0x28
  46cab8:	e1a00004 	mov	r0, r4
  46cabc:	ebfe1f95 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  46cac0:	e59d302c 	ldr	r3, [sp, #44]
  46cac4:	e1a00005 	mov	r0, r5
  46cac8:	e3a01000 	mov	r1, #0	; 0x0
  46cacc:	e5843004 	str	r3, [r4, #4]
  46cad0:	e1dd23b0 	ldrh	r2, [sp, #48]
  46cad4:	e1c420ba 	strh	r2, [r4, #10]
  46cad8:	e1dd33b4 	ldrh	r3, [sp, #52]
  46cadc:	e1c430bc 	strh	r3, [r4, #12]
  46cae0:	e1dd23b6 	ldrh	r2, [sp, #54]
  46cae4:	e1c420be 	strh	r2, [r4, #14]
  46cae8:	eb0b4c75 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  46caec:	e59d0028 	ldr	r0, [sp, #40]
  46caf0:	e3500000 	cmp	r0, #0	; 0x0
  46caf4:	0a000000 	beq	46cafc <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x25c>
  46caf8:	ebfc72b7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46cafc:	e1a0000b 	mov	r0, fp
  46cb00:	ebffa0a7 	bl	454da4 <_ZN6glitch5video15SMapBufferWriteD1Ev>
  46cb04:	e59d0040 	ldr	r0, [sp, #64]
  46cb08:	e3500000 	cmp	r0, #0	; 0x0
  46cb0c:	0a000000 	beq	46cb14 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x274>
  46cb10:	ebfc72b1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46cb14:	e59d0044 	ldr	r0, [sp, #68]
  46cb18:	e3500000 	cmp	r0, #0	; 0x0
  46cb1c:	0a000000 	beq	46cb24 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x284>
  46cb20:	ebfc72ad 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  46cb24:	e1a00008 	mov	r0, r8
  46cb28:	e28dd04c 	add	sp, sp, #76	; 0x4c
  46cb2c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  46cb30:	e59f011c 	ldr	r0, [pc, #284]	; 46cc54 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3b4>
  46cb34:	e3a010a6 	mov	r1, #166	; 0xa6
  46cb38:	e59f2118 	ldr	r2, [pc, #280]	; 46cc58 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3b8>
  46cb3c:	e59f3118 	ldr	r3, [pc, #280]	; 46cc5c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3bc>
  46cb40:	e08f0000 	add	r0, pc, r0
  46cb44:	e08f2002 	add	r2, pc, r2
  46cb48:	e08f3003 	add	r3, pc, r3
  46cb4c:	ebfc120b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46cb50:	e59d7044 	ldr	r7, [sp, #68]
  46cb54:	eaffff69 	b	46c900 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x60>
  46cb58:	e59f0100 	ldr	r0, [pc, #256]	; 46cc60 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3c0>
  46cb5c:	e3a010a6 	mov	r1, #166	; 0xa6
  46cb60:	e59f20fc 	ldr	r2, [pc, #252]	; 46cc64 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3c4>
  46cb64:	e59f30fc 	ldr	r3, [pc, #252]	; 46cc68 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3c8>
  46cb68:	e08f0000 	add	r0, pc, r0
  46cb6c:	e08f2002 	add	r2, pc, r2
  46cb70:	e08f3003 	add	r3, pc, r3
  46cb74:	ebfc1201 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46cb78:	e5974008 	ldr	r4, [r7, #8]
  46cb7c:	eaffff62 	b	46c90c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x6c>
  46cb80:	e59f00e4 	ldr	r0, [pc, #228]	; 46cc6c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3cc>
  46cb84:	e3a010a6 	mov	r1, #166	; 0xa6
  46cb88:	e59f20e0 	ldr	r2, [pc, #224]	; 46cc70 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3d0>
  46cb8c:	e59f30e0 	ldr	r3, [pc, #224]	; 46cc74 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3d4>
  46cb90:	e08f0000 	add	r0, pc, r0
  46cb94:	e08f2002 	add	r2, pc, r2
  46cb98:	e08f3003 	add	r3, pc, r3
  46cb9c:	ebfc11f7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46cba0:	e5983000 	ldr	r3, [r8]
  46cba4:	eaffff4c 	b	46c8dc <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3c>
  46cba8:	e59f00c8 	ldr	r0, [pc, #200]	; 46cc78 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3d8>
  46cbac:	e3a010a6 	mov	r1, #166	; 0xa6
  46cbb0:	e59f20c4 	ldr	r2, [pc, #196]	; 46cc7c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3dc>
  46cbb4:	e59f30c4 	ldr	r3, [pc, #196]	; 46cc80 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3e0>
  46cbb8:	e08f0000 	add	r0, pc, r0
  46cbbc:	e08f2002 	add	r2, pc, r2
  46cbc0:	e08f3003 	add	r3, pc, r3
  46cbc4:	ebfc11ed 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46cbc8:	e5950000 	ldr	r0, [r5]
  46cbcc:	eaffffa4 	b	46ca64 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x1c4>
  46cbd0:	e59f00ac 	ldr	r0, [pc, #172]	; 46cc84 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3e4>
  46cbd4:	e3a010a6 	mov	r1, #166	; 0xa6
  46cbd8:	e59f20a8 	ldr	r2, [pc, #168]	; 46cc88 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3e8>
  46cbdc:	e59f30a8 	ldr	r3, [pc, #168]	; 46cc8c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3ec>
  46cbe0:	e08f0000 	add	r0, pc, r0
  46cbe4:	e08f2002 	add	r2, pc, r2
  46cbe8:	e08f3003 	add	r3, pc, r3
  46cbec:	ebfc11e3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46cbf0:	e5940024 	ldr	r0, [r4, #36]
  46cbf4:	eaffff57 	b	46c958 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0xb8>
  46cbf8:	e59f0090 	ldr	r0, [pc, #144]	; 46cc90 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3f0>
  46cbfc:	e3a010a6 	mov	r1, #166	; 0xa6
  46cc00:	e59f208c 	ldr	r2, [pc, #140]	; 46cc94 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3f4>
  46cc04:	e59f308c 	ldr	r3, [pc, #140]	; 46cc98 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3f8>
  46cc08:	e08f0000 	add	r0, pc, r0
  46cc0c:	e08f2002 	add	r2, pc, r2
  46cc10:	e08f3003 	add	r3, pc, r3
  46cc14:	ebfc11d9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46cc18:	e59da040 	ldr	sl, [sp, #64]
  46cc1c:	eaffff65 	b	46c9b8 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x118>
  46cc20:	e59f0074 	ldr	r0, [pc, #116]	; 46cc9c <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x3fc>
  46cc24:	e3a010a6 	mov	r1, #166	; 0xa6
  46cc28:	e59f2070 	ldr	r2, [pc, #112]	; 46cca0 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x400>
  46cc2c:	e59f3070 	ldr	r3, [pc, #112]	; 46cca4 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x404>
  46cc30:	e08f0000 	add	r0, pc, r0
  46cc34:	e08f2002 	add	r2, pc, r2
  46cc38:	e08f3003 	add	r3, pc, r3
  46cc3c:	ebfc11cf 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46cc40:	e5975008 	ldr	r5, [r7, #8]
  46cc44:	eaffff99 	b	46cab0 <_ZN13CLightFactory14createGeometryERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverEPNS1_9SGeometryE+0x210>
  46cc48:	008cb5dc 	.word	0x008cb5dc
  46cc4c:	00a19c7c 	.word	0x00a19c7c
  46cc50:	008cb484 	.word	0x008cb484
  46cc54:	008bd254 	.word	0x008bd254
  46cc58:	008ccd60 	.word	0x008ccd60
  46cc5c:	008bd288 	.word	0x008bd288
  46cc60:	008bd22c 	.word	0x008bd22c
  46cc64:	008ccac0 	.word	0x008ccac0
  46cc68:	008bd260 	.word	0x008bd260
  46cc6c:	008bd204 	.word	0x008bd204
  46cc70:	008ccf1c 	.word	0x008ccf1c
  46cc74:	008bd238 	.word	0x008bd238
  46cc78:	008bd1dc 	.word	0x008bd1dc
  46cc7c:	008ccac8 	.word	0x008ccac8
  46cc80:	008bd210 	.word	0x008bd210
  46cc84:	008bd1b4 	.word	0x008bd1b4
  46cc88:	008ccaa0 	.word	0x008ccaa0
  46cc8c:	008bd1e8 	.word	0x008bd1e8
  46cc90:	008bd18c 	.word	0x008bd18c
  46cc94:	008cca78 	.word	0x008cca78
  46cc98:	008bd1c0 	.word	0x008bd1c0
  46cc9c:	008bd164 	.word	0x008bd164
  46cca0:	008cc9f8 	.word	0x008cc9f8
  46cca4:	008bd198 	.word	0x008bd198

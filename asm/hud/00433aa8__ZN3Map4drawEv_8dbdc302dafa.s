/* _ZN3Map4drawEv
 * Map::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35430
 * Address: 0x00433aa8  Size: 0x2e0
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35430
 * Status: analysis listing
 */

00433aa8 <_ZN3Map4drawEv>:
  433aa8:	e59f32b8 	ldr	r3, [pc, #696]	; 433d68 <_ZN3Map4drawEv+0x2c0>
  433aac:	e92d4070 	push	{r4, r5, r6, lr}
  433ab0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  433ab4:	e79f3003 	ldr	r3, [pc, r3]
  433ab8:	ed9f8aa9 	flds	s16, [pc, #676]
  433abc:	e24dd078 	sub	sp, sp, #120	; 0x78
  433ac0:	e1a04000 	mov	r4, r0
  433ac4:	e28d1074 	add	r1, sp, #116	; 0x74
  433ac8:	e5930000 	ldr	r0, [r3]
  433acc:	e28d2070 	add	r2, sp, #112	; 0x70
  433ad0:	ed8d8a1d 	fsts	s16, [sp, #116]
  433ad4:	ed8d8a1c 	fsts	s16, [sp, #112]
  433ad8:	ebfd93d5 	bl	398a34 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  433adc:	e5945004 	ldr	r5, [r4, #4]
  433ae0:	edd48a02 	flds	s17, [r4, #8]
  433ae4:	e1a00005 	mov	r0, r5
  433ae8:	ebfcf4e9 	bl	370e94 <_ZN3glf11GlobalsBaseD1Ev-0x6b4>
  433aec:	ee090a10 	fmsr	s18, r0
  433af0:	e1a00005 	mov	r0, r5
  433af4:	ebfcf5d3 	bl	371248 <_ZN3glf11GlobalsBaseD1Ev-0x300>
  433af8:	ed945a05 	flds	s10, [r4, #20]
  433afc:	ee387a45 	fsubs	s14, s16, s10
  433b00:	edd45a04 	flds	s11, [r4, #16]
  433b04:	e3a03000 	mov	r3, #0	; 0x0
  433b08:	ee676a09 	fmuls	s13, s14, s18
  433b0c:	ee070a90 	fmsr	s15, r0
  433b10:	eeb16a67 	fnegs	s12, s15
  433b14:	e5940050 	ldr	r0, [r4, #80]
  433b18:	ed8d8a11 	fsts	s16, [sp, #68]
  433b1c:	ed8d8a05 	fsts	s16, [sp, #20]
  433b20:	ed8d8a06 	fsts	s16, [sp, #24]
  433b24:	ed8d8a09 	fsts	s16, [sp, #36]
  433b28:	ed8d8a0a 	fsts	s16, [sp, #40]
  433b2c:	ee267a07 	fmuls	s14, s12, s14
  433b30:	ed8d8a0e 	fsts	s16, [sp, #56]
  433b34:	ed8d8a0f 	fsts	s16, [sp, #60]
  433b38:	ed8d8a10 	fsts	s16, [sp, #64]
  433b3c:	e3500000 	cmp	r0, #0	; 0x0
  433b40:	e5cd304c 	strb	r3, [sp, #76]
  433b44:	ee388a65 	fsubs	s16, s16, s11
  433b48:	ee486a27 	fmacs	s13, s16, s15
  433b4c:	ee087a09 	fmacs	s14, s16, s18
  433b50:	ee687aa7 	fmuls	s15, s17, s15
  433b54:	ee085aa6 	fmacs	s10, s17, s13
  433b58:	edcd7a04 	fsts	s15, [sp, #16]
  433b5c:	ee485a87 	fmacs	s11, s17, s14
  433b60:	ed8d5a0c 	fsts	s10, [sp, #48]
  433b64:	ee686a89 	fmuls	s13, s17, s18
  433b68:	edcd5a0b 	fsts	s11, [sp, #44]
  433b6c:	ee287a86 	fmuls	s14, s17, s12
  433b70:	edcd6a08 	fsts	s13, [sp, #32]
  433b74:	edcd6a03 	fsts	s13, [sp, #12]
  433b78:	eef77a00 	fconsts	s15, #112
  433b7c:	ed8d7a07 	fsts	s14, [sp, #28]
  433b80:	edcd7a12 	fsts	s15, [sp, #72]
  433b84:	edcd7a0d 	fsts	s15, [sp, #52]
  433b88:	0a00005b 	beq	433cfc <_ZN3Map4drawEv+0x254>
  433b8c:	e1d415b4 	ldrh	r1, [r4, #84]
  433b90:	e3a02000 	mov	r2, #0	; 0x0
  433b94:	e28d300c 	add	r3, sp, #12	; 0xc
  433b98:	eb0d2c51 	bl	77ece4 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterEtjRKNS_4core8CMatrix4IfEE>
  433b9c:	e5940050 	ldr	r0, [r4, #80]
  433ba0:	e3500000 	cmp	r0, #0	; 0x0
  433ba4:	0a000064 	beq	433d3c <_ZN3Map4drawEv+0x294>
  433ba8:	e3a02000 	mov	r2, #0	; 0x0
  433bac:	e1d415b6 	ldrh	r1, [r4, #86]
  433bb0:	e1a03004 	mov	r3, r4
  433bb4:	e2845050 	add	r5, r4, #80	; 0x50
  433bb8:	eb0d3c29 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  433bbc:	ebfd7681 	bl	3915c8 <_Z14GetVideoDriverv>
  433bc0:	e1a06000 	mov	r6, r0
  433bc4:	e5940050 	ldr	r0, [r4, #80]
  433bc8:	e3500000 	cmp	r0, #0	; 0x0
  433bcc:	03a020ff 	moveq	r2, #255	; 0xff
  433bd0:	0a000001 	beq	433bdc <_ZN3Map4drawEv+0x134>
  433bd4:	eb0c5f96 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  433bd8:	e1a02000 	mov	r2, r0
  433bdc:	e1a01005 	mov	r1, r5
  433be0:	e1a00006 	mov	r0, r6
  433be4:	e3a03000 	mov	r3, #0	; 0x0
  433be8:	eb0d1100 	bl	777ff0 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  433bec:	eddd7a1d 	flds	s15, [sp, #116]
  433bf0:	eefd7ae7 	ftosizs	s15, s15
  433bf4:	e5942020 	ldr	r2, [r4, #32]
  433bf8:	e5941024 	ldr	r1, [r4, #36]
  433bfc:	e3e03000 	mvn	r3, #0	; 0x0
  433c00:	e5945028 	ldr	r5, [r4, #40]
  433c04:	e594002c 	ldr	r0, [r4, #44]
  433c08:	e0625005 	rsb	r5, r2, r5
  433c0c:	e594201c 	ldr	r2, [r4, #28]
  433c10:	e0610000 	rsb	r0, r1, r0
  433c14:	e5941018 	ldr	r1, [r4, #24]
  433c18:	e025efc5 	eor	lr, r5, r5, asr #31
  433c1c:	e04eefc5 	sub	lr, lr, r5, asr #31
  433c20:	e0205fc0 	eor	r5, r0, r0, asr #31
  433c24:	e0455fc0 	sub	r5, r5, r0, asr #31
  433c28:	ee17ca90 	fmrs	ip, s15
  433c2c:	eddd7a1c 	flds	s15, [sp, #112]
  433c30:	eefd7ae7 	ftosizs	s15, s15
  433c34:	e0855002 	add	r5, r5, r2
  433c38:	e08ee001 	add	lr, lr, r1
  433c3c:	e3520000 	cmp	r2, #0	; 0x0
  433c40:	e5cd306f 	strb	r3, [sp, #111]
  433c44:	e00e0e9c 	mul	lr, ip, lr
  433c48:	e5cd3060 	strb	r3, [sp, #96]
  433c4c:	e00c0c91 	mul	ip, r1, ip
  433c50:	e5cd3061 	strb	r3, [sp, #97]
  433c54:	ee170a90 	fmrs	r0, s15
  433c58:	e0050590 	mul	r5, r0, r5
  433c5c:	e5cd3062 	strb	r3, [sp, #98]
  433c60:	e0020092 	mul	r2, r2, r0
  433c64:	e5cd3063 	strb	r3, [sp, #99]
  433c68:	e5cd3064 	strb	r3, [sp, #100]
  433c6c:	e5cd3065 	strb	r3, [sp, #101]
  433c70:	e5cd3066 	strb	r3, [sp, #102]
  433c74:	e5cd3067 	strb	r3, [sp, #103]
  433c78:	e58d505c 	str	r5, [sp, #92]
  433c7c:	e5cd3068 	strb	r3, [sp, #104]
  433c80:	e58d2054 	str	r2, [sp, #84]
  433c84:	e5cd3069 	strb	r3, [sp, #105]
  433c88:	e5cd306a 	strb	r3, [sp, #106]
  433c8c:	e5cd306b 	strb	r3, [sp, #107]
  433c90:	e5cd306c 	strb	r3, [sp, #108]
  433c94:	e5cd306d 	strb	r3, [sp, #109]
  433c98:	e5cd306e 	strb	r3, [sp, #110]
  433c9c:	e58dc050 	str	ip, [sp, #80]
  433ca0:	e58de058 	str	lr, [sp, #88]
  433ca4:	1a000008 	bne	433ccc <_ZN3Map4drawEv+0x224>
  433ca8:	e59f30bc 	ldr	r3, [pc, #188]	; 433d6c <_ZN3Map4drawEv+0x2c4>
  433cac:	e061c00c 	rsb	ip, r1, ip
  433cb0:	e06ce00e 	rsb	lr, ip, lr
  433cb4:	e58de058 	str	lr, [sp, #88]
  433cb8:	e79f3003 	ldr	r3, [pc, r3]
  433cbc:	e583c000 	str	ip, [r3]
  433cc0:	e5943018 	ldr	r3, [r4, #24]
  433cc4:	e2833006 	add	r3, r3, #6	; 0x6
  433cc8:	e58d3050 	str	r3, [sp, #80]
  433ccc:	ebfd763d 	bl	3915c8 <_Z14GetVideoDriverv>
  433cd0:	e3a0e000 	mov	lr, #0	; 0x0
  433cd4:	e2842020 	add	r2, r4, #32	; 0x20
  433cd8:	e28d1050 	add	r1, sp, #80	; 0x50
  433cdc:	e28d3060 	add	r3, sp, #96	; 0x60
  433ce0:	e590c000 	ldr	ip, [r0]
  433ce4:	e58de000 	str	lr, [sp]
  433ce8:	e1a0e00f 	mov	lr, pc
  433cec:	e59cf034 	ldr	pc, [ip, #52]
  433cf0:	e28dd078 	add	sp, sp, #120	; 0x78
  433cf4:	ecbd8b04 	vldmia	sp!, {d8-d9}
  433cf8:	e8bd8070 	pop	{r4, r5, r6, pc}
  433cfc:	e59f006c 	ldr	r0, [pc, #108]	; 433d70 <_ZN3Map4drawEv+0x2c8>
  433d00:	e3a010a6 	mov	r1, #166	; 0xa6
  433d04:	e59f2068 	ldr	r2, [pc, #104]	; 433d74 <_ZN3Map4drawEv+0x2cc>
  433d08:	e59f3068 	ldr	r3, [pc, #104]	; 433d78 <_ZN3Map4drawEv+0x2d0>
  433d0c:	e08f0000 	add	r0, pc, r0
  433d10:	e08f2002 	add	r2, pc, r2
  433d14:	e08f3003 	add	r3, pc, r3
  433d18:	ebfcf598 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  433d1c:	e5940050 	ldr	r0, [r4, #80]
  433d20:	e1d415b4 	ldrh	r1, [r4, #84]
  433d24:	e3a02000 	mov	r2, #0	; 0x0
  433d28:	e28d300c 	add	r3, sp, #12	; 0xc
  433d2c:	eb0d2bec 	bl	77ece4 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterEtjRKNS_4core8CMatrix4IfEE>
  433d30:	e5940050 	ldr	r0, [r4, #80]
  433d34:	e3500000 	cmp	r0, #0	; 0x0
  433d38:	1affff9a 	bne	433ba8 <_ZN3Map4drawEv+0x100>
  433d3c:	e59f0038 	ldr	r0, [pc, #56]	; 433d7c <_ZN3Map4drawEv+0x2d4>
  433d40:	e3a010a6 	mov	r1, #166	; 0xa6
  433d44:	e59f2034 	ldr	r2, [pc, #52]	; 433d80 <_ZN3Map4drawEv+0x2d8>
  433d48:	e59f3034 	ldr	r3, [pc, #52]	; 433d84 <_ZN3Map4drawEv+0x2dc>
  433d4c:	e08f0000 	add	r0, pc, r0
  433d50:	e08f2002 	add	r2, pc, r2
  433d54:	e08f3003 	add	r3, pc, r3
  433d58:	ebfcf588 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  433d5c:	e5940050 	ldr	r0, [r4, #80]
  433d60:	eaffff90 	b	433ba8 <_ZN3Map4drawEv+0x100>
  433d64:	00000000 	.word	0x00000000
  433d68:	00a561d0 	.word	0x00a561d0
  433d6c:	00a5367c 	.word	0x00a5367c
  433d70:	008f6088 	.word	0x008f6088
  433d74:	00903440 	.word	0x00903440
  433d78:	008f60bc 	.word	0x008f60bc
  433d7c:	008f6048 	.word	0x008f6048
  433d80:	00903400 	.word	0x00903400
  433d84:	008f607c 	.word	0x008f607c

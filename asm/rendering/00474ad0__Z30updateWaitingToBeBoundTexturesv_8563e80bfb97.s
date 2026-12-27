/* _Z30updateWaitingToBeBoundTexturesv
 * updateWaitingToBeBoundTextures()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1304
 * Address: 0x00474ad0  Size: 0x720
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:updateWaitingToBeBoundTextures
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1304
 * Status: analysis listing
 */

00474ad0 <_Z30updateWaitingToBeBoundTexturesv>:
  474ad0:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  474ad4:	e59f6700 	ldr	r6, [pc, #1792]	; 4751dc <_Z30updateWaitingToBeBoundTexturesv+0x70c>
  474ad8:	e59f7700 	ldr	r7, [pc, #1792]	; 4751e0 <_Z30updateWaitingToBeBoundTexturesv+0x710>
  474adc:	e24dd044 	sub	sp, sp, #68	; 0x44
  474ae0:	e59f06fc 	ldr	r0, [pc, #1788]	; 4751e4 <_Z30updateWaitingToBeBoundTexturesv+0x714>
  474ae4:	e08f6006 	add	r6, pc, r6
  474ae8:	e08f0000 	add	r0, pc, r0
  474aec:	eb1219d4 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  474af0:	e7962007 	ldr	r2, [r6, r7]
  474af4:	e5923004 	ldr	r3, [r2, #4]
  474af8:	e592b000 	ldr	fp, [r2]
  474afc:	e06b3003 	rsb	r3, fp, r3
  474b00:	e1a03143 	asr	r3, r3, #2
  474b04:	e0832103 	add	r2, r3, r3, lsl #2
  474b08:	e0822202 	add	r2, r2, r2, lsl #4
  474b0c:	e0822402 	add	r2, r2, r2, lsl #8
  474b10:	e0822802 	add	r2, r2, r2, lsl #16
  474b14:	e0833082 	add	r3, r3, r2, lsl #1
  474b18:	e3530000 	cmp	r3, #0	; 0x0
  474b1c:	0a000139 	beq	475008 <_Z30updateWaitingToBeBoundTexturesv+0x538>
  474b20:	e3a09000 	mov	r9, #0	; 0x0
  474b24:	e28d8030 	add	r8, sp, #48	; 0x30
  474b28:	e3050555 	movw	r0, #21845	; 0x5555
  474b2c:	e28d103c 	add	r1, sp, #60	; 0x3c
  474b30:	e3410555 	movt	r0, #5461	; 0x1555
  474b34:	e28d202c 	add	r2, sp, #44	; 0x2c
  474b38:	e2883008 	add	r3, r8, #8	; 0x8
  474b3c:	e1a04009 	mov	r4, r9
  474b40:	e58d0014 	str	r0, [sp, #20]
  474b44:	e1a0a009 	mov	sl, r9
  474b48:	e58d1008 	str	r1, [sp, #8]
  474b4c:	e58d2018 	str	r2, [sp, #24]
  474b50:	e58d301c 	str	r3, [sp, #28]
  474b54:	ea000010 	b	474b9c <_Z30updateWaitingToBeBoundTexturesv+0xcc>
  474b58:	e5d53038 	ldrb	r3, [r5, #56]
  474b5c:	e3130008 	tst	r3, #8	; 0x8
  474b60:	1a000124 	bne	474ff8 <_Z30updateWaitingToBeBoundTexturesv+0x528>
  474b64:	e7962007 	ldr	r2, [r6, r7]
  474b68:	e2844001 	add	r4, r4, #1	; 0x1
  474b6c:	e1a09004 	mov	r9, r4
  474b70:	e5923004 	ldr	r3, [r2, #4]
  474b74:	e592b000 	ldr	fp, [r2]
  474b78:	e06b3003 	rsb	r3, fp, r3
  474b7c:	e1a03143 	asr	r3, r3, #2
  474b80:	e0832103 	add	r2, r3, r3, lsl #2
  474b84:	e0822202 	add	r2, r2, r2, lsl #4
  474b88:	e0822402 	add	r2, r2, r2, lsl #8
  474b8c:	e0822802 	add	r2, r2, r2, lsl #16
  474b90:	e0833082 	add	r3, r3, r2, lsl #1
  474b94:	e1540003 	cmp	r4, r3
  474b98:	2a00011a 	bcs	475008 <_Z30updateWaitingToBeBoundTexturesv+0x538>
  474b9c:	e0899089 	add	r9, r9, r9, lsl #1
  474ba0:	e1a09109 	lsl	r9, r9, #2
  474ba4:	e08bb009 	add	fp, fp, r9
  474ba8:	e59b5008 	ldr	r5, [fp, #8]
  474bac:	e3550000 	cmp	r5, #0	; 0x0
  474bb0:	1affffe8 	bne	474b58 <_Z30updateWaitingToBeBoundTexturesv+0x88>
  474bb4:	e59b0004 	ldr	r0, [fp, #4]
  474bb8:	e3500000 	cmp	r0, #0	; 0x0
  474bbc:	0a000001 	beq	474bc8 <_Z30updateWaitingToBeBoundTexturesv+0xf8>
  474bc0:	ebfc5ffd 	bl	38cbbc <_ZN20MemoryMappedFileRead5closeEv>
  474bc4:	e59b5008 	ldr	r5, [fp, #8]
  474bc8:	e3550000 	cmp	r5, #0	; 0x0
  474bcc:	e58ba008 	str	sl, [fp, #8]
  474bd0:	0a000008 	beq	474bf8 <_Z30updateWaitingToBeBoundTexturesv+0x128>
  474bd4:	e2850004 	add	r0, r5, #4	; 0x4
  474bd8:	e3a01001 	mov	r1, #1	; 0x1
  474bdc:	ebfc4825 	bl	386c78 <__aeabi_uwrite8+0x648>
  474be0:	e3500000 	cmp	r0, #0	; 0x0
  474be4:	1a0000ed 	bne	474fa0 <_Z30updateWaitingToBeBoundTexturesv+0x4d0>
  474be8:	e1a00005 	mov	r0, r5
  474bec:	e5953000 	ldr	r3, [r5]
  474bf0:	e1a0e00f 	mov	lr, pc
  474bf4:	e593f004 	ldr	pc, [r3, #4]
  474bf8:	e7963007 	ldr	r3, [r6, r7]
  474bfc:	e5932004 	ldr	r2, [r3, #4]
  474c00:	e5933000 	ldr	r3, [r3]
  474c04:	e0632002 	rsb	r2, r3, r2
  474c08:	e0835009 	add	r5, r3, r9
  474c0c:	e1a02142 	asr	r2, r2, #2
  474c10:	e0821102 	add	r1, r2, r2, lsl #2
  474c14:	e0811201 	add	r1, r1, r1, lsl #4
  474c18:	e0811401 	add	r1, r1, r1, lsl #8
  474c1c:	e0811801 	add	r1, r1, r1, lsl #16
  474c20:	e0822081 	add	r2, r2, r1, lsl #1
  474c24:	e2422001 	sub	r2, r2, #1	; 0x1
  474c28:	e0822082 	add	r2, r2, r2, lsl #1
  474c2c:	e7931102 	ldr	r1, [r3, r2, lsl #2]
  474c30:	e0832102 	add	r2, r3, r2, lsl #2
  474c34:	e7831009 	str	r1, [r3, r9]
  474c38:	e5923004 	ldr	r3, [r2, #4]
  474c3c:	e5853004 	str	r3, [r5, #4]
  474c40:	e592b008 	ldr	fp, [r2, #8]
  474c44:	e35b0000 	cmp	fp, #0	; 0x0
  474c48:	0a000002 	beq	474c58 <_Z30updateWaitingToBeBoundTexturesv+0x188>
  474c4c:	e28b0004 	add	r0, fp, #4	; 0x4
  474c50:	e3a01001 	mov	r1, #1	; 0x1
  474c54:	ebfc47f9 	bl	386c40 <__aeabi_uwrite8+0x610>
  474c58:	e5959008 	ldr	r9, [r5, #8]
  474c5c:	e585b008 	str	fp, [r5, #8]
  474c60:	e3590000 	cmp	r9, #0	; 0x0
  474c64:	0a000008 	beq	474c8c <_Z30updateWaitingToBeBoundTexturesv+0x1bc>
  474c68:	e2890004 	add	r0, r9, #4	; 0x4
  474c6c:	e3a01001 	mov	r1, #1	; 0x1
  474c70:	ebfc4800 	bl	386c78 <__aeabi_uwrite8+0x648>
  474c74:	e3500000 	cmp	r0, #0	; 0x0
  474c78:	1a0000d3 	bne	474fcc <_Z30updateWaitingToBeBoundTexturesv+0x4fc>
  474c7c:	e1a00009 	mov	r0, r9
  474c80:	e5993000 	ldr	r3, [r9]
  474c84:	e1a0e00f 	mov	lr, pc
  474c88:	e593f004 	ldr	pc, [r3, #4]
  474c8c:	e796b007 	ldr	fp, [r6, r7]
  474c90:	e58da030 	str	sl, [sp, #48]
  474c94:	e58da034 	str	sl, [sp, #52]
  474c98:	e89b0024 	ldm	fp, {r2, r5}
  474c9c:	e58da038 	str	sl, [sp, #56]
  474ca0:	e0623005 	rsb	r3, r2, r5
  474ca4:	e1a03143 	asr	r3, r3, #2
  474ca8:	e0839103 	add	r9, r3, r3, lsl #2
  474cac:	e0899209 	add	r9, r9, r9, lsl #4
  474cb0:	e0899409 	add	r9, r9, r9, lsl #8
  474cb4:	e0899809 	add	r9, r9, r9, lsl #16
  474cb8:	e0839089 	add	r9, r3, r9, lsl #1
  474cbc:	e2593001 	subs	r3, r9, #1	; 0x1
  474cc0:	3a000037 	bcc	474da4 <_Z30updateWaitingToBeBoundTexturesv+0x2d4>
  474cc4:	e0833083 	add	r3, r3, r3, lsl #1
  474cc8:	e0823103 	add	r3, r2, r3, lsl #2
  474ccc:	e58d3004 	str	r3, [sp, #4]
  474cd0:	e1530005 	cmp	r3, r5
  474cd4:	01a0500a 	moveq	r5, sl
  474cd8:	0a000021 	beq	474d64 <_Z30updateWaitingToBeBoundTexturesv+0x294>
  474cdc:	e1a09003 	mov	r9, r3
  474ce0:	ea000006 	b	474d00 <_Z30updateWaitingToBeBoundTexturesv+0x230>
  474ce4:	e1a0000b 	mov	r0, fp
  474ce8:	e59b3000 	ldr	r3, [fp]
  474cec:	e1a0e00f 	mov	lr, pc
  474cf0:	e593f004 	ldr	pc, [r3, #4]
  474cf4:	e289900c 	add	r9, r9, #12	; 0xc
  474cf8:	e1590005 	cmp	r9, r5
  474cfc:	0a000017 	beq	474d60 <_Z30updateWaitingToBeBoundTexturesv+0x290>
  474d00:	e599b008 	ldr	fp, [r9, #8]
  474d04:	e35b0000 	cmp	fp, #0	; 0x0
  474d08:	0afffff9 	beq	474cf4 <_Z30updateWaitingToBeBoundTexturesv+0x224>
  474d0c:	e28b0004 	add	r0, fp, #4	; 0x4
  474d10:	e3a01001 	mov	r1, #1	; 0x1
  474d14:	ebfc47d7 	bl	386c78 <__aeabi_uwrite8+0x648>
  474d18:	e3500000 	cmp	r0, #0	; 0x0
  474d1c:	0afffff0 	beq	474ce4 <_Z30updateWaitingToBeBoundTexturesv+0x214>
  474d20:	e59b1004 	ldr	r1, [fp, #4]
  474d24:	e3510001 	cmp	r1, #1	; 0x1
  474d28:	1afffff1 	bne	474cf4 <_Z30updateWaitingToBeBoundTexturesv+0x224>
  474d2c:	e59b0050 	ldr	r0, [fp, #80]
  474d30:	e3500000 	cmp	r0, #0	; 0x0
  474d34:	e58d003c 	str	r0, [sp, #60]
  474d38:	0a000001 	beq	474d44 <_Z30updateWaitingToBeBoundTexturesv+0x274>
  474d3c:	e2800004 	add	r0, r0, #4	; 0x4
  474d40:	ebfc47be 	bl	386c40 <__aeabi_uwrite8+0x610>
  474d44:	e1a0000b 	mov	r0, fp
  474d48:	e289900c 	add	r9, r9, #12	; 0xc
  474d4c:	eb0baafb 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  474d50:	e59d0008 	ldr	r0, [sp, #8]
  474d54:	ebfdff14 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  474d58:	e1590005 	cmp	r9, r5
  474d5c:	1affffe7 	bne	474d00 <_Z30updateWaitingToBeBoundTexturesv+0x230>
  474d60:	e59d5038 	ldr	r5, [sp, #56]
  474d64:	e7963007 	ldr	r3, [r6, r7]
  474d68:	e59d0004 	ldr	r0, [sp, #4]
  474d6c:	e5830004 	str	r0, [r3, #4]
  474d70:	e3550000 	cmp	r5, #0	; 0x0
  474d74:	0a000008 	beq	474d9c <_Z30updateWaitingToBeBoundTexturesv+0x2cc>
  474d78:	e2850004 	add	r0, r5, #4	; 0x4
  474d7c:	e3a01001 	mov	r1, #1	; 0x1
  474d80:	ebfc47bc 	bl	386c78 <__aeabi_uwrite8+0x648>
  474d84:	e3500000 	cmp	r0, #0	; 0x0
  474d88:	1a000078 	bne	474f70 <_Z30updateWaitingToBeBoundTexturesv+0x4a0>
  474d8c:	e1a00005 	mov	r0, r5
  474d90:	e5953000 	ldr	r3, [r5]
  474d94:	e1a0e00f 	mov	lr, pc
  474d98:	e593f004 	ldr	pc, [r3, #4]
  474d9c:	e2444001 	sub	r4, r4, #1	; 0x1
  474da0:	eaffff6f 	b	474b64 <_Z30updateWaitingToBeBoundTexturesv+0x94>
  474da4:	e59b3008 	ldr	r3, [fp, #8]
  474da8:	e0653003 	rsb	r3, r5, r3
  474dac:	e1a03143 	asr	r3, r3, #2
  474db0:	e0832103 	add	r2, r3, r3, lsl #2
  474db4:	e0822202 	add	r2, r2, r2, lsl #4
  474db8:	e0822402 	add	r2, r2, r2, lsl #8
  474dbc:	e0822802 	add	r2, r2, r2, lsl #16
  474dc0:	e0833082 	add	r3, r3, r2, lsl #1
  474dc4:	e3730001 	cmn	r3, #1	; 0x1
  474dc8:	1a000093 	bne	47501c <_Z30updateWaitingToBeBoundTexturesv+0x54c>
  474dcc:	e59d101c 	ldr	r1, [sp, #28]
  474dd0:	e59d0018 	ldr	r0, [sp, #24]
  474dd4:	e58da024 	str	sl, [sp, #36]
  474dd8:	e58da028 	str	sl, [sp, #40]
  474ddc:	ebfdfee7 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  474de0:	e59bb004 	ldr	fp, [fp, #4]
  474de4:	e065300b 	rsb	r3, r5, fp
  474de8:	e58db004 	str	fp, [sp, #4]
  474dec:	e1a03143 	asr	r3, r3, #2
  474df0:	e0832103 	add	r2, r3, r3, lsl #2
  474df4:	e0822202 	add	r2, r2, r2, lsl #4
  474df8:	e0822402 	add	r2, r2, r2, lsl #8
  474dfc:	e0822802 	add	r2, r2, r2, lsl #16
  474e00:	e0832082 	add	r2, r3, r2, lsl #1
  474e04:	e58d200c 	str	r2, [sp, #12]
  474e08:	e1f01002 	mvns	r1, r2
  474e0c:	e58d1010 	str	r1, [sp, #16]
  474e10:	01a0300b 	moveq	r3, fp
  474e14:	0a000014 	beq	474e6c <_Z30updateWaitingToBeBoundTexturesv+0x39c>
  474e18:	e1a0b001 	mov	fp, r1
  474e1c:	e59d9004 	ldr	r9, [sp, #4]
  474e20:	ea000000 	b	474e28 <_Z30updateWaitingToBeBoundTexturesv+0x358>
  474e24:	e289900c 	add	r9, r9, #12	; 0xc
  474e28:	e3590000 	cmp	r9, #0	; 0x0
  474e2c:	0a00000a 	beq	474e5c <_Z30updateWaitingToBeBoundTexturesv+0x38c>
  474e30:	e59d3024 	ldr	r3, [sp, #36]
  474e34:	e5893000 	str	r3, [r9]
  474e38:	e59d3028 	ldr	r3, [sp, #40]
  474e3c:	e5893004 	str	r3, [r9, #4]
  474e40:	e59d002c 	ldr	r0, [sp, #44]
  474e44:	e3500000 	cmp	r0, #0	; 0x0
  474e48:	e5890008 	str	r0, [r9, #8]
  474e4c:	0a000002 	beq	474e5c <_Z30updateWaitingToBeBoundTexturesv+0x38c>
  474e50:	e2800004 	add	r0, r0, #4	; 0x4
  474e54:	e3a01001 	mov	r1, #1	; 0x1
  474e58:	ebfc4778 	bl	386c40 <__aeabi_uwrite8+0x610>
  474e5c:	e25bb001 	subs	fp, fp, #1	; 0x1
  474e60:	1affffef 	bne	474e24 <_Z30updateWaitingToBeBoundTexturesv+0x354>
  474e64:	e7963007 	ldr	r3, [r6, r7]
  474e68:	e5933004 	ldr	r3, [r3, #4]
  474e6c:	e59d2010 	ldr	r2, [sp, #16]
  474e70:	e1a00005 	mov	r0, r5
  474e74:	e7969007 	ldr	r9, [r6, r7]
  474e78:	e59d1004 	ldr	r1, [sp, #4]
  474e7c:	e082c082 	add	ip, r2, r2, lsl #1
  474e80:	e083c10c 	add	ip, r3, ip, lsl #2
  474e84:	e1a03009 	mov	r3, r9
  474e88:	e1a0200c 	mov	r2, ip
  474e8c:	e589c004 	str	ip, [r9, #4]
  474e90:	eb008064 	bl	495028 <_ZSt22__uninitialized_move_aIP6tuple3IP14CStreamTextureP20MemoryMappedFileReadN5boost13intrusive_ptrIN6glitch5video8ITextureEEEESC_13GameAllocatorISB_EET0_T_SG_SF_RT1_>
  474e94:	e59d300c 	ldr	r3, [sp, #12]
  474e98:	e59d0004 	ldr	r0, [sp, #4]
  474e9c:	e0832083 	add	r2, r3, r3, lsl #1
  474ea0:	e1550000 	cmp	r5, r0
  474ea4:	e5993004 	ldr	r3, [r9, #4]
  474ea8:	e0833102 	add	r3, r3, r2, lsl #2
  474eac:	e5893004 	str	r3, [r9, #4]
  474eb0:	0a00002a 	beq	474f60 <_Z30updateWaitingToBeBoundTexturesv+0x490>
  474eb4:	e1a0b000 	mov	fp, r0
  474eb8:	e58d4004 	str	r4, [sp, #4]
  474ebc:	ea000006 	b	474edc <_Z30updateWaitingToBeBoundTexturesv+0x40c>
  474ec0:	e1a00004 	mov	r0, r4
  474ec4:	e5943000 	ldr	r3, [r4]
  474ec8:	e1a0e00f 	mov	lr, pc
  474ecc:	e593f004 	ldr	pc, [r3, #4]
  474ed0:	e285500c 	add	r5, r5, #12	; 0xc
  474ed4:	e15b0005 	cmp	fp, r5
  474ed8:	0a00001f 	beq	474f5c <_Z30updateWaitingToBeBoundTexturesv+0x48c>
  474edc:	e59d3024 	ldr	r3, [sp, #36]
  474ee0:	e5853000 	str	r3, [r5]
  474ee4:	e59d3028 	ldr	r3, [sp, #40]
  474ee8:	e5853004 	str	r3, [r5, #4]
  474eec:	e59d902c 	ldr	r9, [sp, #44]
  474ef0:	e3590000 	cmp	r9, #0	; 0x0
  474ef4:	0a000002 	beq	474f04 <_Z30updateWaitingToBeBoundTexturesv+0x434>
  474ef8:	e2890004 	add	r0, r9, #4	; 0x4
  474efc:	e3a01001 	mov	r1, #1	; 0x1
  474f00:	ebfc474e 	bl	386c40 <__aeabi_uwrite8+0x610>
  474f04:	e5954008 	ldr	r4, [r5, #8]
  474f08:	e5859008 	str	r9, [r5, #8]
  474f0c:	e3540000 	cmp	r4, #0	; 0x0
  474f10:	0affffee 	beq	474ed0 <_Z30updateWaitingToBeBoundTexturesv+0x400>
  474f14:	e2840004 	add	r0, r4, #4	; 0x4
  474f18:	e3a01001 	mov	r1, #1	; 0x1
  474f1c:	ebfc4755 	bl	386c78 <__aeabi_uwrite8+0x648>
  474f20:	e3500000 	cmp	r0, #0	; 0x0
  474f24:	0affffe5 	beq	474ec0 <_Z30updateWaitingToBeBoundTexturesv+0x3f0>
  474f28:	e5943004 	ldr	r3, [r4, #4]
  474f2c:	e3530001 	cmp	r3, #1	; 0x1
  474f30:	1affffe6 	bne	474ed0 <_Z30updateWaitingToBeBoundTexturesv+0x400>
  474f34:	e2841050 	add	r1, r4, #80	; 0x50
  474f38:	e59d0008 	ldr	r0, [sp, #8]
  474f3c:	ebfdfe8f 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  474f40:	e1a00004 	mov	r0, r4
  474f44:	eb0baa7d 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  474f48:	e285500c 	add	r5, r5, #12	; 0xc
  474f4c:	e59d0008 	ldr	r0, [sp, #8]
  474f50:	ebfdfe95 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  474f54:	e15b0005 	cmp	fp, r5
  474f58:	1affffdf 	bne	474edc <_Z30updateWaitingToBeBoundTexturesv+0x40c>
  474f5c:	e59d4004 	ldr	r4, [sp, #4]
  474f60:	e59d0018 	ldr	r0, [sp, #24]
  474f64:	ebfdfe90 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  474f68:	e59d5038 	ldr	r5, [sp, #56]
  474f6c:	eaffff7f 	b	474d70 <_Z30updateWaitingToBeBoundTexturesv+0x2a0>
  474f70:	e5953004 	ldr	r3, [r5, #4]
  474f74:	e3530001 	cmp	r3, #1	; 0x1
  474f78:	1affff87 	bne	474d9c <_Z30updateWaitingToBeBoundTexturesv+0x2cc>
  474f7c:	e2851050 	add	r1, r5, #80	; 0x50
  474f80:	e59d0008 	ldr	r0, [sp, #8]
  474f84:	ebfdfe7d 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  474f88:	e1a00005 	mov	r0, r5
  474f8c:	eb0baa6b 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  474f90:	e59d0008 	ldr	r0, [sp, #8]
  474f94:	ebfdfe84 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  474f98:	e2444001 	sub	r4, r4, #1	; 0x1
  474f9c:	eafffef0 	b	474b64 <_Z30updateWaitingToBeBoundTexturesv+0x94>
  474fa0:	e5953004 	ldr	r3, [r5, #4]
  474fa4:	e3530001 	cmp	r3, #1	; 0x1
  474fa8:	1affff12 	bne	474bf8 <_Z30updateWaitingToBeBoundTexturesv+0x128>
  474fac:	e2851050 	add	r1, r5, #80	; 0x50
  474fb0:	e59d0008 	ldr	r0, [sp, #8]
  474fb4:	ebfdfe71 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  474fb8:	e1a00005 	mov	r0, r5
  474fbc:	eb0baa5f 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  474fc0:	e59d0008 	ldr	r0, [sp, #8]
  474fc4:	ebfdfe78 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  474fc8:	eaffff0a 	b	474bf8 <_Z30updateWaitingToBeBoundTexturesv+0x128>
  474fcc:	e5993004 	ldr	r3, [r9, #4]
  474fd0:	e3530001 	cmp	r3, #1	; 0x1
  474fd4:	1affff2c 	bne	474c8c <_Z30updateWaitingToBeBoundTexturesv+0x1bc>
  474fd8:	e2891050 	add	r1, r9, #80	; 0x50
  474fdc:	e59d0008 	ldr	r0, [sp, #8]
  474fe0:	ebfdfe66 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  474fe4:	e1a00009 	mov	r0, r9
  474fe8:	eb0baa54 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  474fec:	e59d0008 	ldr	r0, [sp, #8]
  474ff0:	ebfdfe6d 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  474ff4:	eaffff24 	b	474c8c <_Z30updateWaitingToBeBoundTexturesv+0x1bc>
  474ff8:	e1d533b6 	ldrh	r3, [r5, #54]
  474ffc:	e3130002 	tst	r3, #2	; 0x2
  475000:	1afffed7 	bne	474b64 <_Z30updateWaitingToBeBoundTexturesv+0x94>
  475004:	eafffeea 	b	474bb4 <_Z30updateWaitingToBeBoundTexturesv+0xe4>
  475008:	e59f01d8 	ldr	r0, [pc, #472]	; 4751e8 <_Z30updateWaitingToBeBoundTexturesv+0x718>
  47500c:	e08f0000 	add	r0, pc, r0
  475010:	eb121893 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  475014:	e28dd044 	add	sp, sp, #68	; 0x44
  475018:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  47501c:	eb00b267 	bl	4a19c0 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x3f20>
  475020:	e3053555 	movw	r3, #21845	; 0x5555
  475024:	e3413555 	movt	r3, #5461	; 0x1555
  475028:	e0603003 	rsb	r3, r0, r3
  47502c:	e3730001 	cmn	r3, #1	; 0x1
  475030:	1a000066 	bne	4751d0 <_Z30updateWaitingToBeBoundTexturesv+0x700>
  475034:	e2500001 	subs	r0, r0, #1	; 0x1
  475038:	23e01003 	mvncs	r1, #3	; 0x3
  47503c:	258d100c 	strcs	r1, [sp, #12]
  475040:	2a00005d 	bcs	4751bc <_Z30updateWaitingToBeBoundTexturesv+0x6ec>
  475044:	e59d3014 	ldr	r3, [sp, #20]
  475048:	e1500003 	cmp	r0, r3
  47504c:	31a03000 	movcc	r3, r0
  475050:	e3530000 	cmp	r3, #0	; 0x0
  475054:	058da004 	streq	sl, [sp, #4]
  475058:	e0833083 	add	r3, r3, r3, lsl #1
  47505c:	01a0200a 	moveq	r2, sl
  475060:	e1a03103 	lsl	r3, r3, #2
  475064:	e58d300c 	str	r3, [sp, #12]
  475068:	1a000053 	bne	4751bc <_Z30updateWaitingToBeBoundTexturesv+0x6ec>
  47506c:	e0899089 	add	r9, r9, r9, lsl #1
  475070:	e3a0b000 	mov	fp, #0	; 0x0
  475074:	e0829109 	add	r9, r2, r9, lsl #2
  475078:	ea000000 	b	475080 <_Z30updateWaitingToBeBoundTexturesv+0x5b0>
  47507c:	e289900c 	add	r9, r9, #12	; 0xc
  475080:	e3590000 	cmp	r9, #0	; 0x0
  475084:	0a00000a 	beq	4750b4 <_Z30updateWaitingToBeBoundTexturesv+0x5e4>
  475088:	e5983000 	ldr	r3, [r8]
  47508c:	e5893000 	str	r3, [r9]
  475090:	e5983004 	ldr	r3, [r8, #4]
  475094:	e5893004 	str	r3, [r9, #4]
  475098:	e59d0038 	ldr	r0, [sp, #56]
  47509c:	e3500000 	cmp	r0, #0	; 0x0
  4750a0:	e5890008 	str	r0, [r9, #8]
  4750a4:	0a000002 	beq	4750b4 <_Z30updateWaitingToBeBoundTexturesv+0x5e4>
  4750a8:	e2800004 	add	r0, r0, #4	; 0x4
  4750ac:	e3a01001 	mov	r1, #1	; 0x1
  4750b0:	ebfc46e2 	bl	386c40 <__aeabi_uwrite8+0x610>
  4750b4:	e28bb001 	add	fp, fp, #1	; 0x1
  4750b8:	e37b0001 	cmn	fp, #1	; 0x1
  4750bc:	1affffee 	bne	47507c <_Z30updateWaitingToBeBoundTexturesv+0x5ac>
  4750c0:	e7969007 	ldr	r9, [r6, r7]
  4750c4:	e1a01005 	mov	r1, r5
  4750c8:	e59d2004 	ldr	r2, [sp, #4]
  4750cc:	e1a03009 	mov	r3, r9
  4750d0:	e5990000 	ldr	r0, [r9]
  4750d4:	eb007fd3 	bl	495028 <_ZSt22__uninitialized_move_aIP6tuple3IP14CStreamTextureP20MemoryMappedFileReadN5boost13intrusive_ptrIN6glitch5video8ITextureEEEESC_13GameAllocatorISB_EET0_T_SG_SF_RT1_>
  4750d8:	e5991004 	ldr	r1, [r9, #4]
  4750dc:	e1a03009 	mov	r3, r9
  4750e0:	e240200c 	sub	r2, r0, #12	; 0xc
  4750e4:	e1a00005 	mov	r0, r5
  4750e8:	eb007fce 	bl	495028 <_ZSt22__uninitialized_move_aIP6tuple3IP14CStreamTextureP20MemoryMappedFileReadN5boost13intrusive_ptrIN6glitch5video8ITextureEEEESC_13GameAllocatorISB_EET0_T_SG_SF_RT1_>
  4750ec:	e8990820 	ldm	r9, {r5, fp}
  4750f0:	e155000b 	cmp	r5, fp
  4750f4:	e58d0010 	str	r0, [sp, #16]
  4750f8:	01a00005 	moveq	r0, r5
  4750fc:	1a000007 	bne	475120 <_Z30updateWaitingToBeBoundTexturesv+0x650>
  475100:	ea000020 	b	475188 <_Z30updateWaitingToBeBoundTexturesv+0x6b8>
  475104:	e1a00009 	mov	r0, r9
  475108:	e5993000 	ldr	r3, [r9]
  47510c:	e1a0e00f 	mov	lr, pc
  475110:	e593f004 	ldr	pc, [r3, #4]
  475114:	e285500c 	add	r5, r5, #12	; 0xc
  475118:	e15b0005 	cmp	fp, r5
  47511c:	0a000017 	beq	475180 <_Z30updateWaitingToBeBoundTexturesv+0x6b0>
  475120:	e5959008 	ldr	r9, [r5, #8]
  475124:	e3590000 	cmp	r9, #0	; 0x0
  475128:	0afffff9 	beq	475114 <_Z30updateWaitingToBeBoundTexturesv+0x644>
  47512c:	e2890004 	add	r0, r9, #4	; 0x4
  475130:	e3a01001 	mov	r1, #1	; 0x1
  475134:	ebfc46cf 	bl	386c78 <__aeabi_uwrite8+0x648>
  475138:	e3500000 	cmp	r0, #0	; 0x0
  47513c:	0afffff0 	beq	475104 <_Z30updateWaitingToBeBoundTexturesv+0x634>
  475140:	e5991004 	ldr	r1, [r9, #4]
  475144:	e3510001 	cmp	r1, #1	; 0x1
  475148:	1afffff1 	bne	475114 <_Z30updateWaitingToBeBoundTexturesv+0x644>
  47514c:	e5990050 	ldr	r0, [r9, #80]
  475150:	e3500000 	cmp	r0, #0	; 0x0
  475154:	e58d003c 	str	r0, [sp, #60]
  475158:	0a000001 	beq	475164 <_Z30updateWaitingToBeBoundTexturesv+0x694>
  47515c:	e2800004 	add	r0, r0, #4	; 0x4
  475160:	ebfc46b6 	bl	386c40 <__aeabi_uwrite8+0x610>
  475164:	e1a00009 	mov	r0, r9
  475168:	e285500c 	add	r5, r5, #12	; 0xc
  47516c:	eb0ba9f3 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  475170:	e59d0008 	ldr	r0, [sp, #8]
  475174:	ebfdfe0c 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  475178:	e15b0005 	cmp	fp, r5
  47517c:	1affffe7 	bne	475120 <_Z30updateWaitingToBeBoundTexturesv+0x650>
  475180:	e7963007 	ldr	r3, [r6, r7]
  475184:	e5930000 	ldr	r0, [r3]
  475188:	e3500000 	cmp	r0, #0	; 0x0
  47518c:	0a000001 	beq	475198 <_Z30updateWaitingToBeBoundTexturesv+0x6c8>
  475190:	e3a01000 	mov	r1, #0	; 0x0
  475194:	ebfc5c79 	bl	38c380 <_Z10CustomFreePvi>
  475198:	e7963007 	ldr	r3, [r6, r7]
  47519c:	e59d0004 	ldr	r0, [sp, #4]
  4751a0:	e59d100c 	ldr	r1, [sp, #12]
  4751a4:	e59d5038 	ldr	r5, [sp, #56]
  4751a8:	e0802001 	add	r2, r0, r1
  4751ac:	e5832008 	str	r2, [r3, #8]
  4751b0:	e59d2010 	ldr	r2, [sp, #16]
  4751b4:	e8830005 	stm	r3, {r0, r2}
  4751b8:	eafffeec 	b	474d70 <_Z30updateWaitingToBeBoundTexturesv+0x2a0>
  4751bc:	e59d000c 	ldr	r0, [sp, #12]
  4751c0:	ebfc5c68 	bl	38c368 <_Z11CustomAllocj>
  4751c4:	e58d0004 	str	r0, [sp, #4]
  4751c8:	e1a02000 	mov	r2, r0
  4751cc:	eaffffa6 	b	47506c <_Z30updateWaitingToBeBoundTexturesv+0x59c>
  4751d0:	e59f0014 	ldr	r0, [pc, #20]	; 4751ec <_Z30updateWaitingToBeBoundTexturesv+0x71c>
  4751d4:	e08f0000 	add	r0, pc, r0
  4751d8:	eb1f10d4 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  4751dc:	00a109c0 	.word	0x00a109c0
  4751e0:	000047d4 	.word	0x000047d4
  4751e4:	00baaeac 	.word	0x00baaeac
  4751e8:	00baa988 	.word	0x00baa988
  4751ec:	0081a5d4 	.word	0x0081a5d4

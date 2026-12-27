/* _ZN11Application16InitRenderTargetEv
 * Application::InitRenderTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2479
 * Address: 0x00395a34  Size: 0xab0
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 2479
 * Status: analysis listing
 */

00395a34 <_ZN11Application16InitRenderTargetEv>:
  395a34:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  395a38:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  395a3c:	e59f49ec 	ldr	r4, [pc, #2540]	; 396430 <_ZN11Application16InitRenderTargetEv+0x9fc>
  395a40:	e58d001c 	str	r0, [sp, #28]
  395a44:	ebffeedf 	bl	3915c8 <_Z14GetVideoDriverv>
  395a48:	e08f4004 	add	r4, pc, r4
  395a4c:	e59060b4 	ldr	r6, [r0, #180]
  395a50:	e1a05000 	mov	r5, r0
  395a54:	e5163004 	ldr	r3, [r6, #-4]
  395a58:	e3530000 	cmp	r3, #0	; 0x0
  395a5c:	0a0001d0 	beq	3961a4 <_ZN11Application16InitRenderTargetEv+0x770>
  395a60:	e593100c 	ldr	r1, [r3, #12]
  395a64:	e28d9044 	add	r9, sp, #68	; 0x44
  395a68:	e59f69c4 	ldr	r6, [pc, #2500]	; 396434 <_ZN11Application16InitRenderTargetEv+0xa00>
  395a6c:	e3a02000 	mov	r2, #0	; 0x0
  395a70:	e1a00005 	mov	r0, r5
  395a74:	e59fa9bc 	ldr	sl, [pc, #2492]	; 396438 <_ZN11Application16InitRenderTargetEv+0xa04>
  395a78:	e58d1014 	str	r1, [sp, #20]
  395a7c:	e3a01001 	mov	r1, #1	; 0x1
  395a80:	e5933010 	ldr	r3, [r3, #16]
  395a84:	e1a07001 	mov	r7, r1
  395a88:	e28db024 	add	fp, sp, #36	; 0x24
  395a8c:	e58d3018 	str	r3, [sp, #24]
  395a90:	e59d8018 	ldr	r8, [sp, #24]
  395a94:	e59d3014 	ldr	r3, [sp, #20]
  395a98:	e58d8048 	str	r8, [sp, #72]
  395a9c:	e28d8084 	add	r8, sp, #132	; 0x84
  395aa0:	e58d3044 	str	r3, [sp, #68]
  395aa4:	e5953078 	ldr	r3, [r5, #120]
  395aa8:	e595c000 	ldr	ip, [r5]
  395aac:	e0033001 	and	r3, r3, r1
  395ab0:	e58d3010 	str	r3, [sp, #16]
  395ab4:	e1a0e00f 	mov	lr, pc
  395ab8:	e59cf084 	ldr	pc, [ip, #132]
  395abc:	e8990003 	ldm	r9, {r0, r1}
  395ac0:	e794c006 	ldr	ip, [r4, r6]
  395ac4:	e28de034 	add	lr, sp, #52	; 0x34
  395ac8:	e3a03000 	mov	r3, #0	; 0x0
  395acc:	e58d7024 	str	r7, [sp, #36]
  395ad0:	e88e0003 	stm	lr, {r0, r1}
  395ad4:	e3a0100c 	mov	r1, #12	; 0xc
  395ad8:	e58d302c 	str	r3, [sp, #44]
  395adc:	e28d2088 	add	r2, sp, #136	; 0x88
  395ae0:	e58d1028 	str	r1, [sp, #40]
  395ae4:	e58d3030 	str	r3, [sp, #48]
  395ae8:	e5cd3040 	strb	r3, [sp, #64]
  395aec:	e5cd3042 	strb	r3, [sp, #66]
  395af0:	e58d703c 	str	r7, [sp, #60]
  395af4:	e5cd7041 	strb	r7, [sp, #65]
  395af8:	e794a00a 	ldr	sl, [r4, sl]
  395afc:	e59ce000 	ldr	lr, [ip]
  395b00:	e522e028 	str	lr, [r2, #-40]!
  395b04:	e1a00002 	mov	r0, r2
  395b08:	e58c3000 	str	r3, [ip]
  395b0c:	e5ca3000 	strb	r3, [sl]
  395b10:	eb017ba5 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  395b14:	e59f2920 	ldr	r2, [pc, #2336]	; 39643c <_ZN11Application16InitRenderTargetEv+0xa08>
  395b18:	e59510c8 	ldr	r1, [r5, #200]
  395b1c:	e1a00008 	mov	r0, r8
  395b20:	e08f2002 	add	r2, pc, r2
  395b24:	e1a0300b 	mov	r3, fp
  395b28:	e58d7000 	str	r7, [sp]
  395b2c:	eb0f16d5 	bl	75b688 <_ZN6glitch5video15CTextureManager10addTextureEPKcRKNS0_12STextureDescEb>
  395b30:	e59d0084 	ldr	r0, [sp, #132]
  395b34:	e3500000 	cmp	r0, #0	; 0x0
  395b38:	e58d005c 	str	r0, [sp, #92]
  395b3c:	01a02000 	moveq	r2, r0
  395b40:	0a000003 	beq	395b54 <_ZN11Application16InitRenderTargetEv+0x120>
  395b44:	e2800004 	add	r0, r0, #4	; 0x4
  395b48:	e1a01007 	mov	r1, r7
  395b4c:	ebffc43b 	bl	386c40 <__aeabi_uwrite8+0x610>
  395b50:	e59d205c 	ldr	r2, [sp, #92]
  395b54:	e7947006 	ldr	r7, [r4, r6]
  395b58:	e28d0088 	add	r0, sp, #136	; 0x88
  395b5c:	e5973000 	ldr	r3, [r7]
  395b60:	e5872000 	str	r2, [r7]
  395b64:	e520302c 	str	r3, [r0, #-44]!
  395b68:	eb017b8f 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  395b6c:	e1a00008 	mov	r0, r8
  395b70:	eb017b8d 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  395b74:	e5970000 	ldr	r0, [r7]
  395b78:	e3500000 	cmp	r0, #0	; 0x0
  395b7c:	0a000192 	beq	3961cc <_ZN11Application16InitRenderTargetEv+0x798>
  395b80:	e3a01000 	mov	r1, #0	; 0x0
  395b84:	eb0f23b9 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  395b88:	e7947006 	ldr	r7, [r4, r6]
  395b8c:	e5970000 	ldr	r0, [r7]
  395b90:	e3500000 	cmp	r0, #0	; 0x0
  395b94:	0a00019b 	beq	396208 <_ZN11Application16InitRenderTargetEv+0x7d4>
  395b98:	e3a01000 	mov	r1, #0	; 0x0
  395b9c:	eb0f23c5 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  395ba0:	e7947006 	ldr	r7, [r4, r6]
  395ba4:	e597a000 	ldr	sl, [r7]
  395ba8:	e35a0000 	cmp	sl, #0	; 0x0
  395bac:	0a0001a4 	beq	396244 <_ZN11Application16InitRenderTargetEv+0x810>
  395bb0:	e3a01000 	mov	r1, #0	; 0x0
  395bb4:	e3a02002 	mov	r2, #2	; 0x2
  395bb8:	e1a0000a 	mov	r0, sl
  395bbc:	e28d8080 	add	r8, sp, #128	; 0x80
  395bc0:	eb0f23c8 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  395bc4:	e1a0000a 	mov	r0, sl
  395bc8:	e3a01001 	mov	r1, #1	; 0x1
  395bcc:	e3a02002 	mov	r2, #2	; 0x2
  395bd0:	eb0f23c4 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  395bd4:	e3a01002 	mov	r1, #2	; 0x2
  395bd8:	e1a02001 	mov	r2, r1
  395bdc:	e1a0000a 	mov	r0, sl
  395be0:	eb0f23c0 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  395be4:	e7943006 	ldr	r3, [r4, r6]
  395be8:	e28d0088 	add	r0, sp, #136	; 0x88
  395bec:	e3a01000 	mov	r1, #0	; 0x0
  395bf0:	e3a07001 	mov	r7, #1	; 0x1
  395bf4:	e5932004 	ldr	r2, [r3, #4]
  395bf8:	e5831004 	str	r1, [r3, #4]
  395bfc:	e5202030 	str	r2, [r0, #-48]!
  395c00:	eb017b69 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  395c04:	e59f2834 	ldr	r2, [pc, #2100]	; 396440 <_ZN11Application16InitRenderTargetEv+0xa0c>
  395c08:	e59510c8 	ldr	r1, [r5, #200]
  395c0c:	e1a00008 	mov	r0, r8
  395c10:	e08f2002 	add	r2, pc, r2
  395c14:	e1a0300b 	mov	r3, fp
  395c18:	e58d7000 	str	r7, [sp]
  395c1c:	eb0f1699 	bl	75b688 <_ZN6glitch5video15CTextureManager10addTextureEPKcRKNS0_12STextureDescEb>
  395c20:	e59d0080 	ldr	r0, [sp, #128]
  395c24:	e3500000 	cmp	r0, #0	; 0x0
  395c28:	e58d0054 	str	r0, [sp, #84]
  395c2c:	01a02000 	moveq	r2, r0
  395c30:	0a000003 	beq	395c44 <_ZN11Application16InitRenderTargetEv+0x210>
  395c34:	e2800004 	add	r0, r0, #4	; 0x4
  395c38:	e1a01007 	mov	r1, r7
  395c3c:	ebffc3ff 	bl	386c40 <__aeabi_uwrite8+0x610>
  395c40:	e59d2054 	ldr	r2, [sp, #84]
  395c44:	e7947006 	ldr	r7, [r4, r6]
  395c48:	e28d0088 	add	r0, sp, #136	; 0x88
  395c4c:	e5973004 	ldr	r3, [r7, #4]
  395c50:	e5872004 	str	r2, [r7, #4]
  395c54:	e5203034 	str	r3, [r0, #-52]!
  395c58:	eb017b53 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  395c5c:	e1a00008 	mov	r0, r8
  395c60:	eb017b51 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  395c64:	e5970004 	ldr	r0, [r7, #4]
  395c68:	e3500000 	cmp	r0, #0	; 0x0
  395c6c:	0a00017e 	beq	39626c <_ZN11Application16InitRenderTargetEv+0x838>
  395c70:	e3a01000 	mov	r1, #0	; 0x0
  395c74:	eb0f237d 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  395c78:	e7947006 	ldr	r7, [r4, r6]
  395c7c:	e5970004 	ldr	r0, [r7, #4]
  395c80:	e3500000 	cmp	r0, #0	; 0x0
  395c84:	0a000187 	beq	3962a8 <_ZN11Application16InitRenderTargetEv+0x874>
  395c88:	e3a01000 	mov	r1, #0	; 0x0
  395c8c:	eb0f2389 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  395c90:	e7947006 	ldr	r7, [r4, r6]
  395c94:	e5978004 	ldr	r8, [r7, #4]
  395c98:	e3580000 	cmp	r8, #0	; 0x0
  395c9c:	0a000190 	beq	3962e4 <_ZN11Application16InitRenderTargetEv+0x8b0>
  395ca0:	e3a01000 	mov	r1, #0	; 0x0
  395ca4:	e3a02002 	mov	r2, #2	; 0x2
  395ca8:	e1a00008 	mov	r0, r8
  395cac:	e59fa790 	ldr	sl, [pc, #1936]	; 396444 <_ZN11Application16InitRenderTargetEv+0xa10>
  395cb0:	eb0f238c 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  395cb4:	e1a00008 	mov	r0, r8
  395cb8:	e3a01001 	mov	r1, #1	; 0x1
  395cbc:	e3a02002 	mov	r2, #2	; 0x2
  395cc0:	eb0f2388 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  395cc4:	e3a01002 	mov	r1, #2	; 0x2
  395cc8:	e1a00008 	mov	r0, r8
  395ccc:	e1a02001 	mov	r2, r1
  395cd0:	eb0f2384 	bl	75eae8 <_ZN6glitch5video8ITexture7setWrapENS0_15E_TEXTURE_COORDENS0_15E_TEXTURE_CLAMPE>
  395cd4:	e794300a 	ldr	r3, [r4, sl]
  395cd8:	e3a02000 	mov	r2, #0	; 0x0
  395cdc:	e5930000 	ldr	r0, [r3]
  395ce0:	e5832000 	str	r2, [r3]
  395ce4:	e1500002 	cmp	r0, r2
  395ce8:	0a000000 	beq	395cf0 <_ZN11Application16InitRenderTargetEv+0x2bc>
  395cec:	ebffce3a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395cf0:	e595c000 	ldr	ip, [r5]
  395cf4:	e28d007c 	add	r0, sp, #124	; 0x7c
  395cf8:	e1a01005 	mov	r1, r5
  395cfc:	e1a02009 	mov	r2, r9
  395d00:	e3a0302b 	mov	r3, #43	; 0x2b
  395d04:	e1a0e00f 	mov	lr, pc
  395d08:	e59cf064 	ldr	pc, [ip, #100]
  395d0c:	e59d707c 	ldr	r7, [sp, #124]
  395d10:	e3570000 	cmp	r7, #0	; 0x0
  395d14:	0a000002 	beq	395d24 <_ZN11Application16InitRenderTargetEv+0x2f0>
  395d18:	e2870004 	add	r0, r7, #4	; 0x4
  395d1c:	e3a01001 	mov	r1, #1	; 0x1
  395d20:	ebffc3c6 	bl	386c40 <__aeabi_uwrite8+0x610>
  395d24:	e794300a 	ldr	r3, [r4, sl]
  395d28:	e5930000 	ldr	r0, [r3]
  395d2c:	e5837000 	str	r7, [r3]
  395d30:	e3500000 	cmp	r0, #0	; 0x0
  395d34:	0a000000 	beq	395d3c <_ZN11Application16InitRenderTargetEv+0x308>
  395d38:	ebffce27 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395d3c:	e59d007c 	ldr	r0, [sp, #124]
  395d40:	e3500000 	cmp	r0, #0	; 0x0
  395d44:	0a000000 	beq	395d4c <_ZN11Application16InitRenderTargetEv+0x318>
  395d48:	ebffce23 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395d4c:	e794300a 	ldr	r3, [r4, sl]
  395d50:	e3a02000 	mov	r2, #0	; 0x0
  395d54:	e5930004 	ldr	r0, [r3, #4]
  395d58:	e5832004 	str	r2, [r3, #4]
  395d5c:	e1500002 	cmp	r0, r2
  395d60:	0a000000 	beq	395d68 <_ZN11Application16InitRenderTargetEv+0x334>
  395d64:	ebffce1c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395d68:	e1a02009 	mov	r2, r9
  395d6c:	e595c000 	ldr	ip, [r5]
  395d70:	e28d0078 	add	r0, sp, #120	; 0x78
  395d74:	e1a01005 	mov	r1, r5
  395d78:	e3a0302b 	mov	r3, #43	; 0x2b
  395d7c:	e1a0e00f 	mov	lr, pc
  395d80:	e59cf064 	ldr	pc, [ip, #100]
  395d84:	e59d7078 	ldr	r7, [sp, #120]
  395d88:	e3570000 	cmp	r7, #0	; 0x0
  395d8c:	0a000002 	beq	395d9c <_ZN11Application16InitRenderTargetEv+0x368>
  395d90:	e2870004 	add	r0, r7, #4	; 0x4
  395d94:	e3a01001 	mov	r1, #1	; 0x1
  395d98:	ebffc3a8 	bl	386c40 <__aeabi_uwrite8+0x610>
  395d9c:	e794300a 	ldr	r3, [r4, sl]
  395da0:	e5930004 	ldr	r0, [r3, #4]
  395da4:	e5837004 	str	r7, [r3, #4]
  395da8:	e3500000 	cmp	r0, #0	; 0x0
  395dac:	0a000000 	beq	395db4 <_ZN11Application16InitRenderTargetEv+0x380>
  395db0:	ebffce09 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395db4:	e59d0078 	ldr	r0, [sp, #120]
  395db8:	e3500000 	cmp	r0, #0	; 0x0
  395dbc:	0a000000 	beq	395dc4 <_ZN11Application16InitRenderTargetEv+0x390>
  395dc0:	ebffce05 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395dc4:	e59f767c 	ldr	r7, [pc, #1660]	; 396448 <_ZN11Application16InitRenderTargetEv+0xa14>
  395dc8:	e1a00005 	mov	r0, r5
  395dcc:	e59d2010 	ldr	r2, [sp, #16]
  395dd0:	e3a01001 	mov	r1, #1	; 0x1
  395dd4:	e5953000 	ldr	r3, [r5]
  395dd8:	e1a0e00f 	mov	lr, pc
  395ddc:	e593f084 	ldr	pc, [r3, #132]
  395de0:	e7943007 	ldr	r3, [r4, r7]
  395de4:	e3a02000 	mov	r2, #0	; 0x0
  395de8:	e5930000 	ldr	r0, [r3]
  395dec:	e5832000 	str	r2, [r3]
  395df0:	e1500002 	cmp	r0, r2
  395df4:	0a000000 	beq	395dfc <_ZN11Application16InitRenderTargetEv+0x3c8>
  395df8:	ebffcdf7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395dfc:	e28d1074 	add	r1, sp, #116	; 0x74
  395e00:	e3e02000 	mvn	r2, #0	; 0x0
  395e04:	e58d1010 	str	r1, [sp, #16]
  395e08:	e1a00001 	mov	r0, r1
  395e0c:	e5953000 	ldr	r3, [r5]
  395e10:	e1a01005 	mov	r1, r5
  395e14:	e1a0e00f 	mov	lr, pc
  395e18:	e593f06c 	ldr	pc, [r3, #108]
  395e1c:	e59d8074 	ldr	r8, [sp, #116]
  395e20:	e3580000 	cmp	r8, #0	; 0x0
  395e24:	0a000002 	beq	395e34 <_ZN11Application16InitRenderTargetEv+0x400>
  395e28:	e2880004 	add	r0, r8, #4	; 0x4
  395e2c:	e3a01001 	mov	r1, #1	; 0x1
  395e30:	ebffc382 	bl	386c40 <__aeabi_uwrite8+0x610>
  395e34:	e7943007 	ldr	r3, [r4, r7]
  395e38:	e5930000 	ldr	r0, [r3]
  395e3c:	e5838000 	str	r8, [r3]
  395e40:	e3500000 	cmp	r0, #0	; 0x0
  395e44:	0a000000 	beq	395e4c <_ZN11Application16InitRenderTargetEv+0x418>
  395e48:	ebffcde3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395e4c:	e59d0074 	ldr	r0, [sp, #116]
  395e50:	e3500000 	cmp	r0, #0	; 0x0
  395e54:	0a000000 	beq	395e5c <_ZN11Application16InitRenderTargetEv+0x428>
  395e58:	ebffcddf 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395e5c:	e794b007 	ldr	fp, [r4, r7]
  395e60:	e3a09000 	mov	r9, #0	; 0x0
  395e64:	e7942006 	ldr	r2, [r4, r6]
  395e68:	e1a01009 	mov	r1, r9
  395e6c:	e1a03009 	mov	r3, r9
  395e70:	e59b8000 	ldr	r8, [fp]
  395e74:	e1a00008 	mov	r0, r8
  395e78:	e598c000 	ldr	ip, [r8]
  395e7c:	e58d9000 	str	r9, [sp]
  395e80:	e1a0e00f 	mov	lr, pc
  395e84:	e59cf024 	ldr	pc, [ip, #36]
  395e88:	e1a00008 	mov	r0, r8
  395e8c:	e5983000 	ldr	r3, [r8]
  395e90:	e3a01001 	mov	r1, #1	; 0x1
  395e94:	e794200a 	ldr	r2, [r4, sl]
  395e98:	e1a0e00f 	mov	lr, pc
  395e9c:	e593f020 	ldr	pc, [r3, #32]
  395ea0:	e59b0004 	ldr	r0, [fp, #4]
  395ea4:	e58b9004 	str	r9, [fp, #4]
  395ea8:	e1500009 	cmp	r0, r9
  395eac:	0a000000 	beq	395eb4 <_ZN11Application16InitRenderTargetEv+0x480>
  395eb0:	ebffcdc9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395eb4:	e59d0010 	ldr	r0, [sp, #16]
  395eb8:	e1a01005 	mov	r1, r5
  395ebc:	e5953000 	ldr	r3, [r5]
  395ec0:	e3e02000 	mvn	r2, #0	; 0x0
  395ec4:	e1a0e00f 	mov	lr, pc
  395ec8:	e593f06c 	ldr	pc, [r3, #108]
  395ecc:	e59d8074 	ldr	r8, [sp, #116]
  395ed0:	e3580000 	cmp	r8, #0	; 0x0
  395ed4:	0a000002 	beq	395ee4 <_ZN11Application16InitRenderTargetEv+0x4b0>
  395ed8:	e2880004 	add	r0, r8, #4	; 0x4
  395edc:	e3a01001 	mov	r1, #1	; 0x1
  395ee0:	ebffc356 	bl	386c40 <__aeabi_uwrite8+0x610>
  395ee4:	e7943007 	ldr	r3, [r4, r7]
  395ee8:	e5930004 	ldr	r0, [r3, #4]
  395eec:	e5838004 	str	r8, [r3, #4]
  395ef0:	e3500000 	cmp	r0, #0	; 0x0
  395ef4:	0a000000 	beq	395efc <_ZN11Application16InitRenderTargetEv+0x4c8>
  395ef8:	ebffcdb7 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395efc:	e59d0074 	ldr	r0, [sp, #116]
  395f00:	e3500000 	cmp	r0, #0	; 0x0
  395f04:	0a000000 	beq	395f0c <_ZN11Application16InitRenderTargetEv+0x4d8>
  395f08:	ebffcdb3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  395f0c:	e7940007 	ldr	r0, [r4, r7]
  395f10:	e3a07000 	mov	r7, #0	; 0x0
  395f14:	e7942006 	ldr	r2, [r4, r6]
  395f18:	e1a03007 	mov	r3, r7
  395f1c:	e1a01007 	mov	r1, r7
  395f20:	e59f9524 	ldr	r9, [pc, #1316]	; 39644c <_ZN11Application16InitRenderTargetEv+0xa18>
  395f24:	e5908004 	ldr	r8, [r0, #4]
  395f28:	e2822004 	add	r2, r2, #4	; 0x4
  395f2c:	e28db070 	add	fp, sp, #112	; 0x70
  395f30:	e1a00008 	mov	r0, r8
  395f34:	e598c000 	ldr	ip, [r8]
  395f38:	e58d7000 	str	r7, [sp]
  395f3c:	e1a0e00f 	mov	lr, pc
  395f40:	e59cf024 	ldr	pc, [ip, #36]
  395f44:	e794200a 	ldr	r2, [r4, sl]
  395f48:	e5983000 	ldr	r3, [r8]
  395f4c:	e1a00008 	mov	r0, r8
  395f50:	e3a01001 	mov	r1, #1	; 0x1
  395f54:	e2822004 	add	r2, r2, #4	; 0x4
  395f58:	e1a0e00f 	mov	lr, pc
  395f5c:	e593f020 	ldr	pc, [r3, #32]
  395f60:	e7941009 	ldr	r1, [r4, r9]
  395f64:	e59f34e4 	ldr	r3, [pc, #1252]	; 396450 <_ZN11Application16InitRenderTargetEv+0xa1c>
  395f68:	e28d0088 	add	r0, sp, #136	; 0x88
  395f6c:	e59dc044 	ldr	ip, [sp, #68]
  395f70:	e5918000 	ldr	r8, [r1]
  395f74:	e7942003 	ldr	r2, [r4, r3]
  395f78:	e59f34d4 	ldr	r3, [pc, #1236]	; 396454 <_ZN11Application16InitRenderTargetEv+0xa20>
  395f7c:	e59de048 	ldr	lr, [sp, #72]
  395f80:	e5208020 	str	r8, [r0, #-32]!
  395f84:	e7943003 	ldr	r3, [r4, r3]
  395f88:	e59d8018 	ldr	r8, [sp, #24]
  395f8c:	e59da014 	ldr	sl, [sp, #20]
  395f90:	e583e00c 	str	lr, [r3, #12]
  395f94:	e583c008 	str	ip, [r3, #8]
  395f98:	e582800c 	str	r8, [r2, #12]
  395f9c:	e582a008 	str	sl, [r2, #8]
  395fa0:	e5817000 	str	r7, [r1]
  395fa4:	e5827000 	str	r7, [r2]
  395fa8:	e5827004 	str	r7, [r2, #4]
  395fac:	e5837000 	str	r7, [r3]
  395fb0:	e5837004 	str	r7, [r3, #4]
  395fb4:	eb017a9a 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  395fb8:	e1a0000b 	mov	r0, fp
  395fbc:	e3a02006 	mov	r2, #6	; 0x6
  395fc0:	e1a03007 	mov	r3, r7
  395fc4:	e59510c4 	ldr	r1, [r5, #196]
  395fc8:	eb0ef7bc 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  395fcc:	e59d0070 	ldr	r0, [sp, #112]
  395fd0:	e1500007 	cmp	r0, r7
  395fd4:	e58d0050 	str	r0, [sp, #80]
  395fd8:	01a02000 	moveq	r2, r0
  395fdc:	0a000002 	beq	395fec <_ZN11Application16InitRenderTargetEv+0x5b8>
  395fe0:	e3a01001 	mov	r1, #1	; 0x1
  395fe4:	ebffc315 	bl	386c40 <__aeabi_uwrite8+0x610>
  395fe8:	e59d2050 	ldr	r2, [sp, #80]
  395fec:	e7948009 	ldr	r8, [r4, r9]
  395ff0:	e28d0088 	add	r0, sp, #136	; 0x88
  395ff4:	e5983000 	ldr	r3, [r8]
  395ff8:	e5882000 	str	r2, [r8]
  395ffc:	e5203038 	str	r3, [r0, #-56]!
  396000:	eb017a87 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  396004:	e1a0000b 	mov	r0, fp
  396008:	eb017a85 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  39600c:	e5987000 	ldr	r7, [r8]
  396010:	e3570000 	cmp	r7, #0	; 0x0
  396014:	11a0a007 	movne	sl, r7
  396018:	0a0000bb 	beq	39630c <_ZN11Application16InitRenderTargetEv+0x8d8>
  39601c:	e5970004 	ldr	r0, [r7, #4]
  396020:	e3500000 	cmp	r0, #0	; 0x0
  396024:	0a0000d3 	beq	396378 <_ZN11Application16InitRenderTargetEv+0x944>
  396028:	e3a02000 	mov	r2, #0	; 0x0
  39602c:	e3a01002 	mov	r1, #2	; 0x2
  396030:	e1a03002 	mov	r3, r2
  396034:	e3a08000 	mov	r8, #0	; 0x0
  396038:	eb0ee058 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  39603c:	e3a02000 	mov	r2, #0	; 0x0
  396040:	e7943006 	ldr	r3, [r4, r6]
  396044:	e28d706c 	add	r7, sp, #108	; 0x6c
  396048:	e1a01000 	mov	r1, r0
  39604c:	e1a0000a 	mov	r0, sl
  396050:	eb0fb303 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  396054:	e7943009 	ldr	r3, [r4, r9]
  396058:	e28d0088 	add	r0, sp, #136	; 0x88
  39605c:	e5932004 	ldr	r2, [r3, #4]
  396060:	e5838004 	str	r8, [r3, #4]
  396064:	e5202024 	str	r2, [r0, #-36]!
  396068:	eb017a6d 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  39606c:	e1a00007 	mov	r0, r7
  396070:	e3a02006 	mov	r2, #6	; 0x6
  396074:	e1a03008 	mov	r3, r8
  396078:	e59510c4 	ldr	r1, [r5, #196]
  39607c:	eb0ef78f 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  396080:	e59d006c 	ldr	r0, [sp, #108]
  396084:	e1500008 	cmp	r0, r8
  396088:	e58d004c 	str	r0, [sp, #76]
  39608c:	01a02000 	moveq	r2, r0
  396090:	0a000002 	beq	3960a0 <_ZN11Application16InitRenderTargetEv+0x66c>
  396094:	e3a01001 	mov	r1, #1	; 0x1
  396098:	ebffc2e8 	bl	386c40 <__aeabi_uwrite8+0x610>
  39609c:	e59d204c 	ldr	r2, [sp, #76]
  3960a0:	e7948009 	ldr	r8, [r4, r9]
  3960a4:	e28d0088 	add	r0, sp, #136	; 0x88
  3960a8:	e5983004 	ldr	r3, [r8, #4]
  3960ac:	e5882004 	str	r2, [r8, #4]
  3960b0:	e520303c 	str	r3, [r0, #-60]!
  3960b4:	eb017a5a 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3960b8:	e1a00007 	mov	r0, r7
  3960bc:	eb017a58 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3960c0:	e5987004 	ldr	r7, [r8, #4]
  3960c4:	e3570000 	cmp	r7, #0	; 0x0
  3960c8:	11a0a007 	movne	sl, r7
  3960cc:	0a0000b3 	beq	3963a0 <_ZN11Application16InitRenderTargetEv+0x96c>
  3960d0:	e5970004 	ldr	r0, [r7, #4]
  3960d4:	e3500000 	cmp	r0, #0	; 0x0
  3960d8:	0a0000ca 	beq	396408 <_ZN11Application16InitRenderTargetEv+0x9d4>
  3960dc:	e3a02000 	mov	r2, #0	; 0x0
  3960e0:	e3a01002 	mov	r1, #2	; 0x2
  3960e4:	e1a03002 	mov	r3, r2
  3960e8:	eb0ee02c 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3960ec:	e7943006 	ldr	r3, [r4, r6]
  3960f0:	e3a02000 	mov	r2, #0	; 0x0
  3960f4:	e2833004 	add	r3, r3, #4	; 0x4
  3960f8:	e1a01000 	mov	r1, r0
  3960fc:	e1a0000a 	mov	r0, sl
  396100:	eb0fb2d7 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  396104:	e59f034c 	ldr	r0, [pc, #844]	; 396458 <_ZN11Application16InitRenderTargetEv+0xa24>
  396108:	e08f0000 	add	r0, pc, r0
  39610c:	eb15bb7d 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  396110:	e1a00005 	mov	r0, r5
  396114:	e5953000 	ldr	r3, [r5]
  396118:	e1a0e00f 	mov	lr, pc
  39611c:	e593f03c 	ldr	pc, [r3, #60]
  396120:	e31000f8 	tst	r0, #248	; 0xf8
  396124:	0a00001c 	beq	39619c <_ZN11Application16InitRenderTargetEv+0x768>
  396128:	e3073b18 	movw	r3, #31512	; 0x7b18
  39612c:	e59d101c 	ldr	r1, [sp, #28]
  396130:	e3403001 	movt	r3, #1	; 0x1
  396134:	e7913003 	ldr	r3, [r1, r3]
  396138:	e3530000 	cmp	r3, #0	; 0x0
  39613c:	0a000003 	beq	396150 <_ZN11Application16InitRenderTargetEv+0x71c>
  396140:	e1a00003 	mov	r0, r3
  396144:	e5933000 	ldr	r3, [r3]
  396148:	e1a0e00f 	mov	lr, pc
  39614c:	e593f004 	ldr	pc, [r3, #4]
  396150:	e59d201c 	ldr	r2, [sp, #28]
  396154:	e3074b18 	movw	r4, #31512	; 0x7b18
  396158:	e3404001 	movt	r4, #1	; 0x1
  39615c:	e3a03000 	mov	r3, #0	; 0x0
  396160:	e7823004 	str	r3, [r2, r4]
  396164:	ebffed0f 	bl	3915a8 <_Z9GetDevicev>
  396168:	e59f12ec 	ldr	r1, [pc, #748]	; 39645c <_ZN11Application16InitRenderTargetEv+0xa28>
  39616c:	e3a03001 	mov	r3, #1	; 0x1
  396170:	e300280a 	movw	r2, #2058	; 0x80a
  396174:	e08f1001 	add	r1, pc, r1
  396178:	e5905018 	ldr	r5, [r0, #24]
  39617c:	e3a00018 	mov	r0, #24	; 0x18
  396180:	ebffd849 	bl	38c2ac <_Z11CustomAllocjPKcii>
  396184:	e59d2048 	ldr	r2, [sp, #72]
  396188:	e1a01005 	mov	r1, r5
  39618c:	e1a06000 	mov	r6, r0
  396190:	eb05d7a8 	bl	50c038 <_ZN11PostEffectsC1EPN6glitch5scene13CSceneManagerEi>
  396194:	e59d301c 	ldr	r3, [sp, #28]
  396198:	e7836004 	str	r6, [r3, r4]
  39619c:	e28dd08c 	add	sp, sp, #140	; 0x8c
  3961a0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3961a4:	e59f02b4 	ldr	r0, [pc, #692]	; 396460 <_ZN11Application16InitRenderTargetEv+0xa2c>
  3961a8:	e3a010a6 	mov	r1, #166	; 0xa6
  3961ac:	e59f22b0 	ldr	r2, [pc, #688]	; 396464 <_ZN11Application16InitRenderTargetEv+0xa30>
  3961b0:	e59f32b0 	ldr	r3, [pc, #688]	; 396468 <_ZN11Application16InitRenderTargetEv+0xa34>
  3961b4:	e08f0000 	add	r0, pc, r0
  3961b8:	e08f2002 	add	r2, pc, r2
  3961bc:	e08f3003 	add	r3, pc, r3
  3961c0:	ebff6c6e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3961c4:	e5163004 	ldr	r3, [r6, #-4]
  3961c8:	eafffe24 	b	395a60 <_ZN11Application16InitRenderTargetEv+0x2c>
  3961cc:	e59f0298 	ldr	r0, [pc, #664]	; 39646c <_ZN11Application16InitRenderTargetEv+0xa38>
  3961d0:	e3a010a6 	mov	r1, #166	; 0xa6
  3961d4:	e59f2294 	ldr	r2, [pc, #660]	; 396470 <_ZN11Application16InitRenderTargetEv+0xa3c>
  3961d8:	e59f3294 	ldr	r3, [pc, #660]	; 396474 <_ZN11Application16InitRenderTargetEv+0xa40>
  3961dc:	e08f0000 	add	r0, pc, r0
  3961e0:	e08f2002 	add	r2, pc, r2
  3961e4:	e08f3003 	add	r3, pc, r3
  3961e8:	ebff6c64 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3961ec:	e5970000 	ldr	r0, [r7]
  3961f0:	e3a01000 	mov	r1, #0	; 0x0
  3961f4:	eb0f221d 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3961f8:	e7947006 	ldr	r7, [r4, r6]
  3961fc:	e5970000 	ldr	r0, [r7]
  396200:	e3500000 	cmp	r0, #0	; 0x0
  396204:	1afffe63 	bne	395b98 <_ZN11Application16InitRenderTargetEv+0x164>
  396208:	e59f0268 	ldr	r0, [pc, #616]	; 396478 <_ZN11Application16InitRenderTargetEv+0xa44>
  39620c:	e3a010a6 	mov	r1, #166	; 0xa6
  396210:	e59f2264 	ldr	r2, [pc, #612]	; 39647c <_ZN11Application16InitRenderTargetEv+0xa48>
  396214:	e59f3264 	ldr	r3, [pc, #612]	; 396480 <_ZN11Application16InitRenderTargetEv+0xa4c>
  396218:	e08f0000 	add	r0, pc, r0
  39621c:	e08f2002 	add	r2, pc, r2
  396220:	e08f3003 	add	r3, pc, r3
  396224:	ebff6c55 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  396228:	e5970000 	ldr	r0, [r7]
  39622c:	e3a01000 	mov	r1, #0	; 0x0
  396230:	eb0f2220 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  396234:	e7947006 	ldr	r7, [r4, r6]
  396238:	e597a000 	ldr	sl, [r7]
  39623c:	e35a0000 	cmp	sl, #0	; 0x0
  396240:	1afffe5a 	bne	395bb0 <_ZN11Application16InitRenderTargetEv+0x17c>
  396244:	e59f0238 	ldr	r0, [pc, #568]	; 396484 <_ZN11Application16InitRenderTargetEv+0xa50>
  396248:	e3a010a6 	mov	r1, #166	; 0xa6
  39624c:	e59f2234 	ldr	r2, [pc, #564]	; 396488 <_ZN11Application16InitRenderTargetEv+0xa54>
  396250:	e59f3234 	ldr	r3, [pc, #564]	; 39648c <_ZN11Application16InitRenderTargetEv+0xa58>
  396254:	e08f0000 	add	r0, pc, r0
  396258:	e08f2002 	add	r2, pc, r2
  39625c:	e08f3003 	add	r3, pc, r3
  396260:	ebff6c46 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  396264:	e597a000 	ldr	sl, [r7]
  396268:	eafffe50 	b	395bb0 <_ZN11Application16InitRenderTargetEv+0x17c>
  39626c:	e59f021c 	ldr	r0, [pc, #540]	; 396490 <_ZN11Application16InitRenderTargetEv+0xa5c>
  396270:	e3a010a6 	mov	r1, #166	; 0xa6
  396274:	e59f2218 	ldr	r2, [pc, #536]	; 396494 <_ZN11Application16InitRenderTargetEv+0xa60>
  396278:	e59f3218 	ldr	r3, [pc, #536]	; 396498 <_ZN11Application16InitRenderTargetEv+0xa64>
  39627c:	e08f0000 	add	r0, pc, r0
  396280:	e08f2002 	add	r2, pc, r2
  396284:	e08f3003 	add	r3, pc, r3
  396288:	ebff6c3c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  39628c:	e5970004 	ldr	r0, [r7, #4]
  396290:	e3a01000 	mov	r1, #0	; 0x0
  396294:	eb0f21f5 	bl	75ea70 <_ZN6glitch5video8ITexture12setMinFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  396298:	e7947006 	ldr	r7, [r4, r6]
  39629c:	e5970004 	ldr	r0, [r7, #4]
  3962a0:	e3500000 	cmp	r0, #0	; 0x0
  3962a4:	1afffe77 	bne	395c88 <_ZN11Application16InitRenderTargetEv+0x254>
  3962a8:	e59f01ec 	ldr	r0, [pc, #492]	; 39649c <_ZN11Application16InitRenderTargetEv+0xa68>
  3962ac:	e3a010a6 	mov	r1, #166	; 0xa6
  3962b0:	e59f21e8 	ldr	r2, [pc, #488]	; 3964a0 <_ZN11Application16InitRenderTargetEv+0xa6c>
  3962b4:	e59f31e8 	ldr	r3, [pc, #488]	; 3964a4 <_ZN11Application16InitRenderTargetEv+0xa70>
  3962b8:	e08f0000 	add	r0, pc, r0
  3962bc:	e08f2002 	add	r2, pc, r2
  3962c0:	e08f3003 	add	r3, pc, r3
  3962c4:	ebff6c2d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3962c8:	e5970004 	ldr	r0, [r7, #4]
  3962cc:	e3a01000 	mov	r1, #0	; 0x0
  3962d0:	eb0f21f8 	bl	75eab8 <_ZN6glitch5video8ITexture12setMagFilterENS0_21E_TEXTURE_FILTER_TYPEE>
  3962d4:	e7947006 	ldr	r7, [r4, r6]
  3962d8:	e5978004 	ldr	r8, [r7, #4]
  3962dc:	e3580000 	cmp	r8, #0	; 0x0
  3962e0:	1afffe6e 	bne	395ca0 <_ZN11Application16InitRenderTargetEv+0x26c>
  3962e4:	e59f01bc 	ldr	r0, [pc, #444]	; 3964a8 <_ZN11Application16InitRenderTargetEv+0xa74>
  3962e8:	e3a010a6 	mov	r1, #166	; 0xa6
  3962ec:	e59f21b8 	ldr	r2, [pc, #440]	; 3964ac <_ZN11Application16InitRenderTargetEv+0xa78>
  3962f0:	e59f31b8 	ldr	r3, [pc, #440]	; 3964b0 <_ZN11Application16InitRenderTargetEv+0xa7c>
  3962f4:	e08f0000 	add	r0, pc, r0
  3962f8:	e08f2002 	add	r2, pc, r2
  3962fc:	e08f3003 	add	r3, pc, r3
  396300:	ebff6c1e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  396304:	e5978004 	ldr	r8, [r7, #4]
  396308:	eafffe64 	b	395ca0 <_ZN11Application16InitRenderTargetEv+0x26c>
  39630c:	e59fb1a0 	ldr	fp, [pc, #416]	; 3964b4 <_ZN11Application16InitRenderTargetEv+0xa80>
  396310:	e3a010a6 	mov	r1, #166	; 0xa6
  396314:	e59fc19c 	ldr	ip, [pc, #412]	; 3964b8 <_ZN11Application16InitRenderTargetEv+0xa84>
  396318:	e59fe19c 	ldr	lr, [pc, #412]	; 3964bc <_ZN11Application16InitRenderTargetEv+0xa88>
  39631c:	e08fb00b 	add	fp, pc, fp
  396320:	e08fc00c 	add	ip, pc, ip
  396324:	e1a0000b 	mov	r0, fp
  396328:	e08fe00e 	add	lr, pc, lr
  39632c:	e1a0200c 	mov	r2, ip
  396330:	e1a0300e 	mov	r3, lr
  396334:	e58dc00c 	str	ip, [sp, #12]
  396338:	e58de014 	str	lr, [sp, #20]
  39633c:	ebff6c0f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  396340:	e5987000 	ldr	r7, [r8]
  396344:	e59dc00c 	ldr	ip, [sp, #12]
  396348:	e3570000 	cmp	r7, #0	; 0x0
  39634c:	e1a0a007 	mov	sl, r7
  396350:	1affff31 	bne	39601c <_ZN11Application16InitRenderTargetEv+0x5e8>
  396354:	e1a0000b 	mov	r0, fp
  396358:	e1a0200c 	mov	r2, ip
  39635c:	e59d3014 	ldr	r3, [sp, #20]
  396360:	e3a010a6 	mov	r1, #166	; 0xa6
  396364:	ebff6c05 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  396368:	e5987000 	ldr	r7, [r8]
  39636c:	e5970004 	ldr	r0, [r7, #4]
  396370:	e3500000 	cmp	r0, #0	; 0x0
  396374:	1affff2b 	bne	396028 <_ZN11Application16InitRenderTargetEv+0x5f4>
  396378:	e59f0140 	ldr	r0, [pc, #320]	; 3964c0 <_ZN11Application16InitRenderTargetEv+0xa8c>
  39637c:	e3a010a6 	mov	r1, #166	; 0xa6
  396380:	e59f213c 	ldr	r2, [pc, #316]	; 3964c4 <_ZN11Application16InitRenderTargetEv+0xa90>
  396384:	e59f313c 	ldr	r3, [pc, #316]	; 3964c8 <_ZN11Application16InitRenderTargetEv+0xa94>
  396388:	e08f0000 	add	r0, pc, r0
  39638c:	e08f2002 	add	r2, pc, r2
  396390:	e08f3003 	add	r3, pc, r3
  396394:	ebff6bf9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  396398:	e5970004 	ldr	r0, [r7, #4]
  39639c:	eaffff21 	b	396028 <_ZN11Application16InitRenderTargetEv+0x5f4>
  3963a0:	e59f9124 	ldr	r9, [pc, #292]	; 3964cc <_ZN11Application16InitRenderTargetEv+0xa98>
  3963a4:	e3a010a6 	mov	r1, #166	; 0xa6
  3963a8:	e59fb120 	ldr	fp, [pc, #288]	; 3964d0 <_ZN11Application16InitRenderTargetEv+0xa9c>
  3963ac:	e59fc120 	ldr	ip, [pc, #288]	; 3964d4 <_ZN11Application16InitRenderTargetEv+0xaa0>
  3963b0:	e08f9009 	add	r9, pc, r9
  3963b4:	e08fb00b 	add	fp, pc, fp
  3963b8:	e1a00009 	mov	r0, r9
  3963bc:	e08fc00c 	add	ip, pc, ip
  3963c0:	e1a0200b 	mov	r2, fp
  3963c4:	e1a0300c 	mov	r3, ip
  3963c8:	e58dc00c 	str	ip, [sp, #12]
  3963cc:	ebff6beb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3963d0:	e5987004 	ldr	r7, [r8, #4]
  3963d4:	e59dc00c 	ldr	ip, [sp, #12]
  3963d8:	e3570000 	cmp	r7, #0	; 0x0
  3963dc:	e1a0a007 	mov	sl, r7
  3963e0:	1affff3a 	bne	3960d0 <_ZN11Application16InitRenderTargetEv+0x69c>
  3963e4:	e1a00009 	mov	r0, r9
  3963e8:	e1a0200b 	mov	r2, fp
  3963ec:	e1a0300c 	mov	r3, ip
  3963f0:	e3a010a6 	mov	r1, #166	; 0xa6
  3963f4:	ebff6be1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3963f8:	e5987004 	ldr	r7, [r8, #4]
  3963fc:	e5970004 	ldr	r0, [r7, #4]
  396400:	e3500000 	cmp	r0, #0	; 0x0
  396404:	1affff34 	bne	3960dc <_ZN11Application16InitRenderTargetEv+0x6a8>
  396408:	e59f00c8 	ldr	r0, [pc, #200]	; 3964d8 <_ZN11Application16InitRenderTargetEv+0xaa4>
  39640c:	e3a010a6 	mov	r1, #166	; 0xa6
  396410:	e59f20c4 	ldr	r2, [pc, #196]	; 3964dc <_ZN11Application16InitRenderTargetEv+0xaa8>
  396414:	e59f30c4 	ldr	r3, [pc, #196]	; 3964e0 <_ZN11Application16InitRenderTargetEv+0xaac>
  396418:	e08f0000 	add	r0, pc, r0
  39641c:	e08f2002 	add	r2, pc, r2
  396420:	e08f3003 	add	r3, pc, r3
  396424:	ebff6bd5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  396428:	e5970004 	ldr	r0, [r7, #4]
  39642c:	eaffff2a 	b	3960dc <_ZN11Application16InitRenderTargetEv+0x6a8>
  396430:	00aefa5c 	.word	0x00aefa5c
  396434:	00000848 	.word	0x00000848
  396438:	000021e4 	.word	0x000021e4
  39643c:	00994aac 	.word	0x00994aac
  396440:	009949cc 	.word	0x009949cc
  396444:	00000ab0 	.word	0x00000ab0
  396448:	000028e4 	.word	0x000028e4
  39644c:	00002c5c 	.word	0x00002c5c
  396450:	00003af4 	.word	0x00003af4
  396454:	000043fc 	.word	0x000043fc
  396458:	009944e4 	.word	0x009944e4
  39645c:	00994270 	.word	0x00994270
  396460:	00993be0 	.word	0x00993be0
  396464:	009a0010 	.word	0x009a0010
  396468:	00993c14 	.word	0x00993c14
  39646c:	00993bb8 	.word	0x00993bb8
  396470:	00998d8c 	.word	0x00998d8c
  396474:	00993bec 	.word	0x00993bec
  396478:	00993b7c 	.word	0x00993b7c
  39647c:	00998d50 	.word	0x00998d50
  396480:	00993bb0 	.word	0x00993bb0
  396484:	00993b40 	.word	0x00993b40
  396488:	00998d14 	.word	0x00998d14
  39648c:	00993b74 	.word	0x00993b74
  396490:	00993b18 	.word	0x00993b18
  396494:	00998cec 	.word	0x00998cec
  396498:	00993b4c 	.word	0x00993b4c
  39649c:	00993adc 	.word	0x00993adc
  3964a0:	00998cb0 	.word	0x00998cb0
  3964a4:	00993b10 	.word	0x00993b10
  3964a8:	00993aa0 	.word	0x00993aa0
  3964ac:	00998c74 	.word	0x00998c74
  3964b0:	00993ad4 	.word	0x00993ad4
  3964b4:	00993a78 	.word	0x00993a78
  3964b8:	00999208 	.word	0x00999208
  3964bc:	00993aa8 	.word	0x00993aa8
  3964c0:	00993a0c 	.word	0x00993a0c
  3964c4:	009991f0 	.word	0x009991f0
  3964c8:	00993a40 	.word	0x00993a40
  3964cc:	009939e4 	.word	0x009939e4
  3964d0:	00999174 	.word	0x00999174
  3964d4:	00993a14 	.word	0x00993a14
  3964d8:	0099397c 	.word	0x0099397c
  3964dc:	00999160 	.word	0x00999160
  3964e0:	009939b0 	.word	0x009939b0

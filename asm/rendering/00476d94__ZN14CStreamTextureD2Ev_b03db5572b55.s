/* _ZN14CStreamTextureD2Ev
 * CStreamTexture::~CStreamTexture()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22597
 * Address: 0x00476d94  Size: 0x198
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture; source candidate from embedded path
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Alias symbol indices: 22597
 * Status: analysis listing
 */

00476d94 <_ZN14CStreamTextureD2Ev>:
  476d94:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  476d98:	e59040b0 	ldr	r4, [r0, #176]
  476d9c:	e28080b0 	add	r8, r0, #176	; 0xb0
  476da0:	e24dd010 	sub	sp, sp, #16	; 0x10
  476da4:	e1540008 	cmp	r4, r8
  476da8:	e1a07000 	mov	r7, r0
  476dac:	1a00000e 	bne	476dec <_ZN14CStreamTextureD2Ev+0x58>
  476db0:	ea000017 	b	476e14 <_ZN14CStreamTextureD2Ev+0x80>
  476db4:	e3a01001 	mov	r1, #1	; 0x1
  476db8:	e1a00005 	mov	r0, r5
  476dbc:	ebfc3fad 	bl	386c78 <__aeabi_uwrite8+0x648>
  476dc0:	e3500000 	cmp	r0, #0	; 0x0
  476dc4:	1a000003 	bne	476dd8 <_ZN14CStreamTextureD2Ev+0x44>
  476dc8:	e1a00005 	mov	r0, r5
  476dcc:	eb0b517c 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  476dd0:	e1a00005 	mov	r0, r5
  476dd4:	ebfc5622 	bl	38c664 <_ZdlPv>
  476dd8:	e1a00004 	mov	r0, r4
  476ddc:	e1a04006 	mov	r4, r6
  476de0:	ebfc561f 	bl	38c664 <_ZdlPv>
  476de4:	e1560008 	cmp	r6, r8
  476de8:	0a000009 	beq	476e14 <_ZN14CStreamTextureD2Ev+0x80>
  476dec:	e5945008 	ldr	r5, [r4, #8]
  476df0:	e5946000 	ldr	r6, [r4]
  476df4:	e3550000 	cmp	r5, #0	; 0x0
  476df8:	0afffff6 	beq	476dd8 <_ZN14CStreamTextureD2Ev+0x44>
  476dfc:	e5953000 	ldr	r3, [r5]
  476e00:	e3530002 	cmp	r3, #2	; 0x2
  476e04:	1affffea 	bne	476db4 <_ZN14CStreamTextureD2Ev+0x20>
  476e08:	e1a00005 	mov	r0, r5
  476e0c:	eb0b57f7 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  476e10:	eaffffe7 	b	476db4 <_ZN14CStreamTextureD2Ev+0x20>
  476e14:	e59750a4 	ldr	r5, [r7, #164]
  476e18:	e59760a8 	ldr	r6, [r7, #168]
  476e1c:	e1550006 	cmp	r5, r6
  476e20:	0a00001e 	beq	476ea0 <_ZN14CStreamTextureD2Ev+0x10c>
  476e24:	e28d8004 	add	r8, sp, #4	; 0x4
  476e28:	ea000004 	b	476e40 <_ZN14CStreamTextureD2Ev+0xac>
  476e2c:	e5943000 	ldr	r3, [r4]
  476e30:	e1a0e00f 	mov	lr, pc
  476e34:	e593f004 	ldr	pc, [r3, #4]
  476e38:	e1560005 	cmp	r6, r5
  476e3c:	0a000017 	beq	476ea0 <_ZN14CStreamTextureD2Ev+0x10c>
  476e40:	e4954004 	ldr	r4, [r5], #4
  476e44:	e3a01001 	mov	r1, #1	; 0x1
  476e48:	e3540000 	cmp	r4, #0	; 0x0
  476e4c:	e2840004 	add	r0, r4, #4	; 0x4
  476e50:	0afffff8 	beq	476e38 <_ZN14CStreamTextureD2Ev+0xa4>
  476e54:	ebfc3f87 	bl	386c78 <__aeabi_uwrite8+0x648>
  476e58:	e3500000 	cmp	r0, #0	; 0x0
  476e5c:	e1a00004 	mov	r0, r4
  476e60:	0afffff1 	beq	476e2c <_ZN14CStreamTextureD2Ev+0x98>
  476e64:	e5941004 	ldr	r1, [r4, #4]
  476e68:	e3510001 	cmp	r1, #1	; 0x1
  476e6c:	1afffff1 	bne	476e38 <_ZN14CStreamTextureD2Ev+0xa4>
  476e70:	e5943050 	ldr	r3, [r4, #80]
  476e74:	e3530000 	cmp	r3, #0	; 0x0
  476e78:	e2830004 	add	r0, r3, #4	; 0x4
  476e7c:	e58d3004 	str	r3, [sp, #4]
  476e80:	0a000000 	beq	476e88 <_ZN14CStreamTextureD2Ev+0xf4>
  476e84:	ebfc3f6d 	bl	386c40 <__aeabi_uwrite8+0x610>
  476e88:	e1a00004 	mov	r0, r4
  476e8c:	eb0ba2ab 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  476e90:	e1a00008 	mov	r0, r8
  476e94:	ebfdf6c4 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476e98:	e1560005 	cmp	r6, r5
  476e9c:	1affffe7 	bne	476e40 <_ZN14CStreamTextureD2Ev+0xac>
  476ea0:	e59700a4 	ldr	r0, [r7, #164]
  476ea4:	e3500000 	cmp	r0, #0	; 0x0
  476ea8:	0a000000 	beq	476eb0 <_ZN14CStreamTextureD2Ev+0x11c>
  476eac:	ebfc55ec 	bl	38c664 <_ZdlPv>
  476eb0:	e28700a0 	add	r0, r7, #160	; 0xa0
  476eb4:	ebfdf6bc 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476eb8:	e287009c 	add	r0, r7, #156	; 0x9c
  476ebc:	ebfdf6ba 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476ec0:	e2870098 	add	r0, r7, #152	; 0x98
  476ec4:	ebfdf6b8 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  476ec8:	e597007c 	ldr	r0, [r7, #124]
  476ecc:	e28d100c 	add	r1, sp, #12	; 0xc
  476ed0:	e240000c 	sub	r0, r0, #12	; 0xc
  476ed4:	ebfe3861 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476ed8:	e5970078 	ldr	r0, [r7, #120]
  476edc:	e28d1008 	add	r1, sp, #8	; 0x8
  476ee0:	e240000c 	sub	r0, r0, #12	; 0xc
  476ee4:	ebfe385d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  476ee8:	e2870048 	add	r0, r7, #72	; 0x48
  476eec:	eb1210ce 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  476ef0:	e287003c 	add	r0, r7, #60	; 0x3c
  476ef4:	ebfc56f8 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  476ef8:	e2870030 	add	r0, r7, #48	; 0x30
  476efc:	ebfc56f6 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  476f00:	e2870024 	add	r0, r7, #36	; 0x24
  476f04:	ebfc56f4 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  476f08:	e2870018 	add	r0, r7, #24	; 0x18
  476f0c:	ebfc56f2 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  476f10:	e287000c 	add	r0, r7, #12	; 0xc
  476f14:	ebfc56f0 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  476f18:	e1a00007 	mov	r0, r7
  476f1c:	ebfc56ee 	bl	38cadc <_ZN20MemoryMappedFileReadD1Ev>
  476f20:	e1a00007 	mov	r0, r7
  476f24:	e28dd010 	add	sp, sp, #16	; 0x10
  476f28:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

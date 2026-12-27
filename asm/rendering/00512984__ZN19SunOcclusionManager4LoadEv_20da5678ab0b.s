/* _ZN19SunOcclusionManager4LoadEv
 * SunOcclusionManager::Load()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 474
 * Address: 0x00512984  Size: 0x1ec
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 474
 * Status: analysis listing
 */

00512984 <_ZN19SunOcclusionManager4LoadEv>:
  512984:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  512988:	e590302c 	ldr	r3, [r0, #44]
  51298c:	e24dd010 	sub	sp, sp, #16	; 0x10
  512990:	e1a04000 	mov	r4, r0
  512994:	e3530000 	cmp	r3, #0	; 0x0
  512998:	0a000040 	beq	512aa0 <_ZN19SunOcclusionManager4LoadEv+0x11c>
  51299c:	e1a00003 	mov	r0, r3
  5129a0:	e3a02004 	mov	r2, #4	; 0x4
  5129a4:	e5933000 	ldr	r3, [r3]
  5129a8:	e28d100c 	add	r1, sp, #12	; 0xc
  5129ac:	e1a0e00f 	mov	lr, pc
  5129b0:	e593f00c 	ldr	pc, [r3, #12]
  5129b4:	e3063f53 	movw	r3, #28499	; 0x6f53
  5129b8:	e59d200c 	ldr	r2, [sp, #12]
  5129bc:	e3443d49 	movt	r3, #19785	; 0x4d49
  5129c0:	e1520003 	cmp	r2, r3
  5129c4:	0a000001 	beq	5129d0 <_ZN19SunOcclusionManager4LoadEv+0x4c>
  5129c8:	e28dd010 	add	sp, sp, #16	; 0x10
  5129cc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5129d0:	e594302c 	ldr	r3, [r4, #44]
  5129d4:	e3530000 	cmp	r3, #0	; 0x0
  5129d8:	0a00003a 	beq	512ac8 <_ZN19SunOcclusionManager4LoadEv+0x144>
  5129dc:	e1a00003 	mov	r0, r3
  5129e0:	e2841028 	add	r1, r4, #40	; 0x28
  5129e4:	e5933000 	ldr	r3, [r3]
  5129e8:	e3a02004 	mov	r2, #4	; 0x4
  5129ec:	e1a0e00f 	mov	lr, pc
  5129f0:	e593f00c 	ldr	pc, [r3, #12]
  5129f4:	e5943028 	ldr	r3, [r4, #40]
  5129f8:	e3530000 	cmp	r3, #0	; 0x0
  5129fc:	dafffff1 	ble	5129c8 <_ZN19SunOcclusionManager4LoadEv+0x44>
  512a00:	e594302c 	ldr	r3, [r4, #44]
  512a04:	e3530000 	cmp	r3, #0	; 0x0
  512a08:	0a000042 	beq	512b18 <_ZN19SunOcclusionManager4LoadEv+0x194>
  512a0c:	e1a00003 	mov	r0, r3
  512a10:	e1a01004 	mov	r1, r4
  512a14:	e5933000 	ldr	r3, [r3]
  512a18:	e3a02004 	mov	r2, #4	; 0x4
  512a1c:	e1a0e00f 	mov	lr, pc
  512a20:	e593f00c 	ldr	pc, [r3, #12]
  512a24:	e594302c 	ldr	r3, [r4, #44]
  512a28:	e3530000 	cmp	r3, #0	; 0x0
  512a2c:	0a00002f 	beq	512af0 <_ZN19SunOcclusionManager4LoadEv+0x16c>
  512a30:	e1a00003 	mov	r0, r3
  512a34:	e28d1008 	add	r1, sp, #8	; 0x8
  512a38:	e5933000 	ldr	r3, [r3]
  512a3c:	e3a02004 	mov	r2, #4	; 0x4
  512a40:	e1a0e00f 	mov	lr, pc
  512a44:	e593f00c 	ldr	pc, [r3, #12]
  512a48:	e59d3008 	ldr	r3, [sp, #8]
  512a4c:	e3530000 	cmp	r3, #0	; 0x0
  512a50:	daffffdc 	ble	5129c8 <_ZN19SunOcclusionManager4LoadEv+0x44>
  512a54:	e284802c 	add	r8, r4, #44	; 0x2c
  512a58:	e284701c 	add	r7, r4, #28	; 0x1c
  512a5c:	e3a05000 	mov	r5, #0	; 0x0
  512a60:	e28d6004 	add	r6, sp, #4	; 0x4
  512a64:	e5941028 	ldr	r1, [r4, #40]
  512a68:	e1a00008 	mov	r0, r8
  512a6c:	eb000246 	bl	51338c <_ZN18SunOcclusionVolume4LoadERN5boost13intrusive_ptrIN6glitch2io9IReadFileEEEi>
  512a70:	e2855001 	add	r5, r5, #1	; 0x1
  512a74:	e1a01006 	mov	r1, r6
  512a78:	e1a03000 	mov	r3, r0
  512a7c:	e1a00007 	mov	r0, r7
  512a80:	e3530000 	cmp	r3, #0	; 0x0
  512a84:	e58d3004 	str	r3, [sp, #4]
  512a88:	0a000000 	beq	512a90 <_ZN19SunOcclusionManager4LoadEv+0x10c>
  512a8c:	eb000ec3 	bl	5165a0 <_ZNSt6vectorIP18SunOcclusionVolumeSaIS1_EE9push_backERKS1_>
  512a90:	e59d3008 	ldr	r3, [sp, #8]
  512a94:	e1530005 	cmp	r3, r5
  512a98:	cafffff1 	bgt	512a64 <_ZN19SunOcclusionManager4LoadEv+0xe0>
  512a9c:	eaffffc9 	b	5129c8 <_ZN19SunOcclusionManager4LoadEv+0x44>
  512aa0:	e59f0098 	ldr	r0, [pc, #152]	; 512b40 <_ZN19SunOcclusionManager4LoadEv+0x1bc>
  512aa4:	e3a010a6 	mov	r1, #166	; 0xa6
  512aa8:	e59f2094 	ldr	r2, [pc, #148]	; 512b44 <_ZN19SunOcclusionManager4LoadEv+0x1c0>
  512aac:	e59f3094 	ldr	r3, [pc, #148]	; 512b48 <_ZN19SunOcclusionManager4LoadEv+0x1c4>
  512ab0:	e08f0000 	add	r0, pc, r0
  512ab4:	e08f2002 	add	r2, pc, r2
  512ab8:	e08f3003 	add	r3, pc, r3
  512abc:	ebf97a2f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  512ac0:	e594302c 	ldr	r3, [r4, #44]
  512ac4:	eaffffb4 	b	51299c <_ZN19SunOcclusionManager4LoadEv+0x18>
  512ac8:	e59f007c 	ldr	r0, [pc, #124]	; 512b4c <_ZN19SunOcclusionManager4LoadEv+0x1c8>
  512acc:	e3a010a6 	mov	r1, #166	; 0xa6
  512ad0:	e59f2078 	ldr	r2, [pc, #120]	; 512b50 <_ZN19SunOcclusionManager4LoadEv+0x1cc>
  512ad4:	e59f3078 	ldr	r3, [pc, #120]	; 512b54 <_ZN19SunOcclusionManager4LoadEv+0x1d0>
  512ad8:	e08f0000 	add	r0, pc, r0
  512adc:	e08f2002 	add	r2, pc, r2
  512ae0:	e08f3003 	add	r3, pc, r3
  512ae4:	ebf97a25 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  512ae8:	e594302c 	ldr	r3, [r4, #44]
  512aec:	eaffffba 	b	5129dc <_ZN19SunOcclusionManager4LoadEv+0x58>
  512af0:	e59f0060 	ldr	r0, [pc, #96]	; 512b58 <_ZN19SunOcclusionManager4LoadEv+0x1d4>
  512af4:	e3a010a6 	mov	r1, #166	; 0xa6
  512af8:	e59f205c 	ldr	r2, [pc, #92]	; 512b5c <_ZN19SunOcclusionManager4LoadEv+0x1d8>
  512afc:	e59f305c 	ldr	r3, [pc, #92]	; 512b60 <_ZN19SunOcclusionManager4LoadEv+0x1dc>
  512b00:	e08f0000 	add	r0, pc, r0
  512b04:	e08f2002 	add	r2, pc, r2
  512b08:	e08f3003 	add	r3, pc, r3
  512b0c:	ebf97a1b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  512b10:	e594302c 	ldr	r3, [r4, #44]
  512b14:	eaffffc5 	b	512a30 <_ZN19SunOcclusionManager4LoadEv+0xac>
  512b18:	e59f0044 	ldr	r0, [pc, #68]	; 512b64 <_ZN19SunOcclusionManager4LoadEv+0x1e0>
  512b1c:	e3a010a6 	mov	r1, #166	; 0xa6
  512b20:	e59f2040 	ldr	r2, [pc, #64]	; 512b68 <_ZN19SunOcclusionManager4LoadEv+0x1e4>
  512b24:	e59f3040 	ldr	r3, [pc, #64]	; 512b6c <_ZN19SunOcclusionManager4LoadEv+0x1e8>
  512b28:	e08f0000 	add	r0, pc, r0
  512b2c:	e08f2002 	add	r2, pc, r2
  512b30:	e08f3003 	add	r3, pc, r3
  512b34:	ebf97a11 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  512b38:	e594302c 	ldr	r3, [r4, #44]
  512b3c:	eaffffb2 	b	512a0c <_ZN19SunOcclusionManager4LoadEv+0x88>
  512b40:	008172e4 	.word	0x008172e4
  512b44:	00832020 	.word	0x00832020
  512b48:	00817318 	.word	0x00817318
  512b4c:	008172bc 	.word	0x008172bc
  512b50:	00831ff8 	.word	0x00831ff8
  512b54:	008172f0 	.word	0x008172f0
  512b58:	00817294 	.word	0x00817294
  512b5c:	00831fd0 	.word	0x00831fd0
  512b60:	008172c8 	.word	0x008172c8
  512b64:	0081726c 	.word	0x0081726c
  512b68:	00831fa8 	.word	0x00831fa8
  512b6c:	008172a0 	.word	0x008172a0

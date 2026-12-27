/* _ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE
 * SpawnZone::Load(Structs::SpawnZone const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8282
 * Address: 0x004c2bbc  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8282
 * Status: analysis listing
 */

004c2bbc <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE>:
  4c2bbc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4c2bc0:	e59080bc 	ldr	r8, [r0, #188]
  4c2bc4:	e5916004 	ldr	r6, [r1, #4]
  4c2bc8:	e24dd008 	sub	sp, sp, #8	; 0x8
  4c2bcc:	e1a04000 	mov	r4, r0
  4c2bd0:	e1a05001 	mov	r5, r1
  4c2bd4:	e1580006 	cmp	r8, r6
  4c2bd8:	0a00000c 	beq	4c2c10 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x54>
  4c2bdc:	e246600c 	sub	r6, r6, #12	; 0xc
  4c2be0:	e5963008 	ldr	r3, [r6, #8]
  4c2be4:	e3530000 	cmp	r3, #0	; 0x0
  4c2be8:	ba000025 	blt	4c2c84 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0xc8>
  4c2bec:	e59f30ec 	ldr	r3, [pc, #236]	; 4c2ce0 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x124>
  4c2bf0:	e79f7003 	ldr	r7, [pc, r3]
  4c2bf4:	e1560007 	cmp	r6, r7
  4c2bf8:	1a000033 	bne	4c2ccc <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x110>
  4c2bfc:	e286600c 	add	r6, r6, #12	; 0xc
  4c2c00:	e248800c 	sub	r8, r8, #12	; 0xc
  4c2c04:	e1580007 	cmp	r8, r7
  4c2c08:	1a000026 	bne	4c2ca8 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0xec>
  4c2c0c:	e58460bc 	str	r6, [r4, #188]
  4c2c10:	e1a00004 	mov	r0, r4
  4c2c14:	e1a01005 	mov	r1, r5
  4c2c18:	ebfff926 	bl	4c10b8 <_ZN10SpawnPoint4LoadERKN7Structs10SpawnPointE>
  4c2c1c:	ed955a24 	flds	s10, [r5, #144]
  4c2c20:	edd55a25 	flds	s11, [r5, #148]
  4c2c24:	ed956a26 	flds	s12, [r5, #152]
  4c2c28:	edd56a21 	flds	s13, [r5, #132]
  4c2c2c:	ed957a22 	flds	s14, [r5, #136]
  4c2c30:	edd57a23 	flds	s15, [r5, #140]
  4c2c34:	eeb85ac5 	fsitos	s10, s10
  4c2c38:	eef85ae5 	fsitos	s11, s11
  4c2c3c:	ed845a26 	fsts	s10, [r4, #152]
  4c2c40:	eeb86ac6 	fsitos	s12, s12
  4c2c44:	edc45a27 	fsts	s11, [r4, #156]
  4c2c48:	eef86ae6 	fsitos	s13, s13
  4c2c4c:	ed846a28 	fsts	s12, [r4, #160]
  4c2c50:	eeb87ac7 	fsitos	s14, s14
  4c2c54:	edc46a29 	fsts	s13, [r4, #164]
  4c2c58:	eef87ae7 	fsitos	s15, s15
  4c2c5c:	ed847a2a 	fsts	s14, [r4, #168]
  4c2c60:	edc47a2b 	fsts	s15, [r4, #172]
  4c2c64:	e5953078 	ldr	r3, [r5, #120]
  4c2c68:	e5843088 	str	r3, [r4, #136]
  4c2c6c:	e595307c 	ldr	r3, [r5, #124]
  4c2c70:	e58430cc 	str	r3, [r4, #204]
  4c2c74:	e5953080 	ldr	r3, [r5, #128]
  4c2c78:	e58430d0 	str	r3, [r4, #208]
  4c2c7c:	e28dd008 	add	sp, sp, #8	; 0x8
  4c2c80:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4c2c84:	e1a00006 	mov	r0, r6
  4c2c88:	e28d1004 	add	r1, sp, #4	; 0x4
  4c2c8c:	e3a02000 	mov	r2, #0	; 0x0
  4c2c90:	ebfd1e4a 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4c2c94:	e59f3048 	ldr	r3, [pc, #72]	; 4c2ce4 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x128>
  4c2c98:	e59480bc 	ldr	r8, [r4, #188]
  4c2c9c:	e79f7003 	ldr	r7, [pc, r3]
  4c2ca0:	e1a06000 	mov	r6, r0
  4c2ca4:	eaffffd5 	b	4c2c00 <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x44>
  4c2ca8:	e2880008 	add	r0, r8, #8	; 0x8
  4c2cac:	e3e01000 	mvn	r1, #0	; 0x0
  4c2cb0:	eb1f048a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c2cb4:	e3500000 	cmp	r0, #0	; 0x0
  4c2cb8:	caffffd3 	bgt	4c2c0c <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x50>
  4c2cbc:	e1a00008 	mov	r0, r8
  4c2cc0:	e3a01000 	mov	r1, #0	; 0x0
  4c2cc4:	ebfb25ad 	bl	38c380 <_Z10CustomFreePvi>
  4c2cc8:	eaffffcf 	b	4c2c0c <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x50>
  4c2ccc:	e2860008 	add	r0, r6, #8	; 0x8
  4c2cd0:	e3a01001 	mov	r1, #1	; 0x1
  4c2cd4:	eb1f04ca 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4c2cd8:	e59480bc 	ldr	r8, [r4, #188]
  4c2cdc:	eaffffc6 	b	4c2bfc <_ZN9SpawnZone4LoadERKN7Structs9SpawnZoneE+0x40>
  4c2ce0:	009c6a6c 	.word	0x009c6a6c
  4c2ce4:	009c69c0 	.word	0x009c69c0

/* _ZN7EnvZone4LoadERKN7Structs7EnvZoneE
 * EnvZone::Load(Structs::EnvZone const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32343
 * Address: 0x004889f8  Size: 0x288
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone; source candidate from embedded path
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Alias symbol indices: 32343
 * Status: analysis listing
 */

004889f8 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE>:
  4889f8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4889fc:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  488a00:	e1a04000 	mov	r4, r0
  488a04:	e1a05001 	mov	r5, r1
  488a08:	ebff3316 	bl	455668 <_ZN13CLightFactory11getInstanceEv>
  488a0c:	e1a01005 	mov	r1, r5
  488a10:	e1a02000 	mov	r2, r0
  488a14:	e1a00004 	mov	r0, r4
  488a18:	eb00ffad 	bl	4c88d4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  488a1c:	ed955a28 	flds	s10, [r5, #160]
  488a20:	edd55a29 	flds	s11, [r5, #164]
  488a24:	ed956a2a 	flds	s12, [r5, #168]
  488a28:	edd56a25 	flds	s13, [r5, #148]
  488a2c:	ed957a26 	flds	s14, [r5, #152]
  488a30:	edd57a27 	flds	s15, [r5, #156]
  488a34:	eeb85ac5 	fsitos	s10, s10
  488a38:	e3a03000 	mov	r3, #0	; 0x0
  488a3c:	e3e02000 	mvn	r2, #0	; 0x0
  488a40:	e7c7301f 	bfc	r3, #0, #8
  488a44:	e7cf341f 	bfc	r3, #8, #8
  488a48:	e7d7381f 	bfc	r3, #16, #8
  488a4c:	e38334ff 	orr	r3, r3, #-16777216	; 0xff000000
  488a50:	eef85ae5 	fsitos	s11, s11
  488a54:	ed845a22 	fsts	s10, [r4, #136]
  488a58:	eeb86ac6 	fsitos	s12, s12
  488a5c:	edc45a23 	fsts	s11, [r4, #140]
  488a60:	eef86ae6 	fsitos	s13, s13
  488a64:	ed846a24 	fsts	s12, [r4, #144]
  488a68:	eeb87ac7 	fsitos	s14, s14
  488a6c:	edc46a25 	fsts	s13, [r4, #148]
  488a70:	eef87ae7 	fsitos	s15, s15
  488a74:	ed847a26 	fsts	s14, [r4, #152]
  488a78:	edc47a27 	fsts	s15, [r4, #156]
  488a7c:	e5d5e0c0 	ldrb	lr, [r5, #192]
  488a80:	e5d5c0bc 	ldrb	ip, [r5, #188]
  488a84:	e5d510b8 	ldrb	r1, [r5, #184]
  488a88:	e59500b4 	ldr	r0, [r5, #180]
  488a8c:	e5c4e0a0 	strb	lr, [r4, #160]
  488a90:	e5c4c0a1 	strb	ip, [r4, #161]
  488a94:	e5c400a3 	strb	r0, [r4, #163]
  488a98:	e5c410a2 	strb	r1, [r4, #162]
  488a9c:	e5d5e08c 	ldrb	lr, [r5, #140]
  488aa0:	e5d5c088 	ldrb	ip, [r5, #136]
  488aa4:	e5d51084 	ldrb	r1, [r5, #132]
  488aa8:	e5950080 	ldr	r0, [r5, #128]
  488aac:	e5c4e0a4 	strb	lr, [r4, #164]
  488ab0:	e5c4c0a5 	strb	ip, [r4, #165]
  488ab4:	e5c400a7 	strb	r0, [r4, #167]
  488ab8:	e5c410a6 	strb	r1, [r4, #166]
  488abc:	e5d50070 	ldrb	r0, [r5, #112]
  488ac0:	e595e064 	ldr	lr, [r5, #100]
  488ac4:	e5d5c06c 	ldrb	ip, [r5, #108]
  488ac8:	e5d51068 	ldrb	r1, [r5, #104]
  488acc:	e5c4e0ab 	strb	lr, [r4, #171]
  488ad0:	e5c400a8 	strb	r0, [r4, #168]
  488ad4:	e59400a0 	ldr	r0, [r4, #160]
  488ad8:	e5c4c0a9 	strb	ip, [r4, #169]
  488adc:	e1500003 	cmp	r0, r3
  488ae0:	e5c410aa 	strb	r1, [r4, #170]
  488ae4:	e5cd200f 	strb	r2, [sp, #15]
  488ae8:	e5cd200c 	strb	r2, [sp, #12]
  488aec:	e5cd200d 	strb	r2, [sp, #13]
  488af0:	e5cd200e 	strb	r2, [sp, #14]
  488af4:	059d200c 	ldreq	r2, [sp, #12]
  488af8:	058420a0 	streq	r2, [r4, #160]
  488afc:	e59420a4 	ldr	r2, [r4, #164]
  488b00:	e1520003 	cmp	r2, r3
  488b04:	059d200c 	ldreq	r2, [sp, #12]
  488b08:	058420a4 	streq	r2, [r4, #164]
  488b0c:	e59420a8 	ldr	r2, [r4, #168]
  488b10:	e1520003 	cmp	r2, r3
  488b14:	059d300c 	ldreq	r3, [sp, #12]
  488b18:	058430a8 	streq	r3, [r4, #168]
  488b1c:	e59430ac 	ldr	r3, [r4, #172]
  488b20:	e59500ac 	ldr	r0, [r5, #172]
  488b24:	e1530000 	cmp	r3, r0
  488b28:	0a00000a 	beq	488b58 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0x160>
  488b2c:	e28d6024 	add	r6, sp, #36	; 0x24
  488b30:	e28d202c 	add	r2, sp, #44	; 0x2c
  488b34:	e1a01006 	mov	r1, r6
  488b38:	e240000c 	sub	r0, r0, #12	; 0xc
  488b3c:	ebfdf157 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  488b40:	e1a01006 	mov	r1, r6
  488b44:	e1a07000 	mov	r7, r0
  488b48:	e59400ac 	ldr	r0, [r4, #172]
  488b4c:	e240000c 	sub	r0, r0, #12	; 0xc
  488b50:	ebfdf142 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  488b54:	e58470ac 	str	r7, [r4, #172]
  488b58:	e59500b0 	ldr	r0, [r5, #176]
  488b5c:	e59430b0 	ldr	r3, [r4, #176]
  488b60:	e1530000 	cmp	r3, r0
  488b64:	0a00000b 	beq	488b98 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0x1a0>
  488b68:	e28d6024 	add	r6, sp, #36	; 0x24
  488b6c:	e28d2028 	add	r2, sp, #40	; 0x28
  488b70:	e1a01006 	mov	r1, r6
  488b74:	e240000c 	sub	r0, r0, #12	; 0xc
  488b78:	ebfdf148 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  488b7c:	e1a01006 	mov	r1, r6
  488b80:	e1a07000 	mov	r7, r0
  488b84:	e59400b0 	ldr	r0, [r4, #176]
  488b88:	e240000c 	sub	r0, r0, #12	; 0xc
  488b8c:	ebfdf133 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  488b90:	e1a00007 	mov	r0, r7
  488b94:	e58470b0 	str	r7, [r4, #176]
  488b98:	e510300c 	ldr	r3, [r0, #-12]
  488b9c:	e3530000 	cmp	r3, #0	; 0x0
  488ba0:	0a000032 	beq	488c70 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0x278>
  488ba4:	e5950074 	ldr	r0, [r5, #116]
  488ba8:	e59430e0 	ldr	r3, [r4, #224]
  488bac:	e1530000 	cmp	r3, r0
  488bb0:	0a00000a 	beq	488be0 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0x1e8>
  488bb4:	e28d6024 	add	r6, sp, #36	; 0x24
  488bb8:	e28d2020 	add	r2, sp, #32	; 0x20
  488bbc:	e1a01006 	mov	r1, r6
  488bc0:	e240000c 	sub	r0, r0, #12	; 0xc
  488bc4:	ebfdf135 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  488bc8:	e1a01006 	mov	r1, r6
  488bcc:	e1a07000 	mov	r7, r0
  488bd0:	e59400e0 	ldr	r0, [r4, #224]
  488bd4:	e240000c 	sub	r0, r0, #12	; 0xc
  488bd8:	ebfdf120 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  488bdc:	e58470e0 	str	r7, [r4, #224]
  488be0:	eb02204e 	bl	510d20 <_ZN13LightsManager11GetInstanceEv>
  488be4:	e28d201c 	add	r2, sp, #28	; 0x1c
  488be8:	e28d1018 	add	r1, sp, #24	; 0x18
  488bec:	e1a06000 	mov	r6, r0
  488bf0:	e5950078 	ldr	r0, [r5, #120]
  488bf4:	e240000c 	sub	r0, r0, #12	; 0xc
  488bf8:	ebfdf128 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  488bfc:	e28d1038 	add	r1, sp, #56	; 0x38
  488c00:	e5210030 	str	r0, [r1, #-48]!
  488c04:	e1a00006 	mov	r0, r6
  488c08:	eb02268d 	bl	512644 <_ZN13LightsManager12getLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEE>
  488c0c:	e59d3008 	ldr	r3, [sp, #8]
  488c10:	e28d1034 	add	r1, sp, #52	; 0x34
  488c14:	e58400e4 	str	r0, [r4, #228]
  488c18:	e243000c 	sub	r0, r3, #12	; 0xc
  488c1c:	ebfdf10f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  488c20:	eb02203e 	bl	510d20 <_ZN13LightsManager11GetInstanceEv>
  488c24:	e28d2014 	add	r2, sp, #20	; 0x14
  488c28:	e28d1010 	add	r1, sp, #16	; 0x10
  488c2c:	e1a06000 	mov	r6, r0
  488c30:	e595007c 	ldr	r0, [r5, #124]
  488c34:	e240000c 	sub	r0, r0, #12	; 0xc
  488c38:	ebfdf118 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  488c3c:	e28d1038 	add	r1, sp, #56	; 0x38
  488c40:	e5210034 	str	r0, [r1, #-52]!
  488c44:	e1a00006 	mov	r0, r6
  488c48:	eb02267d 	bl	512644 <_ZN13LightsManager12getLightZoneESbIcSt11char_traitsIcE13GameAllocatorIcEE>
  488c4c:	e59d3004 	ldr	r3, [sp, #4]
  488c50:	e28d1030 	add	r1, sp, #48	; 0x30
  488c54:	e58400e8 	str	r0, [r4, #232]
  488c58:	e243000c 	sub	r0, r3, #12	; 0xc
  488c5c:	ebfdf0ff 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  488c60:	edd57a31 	flds	s15, [r5, #196]
  488c64:	edc47a3b 	fsts	s15, [r4, #236]
  488c68:	e28dd03c 	add	sp, sp, #60	; 0x3c
  488c6c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  488c70:	e28400b0 	add	r0, r4, #176	; 0xb0
  488c74:	e28410ac 	add	r1, r4, #172	; 0xac
  488c78:	eb000ef7 	bl	48c85c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSERKS3_>
  488c7c:	eaffffc8 	b	488ba4 <_ZN7EnvZone4LoadERKN7Structs7EnvZoneE+0x1ac>

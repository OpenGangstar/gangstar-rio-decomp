/* _ZN9Explosion13loadExplosionEi
 * Explosion::loadExplosion(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9337
 * Address: 0x00442ab4  Size: 0x2d8
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Explosion
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9337
 * Status: analysis listing
 */

00442ab4 <_ZN9Explosion13loadExplosionEi>:
  442ab4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  442ab8:	e59f4294 	ldr	r4, [pc, #660]	; 442d54 <_ZN9Explosion13loadExplosionEi+0x2a0>
  442abc:	e59f7294 	ldr	r7, [pc, #660]	; 442d58 <_ZN9Explosion13loadExplosionEi+0x2a4>
  442ac0:	e1a05000 	mov	r5, r0
  442ac4:	e08f4004 	add	r4, pc, r4
  442ac8:	e3053556 	movw	r3, #21846	; 0x5556
  442acc:	e3453555 	movt	r3, #21845	; 0x5555
  442ad0:	e59f6284 	ldr	r6, [pc, #644]	; 442d5c <_ZN9Explosion13loadExplosionEi+0x2a8>
  442ad4:	e7941007 	ldr	r1, [r4, r7]
  442ad8:	e1a08080 	lsl	r8, r0, #1
  442adc:	e59fa27c 	ldr	sl, [pc, #636]	; 442d60 <_ZN9Explosion13loadExplosionEi+0x2ac>
  442ae0:	e088c000 	add	ip, r8, r0
  442ae4:	e7949006 	ldr	r9, [r4, r6]
  442ae8:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  442aec:	e7912105 	ldr	r2, [r1, r5, lsl #2]
  442af0:	e794000a 	ldr	r0, [r4, sl]
  442af4:	e2822001 	add	r2, r2, #1	; 0x1
  442af8:	e5999000 	ldr	r9, [r9]
  442afc:	e0c3b293 	smull	fp, r3, r3, r2
  442b00:	e58d9044 	str	r9, [sp, #68]
  442b04:	e0433fc2 	sub	r3, r3, r2, asr #31
  442b08:	e0833083 	add	r3, r3, r3, lsl #1
  442b0c:	e0633002 	rsb	r3, r3, r2
  442b10:	e7813105 	str	r3, [r1, r5, lsl #2]
  442b14:	e08c3003 	add	r3, ip, r3
  442b18:	e7903103 	ldr	r3, [r0, r3, lsl #2]
  442b1c:	e3530000 	cmp	r3, #0	; 0x0
  442b20:	0a000006 	beq	442b40 <_ZN9Explosion13loadExplosionEi+0x8c>
  442b24:	e7943006 	ldr	r3, [r4, r6]
  442b28:	e59d2044 	ldr	r2, [sp, #68]
  442b2c:	e5933000 	ldr	r3, [r3]
  442b30:	e1520003 	cmp	r2, r3
  442b34:	1a000085 	bne	442d50 <_ZN9Explosion13loadExplosionEi+0x29c>
  442b38:	e28dd04c 	add	sp, sp, #76	; 0x4c
  442b3c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  442b40:	e2453001 	sub	r3, r5, #1	; 0x1
  442b44:	e3530004 	cmp	r3, #4	; 0x4
  442b48:	908ff103 	addls	pc, pc, r3, lsl #2
  442b4c:	ea00004a 	b	442c7c <_ZN9Explosion13loadExplosionEi+0x1c8>
  442b50:	ea000053 	b	442ca4 <_ZN9Explosion13loadExplosionEi+0x1f0>
  442b54:	ea00005b 	b	442cc8 <_ZN9Explosion13loadExplosionEi+0x214>
  442b58:	ea000064 	b	442cf0 <_ZN9Explosion13loadExplosionEi+0x23c>
  442b5c:	ea000067 	b	442d00 <_ZN9Explosion13loadExplosionEi+0x24c>
  442b60:	eaffffff 	b	442b64 <_ZN9Explosion13loadExplosionEi+0xb0>
  442b64:	e59fc1f8 	ldr	ip, [pc, #504]	; 442d64 <_ZN9Explosion13loadExplosionEi+0x2b0>
  442b68:	e28de004 	add	lr, sp, #4	; 0x4
  442b6c:	e1a0b00e 	mov	fp, lr
  442b70:	e08fc00c 	add	ip, pc, ip
  442b74:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  442b78:	e8ab000f 	stmia	fp!, {r0, r1, r2, r3}
  442b7c:	e1a0300b 	mov	r3, fp
  442b80:	e89c0007 	ldm	ip, {r0, r1, r2}
  442b84:	e8a30003 	stmia	r3!, {r0, r1}
  442b88:	e1c320b0 	strh	r2, [r3]
  442b8c:	e794c007 	ldr	ip, [r4, r7]
  442b90:	e1a0100e 	mov	r1, lr
  442b94:	e1a0000d 	mov	r0, sp
  442b98:	e3a02001 	mov	r2, #1	; 0x1
  442b9c:	e3a03000 	mov	r3, #0	; 0x0
  442ba0:	e79c9105 	ldr	r9, [ip, r5, lsl #2]
  442ba4:	ebfd3975 	bl	391180 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE>
  442ba8:	e59db000 	ldr	fp, [sp]
  442bac:	e35b0000 	cmp	fp, #0	; 0x0
  442bb0:	0a000005 	beq	442bcc <_ZN9Explosion13loadExplosionEi+0x118>
  442bb4:	e59b3000 	ldr	r3, [fp]
  442bb8:	e3a01001 	mov	r1, #1	; 0x1
  442bbc:	e513000c 	ldr	r0, [r3, #-12]
  442bc0:	e2800004 	add	r0, r0, #4	; 0x4
  442bc4:	e08b0000 	add	r0, fp, r0
  442bc8:	ebfd101c 	bl	386c40 <__aeabi_uwrite8+0x610>
  442bcc:	e794200a 	ldr	r2, [r4, sl]
  442bd0:	e0883005 	add	r3, r8, r5
  442bd4:	e0839009 	add	r9, r3, r9
  442bd8:	e7923109 	ldr	r3, [r2, r9, lsl #2]
  442bdc:	e782b109 	str	fp, [r2, r9, lsl #2]
  442be0:	e3530000 	cmp	r3, #0	; 0x0
  442be4:	0a000003 	beq	442bf8 <_ZN9Explosion13loadExplosionEi+0x144>
  442be8:	e5932000 	ldr	r2, [r3]
  442bec:	e512000c 	ldr	r0, [r2, #-12]
  442bf0:	e0830000 	add	r0, r3, r0
  442bf4:	ebfd1a78 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  442bf8:	e59d3000 	ldr	r3, [sp]
  442bfc:	e3530000 	cmp	r3, #0	; 0x0
  442c00:	0a000003 	beq	442c14 <_ZN9Explosion13loadExplosionEi+0x160>
  442c04:	e5932000 	ldr	r2, [r3]
  442c08:	e512000c 	ldr	r0, [r2, #-12]
  442c0c:	e0830000 	add	r0, r3, r0
  442c10:	ebfd1a71 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  442c14:	e7943007 	ldr	r3, [r4, r7]
  442c18:	e0889005 	add	r9, r8, r5
  442c1c:	e794b00a 	ldr	fp, [r4, sl]
  442c20:	e7933105 	ldr	r3, [r3, r5, lsl #2]
  442c24:	e0899003 	add	r9, r9, r3
  442c28:	e79b3109 	ldr	r3, [fp, r9, lsl #2]
  442c2c:	e3530000 	cmp	r3, #0	; 0x0
  442c30:	0a00003c 	beq	442d28 <_ZN9Explosion13loadExplosionEi+0x274>
  442c34:	e1a00003 	mov	r0, r3
  442c38:	e3a01000 	mov	r1, #0	; 0x0
  442c3c:	e5933000 	ldr	r3, [r3]
  442c40:	e0888005 	add	r8, r8, r5
  442c44:	e1a0e00f 	mov	lr, pc
  442c48:	e593f054 	ldr	pc, [r3, #84]
  442c4c:	e59f3114 	ldr	r3, [pc, #276]	; 442d68 <_ZN9Explosion13loadExplosionEi+0x2b4>
  442c50:	e7940003 	ldr	r0, [r4, r3]
  442c54:	ebfead67 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  442c58:	e7942007 	ldr	r2, [r4, r7]
  442c5c:	e794300a 	ldr	r3, [r4, sl]
  442c60:	e7922105 	ldr	r2, [r2, r5, lsl #2]
  442c64:	e0881002 	add	r1, r8, r2
  442c68:	e0831101 	add	r1, r3, r1, lsl #2
  442c6c:	e5903000 	ldr	r3, [r0]
  442c70:	e1a0e00f 	mov	lr, pc
  442c74:	e593f070 	ldr	pc, [r3, #112]
  442c78:	eaffffa9 	b	442b24 <_ZN9Explosion13loadExplosionEi+0x70>
  442c7c:	e59f90e8 	ldr	r9, [pc, #232]	; 442d6c <_ZN9Explosion13loadExplosionEi+0x2b8>
  442c80:	e28de004 	add	lr, sp, #4	; 0x4
  442c84:	e08f9009 	add	r9, pc, r9
  442c88:	e8b9000f 	ldm	r9!, {r0, r1, r2, r3}
  442c8c:	e1a0c00e 	mov	ip, lr
  442c90:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  442c94:	e899000f 	ldm	r9, {r0, r1, r2, r3}
  442c98:	e8ac0007 	stmia	ip!, {r0, r1, r2}
  442c9c:	e1cc30b0 	strh	r3, [ip]
  442ca0:	eaffffb9 	b	442b8c <_ZN9Explosion13loadExplosionEi+0xd8>
  442ca4:	e59fc0c4 	ldr	ip, [pc, #196]	; 442d70 <_ZN9Explosion13loadExplosionEi+0x2bc>
  442ca8:	e28de004 	add	lr, sp, #4	; 0x4
  442cac:	e1a0900e 	mov	r9, lr
  442cb0:	e08fc00c 	add	ip, pc, ip
  442cb4:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  442cb8:	e8a9000f 	stmia	r9!, {r0, r1, r2, r3}
  442cbc:	e89c0007 	ldm	ip, {r0, r1, r2}
  442cc0:	e8890007 	stm	r9, {r0, r1, r2}
  442cc4:	eaffffb0 	b	442b8c <_ZN9Explosion13loadExplosionEi+0xd8>
  442cc8:	e59fc0a4 	ldr	ip, [pc, #164]	; 442d74 <_ZN9Explosion13loadExplosionEi+0x2c0>
  442ccc:	e28de004 	add	lr, sp, #4	; 0x4
  442cd0:	e1a0900e 	mov	r9, lr
  442cd4:	e08fc00c 	add	ip, pc, ip
  442cd8:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  442cdc:	e8a9000f 	stmia	r9!, {r0, r1, r2, r3}
  442ce0:	e89c0003 	ldm	ip, {r0, r1}
  442ce4:	e5890000 	str	r0, [r9]
  442ce8:	e1cd11b8 	strh	r1, [sp, #24]
  442cec:	eaffffa6 	b	442b8c <_ZN9Explosion13loadExplosionEi+0xd8>
  442cf0:	e59f9080 	ldr	r9, [pc, #128]	; 442d78 <_ZN9Explosion13loadExplosionEi+0x2c4>
  442cf4:	e28de004 	add	lr, sp, #4	; 0x4
  442cf8:	e08f9009 	add	r9, pc, r9
  442cfc:	eaffffe1 	b	442c88 <_ZN9Explosion13loadExplosionEi+0x1d4>
  442d00:	e59f9074 	ldr	r9, [pc, #116]	; 442d7c <_ZN9Explosion13loadExplosionEi+0x2c8>
  442d04:	e28de004 	add	lr, sp, #4	; 0x4
  442d08:	e1a0c00e 	mov	ip, lr
  442d0c:	e08f9009 	add	r9, pc, r9
  442d10:	e8b9000f 	ldm	r9!, {r0, r1, r2, r3}
  442d14:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  442d18:	e899000f 	ldm	r9, {r0, r1, r2, r3}
  442d1c:	e8ac0007 	stmia	ip!, {r0, r1, r2}
  442d20:	e5cc3000 	strb	r3, [ip]
  442d24:	eaffff98 	b	442b8c <_ZN9Explosion13loadExplosionEi+0xd8>
  442d28:	e59f0050 	ldr	r0, [pc, #80]	; 442d80 <_ZN9Explosion13loadExplosionEi+0x2cc>
  442d2c:	e3a010a6 	mov	r1, #166	; 0xa6
  442d30:	e59f204c 	ldr	r2, [pc, #76]	; 442d84 <_ZN9Explosion13loadExplosionEi+0x2d0>
  442d34:	e59f304c 	ldr	r3, [pc, #76]	; 442d88 <_ZN9Explosion13loadExplosionEi+0x2d4>
  442d38:	e08f0000 	add	r0, pc, r0
  442d3c:	e08f2002 	add	r2, pc, r2
  442d40:	e08f3003 	add	r3, pc, r3
  442d44:	ebfcb98d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  442d48:	e79b3109 	ldr	r3, [fp, r9, lsl #2]
  442d4c:	eaffffb8 	b	442c34 <_ZN9Explosion13loadExplosionEi+0x180>
  442d50:	ebfcb735 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  442d54:	00a429e0 	.word	0x00a429e0
  442d58:	000013dc 	.word	0x000013dc
  442d5c:	00004038 	.word	0x00004038
  442d60:	00001d48 	.word	0x00001d48
  442d64:	008f3cec 	.word	0x008f3cec
  442d68:	000025b4 	.word	0x000025b4
  442d6c:	008f3c0c 	.word	0x008f3c0c
  442d70:	008f3b50 	.word	0x008f3b50
  442d74:	008f3ba4 	.word	0x008f3ba4
  442d78:	008f3b44 	.word	0x008f3b44
  442d7c:	008f3b10 	.word	0x008f3b10
  442d80:	008e705c 	.word	0x008e705c
  442d84:	008f4234 	.word	0x008f4234
  442d88:	008e7090 	.word	0x008e7090

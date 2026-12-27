/* _ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii
 * GameObjectManager::initGrid(glitch::core::rect<float> const&, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15589
 * Address: 0x005d9c9c  Size: 0x264
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 15589
 * Status: analysis listing
 */

005d9c9c <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii>:
  5d9c9c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d9ca0:	edd17a00 	flds	s15, [r1]
  5d9ca4:	e59040d4 	ldr	r4, [r0, #212]
  5d9ca8:	edc07a37 	fsts	s15, [r0, #220]
  5d9cac:	e590c0d0 	ldr	ip, [r0, #208]
  5d9cb0:	e1a0b002 	mov	fp, r2
  5d9cb4:	e24dd024 	sub	sp, sp, #36	; 0x24
  5d9cb8:	e1a06000 	mov	r6, r0
  5d9cbc:	e06c2004 	rsb	r2, ip, r4
  5d9cc0:	e3a00000 	mov	r0, #0	; 0x0
  5d9cc4:	e58d0010 	str	r0, [sp, #16]
  5d9cc8:	e1a02142 	asr	r2, r2, #2
  5d9ccc:	e58d0008 	str	r0, [sp, #8]
  5d9cd0:	e58d000c 	str	r0, [sp, #12]
  5d9cd4:	edd17a01 	flds	s15, [r1, #4]
  5d9cd8:	e0820102 	add	r0, r2, r2, lsl #2
  5d9cdc:	edc67a38 	fsts	s15, [r6, #224]
  5d9ce0:	edd17a02 	flds	s15, [r1, #8]
  5d9ce4:	edc67a39 	fsts	s15, [r6, #228]
  5d9ce8:	edd17a03 	flds	s15, [r1, #12]
  5d9cec:	e0801200 	add	r1, r0, r0, lsl #4
  5d9cf0:	edc67a3a 	fsts	s15, [r6, #232]
  5d9cf4:	e0811401 	add	r1, r1, r1, lsl #8
  5d9cf8:	e0811801 	add	r1, r1, r1, lsl #16
  5d9cfc:	e0822081 	add	r2, r2, r1, lsl #1
  5d9d00:	e1530002 	cmp	r3, r2
  5d9d04:	2a000077 	bcs	5d9ee8 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x24c>
  5d9d08:	e3a0a00c 	mov	sl, #12	; 0xc
  5d9d0c:	e02ac39a 	mla	sl, sl, r3, ip
  5d9d10:	e15a0004 	cmp	sl, r4
  5d9d14:	0a000014 	beq	5d9d6c <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0xd0>
  5d9d18:	e1a0800a 	mov	r8, sl
  5d9d1c:	e89800a0 	ldm	r8, {r5, r7}
  5d9d20:	e1550007 	cmp	r5, r7
  5d9d24:	0a000008 	beq	5d9d4c <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0xb0>
  5d9d28:	e5953000 	ldr	r3, [r5]
  5d9d2c:	e3a01000 	mov	r1, #0	; 0x0
  5d9d30:	e285500c 	add	r5, r5, #12	; 0xc
  5d9d34:	e1530001 	cmp	r3, r1
  5d9d38:	e1a00003 	mov	r0, r3
  5d9d3c:	0a000000 	beq	5d9d44 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0xa8>
  5d9d40:	ebf6c98e 	bl	38c380 <_Z10CustomFreePvi>
  5d9d44:	e1570005 	cmp	r7, r5
  5d9d48:	1afffff6 	bne	5d9d28 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x8c>
  5d9d4c:	e5980000 	ldr	r0, [r8]
  5d9d50:	e3500000 	cmp	r0, #0	; 0x0
  5d9d54:	0a000001 	beq	5d9d60 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0xc4>
  5d9d58:	e3a01000 	mov	r1, #0	; 0x0
  5d9d5c:	ebf6c987 	bl	38c380 <_Z10CustomFreePvi>
  5d9d60:	e288800c 	add	r8, r8, #12	; 0xc
  5d9d64:	e1580004 	cmp	r8, r4
  5d9d68:	1affffeb 	bne	5d9d1c <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x80>
  5d9d6c:	e586a0d4 	str	sl, [r6, #212]
  5d9d70:	e59d0008 	ldr	r0, [sp, #8]
  5d9d74:	e59d500c 	ldr	r5, [sp, #12]
  5d9d78:	e1a04000 	mov	r4, r0
  5d9d7c:	e1500005 	cmp	r0, r5
  5d9d80:	0a000009 	beq	5d9dac <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x110>
  5d9d84:	e5943000 	ldr	r3, [r4]
  5d9d88:	e3a01000 	mov	r1, #0	; 0x0
  5d9d8c:	e284400c 	add	r4, r4, #12	; 0xc
  5d9d90:	e1530001 	cmp	r3, r1
  5d9d94:	e1a00003 	mov	r0, r3
  5d9d98:	0a000000 	beq	5d9da0 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x104>
  5d9d9c:	ebf6c977 	bl	38c380 <_Z10CustomFreePvi>
  5d9da0:	e1550004 	cmp	r5, r4
  5d9da4:	1afffff6 	bne	5d9d84 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0xe8>
  5d9da8:	e59d0008 	ldr	r0, [sp, #8]
  5d9dac:	e3500000 	cmp	r0, #0	; 0x0
  5d9db0:	0a000001 	beq	5d9dbc <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x120>
  5d9db4:	e3a01000 	mov	r1, #0	; 0x0
  5d9db8:	ebf6c970 	bl	38c380 <_Z10CustomFreePvi>
  5d9dbc:	e59630d0 	ldr	r3, [r6, #208]
  5d9dc0:	e59620d4 	ldr	r2, [r6, #212]
  5d9dc4:	e0632002 	rsb	r2, r3, r2
  5d9dc8:	e1a02142 	asr	r2, r2, #2
  5d9dcc:	e0821102 	add	r1, r2, r2, lsl #2
  5d9dd0:	e0811201 	add	r1, r1, r1, lsl #4
  5d9dd4:	e0811401 	add	r1, r1, r1, lsl #8
  5d9dd8:	e0811801 	add	r1, r1, r1, lsl #16
  5d9ddc:	e0822081 	add	r2, r2, r1, lsl #1
  5d9de0:	e3520000 	cmp	r2, #0	; 0x0
  5d9de4:	0a000037 	beq	5d9ec8 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x22c>
  5d9de8:	e3a01000 	mov	r1, #0	; 0x0
  5d9dec:	e08b208b 	add	r2, fp, fp, lsl #1
  5d9df0:	e1a04001 	mov	r4, r1
  5d9df4:	e1a05001 	mov	r5, r1
  5d9df8:	e28d0014 	add	r0, sp, #20	; 0x14
  5d9dfc:	e1a02102 	lsl	r2, r2, #2
  5d9e00:	e88d0005 	stm	sp, {r0, r2}
  5d9e04:	e0811081 	add	r1, r1, r1, lsl #1
  5d9e08:	e58d5014 	str	r5, [sp, #20]
  5d9e0c:	e58d5018 	str	r5, [sp, #24]
  5d9e10:	e083a101 	add	sl, r3, r1, lsl #2
  5d9e14:	e58d501c 	str	r5, [sp, #28]
  5d9e18:	e7939101 	ldr	r9, [r3, r1, lsl #2]
  5d9e1c:	e59a8004 	ldr	r8, [sl, #4]
  5d9e20:	e0693008 	rsb	r3, r9, r8
  5d9e24:	e1a03143 	asr	r3, r3, #2
  5d9e28:	e0832103 	add	r2, r3, r3, lsl #2
  5d9e2c:	e0822202 	add	r2, r2, r2, lsl #4
  5d9e30:	e0822402 	add	r2, r2, r2, lsl #8
  5d9e34:	e0822802 	add	r2, r2, r2, lsl #16
  5d9e38:	e0832082 	add	r2, r3, r2, lsl #1
  5d9e3c:	e15b0002 	cmp	fp, r2
  5d9e40:	2a000022 	bcs	5d9ed0 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x234>
  5d9e44:	e59d3004 	ldr	r3, [sp, #4]
  5d9e48:	e0899003 	add	r9, r9, r3
  5d9e4c:	e1590008 	cmp	r9, r8
  5d9e50:	0a000009 	beq	5d9e7c <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x1e0>
  5d9e54:	e1a07009 	mov	r7, r9
  5d9e58:	e5973000 	ldr	r3, [r7]
  5d9e5c:	e3a01000 	mov	r1, #0	; 0x0
  5d9e60:	e287700c 	add	r7, r7, #12	; 0xc
  5d9e64:	e1530001 	cmp	r3, r1
  5d9e68:	e1a00003 	mov	r0, r3
  5d9e6c:	0a000000 	beq	5d9e74 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x1d8>
  5d9e70:	ebf6c942 	bl	38c380 <_Z10CustomFreePvi>
  5d9e74:	e1570008 	cmp	r7, r8
  5d9e78:	1afffff6 	bne	5d9e58 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x1bc>
  5d9e7c:	e58a9004 	str	r9, [sl, #4]
  5d9e80:	e59d0014 	ldr	r0, [sp, #20]
  5d9e84:	e3500000 	cmp	r0, #0	; 0x0
  5d9e88:	0a000001 	beq	5d9e94 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x1f8>
  5d9e8c:	e3a01000 	mov	r1, #0	; 0x0
  5d9e90:	ebf6c93a 	bl	38c380 <_Z10CustomFreePvi>
  5d9e94:	e59630d0 	ldr	r3, [r6, #208]
  5d9e98:	e2844001 	add	r4, r4, #1	; 0x1
  5d9e9c:	e59620d4 	ldr	r2, [r6, #212]
  5d9ea0:	e1a01004 	mov	r1, r4
  5d9ea4:	e0632002 	rsb	r2, r3, r2
  5d9ea8:	e1a02142 	asr	r2, r2, #2
  5d9eac:	e0820102 	add	r0, r2, r2, lsl #2
  5d9eb0:	e0800200 	add	r0, r0, r0, lsl #4
  5d9eb4:	e0800400 	add	r0, r0, r0, lsl #8
  5d9eb8:	e0800800 	add	r0, r0, r0, lsl #16
  5d9ebc:	e0822080 	add	r2, r2, r0, lsl #1
  5d9ec0:	e1540002 	cmp	r4, r2
  5d9ec4:	3affffce 	bcc	5d9e04 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x168>
  5d9ec8:	e28dd024 	add	sp, sp, #36	; 0x24
  5d9ecc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5d9ed0:	e1a0000a 	mov	r0, sl
  5d9ed4:	e1a01008 	mov	r1, r8
  5d9ed8:	e062200b 	rsb	r2, r2, fp
  5d9edc:	e59d3000 	ldr	r3, [sp]
  5d9ee0:	eb001f93 	bl	5e1d34 <_ZNSt6vectorI4Cell13GameAllocatorIS0_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS0_S3_EEjRKS0_>
  5d9ee4:	eaffffe5 	b	5d9e80 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0x1e4>
  5d9ee8:	e0622003 	rsb	r2, r2, r3
  5d9eec:	e1a01004 	mov	r1, r4
  5d9ef0:	e28600d0 	add	r0, r6, #208	; 0xd0
  5d9ef4:	e28d3008 	add	r3, sp, #8	; 0x8
  5d9ef8:	eb001e90 	bl	5e1940 <_ZNSt6vectorIS_I4Cell13GameAllocatorIS0_EES1_IS3_EE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPS3_S5_EEjRKS3_>
  5d9efc:	eaffff9b 	b	5d9d70 <_ZN17GameObjectManager8initGridERKN6glitch4core4rectIfEEii+0xd4>

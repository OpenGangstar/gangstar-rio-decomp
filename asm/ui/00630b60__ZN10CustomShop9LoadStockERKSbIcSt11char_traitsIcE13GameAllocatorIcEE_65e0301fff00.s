/* _ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * CustomShop::LoadStock(std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17359
 * Address: 0x00630b60  Size: 0x7d8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17359
 * Status: analysis listing
 */

00630b60 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  630b60:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  630b64:	e59f37b0 	ldr	r3, [pc, #1968]	; 63131c <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7bc>
  630b68:	e24dde4b 	sub	sp, sp, #1200	; 0x4b0
  630b6c:	e59f27ac 	ldr	r2, [pc, #1964]	; 631320 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7c0>
  630b70:	e24dd00c 	sub	sp, sp, #12	; 0xc
  630b74:	e1a04000 	mov	r4, r0
  630b78:	e08f2002 	add	r2, pc, r2
  630b7c:	e28d9088 	add	r9, sp, #136	; 0x88
  630b80:	e58d3034 	str	r3, [sp, #52]
  630b84:	e28d3098 	add	r3, sp, #152	; 0x98
  630b88:	e59d0034 	ldr	r0, [sp, #52]
  630b8c:	e2433004 	sub	r3, r3, #4	; 0x4
  630b90:	e58d3030 	str	r3, [sp, #48]
  630b94:	e2499004 	sub	r9, r9, #4	; 0x4
  630b98:	e58d1024 	str	r1, [sp, #36]
  630b9c:	e7923000 	ldr	r3, [r2, r0]
  630ba0:	e59f177c 	ldr	r1, [pc, #1916]	; 631324 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7c4>
  630ba4:	e58d2010 	str	r2, [sp, #16]
  630ba8:	e3a02001 	mov	r2, #1	; 0x1
  630bac:	e5933000 	ldr	r3, [r3]
  630bb0:	e08f1001 	add	r1, pc, r1
  630bb4:	e59d0030 	ldr	r0, [sp, #48]
  630bb8:	e58d34b4 	str	r3, [sp, #1204]
  630bbc:	ebfc159d 	bl	536238 <_ZN9ResStreamC1EPKci>
  630bc0:	e59d1030 	ldr	r1, [sp, #48]
  630bc4:	e3a02000 	mov	r2, #0	; 0x0
  630bc8:	e1a00009 	mov	r0, r9
  630bcc:	ebfc11a6 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  630bd0:	e1a00009 	mov	r0, r9
  630bd4:	ebfc1203 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  630bd8:	e59f2748 	ldr	r2, [pc, #1864]	; 631328 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7c8>
  630bdc:	e59d1010 	ldr	r1, [sp, #16]
  630be0:	e3073aec 	movw	r3, #31468	; 0x7aec
  630be4:	e3403001 	movt	r3, #1	; 0x1
  630be8:	e7912002 	ldr	r2, [r1, r2]
  630bec:	e5922000 	ldr	r2, [r2]
  630bf0:	e7925003 	ldr	r5, [r2, r3]
  630bf4:	e3500000 	cmp	r0, #0	; 0x0
  630bf8:	e58d0020 	str	r0, [sp, #32]
  630bfc:	da0000a9 	ble	630ea8 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x348>
  630c00:	e59f2724 	ldr	r2, [pc, #1828]	; 63132c <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7cc>
  630c04:	e3a07000 	mov	r7, #0	; 0x0
  630c08:	e28d3048 	add	r3, sp, #72	; 0x48
  630c0c:	e1a06007 	mov	r6, r7
  630c10:	e243300c 	sub	r3, r3, #12	; 0xc
  630c14:	e58d3014 	str	r3, [sp, #20]
  630c18:	e7913002 	ldr	r3, [r1, r2]
  630c1c:	e2840024 	add	r0, r4, #36	; 0x24
  630c20:	e58d2018 	str	r2, [sp, #24]
  630c24:	e283300c 	add	r3, r3, #12	; 0xc
  630c28:	e58d002c 	str	r0, [sp, #44]
  630c2c:	e58d301c 	str	r3, [sp, #28]
  630c30:	e1a00009 	mov	r0, r9
  630c34:	e3a01004 	mov	r1, #4	; 0x4
  630c38:	ebfc11bf 	bl	53533c <_ZN10DataStream4SkipEi>
  630c3c:	e59d201c 	ldr	r2, [sp, #28]
  630c40:	e59d0014 	ldr	r0, [sp, #20]
  630c44:	e1a01009 	mov	r1, r9
  630c48:	e58d6040 	str	r6, [sp, #64]
  630c4c:	e58d2064 	str	r2, [sp, #100]
  630c50:	e58d6044 	str	r6, [sp, #68]
  630c54:	e58d6048 	str	r6, [sp, #72]
  630c58:	e58d604c 	str	r6, [sp, #76]
  630c5c:	e58d6050 	str	r6, [sp, #80]
  630c60:	e58d6054 	str	r6, [sp, #84]
  630c64:	e58d6058 	str	r6, [sp, #88]
  630c68:	e58d605c 	str	r6, [sp, #92]
  630c6c:	e58d6060 	str	r6, [sp, #96]
  630c70:	e58d606c 	str	r6, [sp, #108]
  630c74:	e58d6070 	str	r6, [sp, #112]
  630c78:	e58d6074 	str	r6, [sp, #116]
  630c7c:	e58d6078 	str	r6, [sp, #120]
  630c80:	e58d607c 	str	r6, [sp, #124]
  630c84:	e58d6080 	str	r6, [sp, #128]
  630c88:	ebfffa38 	bl	62f570 <_ZN7Structs9ShopStock4ReadER10DataStream>
  630c8c:	e59d0024 	ldr	r0, [sp, #36]
  630c90:	e59d2064 	ldr	r2, [sp, #100]
  630c94:	e5903000 	ldr	r3, [r0]
  630c98:	e1a00002 	mov	r0, r2
  630c9c:	e512a00c 	ldr	sl, [r2, #-12]
  630ca0:	e1a01003 	mov	r1, r3
  630ca4:	e513800c 	ldr	r8, [r3, #-12]
  630ca8:	e158000a 	cmp	r8, sl
  630cac:	31a02008 	movcc	r2, r8
  630cb0:	21a0200a 	movcs	r2, sl
  630cb4:	ebf50016 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  630cb8:	e3500000 	cmp	r0, #0	; 0x0
  630cbc:	1a000055 	bne	630e18 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2b8>
  630cc0:	e15a0008 	cmp	sl, r8
  630cc4:	0595a018 	ldreq	sl, [r5, #24]
  630cc8:	1a000052 	bne	630e18 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2b8>
  630ccc:	e595301c 	ldr	r3, [r5, #28]
  630cd0:	e153000a 	cmp	r3, sl
  630cd4:	0a000017 	beq	630d38 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1d8>
  630cd8:	e59d1050 	ldr	r1, [sp, #80]
  630cdc:	e59d804c 	ldr	r8, [sp, #76]
  630ce0:	e1580001 	cmp	r8, r1
  630ce4:	0a00000f 	beq	630d28 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1c8>
  630ce8:	e4982004 	ldr	r2, [r8], #4
  630cec:	e59a3004 	ldr	r3, [sl, #4]
  630cf0:	e1520003 	cmp	r2, r3
  630cf4:	1afffff9 	bne	630ce0 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x180>
  630cf8:	e5942010 	ldr	r2, [r4, #16]
  630cfc:	e5943014 	ldr	r3, [r4, #20]
  630d00:	e1520003 	cmp	r2, r3
  630d04:	0a00010b 	beq	631138 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5d8>
  630d08:	e3520000 	cmp	r2, #0	; 0x0
  630d0c:	1582a000 	strne	sl, [r2]
  630d10:	159d1050 	ldrne	r1, [sp, #80]
  630d14:	15942010 	ldrne	r2, [r4, #16]
  630d18:	e1580001 	cmp	r8, r1
  630d1c:	e2822004 	add	r2, r2, #4	; 0x4
  630d20:	e5842010 	str	r2, [r4, #16]
  630d24:	1affffef 	bne	630ce8 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x188>
  630d28:	e595301c 	ldr	r3, [r5, #28]
  630d2c:	e28aa050 	add	sl, sl, #80	; 0x50
  630d30:	e153000a 	cmp	r3, sl
  630d34:	1affffe7 	bne	630cd8 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x178>
  630d38:	e595a024 	ldr	sl, [r5, #36]
  630d3c:	e5953028 	ldr	r3, [r5, #40]
  630d40:	e153000a 	cmp	r3, sl
  630d44:	0a000017 	beq	630da8 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x248>
  630d48:	e59d1070 	ldr	r1, [sp, #112]
  630d4c:	e59d806c 	ldr	r8, [sp, #108]
  630d50:	e1580001 	cmp	r8, r1
  630d54:	0a00000f 	beq	630d98 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x238>
  630d58:	e4982004 	ldr	r2, [r8], #4
  630d5c:	e59a3004 	ldr	r3, [sl, #4]
  630d60:	e1520003 	cmp	r2, r3
  630d64:	1afffff9 	bne	630d50 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1f0>
  630d68:	e594201c 	ldr	r2, [r4, #28]
  630d6c:	e5943020 	ldr	r3, [r4, #32]
  630d70:	e1520003 	cmp	r2, r3
  630d74:	0a0000ac 	beq	63102c <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4cc>
  630d78:	e3520000 	cmp	r2, #0	; 0x0
  630d7c:	1582a000 	strne	sl, [r2]
  630d80:	159d1070 	ldrne	r1, [sp, #112]
  630d84:	1594201c 	ldrne	r2, [r4, #28]
  630d88:	e1580001 	cmp	r8, r1
  630d8c:	e2822004 	add	r2, r2, #4	; 0x4
  630d90:	e584201c 	str	r2, [r4, #28]
  630d94:	1affffef 	bne	630d58 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1f8>
  630d98:	e5953028 	ldr	r3, [r5, #40]
  630d9c:	e28aa050 	add	sl, sl, #80	; 0x50
  630da0:	e153000a 	cmp	r3, sl
  630da4:	1affffe7 	bne	630d48 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e8>
  630da8:	e595a030 	ldr	sl, [r5, #48]
  630dac:	e5953034 	ldr	r3, [r5, #52]
  630db0:	e153000a 	cmp	r3, sl
  630db4:	0a000017 	beq	630e18 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2b8>
  630db8:	e59d105c 	ldr	r1, [sp, #92]
  630dbc:	e59d8058 	ldr	r8, [sp, #88]
  630dc0:	e1580001 	cmp	r8, r1
  630dc4:	0a00000f 	beq	630e08 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2a8>
  630dc8:	e4982004 	ldr	r2, [r8], #4
  630dcc:	e59a3004 	ldr	r3, [sl, #4]
  630dd0:	e1520003 	cmp	r2, r3
  630dd4:	1afffff9 	bne	630dc0 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x260>
  630dd8:	e5942028 	ldr	r2, [r4, #40]
  630ddc:	e594302c 	ldr	r3, [r4, #44]
  630de0:	e1520003 	cmp	r2, r3
  630de4:	0a000040 	beq	630eec <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x38c>
  630de8:	e3520000 	cmp	r2, #0	; 0x0
  630dec:	1582a000 	strne	sl, [r2]
  630df0:	159d105c 	ldrne	r1, [sp, #92]
  630df4:	15942028 	ldrne	r2, [r4, #40]
  630df8:	e1580001 	cmp	r8, r1
  630dfc:	e2822004 	add	r2, r2, #4	; 0x4
  630e00:	e5842028 	str	r2, [r4, #40]
  630e04:	1affffef 	bne	630dc8 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x268>
  630e08:	e5953034 	ldr	r3, [r5, #52]
  630e0c:	e28aa050 	add	sl, sl, #80	; 0x50
  630e10:	e153000a 	cmp	r3, sl
  630e14:	1affffe7 	bne	630db8 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x258>
  630e18:	e59d0078 	ldr	r0, [sp, #120]
  630e1c:	e3500000 	cmp	r0, #0	; 0x0
  630e20:	0a000001 	beq	630e2c <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2cc>
  630e24:	e3a01000 	mov	r1, #0	; 0x0
  630e28:	ebf56d54 	bl	38c380 <_Z10CustomFreePvi>
  630e2c:	e59d006c 	ldr	r0, [sp, #108]
  630e30:	e3500000 	cmp	r0, #0	; 0x0
  630e34:	0a000001 	beq	630e40 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2e0>
  630e38:	e3a01000 	mov	r1, #0	; 0x0
  630e3c:	ebf56d4f 	bl	38c380 <_Z10CustomFreePvi>
  630e40:	e59d2010 	ldr	r2, [sp, #16]
  630e44:	e59d1018 	ldr	r1, [sp, #24]
  630e48:	e59d8064 	ldr	r8, [sp, #100]
  630e4c:	e7923001 	ldr	r3, [r2, r1]
  630e50:	e248800c 	sub	r8, r8, #12	; 0xc
  630e54:	e1580003 	cmp	r8, r3
  630e58:	1a000125 	bne	6312f4 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x794>
  630e5c:	e59d0058 	ldr	r0, [sp, #88]
  630e60:	e3500000 	cmp	r0, #0	; 0x0
  630e64:	0a000001 	beq	630e70 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x310>
  630e68:	e3a01000 	mov	r1, #0	; 0x0
  630e6c:	ebf56d43 	bl	38c380 <_Z10CustomFreePvi>
  630e70:	e59d004c 	ldr	r0, [sp, #76]
  630e74:	e3500000 	cmp	r0, #0	; 0x0
  630e78:	0a000001 	beq	630e84 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x324>
  630e7c:	e3a01000 	mov	r1, #0	; 0x0
  630e80:	ebf56d3e 	bl	38c380 <_Z10CustomFreePvi>
  630e84:	e59d0040 	ldr	r0, [sp, #64]
  630e88:	e3500000 	cmp	r0, #0	; 0x0
  630e8c:	0a000001 	beq	630e98 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x338>
  630e90:	e3a01000 	mov	r1, #0	; 0x0
  630e94:	ebf56d39 	bl	38c380 <_Z10CustomFreePvi>
  630e98:	e59d3020 	ldr	r3, [sp, #32]
  630e9c:	e2877001 	add	r7, r7, #1	; 0x1
  630ea0:	e1570003 	cmp	r7, r3
  630ea4:	1affff61 	bne	630c30 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd0>
  630ea8:	e59d1010 	ldr	r1, [sp, #16]
  630eac:	e59f347c 	ldr	r3, [pc, #1148]	; 631330 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7d0>
  630eb0:	e59d0030 	ldr	r0, [sp, #48]
  630eb4:	e7913003 	ldr	r3, [r1, r3]
  630eb8:	e2833008 	add	r3, r3, #8	; 0x8
  630ebc:	e58d3084 	str	r3, [sp, #132]
  630ec0:	ebfc150f 	bl	536304 <_ZN9ResStreamD1Ev>
  630ec4:	e59d2034 	ldr	r2, [sp, #52]
  630ec8:	e59d0010 	ldr	r0, [sp, #16]
  630ecc:	e7903002 	ldr	r3, [r0, r2]
  630ed0:	e59d24b4 	ldr	r2, [sp, #1204]
  630ed4:	e5933000 	ldr	r3, [r3]
  630ed8:	e1520003 	cmp	r2, r3
  630edc:	1a00010d 	bne	631318 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7b8>
  630ee0:	e28dd0bc 	add	sp, sp, #188	; 0xbc
  630ee4:	e28ddb01 	add	sp, sp, #1024	; 0x400
  630ee8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  630eec:	e59d002c 	ldr	r0, [sp, #44]
  630ef0:	e58d2004 	str	r2, [sp, #4]
  630ef4:	ebf77d0c 	bl	41032c <_ZNKSt6vectorIP10CustomItem13GameAllocatorIS1_EE4sizeEv>
  630ef8:	e59d2004 	ldr	r2, [sp, #4]
  630efc:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  630f00:	0a0000f8 	beq	6312e8 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x788>
  630f04:	e59d002c 	ldr	r0, [sp, #44]
  630f08:	e58d2004 	str	r2, [sp, #4]
  630f0c:	ebf77d06 	bl	41032c <_ZNKSt6vectorIP10CustomItem13GameAllocatorIS1_EE4sizeEv>
  630f10:	e1a0b000 	mov	fp, r0
  630f14:	e59d002c 	ldr	r0, [sp, #44]
  630f18:	ebf77d03 	bl	41032c <_ZNKSt6vectorIP10CustomItem13GameAllocatorIS1_EE4sizeEv>
  630f1c:	e3500001 	cmp	r0, #1	; 0x1
  630f20:	208bb000 	addcs	fp, fp, r0
  630f24:	328bb001 	addcc	fp, fp, #1	; 0x1
  630f28:	e59d002c 	ldr	r0, [sp, #44]
  630f2c:	ebf77cfe 	bl	41032c <_ZNKSt6vectorIP10CustomItem13GameAllocatorIS1_EE4sizeEv>
  630f30:	e59d2004 	ldr	r2, [sp, #4]
  630f34:	e15b0000 	cmp	fp, r0
  630f38:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  630f3c:	2a0000c8 	bcs	631264 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x704>
  630f40:	e5943024 	ldr	r3, [r4, #36]
  630f44:	e35b0000 	cmp	fp, #0	; 0x0
  630f48:	058db028 	streq	fp, [sp, #40]
  630f4c:	e0633002 	rsb	r3, r3, r2
  630f50:	e1a03143 	asr	r3, r3, #2
  630f54:	1a0000da 	bne	6312c4 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x764>
  630f58:	e08b1103 	add	r1, fp, r3, lsl #2
  630f5c:	e3510000 	cmp	r1, #0	; 0x0
  630f60:	178ba103 	strne	sl, [fp, r3, lsl #2]
  630f64:	e5941024 	ldr	r1, [r4, #36]
  630f68:	e1520001 	cmp	r2, r1
  630f6c:	01a0300b 	moveq	r3, fp
  630f70:	0a00000d 	beq	630fac <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x44c>
  630f74:	e2810004 	add	r0, r1, #4	; 0x4
  630f78:	e3a03000 	mov	r3, #0	; 0x0
  630f7c:	e0600002 	rsb	r0, r0, r2
  630f80:	e3c00003 	bic	r0, r0, #3	; 0x3
  630f84:	e2800004 	add	r0, r0, #4	; 0x4
  630f88:	e08b2003 	add	r2, fp, r3
  630f8c:	e3520000 	cmp	r2, #0	; 0x0
  630f90:	17912003 	ldrne	r2, [r1, r3]
  630f94:	178b2003 	strne	r2, [fp, r3]
  630f98:	e2833004 	add	r3, r3, #4	; 0x4
  630f9c:	e1530000 	cmp	r3, r0
  630fa0:	1afffff8 	bne	630f88 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x428>
  630fa4:	e0812003 	add	r2, r1, r3
  630fa8:	e08b3003 	add	r3, fp, r3
  630fac:	e594e028 	ldr	lr, [r4, #40]
  630fb0:	e2833004 	add	r3, r3, #4	; 0x4
  630fb4:	e15e0002 	cmp	lr, r2
  630fb8:	0a00000d 	beq	630ff4 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x494>
  630fbc:	e1a00002 	mov	r0, r2
  630fc0:	e1a01003 	mov	r1, r3
  630fc4:	e3510000 	cmp	r1, #0	; 0x0
  630fc8:	1590c000 	ldrne	ip, [r0]
  630fcc:	e2800004 	add	r0, r0, #4	; 0x4
  630fd0:	1581c000 	strne	ip, [r1]
  630fd4:	e15e0000 	cmp	lr, r0
  630fd8:	e2811004 	add	r1, r1, #4	; 0x4
  630fdc:	1afffff8 	bne	630fc4 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x464>
  630fe0:	e2822004 	add	r2, r2, #4	; 0x4
  630fe4:	e062200e 	rsb	r2, r2, lr
  630fe8:	e3c22003 	bic	r2, r2, #3	; 0x3
  630fec:	e2822004 	add	r2, r2, #4	; 0x4
  630ff0:	e0833002 	add	r3, r3, r2
  630ff4:	e5940024 	ldr	r0, [r4, #36]
  630ff8:	e3500000 	cmp	r0, #0	; 0x0
  630ffc:	0a000003 	beq	631010 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4b0>
  631000:	e3a01000 	mov	r1, #0	; 0x0
  631004:	e58d3008 	str	r3, [sp, #8]
  631008:	ebf56cdc 	bl	38c380 <_Z10CustomFreePvi>
  63100c:	e59d3008 	ldr	r3, [sp, #8]
  631010:	e59d0028 	ldr	r0, [sp, #40]
  631014:	e59d105c 	ldr	r1, [sp, #92]
  631018:	e08b2000 	add	r2, fp, r0
  63101c:	e5843028 	str	r3, [r4, #40]
  631020:	e584202c 	str	r2, [r4, #44]
  631024:	e584b024 	str	fp, [r4, #36]
  631028:	eaffff64 	b	630dc0 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x260>
  63102c:	e5941018 	ldr	r1, [r4, #24]
  631030:	e0610002 	rsb	r0, r1, r2
  631034:	e1b00140 	asrs	r0, r0, #2
  631038:	03a0b001 	moveq	fp, #1	; 0x1
  63103c:	0a000084 	beq	631254 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6f4>
  631040:	e1a0b080 	lsl	fp, r0, #1
  631044:	e15b0000 	cmp	fp, r0
  631048:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  63104c:	2a000080 	bcs	631254 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6f4>
  631050:	e0611003 	rsb	r1, r1, r3
  631054:	e35b0000 	cmp	fp, #0	; 0x0
  631058:	058db028 	streq	fp, [sp, #40]
  63105c:	e1a01141 	asr	r1, r1, #2
  631060:	1a000083 	bne	631274 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x714>
  631064:	e08b0101 	add	r0, fp, r1, lsl #2
  631068:	e3500000 	cmp	r0, #0	; 0x0
  63106c:	178ba101 	strne	sl, [fp, r1, lsl #2]
  631070:	e5941018 	ldr	r1, [r4, #24]
  631074:	e1530001 	cmp	r3, r1
  631078:	01a0300b 	moveq	r3, fp
  63107c:	0a00000d 	beq	6310b8 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x558>
  631080:	e2810004 	add	r0, r1, #4	; 0x4
  631084:	e3a03000 	mov	r3, #0	; 0x0
  631088:	e0600002 	rsb	r0, r0, r2
  63108c:	e3c00003 	bic	r0, r0, #3	; 0x3
  631090:	e2800004 	add	r0, r0, #4	; 0x4
  631094:	e08b2003 	add	r2, fp, r3
  631098:	e3520000 	cmp	r2, #0	; 0x0
  63109c:	17912003 	ldrne	r2, [r1, r3]
  6310a0:	178b2003 	strne	r2, [fp, r3]
  6310a4:	e2833004 	add	r3, r3, #4	; 0x4
  6310a8:	e1530000 	cmp	r3, r0
  6310ac:	1afffff8 	bne	631094 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x534>
  6310b0:	e0812003 	add	r2, r1, r3
  6310b4:	e08b3003 	add	r3, fp, r3
  6310b8:	e594e01c 	ldr	lr, [r4, #28]
  6310bc:	e2833004 	add	r3, r3, #4	; 0x4
  6310c0:	e15e0002 	cmp	lr, r2
  6310c4:	0a00000d 	beq	631100 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5a0>
  6310c8:	e1a00002 	mov	r0, r2
  6310cc:	e1a01003 	mov	r1, r3
  6310d0:	e3510000 	cmp	r1, #0	; 0x0
  6310d4:	1590c000 	ldrne	ip, [r0]
  6310d8:	e2800004 	add	r0, r0, #4	; 0x4
  6310dc:	1581c000 	strne	ip, [r1]
  6310e0:	e15e0000 	cmp	lr, r0
  6310e4:	e2811004 	add	r1, r1, #4	; 0x4
  6310e8:	1afffff8 	bne	6310d0 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x570>
  6310ec:	e2822004 	add	r2, r2, #4	; 0x4
  6310f0:	e062200e 	rsb	r2, r2, lr
  6310f4:	e3c22003 	bic	r2, r2, #3	; 0x3
  6310f8:	e2822004 	add	r2, r2, #4	; 0x4
  6310fc:	e0833002 	add	r3, r3, r2
  631100:	e5940018 	ldr	r0, [r4, #24]
  631104:	e3500000 	cmp	r0, #0	; 0x0
  631108:	0a000003 	beq	63111c <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5bc>
  63110c:	e3a01000 	mov	r1, #0	; 0x0
  631110:	e58d3008 	str	r3, [sp, #8]
  631114:	ebf56c99 	bl	38c380 <_Z10CustomFreePvi>
  631118:	e59d3008 	ldr	r3, [sp, #8]
  63111c:	e59d0028 	ldr	r0, [sp, #40]
  631120:	e59d1070 	ldr	r1, [sp, #112]
  631124:	e08b2000 	add	r2, fp, r0
  631128:	e584301c 	str	r3, [r4, #28]
  63112c:	e5842020 	str	r2, [r4, #32]
  631130:	e584b018 	str	fp, [r4, #24]
  631134:	eaffff05 	b	630d50 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1f0>
  631138:	e594100c 	ldr	r1, [r4, #12]
  63113c:	e0610002 	rsb	r0, r1, r2
  631140:	e1b00140 	asrs	r0, r0, #2
  631144:	03a0b001 	moveq	fp, #1	; 0x1
  631148:	0a00003d 	beq	631244 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6e4>
  63114c:	e1a0b080 	lsl	fp, r0, #1
  631150:	e15b0000 	cmp	fp, r0
  631154:	33e0b103 	mvncc	fp, #-1073741824	; 0xc0000000
  631158:	2a000039 	bcs	631244 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6e4>
  63115c:	e0611003 	rsb	r1, r1, r3
  631160:	e35b0000 	cmp	fp, #0	; 0x0
  631164:	058db028 	streq	fp, [sp, #40]
  631168:	e1a01141 	asr	r1, r1, #2
  63116c:	1a00004a 	bne	63129c <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x73c>
  631170:	e08b0101 	add	r0, fp, r1, lsl #2
  631174:	e3500000 	cmp	r0, #0	; 0x0
  631178:	178ba101 	strne	sl, [fp, r1, lsl #2]
  63117c:	e594100c 	ldr	r1, [r4, #12]
  631180:	e1530001 	cmp	r3, r1
  631184:	01a0300b 	moveq	r3, fp
  631188:	0a00000d 	beq	6311c4 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x664>
  63118c:	e2810004 	add	r0, r1, #4	; 0x4
  631190:	e3a03000 	mov	r3, #0	; 0x0
  631194:	e0600002 	rsb	r0, r0, r2
  631198:	e3c00003 	bic	r0, r0, #3	; 0x3
  63119c:	e2800004 	add	r0, r0, #4	; 0x4
  6311a0:	e08b2003 	add	r2, fp, r3
  6311a4:	e3520000 	cmp	r2, #0	; 0x0
  6311a8:	17912003 	ldrne	r2, [r1, r3]
  6311ac:	178b2003 	strne	r2, [fp, r3]
  6311b0:	e2833004 	add	r3, r3, #4	; 0x4
  6311b4:	e1530000 	cmp	r3, r0
  6311b8:	1afffff8 	bne	6311a0 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x640>
  6311bc:	e0812003 	add	r2, r1, r3
  6311c0:	e08b3003 	add	r3, fp, r3
  6311c4:	e594e010 	ldr	lr, [r4, #16]
  6311c8:	e2833004 	add	r3, r3, #4	; 0x4
  6311cc:	e15e0002 	cmp	lr, r2
  6311d0:	0a00000d 	beq	63120c <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6ac>
  6311d4:	e1a00002 	mov	r0, r2
  6311d8:	e1a01003 	mov	r1, r3
  6311dc:	e3510000 	cmp	r1, #0	; 0x0
  6311e0:	1590c000 	ldrne	ip, [r0]
  6311e4:	e2800004 	add	r0, r0, #4	; 0x4
  6311e8:	1581c000 	strne	ip, [r1]
  6311ec:	e15e0000 	cmp	lr, r0
  6311f0:	e2811004 	add	r1, r1, #4	; 0x4
  6311f4:	1afffff8 	bne	6311dc <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x67c>
  6311f8:	e2822004 	add	r2, r2, #4	; 0x4
  6311fc:	e062200e 	rsb	r2, r2, lr
  631200:	e3c22003 	bic	r2, r2, #3	; 0x3
  631204:	e2822004 	add	r2, r2, #4	; 0x4
  631208:	e0833002 	add	r3, r3, r2
  63120c:	e594000c 	ldr	r0, [r4, #12]
  631210:	e3500000 	cmp	r0, #0	; 0x0
  631214:	0a000003 	beq	631228 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x6c8>
  631218:	e3a01000 	mov	r1, #0	; 0x0
  63121c:	e58d3008 	str	r3, [sp, #8]
  631220:	ebf56c56 	bl	38c380 <_Z10CustomFreePvi>
  631224:	e59d3008 	ldr	r3, [sp, #8]
  631228:	e59d0028 	ldr	r0, [sp, #40]
  63122c:	e59d1050 	ldr	r1, [sp, #80]
  631230:	e08b2000 	add	r2, fp, r0
  631234:	e5843010 	str	r3, [r4, #16]
  631238:	e5842014 	str	r2, [r4, #20]
  63123c:	e584b00c 	str	fp, [r4, #12]
  631240:	eafffea6 	b	630ce0 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x180>
  631244:	e3e00103 	mvn	r0, #-1073741824	; 0xc0000000
  631248:	e15b0000 	cmp	fp, r0
  63124c:	21a0b000 	movcs	fp, r0
  631250:	eaffffc1 	b	63115c <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5fc>
  631254:	e3e00103 	mvn	r0, #-1073741824	; 0xc0000000
  631258:	e15b0000 	cmp	fp, r0
  63125c:	21a0b000 	movcs	fp, r0
  631260:	eaffff7a 	b	631050 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x4f0>
  631264:	e3e01103 	mvn	r1, #-1073741824	; 0xc0000000
  631268:	e15b0001 	cmp	fp, r1
  63126c:	21a0b001 	movcs	fp, r1
  631270:	eaffff32 	b	630f40 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3e0>
  631274:	e1a0b10b 	lsl	fp, fp, #2
  631278:	e58d100c 	str	r1, [sp, #12]
  63127c:	e1a0000b 	mov	r0, fp
  631280:	e58db028 	str	fp, [sp, #40]
  631284:	e98d000c 	stmib	sp, {r2, r3}
  631288:	ebf56c36 	bl	38c368 <_Z11CustomAllocj>
  63128c:	e99d000c 	ldmib	sp, {r2, r3}
  631290:	e59d100c 	ldr	r1, [sp, #12]
  631294:	e1a0b000 	mov	fp, r0
  631298:	eaffff71 	b	631064 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x504>
  63129c:	e1a0b10b 	lsl	fp, fp, #2
  6312a0:	e58d100c 	str	r1, [sp, #12]
  6312a4:	e1a0000b 	mov	r0, fp
  6312a8:	e58db028 	str	fp, [sp, #40]
  6312ac:	e98d000c 	stmib	sp, {r2, r3}
  6312b0:	ebf56c2c 	bl	38c368 <_Z11CustomAllocj>
  6312b4:	e99d000c 	ldmib	sp, {r2, r3}
  6312b8:	e59d100c 	ldr	r1, [sp, #12]
  6312bc:	e1a0b000 	mov	fp, r0
  6312c0:	eaffffaa 	b	631170 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x610>
  6312c4:	e1a0b10b 	lsl	fp, fp, #2
  6312c8:	e58d2004 	str	r2, [sp, #4]
  6312cc:	e1a0000b 	mov	r0, fp
  6312d0:	e58db028 	str	fp, [sp, #40]
  6312d4:	e58d3008 	str	r3, [sp, #8]
  6312d8:	ebf56c22 	bl	38c368 <_Z11CustomAllocj>
  6312dc:	e99d000c 	ldmib	sp, {r2, r3}
  6312e0:	e1a0b000 	mov	fp, r0
  6312e4:	eaffff1b 	b	630f58 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3f8>
  6312e8:	e59f0044 	ldr	r0, [pc, #68]	; 631334 <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7d4>
  6312ec:	e08f0000 	add	r0, pc, r0
  6312f0:	eb18208e 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  6312f4:	e2880008 	add	r0, r8, #8	; 0x8
  6312f8:	e3e01000 	mvn	r1, #0	; 0x0
  6312fc:	eb194af7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  631300:	e3500000 	cmp	r0, #0	; 0x0
  631304:	cafffed4 	bgt	630e5c <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2fc>
  631308:	e1a00008 	mov	r0, r8
  63130c:	e3a01000 	mov	r1, #0	; 0x0
  631310:	ebf56c1a 	bl	38c380 <_Z10CustomFreePvi>
  631314:	eafffed0 	b	630e5c <_ZN10CustomShop9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x2fc>
  631318:	ebf4fdc3 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  63131c:	00004038 	.word	0x00004038
  631320:	0085492c 	.word	0x0085492c
  631324:	007255b8 	.word	0x007255b8
  631328:	000047e0 	.word	0x000047e0
  63132c:	000041b8 	.word	0x000041b8
  631330:	00003058 	.word	0x00003058
  631334:	006f8bb0 	.word	0x006f8bb0

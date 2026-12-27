/* _ZN4Item4LoadERKN7Structs4ItemE
 * Item::Load(Structs::Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28392
 * Address: 0x0048adb0  Size: 0x2d0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28392
 * Status: analysis listing
 */

0048adb0 <_ZN4Item4LoadERKN7Structs4ItemE>:
  48adb0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  48adb4:	e24dd034 	sub	sp, sp, #52	; 0x34
  48adb8:	e1a04000 	mov	r4, r0
  48adbc:	e1a05001 	mov	r5, r1
  48adc0:	ebff2a28 	bl	455668 <_ZN13CLightFactory11getInstanceEv>
  48adc4:	e1a01005 	mov	r1, r5
  48adc8:	e59f6288 	ldr	r6, [pc, #648]	; 48b058 <_ZN4Item4LoadERKN7Structs4ItemE+0x2a8>
  48adcc:	e08f6006 	add	r6, pc, r6
  48add0:	e1a02000 	mov	r2, r0
  48add4:	e1a00004 	mov	r0, r4
  48add8:	eb00f6bd 	bl	4c88d4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  48addc:	e5952074 	ldr	r2, [r5, #116]
  48ade0:	e59430a0 	ldr	r3, [r4, #160]
  48ade4:	e584208c 	str	r2, [r4, #140]
  48ade8:	e5952070 	ldr	r2, [r5, #112]
  48adec:	e5842090 	str	r2, [r4, #144]
  48adf0:	e1d526bc 	ldrh	r2, [r5, #108]
  48adf4:	e1c429b8 	strh	r2, [r4, #152]
  48adf8:	e1d526b4 	ldrh	r2, [r5, #100]
  48adfc:	e1c429ba 	strh	r2, [r4, #154]
  48ae00:	e5950068 	ldr	r0, [r5, #104]
  48ae04:	e1530000 	cmp	r3, r0
  48ae08:	0a00000a 	beq	48ae38 <_ZN4Item4LoadERKN7Structs4ItemE+0x88>
  48ae0c:	e28d502c 	add	r5, sp, #44	; 0x2c
  48ae10:	e28d2028 	add	r2, sp, #40	; 0x28
  48ae14:	e1a01005 	mov	r1, r5
  48ae18:	e240000c 	sub	r0, r0, #12	; 0xc
  48ae1c:	ebfde89f 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  48ae20:	e1a01005 	mov	r1, r5
  48ae24:	e1a07000 	mov	r7, r0
  48ae28:	e59400a0 	ldr	r0, [r4, #160]
  48ae2c:	e240000c 	sub	r0, r0, #12	; 0xc
  48ae30:	ebfde88a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  48ae34:	e58470a0 	str	r7, [r4, #160]
  48ae38:	e5942050 	ldr	r2, [r4, #80]
  48ae3c:	e300316f 	movw	r3, #367	; 0x16f
  48ae40:	e1520003 	cmp	r2, r3
  48ae44:	0a000058 	beq	48afac <_ZN4Item4LoadERKN7Structs4ItemE+0x1fc>
  48ae48:	e1a00004 	mov	r0, r4
  48ae4c:	eb000252 	bl	48b79c <_ZN4Item6unlockEv>
  48ae50:	ebfcb9d9 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  48ae54:	e3500000 	cmp	r0, #0	; 0x0
  48ae58:	0a000006 	beq	48ae78 <_ZN4Item4LoadERKN7Structs4ItemE+0xc8>
  48ae5c:	e5943050 	ldr	r3, [r4, #80]
  48ae60:	e353009e 	cmp	r3, #158	; 0x9e
  48ae64:	0a000005 	beq	48ae80 <_ZN4Item4LoadERKN7Structs4ItemE+0xd0>
  48ae68:	e353009f 	cmp	r3, #159	; 0x9f
  48ae6c:	0a000035 	beq	48af48 <_ZN4Item4LoadERKN7Structs4ItemE+0x198>
  48ae70:	e353009d 	cmp	r3, #157	; 0x9d
  48ae74:	0a00001a 	beq	48aee4 <_ZN4Item4LoadERKN7Structs4ItemE+0x134>
  48ae78:	e28dd034 	add	sp, sp, #52	; 0x34
  48ae7c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  48ae80:	e59f51d4 	ldr	r5, [pc, #468]	; 48b05c <_ZN4Item4LoadERKN7Structs4ItemE+0x2ac>
  48ae84:	e59f21d4 	ldr	r2, [pc, #468]	; 48b060 <_ZN4Item4LoadERKN7Structs4ItemE+0x2b0>
  48ae88:	e7963005 	ldr	r3, [r6, r5]
  48ae8c:	e7961002 	ldr	r1, [r6, r2]
  48ae90:	e5932000 	ldr	r2, [r3]
  48ae94:	e58420a4 	str	r2, [r4, #164]
  48ae98:	e591e008 	ldr	lr, [r1, #8]
  48ae9c:	e5910000 	ldr	r0, [r1]
  48aea0:	e591300c 	ldr	r3, [r1, #12]
  48aea4:	e591c004 	ldr	ip, [r1, #4]
  48aea8:	e060000e 	rsb	r0, r0, lr
  48aeac:	e06c3003 	rsb	r3, ip, r3
  48aeb0:	e0833180 	add	r3, r3, r0, lsl #3
  48aeb4:	e1520003 	cmp	r2, r3
  48aeb8:	3a000045 	bcc	48afd4 <_ZN4Item4LoadERKN7Structs4ItemE+0x224>
  48aebc:	e7963005 	ldr	r3, [r6, r5]
  48aec0:	e28d1030 	add	r1, sp, #48	; 0x30
  48aec4:	e59f0198 	ldr	r0, [pc, #408]	; 48b064 <_ZN4Item4LoadERKN7Structs4ItemE+0x2b4>
  48aec8:	e5214014 	str	r4, [r1, #-20]!
  48aecc:	e5932000 	ldr	r2, [r3]
  48aed0:	e7960000 	ldr	r0, [r6, r0]
  48aed4:	e2822001 	add	r2, r2, #1	; 0x1
  48aed8:	e5832000 	str	r2, [r3]
  48aedc:	eb001897 	bl	491140 <_ZNSt6vectorIP4Item13GameAllocatorIS1_EE9push_backERKS1_>
  48aee0:	eaffffe4 	b	48ae78 <_ZN4Item4LoadERKN7Structs4ItemE+0xc8>
  48aee4:	e59f517c 	ldr	r5, [pc, #380]	; 48b068 <_ZN4Item4LoadERKN7Structs4ItemE+0x2b8>
  48aee8:	e59f217c 	ldr	r2, [pc, #380]	; 48b06c <_ZN4Item4LoadERKN7Structs4ItemE+0x2bc>
  48aeec:	e7963005 	ldr	r3, [r6, r5]
  48aef0:	e7961002 	ldr	r1, [r6, r2]
  48aef4:	e5932000 	ldr	r2, [r3]
  48aef8:	e58420a4 	str	r2, [r4, #164]
  48aefc:	e591e008 	ldr	lr, [r1, #8]
  48af00:	e5910000 	ldr	r0, [r1]
  48af04:	e591300c 	ldr	r3, [r1, #12]
  48af08:	e591c004 	ldr	ip, [r1, #4]
  48af0c:	e060000e 	rsb	r0, r0, lr
  48af10:	e06c3003 	rsb	r3, ip, r3
  48af14:	e0833180 	add	r3, r3, r0, lsl #3
  48af18:	e1520003 	cmp	r2, r3
  48af1c:	3a000044 	bcc	48b034 <_ZN4Item4LoadERKN7Structs4ItemE+0x284>
  48af20:	e7963005 	ldr	r3, [r6, r5]
  48af24:	e28d1030 	add	r1, sp, #48	; 0x30
  48af28:	e59f0140 	ldr	r0, [pc, #320]	; 48b070 <_ZN4Item4LoadERKN7Structs4ItemE+0x2c0>
  48af2c:	e5214010 	str	r4, [r1, #-16]!
  48af30:	e5932000 	ldr	r2, [r3]
  48af34:	e7960000 	ldr	r0, [r6, r0]
  48af38:	e2822001 	add	r2, r2, #1	; 0x1
  48af3c:	e5832000 	str	r2, [r3]
  48af40:	eb00187e 	bl	491140 <_ZNSt6vectorIP4Item13GameAllocatorIS1_EE9push_backERKS1_>
  48af44:	eaffffcb 	b	48ae78 <_ZN4Item4LoadERKN7Structs4ItemE+0xc8>
  48af48:	e59f5124 	ldr	r5, [pc, #292]	; 48b074 <_ZN4Item4LoadERKN7Structs4ItemE+0x2c4>
  48af4c:	e59f2124 	ldr	r2, [pc, #292]	; 48b078 <_ZN4Item4LoadERKN7Structs4ItemE+0x2c8>
  48af50:	e7963005 	ldr	r3, [r6, r5]
  48af54:	e7961002 	ldr	r1, [r6, r2]
  48af58:	e5932000 	ldr	r2, [r3]
  48af5c:	e58420a4 	str	r2, [r4, #164]
  48af60:	e591e008 	ldr	lr, [r1, #8]
  48af64:	e5910000 	ldr	r0, [r1]
  48af68:	e591300c 	ldr	r3, [r1, #12]
  48af6c:	e591c004 	ldr	ip, [r1, #4]
  48af70:	e060000e 	rsb	r0, r0, lr
  48af74:	e06c3003 	rsb	r3, ip, r3
  48af78:	e0833180 	add	r3, r3, r0, lsl #3
  48af7c:	e1520003 	cmp	r2, r3
  48af80:	3a00001f 	bcc	48b004 <_ZN4Item4LoadERKN7Structs4ItemE+0x254>
  48af84:	e7963005 	ldr	r3, [r6, r5]
  48af88:	e28d1030 	add	r1, sp, #48	; 0x30
  48af8c:	e59f00e8 	ldr	r0, [pc, #232]	; 48b07c <_ZN4Item4LoadERKN7Structs4ItemE+0x2cc>
  48af90:	e521400c 	str	r4, [r1, #-12]!
  48af94:	e5932000 	ldr	r2, [r3]
  48af98:	e7960000 	ldr	r0, [r6, r0]
  48af9c:	e2822001 	add	r2, r2, #1	; 0x1
  48afa0:	e5832000 	str	r2, [r3]
  48afa4:	eb001865 	bl	491140 <_ZNSt6vectorIP4Item13GameAllocatorIS1_EE9push_backERKS1_>
  48afa8:	eaffffb2 	b	48ae78 <_ZN4Item4LoadERKN7Structs4ItemE+0xc8>
  48afac:	ebfc17ec 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  48afb0:	e5903004 	ldr	r3, [r0, #4]
  48afb4:	e3530000 	cmp	r3, #0	; 0x0
  48afb8:	1affffa2 	bne	48ae48 <_ZN4Item4LoadERKN7Structs4ItemE+0x98>
  48afbc:	e1a00004 	mov	r0, r4
  48afc0:	eb0001df 	bl	48b744 <_ZN4Item4lockEv>
  48afc4:	e5943090 	ldr	r3, [r4, #144]
  48afc8:	e2433001 	sub	r3, r3, #1	; 0x1
  48afcc:	e5843094 	str	r3, [r4, #148]
  48afd0:	eaffff9e 	b	48ae50 <_ZN4Item4LoadERKN7Structs4ItemE+0xa0>
  48afd4:	e28d0004 	add	r0, sp, #4	; 0x4
  48afd8:	eb000667 	bl	48c97c <_ZNSt6vectorIb13GameAllocatorIbEEixEj>
  48afdc:	e59d3004 	ldr	r3, [sp, #4]
  48afe0:	e5932000 	ldr	r2, [r3]
  48afe4:	e59d3008 	ldr	r3, [sp, #8]
  48afe8:	e1120003 	tst	r2, r3
  48afec:	0affffb2 	beq	48aebc <_ZN4Item4LoadERKN7Structs4ItemE+0x10c>
  48aff0:	e1a00004 	mov	r0, r4
  48aff4:	eb0001d2 	bl	48b744 <_ZN4Item4lockEv>
  48aff8:	e3a03001 	mov	r3, #1	; 0x1
  48affc:	e5c4309c 	strb	r3, [r4, #156]
  48b000:	eaffffad 	b	48aebc <_ZN4Item4LoadERKN7Structs4ItemE+0x10c>
  48b004:	e28d0014 	add	r0, sp, #20	; 0x14
  48b008:	eb00065b 	bl	48c97c <_ZNSt6vectorIb13GameAllocatorIbEEixEj>
  48b00c:	e59d3014 	ldr	r3, [sp, #20]
  48b010:	e5932000 	ldr	r2, [r3]
  48b014:	e59d3018 	ldr	r3, [sp, #24]
  48b018:	e1120003 	tst	r2, r3
  48b01c:	0affffd8 	beq	48af84 <_ZN4Item4LoadERKN7Structs4ItemE+0x1d4>
  48b020:	e1a00004 	mov	r0, r4
  48b024:	eb0001c6 	bl	48b744 <_ZN4Item4lockEv>
  48b028:	e3a03001 	mov	r3, #1	; 0x1
  48b02c:	e5c4309c 	strb	r3, [r4, #156]
  48b030:	eaffffd3 	b	48af84 <_ZN4Item4LoadERKN7Structs4ItemE+0x1d4>
  48b034:	e28d000c 	add	r0, sp, #12	; 0xc
  48b038:	eb00064f 	bl	48c97c <_ZNSt6vectorIb13GameAllocatorIbEEixEj>
  48b03c:	e59d300c 	ldr	r3, [sp, #12]
  48b040:	e5932000 	ldr	r2, [r3]
  48b044:	e59d3010 	ldr	r3, [sp, #16]
  48b048:	e1120003 	tst	r2, r3
  48b04c:	13a03001 	movne	r3, #1	; 0x1
  48b050:	15c4309c 	strbne	r3, [r4, #156]
  48b054:	eaffffb1 	b	48af20 <_ZN4Item4LoadERKN7Structs4ItemE+0x170>
  48b058:	009fa6d8 	.word	0x009fa6d8
  48b05c:	00002fe8 	.word	0x00002fe8
  48b060:	00004440 	.word	0x00004440
  48b064:	00001480 	.word	0x00001480
  48b068:	000041b0 	.word	0x000041b0
  48b06c:	000031f0 	.word	0x000031f0
  48b070:	000005a4 	.word	0x000005a4
  48b074:	000017fc 	.word	0x000017fc
  48b078:	00002920 	.word	0x00002920
  48b07c:	000045dc 	.word	0x000045dc

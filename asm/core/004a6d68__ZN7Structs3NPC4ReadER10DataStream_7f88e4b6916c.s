/* _ZN7Structs3NPC4ReadER10DataStream
 * Structs::NPC::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32632
 * Address: 0x004a6d68  Size: 0x244
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32632
 * Status: analysis listing
 */

004a6d68 <_ZN7Structs3NPC4ReadER10DataStream>:
  4a6d68:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a6d6c:	e1a05001 	mov	r5, r1
  4a6d70:	e1a04000 	mov	r4, r0
  4a6d74:	ebfde370 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  4a6d78:	e1a00005 	mov	r0, r5
  4a6d7c:	eb023974 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4a6d80:	e5c40064 	strb	r0, [r4, #100]
  4a6d84:	e1a00005 	mov	r0, r5
  4a6d88:	eb023996 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6d8c:	e5840068 	str	r0, [r4, #104]
  4a6d90:	e1a00005 	mov	r0, r5
  4a6d94:	eb02396e 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4a6d98:	e5c4006c 	strb	r0, [r4, #108]
  4a6d9c:	e1a00005 	mov	r0, r5
  4a6da0:	eb023990 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6da4:	e5840070 	str	r0, [r4, #112]
  4a6da8:	e1a00005 	mov	r0, r5
  4a6dac:	eb02398d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6db0:	e1a01000 	mov	r1, r0
  4a6db4:	e2840074 	add	r0, r4, #116	; 0x74
  4a6db8:	eb01d965 	bl	51d354 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2498>
  4a6dbc:	e5947074 	ldr	r7, [r4, #116]
  4a6dc0:	e5943078 	ldr	r3, [r4, #120]
  4a6dc4:	e0673003 	rsb	r3, r7, r3
  4a6dc8:	e1b03123 	lsrs	r3, r3, #2
  4a6dcc:	0a00000b 	beq	4a6e00 <_ZN7Structs3NPC4ReadER10DataStream+0x98>
  4a6dd0:	e3a08000 	mov	r8, #0	; 0x0
  4a6dd4:	e1a06008 	mov	r6, r8
  4a6dd8:	e1a00005 	mov	r0, r5
  4a6ddc:	e2866001 	add	r6, r6, #1	; 0x1
  4a6de0:	eb023980 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6de4:	e7870108 	str	r0, [r7, r8, lsl #2]
  4a6de8:	e1a08006 	mov	r8, r6
  4a6dec:	e5947074 	ldr	r7, [r4, #116]
  4a6df0:	e5943078 	ldr	r3, [r4, #120]
  4a6df4:	e0673003 	rsb	r3, r7, r3
  4a6df8:	e1560143 	cmp	r6, r3, asr #2
  4a6dfc:	3afffff5 	bcc	4a6dd8 <_ZN7Structs3NPC4ReadER10DataStream+0x70>
  4a6e00:	e1a00005 	mov	r0, r5
  4a6e04:	eb023977 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6e08:	e1a01000 	mov	r1, r0
  4a6e0c:	e2840080 	add	r0, r4, #128	; 0x80
  4a6e10:	eb01d94f 	bl	51d354 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2498>
  4a6e14:	e5947080 	ldr	r7, [r4, #128]
  4a6e18:	e5943084 	ldr	r3, [r4, #132]
  4a6e1c:	e0673003 	rsb	r3, r7, r3
  4a6e20:	e1b03123 	lsrs	r3, r3, #2
  4a6e24:	0a00000b 	beq	4a6e58 <_ZN7Structs3NPC4ReadER10DataStream+0xf0>
  4a6e28:	e3a08000 	mov	r8, #0	; 0x0
  4a6e2c:	e1a06008 	mov	r6, r8
  4a6e30:	e1a00005 	mov	r0, r5
  4a6e34:	e2866001 	add	r6, r6, #1	; 0x1
  4a6e38:	eb02396a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6e3c:	e7870108 	str	r0, [r7, r8, lsl #2]
  4a6e40:	e1a08006 	mov	r8, r6
  4a6e44:	e5947080 	ldr	r7, [r4, #128]
  4a6e48:	e5943084 	ldr	r3, [r4, #132]
  4a6e4c:	e0673003 	rsb	r3, r7, r3
  4a6e50:	e1560143 	cmp	r6, r3, asr #2
  4a6e54:	3afffff5 	bcc	4a6e30 <_ZN7Structs3NPC4ReadER10DataStream+0xc8>
  4a6e58:	e1a00005 	mov	r0, r5
  4a6e5c:	eb02393c 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4a6e60:	e5c4008c 	strb	r0, [r4, #140]
  4a6e64:	e1a00005 	mov	r0, r5
  4a6e68:	eb02395e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6e6c:	e2841094 	add	r1, r4, #148	; 0x94
  4a6e70:	e5840090 	str	r0, [r4, #144]
  4a6e74:	e1a00005 	mov	r0, r5
  4a6e78:	eb0239f5 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  4a6e7c:	e1a00005 	mov	r0, r5
  4a6e80:	eb023958 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6e84:	e5840098 	str	r0, [r4, #152]
  4a6e88:	e1a00005 	mov	r0, r5
  4a6e8c:	eb023955 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6e90:	e584009c 	str	r0, [r4, #156]
  4a6e94:	e1a00005 	mov	r0, r5
  4a6e98:	eb023976 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a6e9c:	e58400a0 	str	r0, [r4, #160]
  4a6ea0:	e1a00005 	mov	r0, r5
  4a6ea4:	eb02394f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6ea8:	e58400a4 	str	r0, [r4, #164]
  4a6eac:	e1a00005 	mov	r0, r5
  4a6eb0:	eb023970 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a6eb4:	e58400a8 	str	r0, [r4, #168]
  4a6eb8:	e1a00005 	mov	r0, r5
  4a6ebc:	eb023949 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6ec0:	e58400ac 	str	r0, [r4, #172]
  4a6ec4:	e1a00005 	mov	r0, r5
  4a6ec8:	eb02396a 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a6ecc:	e58400b0 	str	r0, [r4, #176]
  4a6ed0:	e1a00005 	mov	r0, r5
  4a6ed4:	eb023967 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a6ed8:	e58400b4 	str	r0, [r4, #180]
  4a6edc:	e1a00005 	mov	r0, r5
  4a6ee0:	eb023964 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a6ee4:	e58400b8 	str	r0, [r4, #184]
  4a6ee8:	e1a00005 	mov	r0, r5
  4a6eec:	eb023961 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a6ef0:	e58400bc 	str	r0, [r4, #188]
  4a6ef4:	e1a00005 	mov	r0, r5
  4a6ef8:	eb023915 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4a6efc:	e5c400c0 	strb	r0, [r4, #192]
  4a6f00:	e1a00005 	mov	r0, r5
  4a6f04:	eb02395b 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a6f08:	e58400c4 	str	r0, [r4, #196]
  4a6f0c:	e1a00005 	mov	r0, r5
  4a6f10:	eb023934 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6f14:	e58400c8 	str	r0, [r4, #200]
  4a6f18:	e1a00005 	mov	r0, r5
  4a6f1c:	eb023931 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6f20:	e58400cc 	str	r0, [r4, #204]
  4a6f24:	e1a00005 	mov	r0, r5
  4a6f28:	eb02392e 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6f2c:	e58400d0 	str	r0, [r4, #208]
  4a6f30:	e1a00005 	mov	r0, r5
  4a6f34:	eb02392b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6f38:	e58400d4 	str	r0, [r4, #212]
  4a6f3c:	e1a00005 	mov	r0, r5
  4a6f40:	eb02394c 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a6f44:	e58400d8 	str	r0, [r4, #216]
  4a6f48:	e1a00005 	mov	r0, r5
  4a6f4c:	eb023925 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6f50:	e58400dc 	str	r0, [r4, #220]
  4a6f54:	e1a00005 	mov	r0, r5
  4a6f58:	eb023946 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a6f5c:	e58400e0 	str	r0, [r4, #224]
  4a6f60:	e1a00005 	mov	r0, r5
  4a6f64:	eb02391f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6f68:	e58400e4 	str	r0, [r4, #228]
  4a6f6c:	e1a00005 	mov	r0, r5
  4a6f70:	eb02391c 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6f74:	e58400e8 	str	r0, [r4, #232]
  4a6f78:	e1a00005 	mov	r0, r5
  4a6f7c:	eb02393d 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  4a6f80:	e58400ec 	str	r0, [r4, #236]
  4a6f84:	e1a00005 	mov	r0, r5
  4a6f88:	eb023916 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6f8c:	e58400f0 	str	r0, [r4, #240]
  4a6f90:	e1a00005 	mov	r0, r5
  4a6f94:	eb023913 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6f98:	e58400f4 	str	r0, [r4, #244]
  4a6f9c:	e1a00005 	mov	r0, r5
  4a6fa0:	eb023910 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4a6fa4:	e58400f8 	str	r0, [r4, #248]
  4a6fa8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

/* _ZN15FactionsManager4initEv
 * FactionsManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5974
 * Address: 0x00489d34  Size: 0x334
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5974
 * Status: analysis listing
 */

00489d34 <_ZN15FactionsManager4initEv>:
  489d34:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  489d38:	e59f7310 	ldr	r7, [pc, #784]	; 48a050 <_ZN15FactionsManager4initEv+0x31c>
  489d3c:	e59f9310 	ldr	r9, [pc, #784]	; 48a054 <_ZN15FactionsManager4initEv+0x320>
  489d40:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  489d44:	e08f7007 	add	r7, pc, r7
  489d48:	e24dd004 	sub	sp, sp, #4	; 0x4
  489d4c:	e28da020 	add	sl, sp, #32	; 0x20
  489d50:	e59f1300 	ldr	r1, [pc, #768]	; 48a058 <_ZN15FactionsManager4initEv+0x324>
  489d54:	e7973009 	ldr	r3, [r7, r9]
  489d58:	e24aa004 	sub	sl, sl, #4	; 0x4
  489d5c:	e28d4010 	add	r4, sp, #16	; 0x10
  489d60:	e3a02001 	mov	r2, #1	; 0x1
  489d64:	e08f1001 	add	r1, pc, r1
  489d68:	e2444004 	sub	r4, r4, #4	; 0x4
  489d6c:	e5933000 	ldr	r3, [r3]
  489d70:	e1a0000a 	mov	r0, sl
  489d74:	e59f82e0 	ldr	r8, [pc, #736]	; 48a05c <_ZN15FactionsManager4initEv+0x328>
  489d78:	e3a06000 	mov	r6, #0	; 0x0
  489d7c:	e3a05064 	mov	r5, #100	; 0x64
  489d80:	e58d343c 	str	r3, [sp, #1084]
  489d84:	eb02b12b 	bl	536238 <_ZN9ResStreamC1EPKci>
  489d88:	e1a0100a 	mov	r1, sl
  489d8c:	e1a02006 	mov	r2, r6
  489d90:	e1a00004 	mov	r0, r4
  489d94:	eb02ad34 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  489d98:	e1a00004 	mov	r0, r4
  489d9c:	eb02ad91 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489da0:	e797b008 	ldr	fp, [r7, r8]
  489da4:	e58db004 	str	fp, [sp, #4]
  489da8:	e1a00004 	mov	r0, r4
  489dac:	eb02ad8d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489db0:	e3560000 	cmp	r6, #0	; 0x0
  489db4:	0a000045 	beq	489ed0 <_ZN15FactionsManager4initEv+0x19c>
  489db8:	e0030095 	mul	r3, r5, r0
  489dbc:	e59d2004 	ldr	r2, [sp, #4]
  489dc0:	e1a00004 	mov	r0, r4
  489dc4:	e5823000 	str	r3, [r2]
  489dc8:	e58b3000 	str	r3, [fp]
  489dcc:	eb02ad85 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489dd0:	e3560001 	cmp	r6, #1	; 0x1
  489dd4:	0a000068 	beq	489f7c <_ZN15FactionsManager4initEv+0x248>
  489dd8:	e0030095 	mul	r3, r5, r0
  489ddc:	e59d2004 	ldr	r2, [sp, #4]
  489de0:	e1a00004 	mov	r0, r4
  489de4:	e5823004 	str	r3, [r2, #4]
  489de8:	e58b301c 	str	r3, [fp, #28]
  489dec:	eb02ad7d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489df0:	e3560002 	cmp	r6, #2	; 0x2
  489df4:	1a000064 	bne	489f8c <_ZN15FactionsManager4initEv+0x258>
  489df8:	e7973008 	ldr	r3, [r7, r8]
  489dfc:	e1a00004 	mov	r0, r4
  489e00:	e5835040 	str	r5, [r3, #64]
  489e04:	eb02ad77 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489e08:	e59d2004 	ldr	r2, [sp, #4]
  489e0c:	e0030095 	mul	r3, r5, r0
  489e10:	e1a00004 	mov	r0, r4
  489e14:	e582300c 	str	r3, [r2, #12]
  489e18:	e58b3054 	str	r3, [fp, #84]
  489e1c:	eb02ad71 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489e20:	e59d2004 	ldr	r2, [sp, #4]
  489e24:	e0030095 	mul	r3, r5, r0
  489e28:	e1a00004 	mov	r0, r4
  489e2c:	e5823010 	str	r3, [r2, #16]
  489e30:	e58b3070 	str	r3, [fp, #112]
  489e34:	eb02ad6b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489e38:	e0030095 	mul	r3, r5, r0
  489e3c:	e59d2004 	ldr	r2, [sp, #4]
  489e40:	e1a00004 	mov	r0, r4
  489e44:	e5823014 	str	r3, [r2, #20]
  489e48:	e58b308c 	str	r3, [fp, #140]
  489e4c:	eb02ad65 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489e50:	e3560006 	cmp	r6, #6	; 0x6
  489e54:	1a000065 	bne	489ff0 <_ZN15FactionsManager4initEv+0x2bc>
  489e58:	e7973008 	ldr	r3, [r7, r8]
  489e5c:	e3a02064 	mov	r2, #100	; 0x64
  489e60:	e58320c0 	str	r2, [r3, #192]
  489e64:	e1a00004 	mov	r0, r4
  489e68:	eb02b155 	bl	5363c4 <_ZN6Stream5CloseEv>
  489e6c:	e1a0000a 	mov	r0, sl
  489e70:	eb02a231 	bl	53273c <_ZN12BufferStream5CloseEv>
  489e74:	e59f31e4 	ldr	r3, [pc, #484]	; 48a060 <_ZN15FactionsManager4initEv+0x32c>
  489e78:	e59fc1e4 	ldr	ip, [pc, #484]	; 48a064 <_ZN15FactionsManager4initEv+0x330>
  489e7c:	e3001101 	movw	r1, #257	; 0x101
  489e80:	e3a02001 	mov	r2, #1	; 0x1
  489e84:	e3401101 	movt	r1, #257	; 0x101
  489e88:	e7973003 	ldr	r3, [r7, r3]
  489e8c:	e1a0000a 	mov	r0, sl
  489e90:	e797c00c 	ldr	ip, [r7, ip]
  489e94:	e5c32006 	strb	r2, [r3, #6]
  489e98:	e28cc008 	add	ip, ip, #8	; 0x8
  489e9c:	e5831000 	str	r1, [r3]
  489ea0:	e5c32004 	strb	r2, [r3, #4]
  489ea4:	e5c32005 	strb	r2, [r3, #5]
  489ea8:	e58dc00c 	str	ip, [sp, #12]
  489eac:	eb02b114 	bl	536304 <_ZN9ResStreamD1Ev>
  489eb0:	e7973009 	ldr	r3, [r7, r9]
  489eb4:	e59d243c 	ldr	r2, [sp, #1084]
  489eb8:	e5933000 	ldr	r3, [r3]
  489ebc:	e1520003 	cmp	r2, r3
  489ec0:	1a000061 	bne	48a04c <_ZN15FactionsManager4initEv+0x318>
  489ec4:	e28dd044 	add	sp, sp, #68	; 0x44
  489ec8:	e28ddb01 	add	sp, sp, #1024	; 0x400
  489ecc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  489ed0:	e7973008 	ldr	r3, [r7, r8]
  489ed4:	e1a00004 	mov	r0, r4
  489ed8:	e5835000 	str	r5, [r3]
  489edc:	eb02ad41 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489ee0:	e59d2004 	ldr	r2, [sp, #4]
  489ee4:	e0030095 	mul	r3, r5, r0
  489ee8:	e1a00004 	mov	r0, r4
  489eec:	e5823004 	str	r3, [r2, #4]
  489ef0:	e58b301c 	str	r3, [fp, #28]
  489ef4:	eb02ad3b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489ef8:	e59d2004 	ldr	r2, [sp, #4]
  489efc:	e0030095 	mul	r3, r5, r0
  489f00:	e1a00004 	mov	r0, r4
  489f04:	e5823008 	str	r3, [r2, #8]
  489f08:	e58b3038 	str	r3, [fp, #56]
  489f0c:	eb02ad35 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489f10:	e59d2004 	ldr	r2, [sp, #4]
  489f14:	e0030095 	mul	r3, r5, r0
  489f18:	e1a00004 	mov	r0, r4
  489f1c:	e582300c 	str	r3, [r2, #12]
  489f20:	e58b3054 	str	r3, [fp, #84]
  489f24:	eb02ad2f 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489f28:	e0030095 	mul	r3, r5, r0
  489f2c:	e59d2004 	ldr	r2, [sp, #4]
  489f30:	e1a00004 	mov	r0, r4
  489f34:	e5823010 	str	r3, [r2, #16]
  489f38:	e58b3070 	str	r3, [fp, #112]
  489f3c:	eb02ad29 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489f40:	e3560005 	cmp	r6, #5	; 0x5
  489f44:	1affffbb 	bne	489e38 <_ZN15FactionsManager4initEv+0x104>
  489f48:	e7973008 	ldr	r3, [r7, r8]
  489f4c:	e1a00004 	mov	r0, r4
  489f50:	e58350a0 	str	r5, [r3, #160]
  489f54:	eb02ad23 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489f58:	e0000095 	mul	r0, r5, r0
  489f5c:	e59d3004 	ldr	r3, [sp, #4]
  489f60:	e2866001 	add	r6, r6, #1	; 0x1
  489f64:	e5830018 	str	r0, [r3, #24]
  489f68:	e283301c 	add	r3, r3, #28	; 0x1c
  489f6c:	e58b00a8 	str	r0, [fp, #168]
  489f70:	e28bb004 	add	fp, fp, #4	; 0x4
  489f74:	e58d3004 	str	r3, [sp, #4]
  489f78:	eaffff8a 	b	489da8 <_ZN15FactionsManager4initEv+0x74>
  489f7c:	e7973008 	ldr	r3, [r7, r8]
  489f80:	e1a00004 	mov	r0, r4
  489f84:	e5835020 	str	r5, [r3, #32]
  489f88:	eaffffd9 	b	489ef4 <_ZN15FactionsManager4initEv+0x1c0>
  489f8c:	e0030095 	mul	r3, r5, r0
  489f90:	e59d2004 	ldr	r2, [sp, #4]
  489f94:	e1a00004 	mov	r0, r4
  489f98:	e5823008 	str	r3, [r2, #8]
  489f9c:	e58b3038 	str	r3, [fp, #56]
  489fa0:	eb02ad10 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489fa4:	e3560003 	cmp	r6, #3	; 0x3
  489fa8:	1a00001b 	bne	48a01c <_ZN15FactionsManager4initEv+0x2e8>
  489fac:	e7973008 	ldr	r3, [r7, r8]
  489fb0:	e1a00004 	mov	r0, r4
  489fb4:	e5835060 	str	r5, [r3, #96]
  489fb8:	eb02ad0a 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489fbc:	e59d2004 	ldr	r2, [sp, #4]
  489fc0:	e0030095 	mul	r3, r5, r0
  489fc4:	e1a00004 	mov	r0, r4
  489fc8:	e5823010 	str	r3, [r2, #16]
  489fcc:	e58b3070 	str	r3, [fp, #112]
  489fd0:	eb02ad04 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489fd4:	e59d2004 	ldr	r2, [sp, #4]
  489fd8:	e0030095 	mul	r3, r5, r0
  489fdc:	e1a00004 	mov	r0, r4
  489fe0:	e5823014 	str	r3, [r2, #20]
  489fe4:	e58b308c 	str	r3, [fp, #140]
  489fe8:	eb02acfe 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  489fec:	eaffffd9 	b	489f58 <_ZN15FactionsManager4initEv+0x224>
  489ff0:	e0000095 	mul	r0, r5, r0
  489ff4:	e59d3004 	ldr	r3, [sp, #4]
  489ff8:	e2866001 	add	r6, r6, #1	; 0x1
  489ffc:	e3560007 	cmp	r6, #7	; 0x7
  48a000:	e5830018 	str	r0, [r3, #24]
  48a004:	e283301c 	add	r3, r3, #28	; 0x1c
  48a008:	e58b00a8 	str	r0, [fp, #168]
  48a00c:	e28bb004 	add	fp, fp, #4	; 0x4
  48a010:	e58d3004 	str	r3, [sp, #4]
  48a014:	1affff63 	bne	489da8 <_ZN15FactionsManager4initEv+0x74>
  48a018:	eaffff91 	b	489e64 <_ZN15FactionsManager4initEv+0x130>
  48a01c:	e0030095 	mul	r3, r5, r0
  48a020:	e59d2004 	ldr	r2, [sp, #4]
  48a024:	e1a00004 	mov	r0, r4
  48a028:	e582300c 	str	r3, [r2, #12]
  48a02c:	e58b3054 	str	r3, [fp, #84]
  48a030:	eb02acec 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  48a034:	e3560004 	cmp	r6, #4	; 0x4
  48a038:	1affffba 	bne	489f28 <_ZN15FactionsManager4initEv+0x1f4>
  48a03c:	e7973008 	ldr	r3, [r7, r8]
  48a040:	e1a00004 	mov	r0, r4
  48a044:	e5835080 	str	r5, [r3, #128]
  48a048:	eaffffe0 	b	489fd0 <_ZN15FactionsManager4initEv+0x29c>
  48a04c:	ebfb9a76 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  48a050:	009fb760 	.word	0x009fb760
  48a054:	00004038 	.word	0x00004038
  48a058:	008af264 	.word	0x008af264
  48a05c:	00001428 	.word	0x00001428
  48a060:	00003650 	.word	0x00003650
  48a064:	00003058 	.word	0x00003058

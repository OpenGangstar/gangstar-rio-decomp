/* _ZN5World5ResetEv
 * World::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 36085
 * Address: 0x003f0c44  Size: 0x478
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 36085
 * Status: analysis listing
 */

003f0c44 <_ZN5World5ResetEv>:
  3f0c44:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3f0c48:	e24dd044 	sub	sp, sp, #68	; 0x44
  3f0c4c:	e28d2034 	add	r2, sp, #52	; 0x34
  3f0c50:	e59f3420 	ldr	r3, [pc, #1056]	; 3f1078 <_ZN5World5ResetEv+0x434>
  3f0c54:	e58d200c 	str	r2, [sp, #12]
  3f0c58:	e59f241c 	ldr	r2, [pc, #1052]	; 3f107c <_ZN5World5ResetEv+0x438>
  3f0c5c:	e08f3003 	add	r3, pc, r3
  3f0c60:	e58d0010 	str	r0, [sp, #16]
  3f0c64:	e08f2002 	add	r2, pc, r2
  3f0c68:	e58d302c 	str	r3, [sp, #44]
  3f0c6c:	e590301c 	ldr	r3, [r0, #28]
  3f0c70:	e58d2030 	str	r2, [sp, #48]
  3f0c74:	e59f2404 	ldr	r2, [pc, #1028]	; 3f1080 <_ZN5World5ResetEv+0x43c>
  3f0c78:	e58d3038 	str	r3, [sp, #56]
  3f0c7c:	e08f2002 	add	r2, pc, r2
  3f0c80:	e58d2034 	str	r2, [sp, #52]
  3f0c84:	e59f23f8 	ldr	r2, [pc, #1016]	; 3f1084 <_ZN5World5ResetEv+0x440>
  3f0c88:	e58d2004 	str	r2, [sp, #4]
  3f0c8c:	e28d203c 	add	r2, sp, #60	; 0x3c
  3f0c90:	e58d2014 	str	r2, [sp, #20]
  3f0c94:	e2832f4f 	add	r2, r3, #316	; 0x13c
  3f0c98:	e58d203c 	str	r2, [sp, #60]
  3f0c9c:	e59d2004 	ldr	r2, [sp, #4]
  3f0ca0:	e08f2002 	add	r2, pc, r2
  3f0ca4:	e58d2004 	str	r2, [sp, #4]
  3f0ca8:	e59d200c 	ldr	r2, [sp, #12]
  3f0cac:	e5b23004 	ldr	r3, [r2, #4]!
  3f0cb0:	e1a04003 	mov	r4, r3
  3f0cb4:	e58d200c 	str	r2, [sp, #12]
  3f0cb8:	e58d3008 	str	r3, [sp, #8]
  3f0cbc:	ea00000d 	b	3f0cf8 <_ZN5World5ResetEv+0xb4>
  3f0cc0:	e5d3525d 	ldrb	r5, [r3, #605]
  3f0cc4:	ebfe59ca 	bl	3873f4 <__aeabi_uwrite8+0xdc4>
  3f0cc8:	e3550000 	cmp	r5, #0	; 0x0
  3f0ccc:	1a000016 	bne	3f0d2c <_ZN5World5ResetEv+0xe8>
  3f0cd0:	ebfe8234 	bl	3915a8 <_Z9GetDevicev>
  3f0cd4:	e5903000 	ldr	r3, [r0]
  3f0cd8:	e1a0e00f 	mov	lr, pc
  3f0cdc:	e593f038 	ldr	pc, [r3, #56]
  3f0ce0:	e3a01001 	mov	r1, #1	; 0x1
  3f0ce4:	e5903000 	ldr	r3, [r0]
  3f0ce8:	e1a0e00f 	mov	lr, pc
  3f0cec:	e593f00c 	ldr	pc, [r3, #12]
  3f0cf0:	e3a00005 	mov	r0, #5	; 0x5
  3f0cf4:	eb1428e0 	bl	8fb07c <_ZN3glf6Thread5SleepEj>
  3f0cf8:	e5943020 	ldr	r3, [r4, #32]
  3f0cfc:	e3530000 	cmp	r3, #0	; 0x0
  3f0d00:	1affffee 	bne	3f0cc0 <_ZN5World5ResetEv+0x7c>
  3f0d04:	e59d2030 	ldr	r2, [sp, #48]
  3f0d08:	e3a010a6 	mov	r1, #166	; 0xa6
  3f0d0c:	e59d3034 	ldr	r3, [sp, #52]
  3f0d10:	e59d002c 	ldr	r0, [sp, #44]
  3f0d14:	ebfe0199 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3f0d18:	e5943020 	ldr	r3, [r4, #32]
  3f0d1c:	e5d3525d 	ldrb	r5, [r3, #605]
  3f0d20:	ebfe59b3 	bl	3873f4 <__aeabi_uwrite8+0xdc4>
  3f0d24:	e3550000 	cmp	r5, #0	; 0x0
  3f0d28:	0affffe8 	beq	3f0cd0 <_ZN5World5ResetEv+0x8c>
  3f0d2c:	e59d3008 	ldr	r3, [sp, #8]
  3f0d30:	e593402c 	ldr	r4, [r3, #44]
  3f0d34:	e3540000 	cmp	r4, #0	; 0x0
  3f0d38:	0a00007b 	beq	3f0f2c <_ZN5World5ResetEv+0x2e8>
  3f0d3c:	e594304c 	ldr	r3, [r4, #76]
  3f0d40:	e59f2340 	ldr	r2, [pc, #832]	; 3f1088 <_ZN5World5ResetEv+0x444>
  3f0d44:	e3530000 	cmp	r3, #0	; 0x0
  3f0d48:	e08f2002 	add	r2, pc, r2
  3f0d4c:	05945044 	ldreq	r5, [r4, #68]
  3f0d50:	05943040 	ldreq	r3, [r4, #64]
  3f0d54:	15949048 	ldrne	r9, [r4, #72]
  3f0d58:	15945044 	ldrne	r5, [r4, #68]
  3f0d5c:	00839105 	addeq	r9, r3, r5, lsl #2
  3f0d60:	15943040 	ldrne	r3, [r4, #64]
  3f0d64:	0793a105 	ldreq	sl, [r3, r5, lsl #2]
  3f0d68:	1599a000 	ldrne	sl, [r9]
  3f0d6c:	e58d2018 	str	r2, [sp, #24]
  3f0d70:	e59f2314 	ldr	r2, [pc, #788]	; 3f108c <_ZN5World5ResetEv+0x448>
  3f0d74:	e08f2002 	add	r2, pc, r2
  3f0d78:	e58d201c 	str	r2, [sp, #28]
  3f0d7c:	e59f230c 	ldr	r2, [pc, #780]	; 3f1090 <_ZN5World5ResetEv+0x44c>
  3f0d80:	e58d2028 	str	r2, [sp, #40]
  3f0d84:	e59f2308 	ldr	r2, [pc, #776]	; 3f1094 <_ZN5World5ResetEv+0x450>
  3f0d88:	e08f2002 	add	r2, pc, r2
  3f0d8c:	e58d2020 	str	r2, [sp, #32]
  3f0d90:	e59f2300 	ldr	r2, [pc, #768]	; 3f1098 <_ZN5World5ResetEv+0x454>
  3f0d94:	e08f2002 	add	r2, pc, r2
  3f0d98:	e58d2024 	str	r2, [sp, #36]
  3f0d9c:	e7932105 	ldr	r2, [r3, r5, lsl #2]
  3f0da0:	e0835105 	add	r5, r3, r5, lsl #2
  3f0da4:	e152000a 	cmp	r2, sl
  3f0da8:	0a00004e 	beq	3f0ee8 <_ZN5World5ResetEv+0x2a4>
  3f0dac:	e35a0000 	cmp	sl, #0	; 0x0
  3f0db0:	124a3008 	subne	r3, sl, #8	; 0x8
  3f0db4:	0a00009f 	beq	3f1038 <_ZN5World5ResetEv+0x3f4>
  3f0db8:	e5937004 	ldr	r7, [r3, #4]
  3f0dbc:	e287b00c 	add	fp, r7, #12	; 0xc
  3f0dc0:	e597302c 	ldr	r3, [r7, #44]
  3f0dc4:	e3530001 	cmp	r3, #1	; 0x1
  3f0dc8:	0a000017 	beq	3f0e2c <_ZN5World5ResetEv+0x1e8>
  3f0dcc:	e1a06007 	mov	r6, r7
  3f0dd0:	e3a08000 	mov	r8, #0	; 0x0
  3f0dd4:	e5965034 	ldr	r5, [r6, #52]
  3f0dd8:	ea000005 	b	3f0df4 <_ZN5World5ResetEv+0x1b0>
  3f0ddc:	e594305c 	ldr	r3, [r4, #92]
  3f0de0:	e5151034 	ldr	r1, [r5, #-52]
  3f0de4:	e1a00003 	mov	r0, r3
  3f0de8:	e5933000 	ldr	r3, [r3]
  3f0dec:	e1a0e00f 	mov	lr, pc
  3f0df0:	e593f088 	ldr	pc, [r3, #136]
  3f0df4:	e5961038 	ldr	r1, [r6, #56]
  3f0df8:	e1a03005 	mov	r3, r5
  3f0dfc:	e3a02001 	mov	r2, #1	; 0x1
  3f0e00:	e2855034 	add	r5, r5, #52	; 0x34
  3f0e04:	e1510003 	cmp	r1, r3
  3f0e08:	1afffff3 	bne	3f0ddc <_ZN5World5ResetEv+0x198>
  3f0e0c:	e597302c 	ldr	r3, [r7, #44]
  3f0e10:	e0888002 	add	r8, r8, r2
  3f0e14:	e2866010 	add	r6, r6, #16	; 0x10
  3f0e18:	e2432001 	sub	r2, r3, #1	; 0x1
  3f0e1c:	e1580002 	cmp	r8, r2
  3f0e20:	3affffeb 	bcc	3f0dd4 <_ZN5World5ResetEv+0x190>
  3f0e24:	e3530000 	cmp	r3, #0	; 0x0
  3f0e28:	0a000008 	beq	3f0e50 <_ZN5World5ResetEv+0x20c>
  3f0e2c:	e3a05000 	mov	r5, #0	; 0x0
  3f0e30:	e0870205 	add	r0, r7, r5, lsl #4
  3f0e34:	e594105c 	ldr	r1, [r4, #92]
  3f0e38:	e2800030 	add	r0, r0, #48	; 0x30
  3f0e3c:	e2855001 	add	r5, r5, #1	; 0x1
  3f0e40:	eb04f4f7 	bl	52e224 <_ZN26LodExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene4SLodI14SSegmentExtPtrEEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE>
  3f0e44:	e597302c 	ldr	r3, [r7, #44]
  3f0e48:	e1550003 	cmp	r5, r3
  3f0e4c:	3afffff7 	bcc	3f0e30 <_ZN5World5ResetEv+0x1ec>
  3f0e50:	e1a0000b 	mov	r0, fp
  3f0e54:	e594105c 	ldr	r1, [r4, #92]
  3f0e58:	eb04f49b 	bl	52e0cc <_ZN28GroupExtraDataHandlingPolicy15unloadExtraDataERN6glitch5scene14SGroupInternalI14SSegmentExtPtrS3_EEPNS1_18CStreamedBatchMeshIS3_23ExtraDataHandlingPolicyNS1_25SProactiveMemoryAllocatorEEE>
  3f0e5c:	e35a0000 	cmp	sl, #0	; 0x0
  3f0e60:	124a3008 	subne	r3, sl, #8	; 0x8
  3f0e64:	0a00006a 	beq	3f1014 <_ZN5World5ResetEv+0x3d0>
  3f0e68:	e5936004 	ldr	r6, [r3, #4]
  3f0e6c:	e2967030 	adds	r7, r6, #48	; 0x30
  3f0e70:	128650d0 	addne	r5, r6, #208	; 0xd0
  3f0e74:	0a000006 	beq	3f0e94 <_ZN5World5ResetEv+0x250>
  3f0e78:	e2455010 	sub	r5, r5, #16	; 0x10
  3f0e7c:	e5953004 	ldr	r3, [r5, #4]
  3f0e80:	e2530000 	subs	r0, r3, #0	; 0x0
  3f0e84:	0a000000 	beq	3f0e8c <_ZN5World5ResetEv+0x248>
  3f0e88:	ebfe6d9b 	bl	38c4fc <_Z10GlitchFreePv>
  3f0e8c:	e1550007 	cmp	r5, r7
  3f0e90:	1afffff8 	bne	3f0e78 <_ZN5World5ResetEv+0x234>
  3f0e94:	e59430e8 	ldr	r3, [r4, #232]
  3f0e98:	e3530000 	cmp	r3, #0	; 0x0
  3f0e9c:	0a000001 	beq	3f0ea8 <_ZN5World5ResetEv+0x264>
  3f0ea0:	e1560003 	cmp	r6, r3
  3f0ea4:	2a000047 	bcs	3f0fc8 <_ZN5World5ResetEv+0x384>
  3f0ea8:	e3590000 	cmp	r9, #0	; 0x0
  3f0eac:	e5863000 	str	r3, [r6]
  3f0eb0:	e58460e8 	str	r6, [r4, #232]
  3f0eb4:	0a00004d 	beq	3f0ff0 <_ZN5World5ResetEv+0x3ac>
  3f0eb8:	e59aa000 	ldr	sl, [sl]
  3f0ebc:	e35a0000 	cmp	sl, #0	; 0x0
  3f0ec0:	1a000002 	bne	3f0ed0 <_ZN5World5ResetEv+0x28c>
  3f0ec4:	e5b9a004 	ldr	sl, [r9, #4]!
  3f0ec8:	e35a0000 	cmp	sl, #0	; 0x0
  3f0ecc:	0afffffc 	beq	3f0ec4 <_ZN5World5ResetEv+0x280>
  3f0ed0:	e5945044 	ldr	r5, [r4, #68]
  3f0ed4:	e5943040 	ldr	r3, [r4, #64]
  3f0ed8:	e7932105 	ldr	r2, [r3, r5, lsl #2]
  3f0edc:	e0835105 	add	r5, r3, r5, lsl #2
  3f0ee0:	e152000a 	cmp	r2, sl
  3f0ee4:	1affffb0 	bne	3f0dac <_ZN5World5ResetEv+0x168>
  3f0ee8:	e5946048 	ldr	r6, [r4, #72]
  3f0eec:	e3a07000 	mov	r7, #0	; 0x0
  3f0ef0:	e5845048 	str	r5, [r4, #72]
  3f0ef4:	e1560005 	cmp	r6, r5
  3f0ef8:	e584704c 	str	r7, [r4, #76]
  3f0efc:	0a00000a 	beq	3f0f2c <_ZN5World5ResetEv+0x2e8>
  3f0f00:	e5964000 	ldr	r4, [r6]
  3f0f04:	e4867004 	str	r7, [r6], #4
  3f0f08:	e3540000 	cmp	r4, #0	; 0x0
  3f0f0c:	0a000004 	beq	3f0f24 <_ZN5World5ResetEv+0x2e0>
  3f0f10:	e1a00004 	mov	r0, r4
  3f0f14:	e4104008 	ldr	r4, [r0], #-8
  3f0f18:	ebfe6d77 	bl	38c4fc <_Z10GlitchFreePv>
  3f0f1c:	e3540000 	cmp	r4, #0	; 0x0
  3f0f20:	1afffffa 	bne	3f0f10 <_ZN5World5ResetEv+0x2cc>
  3f0f24:	e1550006 	cmp	r5, r6
  3f0f28:	1afffff4 	bne	3f0f00 <_ZN5World5ResetEv+0x2bc>
  3f0f2c:	e59d2008 	ldr	r2, [sp, #8]
  3f0f30:	e5923028 	ldr	r3, [r2, #40]
  3f0f34:	e3530000 	cmp	r3, #0	; 0x0
  3f0f38:	0a000003 	beq	3f0f4c <_ZN5World5ResetEv+0x308>
  3f0f3c:	e1a00003 	mov	r0, r3
  3f0f40:	e5933000 	ldr	r3, [r3]
  3f0f44:	e1a0e00f 	mov	lr, pc
  3f0f48:	e593f018 	ldr	pc, [r3, #24]
  3f0f4c:	e59d3008 	ldr	r3, [sp, #8]
  3f0f50:	e5930020 	ldr	r0, [r3, #32]
  3f0f54:	e3500000 	cmp	r0, #0	; 0x0
  3f0f58:	0a000001 	beq	3f0f64 <_ZN5World5ResetEv+0x320>
  3f0f5c:	e3a01000 	mov	r1, #0	; 0x0
  3f0f60:	eb003e96 	bl	4009c0 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE10clearFlushEb>
  3f0f64:	e59d200c 	ldr	r2, [sp, #12]
  3f0f68:	e59d3014 	ldr	r3, [sp, #20]
  3f0f6c:	e1520003 	cmp	r2, r3
  3f0f70:	1affff4d 	bne	3f0cac <_ZN5World5ResetEv+0x68>
  3f0f74:	e59f4120 	ldr	r4, [pc, #288]	; 3f109c <_ZN5World5ResetEv+0x458>
  3f0f78:	e59d2004 	ldr	r2, [sp, #4]
  3f0f7c:	e7923004 	ldr	r3, [r2, r4]
  3f0f80:	e5933000 	ldr	r3, [r3]
  3f0f84:	e3530000 	cmp	r3, #0	; 0x0
  3f0f88:	0a000031 	beq	3f1054 <_ZN5World5ResetEv+0x410>
  3f0f8c:	e59d3004 	ldr	r3, [sp, #4]
  3f0f90:	e3a01000 	mov	r1, #0	; 0x0
  3f0f94:	e1a02001 	mov	r2, r1
  3f0f98:	e7930004 	ldr	r0, [r3, r4]
  3f0f9c:	e3a03001 	mov	r3, #1	; 0x1
  3f0fa0:	e590c000 	ldr	ip, [r0]
  3f0fa4:	e1a0000c 	mov	r0, ip
  3f0fa8:	e59cc000 	ldr	ip, [ip]
  3f0fac:	e1a0e00f 	mov	lr, pc
  3f0fb0:	e59cf00c 	ldr	pc, [ip, #12]
  3f0fb4:	e59d2010 	ldr	r2, [sp, #16]
  3f0fb8:	e3a03001 	mov	r3, #1	; 0x1
  3f0fbc:	e5c230c1 	strb	r3, [r2, #193]
  3f0fc0:	e28dd044 	add	sp, sp, #68	; 0x44
  3f0fc4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3f0fc8:	e1a02003 	mov	r2, r3
  3f0fcc:	e5933000 	ldr	r3, [r3]
  3f0fd0:	e3530000 	cmp	r3, #0	; 0x0
  3f0fd4:	0a000001 	beq	3f0fe0 <_ZN5World5ResetEv+0x39c>
  3f0fd8:	e1560003 	cmp	r6, r3
  3f0fdc:	2afffff9 	bcs	3f0fc8 <_ZN5World5ResetEv+0x384>
  3f0fe0:	e3590000 	cmp	r9, #0	; 0x0
  3f0fe4:	e5863000 	str	r3, [r6]
  3f0fe8:	e5826000 	str	r6, [r2]
  3f0fec:	1affffb1 	bne	3f0eb8 <_ZN5World5ResetEv+0x274>
  3f0ff0:	e59f00a8 	ldr	r0, [pc, #168]	; 3f10a0 <_ZN5World5ResetEv+0x45c>
  3f0ff4:	e300116f 	movw	r1, #367	; 0x16f
  3f0ff8:	e59f20a4 	ldr	r2, [pc, #164]	; 3f10a4 <_ZN5World5ResetEv+0x460>
  3f0ffc:	e59f30a4 	ldr	r3, [pc, #164]	; 3f10a8 <_ZN5World5ResetEv+0x464>
  3f1000:	e08f0000 	add	r0, pc, r0
  3f1004:	e08f2002 	add	r2, pc, r2
  3f1008:	e08f3003 	add	r3, pc, r3
  3f100c:	ebfe00db 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3f1010:	eaffffa8 	b	3f0eb8 <_ZN5World5ResetEv+0x274>
  3f1014:	e59d3028 	ldr	r3, [sp, #40]
  3f1018:	e3001141 	movw	r1, #321	; 0x141
  3f101c:	e59d0024 	ldr	r0, [sp, #36]
  3f1020:	e08f2003 	add	r2, pc, r3
  3f1024:	e59f3080 	ldr	r3, [pc, #128]	; 3f10ac <_ZN5World5ResetEv+0x468>
  3f1028:	e08f3003 	add	r3, pc, r3
  3f102c:	ebfe00d3 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3f1030:	e1a0300a 	mov	r3, sl
  3f1034:	eaffff8b 	b	3f0e68 <_ZN5World5ResetEv+0x224>
  3f1038:	e59d3020 	ldr	r3, [sp, #32]
  3f103c:	e3001141 	movw	r1, #321	; 0x141
  3f1040:	e59d0018 	ldr	r0, [sp, #24]
  3f1044:	e59d201c 	ldr	r2, [sp, #28]
  3f1048:	ebfe00cc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3f104c:	e1a0300a 	mov	r3, sl
  3f1050:	eaffff58 	b	3f0db8 <_ZN5World5ResetEv+0x174>
  3f1054:	e59f0054 	ldr	r0, [pc, #84]	; 3f10b0 <_ZN5World5ResetEv+0x46c>
  3f1058:	e3a010a6 	mov	r1, #166	; 0xa6
  3f105c:	e59f2050 	ldr	r2, [pc, #80]	; 3f10b4 <_ZN5World5ResetEv+0x470>
  3f1060:	e59f3050 	ldr	r3, [pc, #80]	; 3f10b8 <_ZN5World5ResetEv+0x474>
  3f1064:	e08f0000 	add	r0, pc, r0
  3f1068:	e08f2002 	add	r2, pc, r2
  3f106c:	e08f3003 	add	r3, pc, r3
  3f1070:	ebfe00c2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3f1074:	eaffffc4 	b	3f0f8c <_ZN5World5ResetEv+0x348>
  3f1078:	00939138 	.word	0x00939138
  3f107c:	00941f50 	.word	0x00941f50
  3f1080:	00939154 	.word	0x00939154
  3f1084:	00a94804 	.word	0x00a94804
  3f1088:	0093cd94 	.word	0x0093cd94
  3f108c:	009419cc 	.word	0x009419cc
  3f1090:	00941720 	.word	0x00941720
  3f1094:	0099fa1c 	.word	0x0099fa1c
  3f1098:	0093cd48 	.word	0x0093cd48
  3f109c:	000027cc 	.word	0x000027cc
  3f10a0:	0093cadc 	.word	0x0093cadc
  3f10a4:	009419ec 	.word	0x009419ec
  3f10a8:	0093d4ac 	.word	0x0093d4ac
  3f10ac:	0099f77c 	.word	0x0099f77c
  3f10b0:	00938d30 	.word	0x00938d30
  3f10b4:	0093dfb0 	.word	0x0093dfb0
  3f10b8:	00938d64 	.word	0x00938d64

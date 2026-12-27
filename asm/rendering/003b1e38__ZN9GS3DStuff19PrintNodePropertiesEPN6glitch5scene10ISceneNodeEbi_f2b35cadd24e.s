/* _ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi
 * GS3DStuff::PrintNodeProperties(glitch::scene::ISceneNode*, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24392
 * Address: 0x003b1e38  Size: 0x46c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 24392
 * Status: analysis listing
 */

003b1e38 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi>:
  3b1e38:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3b1e3c:	e24dd034 	sub	sp, sp, #52	; 0x34
  3b1e40:	e1a0b002 	mov	fp, r2
  3b1e44:	e1a09000 	mov	r9, r0
  3b1e48:	e58d101c 	str	r1, [sp, #28]
  3b1e4c:	e59f1430 	ldr	r1, [pc, #1072]	; 3b2284 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x44c>
  3b1e50:	e58d100c 	str	r1, [sp, #12]
  3b1e54:	e5903000 	ldr	r3, [r0]
  3b1e58:	e1a0e00f 	mov	lr, pc
  3b1e5c:	e593f0c4 	ldr	pc, [r3, #196]
  3b1e60:	e3063d65 	movw	r3, #28005	; 0x6d65
  3b1e64:	e3473974 	movt	r3, #31092	; 0x7974
  3b1e68:	e59d200c 	ldr	r2, [sp, #12]
  3b1e6c:	e08f2002 	add	r2, pc, r2
  3b1e70:	e58d200c 	str	r2, [sp, #12]
  3b1e74:	e1500003 	cmp	r0, r3
  3b1e78:	0a00002c 	beq	3b1f30 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0xf8>
  3b1e7c:	e5993000 	ldr	r3, [r9]
  3b1e80:	e1a00009 	mov	r0, r9
  3b1e84:	e1a0e00f 	mov	lr, pc
  3b1e88:	e593f0c4 	ldr	pc, [r3, #196]
  3b1e8c:	e3063164 	movw	r3, #24932	; 0x6164
  3b1e90:	e3463e65 	movt	r3, #28261	; 0x6e65
  3b1e94:	e1500003 	cmp	r0, r3
  3b1e98:	0a000024 	beq	3b1f30 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0xf8>
  3b1e9c:	e5993000 	ldr	r3, [r9]
  3b1ea0:	e1a00009 	mov	r0, r9
  3b1ea4:	e1a0e00f 	mov	lr, pc
  3b1ea8:	e593f0c4 	ldr	pc, [r3, #196]
  3b1eac:	e3063d73 	movw	r3, #28019	; 0x6d73
  3b1eb0:	e3473267 	movt	r3, #29287	; 0x7267
  3b1eb4:	e1500003 	cmp	r0, r3
  3b1eb8:	0a00001c 	beq	3b1f30 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0xf8>
  3b1ebc:	e5993000 	ldr	r3, [r9]
  3b1ec0:	e1a00009 	mov	r0, r9
  3b1ec4:	e1a0e00f 	mov	lr, pc
  3b1ec8:	e593f0c4 	ldr	pc, [r3, #196]
  3b1ecc:	e5993000 	ldr	r3, [r9]
  3b1ed0:	e1a06000 	mov	r6, r0
  3b1ed4:	e1a00009 	mov	r0, r9
  3b1ed8:	e1a0e00f 	mov	lr, pc
  3b1edc:	e593f0c4 	ldr	pc, [r3, #196]
  3b1ee0:	e5993000 	ldr	r3, [r9]
  3b1ee4:	e1a05000 	mov	r5, r0
  3b1ee8:	e1a00009 	mov	r0, r9
  3b1eec:	e1a0e00f 	mov	lr, pc
  3b1ef0:	e593f0c4 	ldr	pc, [r3, #196]
  3b1ef4:	e5993000 	ldr	r3, [r9]
  3b1ef8:	e1a04000 	mov	r4, r0
  3b1efc:	e1a00009 	mov	r0, r9
  3b1f00:	e1a0e00f 	mov	lr, pc
  3b1f04:	e593f0c4 	ldr	pc, [r3, #196]
  3b1f08:	e7a73854 	sbfx	r3, r4, #16, #8
  3b1f0c:	e6af1076 	sxtb	r1, r6
  3b1f10:	e7a72455 	sbfx	r2, r5, #8, #8
  3b1f14:	e3a04000 	mov	r4, #0	; 0x0
  3b1f18:	e1a0cc40 	asr	ip, r0, #24
  3b1f1c:	e59f0364 	ldr	r0, [pc, #868]	; 3b2288 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x450>
  3b1f20:	e58dc000 	str	ip, [sp]
  3b1f24:	e08f0000 	add	r0, pc, r0
  3b1f28:	eb154bf6 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3b1f2c:	ea000000 	b	3b1f34 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0xfc>
  3b1f30:	e3a04001 	mov	r4, #1	; 0x1
  3b1f34:	e1a00009 	mov	r0, r9
  3b1f38:	eb0b9a82 	bl	698948 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  3b1f3c:	e5905000 	ldr	r5, [r0]
  3b1f40:	e1a00009 	mov	r0, r9
  3b1f44:	eb0b9a7f 	bl	698948 <_ZNK6glitch5scene10ISceneNode11getChildrenEv>
  3b1f48:	e1550000 	cmp	r5, r0
  3b1f4c:	0a00007f 	beq	3b2150 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x318>
  3b1f50:	e59f3334 	ldr	r3, [pc, #820]	; 3b228c <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x454>
  3b1f54:	e35b0000 	cmp	fp, #0	; 0x0
  3b1f58:	e59d000c 	ldr	r0, [sp, #12]
  3b1f5c:	e58d3010 	str	r3, [sp, #16]
  3b1f60:	e7906003 	ldr	r6, [r0, r3]
  3b1f64:	e286300c 	add	r3, r6, #12	; 0xc
  3b1f68:	da000057 	ble	3b20cc <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x294>
  3b1f6c:	e30f1ffc 	movw	r1, #65532	; 0xfffc
  3b1f70:	e5962000 	ldr	r2, [r6]
  3b1f74:	e3431fff 	movt	r1, #16383	; 0x3fff
  3b1f78:	e0621001 	rsb	r1, r2, r1
  3b1f7c:	e3510001 	cmp	r1, #1	; 0x1
  3b1f80:	9a00009e 	bls	3b2200 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x3c8>
  3b1f84:	e59f1304 	ldr	r1, [pc, #772]	; 3b2290 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x458>
  3b1f88:	e3a08000 	mov	r8, #0	; 0x0
  3b1f8c:	e1a05003 	mov	r5, r3
  3b1f90:	e1a0a008 	mov	sl, r8
  3b1f94:	e08f7001 	add	r7, pc, r1
  3b1f98:	e59f12f4 	ldr	r1, [pc, #756]	; 3b2294 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x45c>
  3b1f9c:	e58d4024 	str	r4, [sp, #36]
  3b1fa0:	e08f1001 	add	r1, pc, r1
  3b1fa4:	e58d1014 	str	r1, [sp, #20]
  3b1fa8:	e28d102c 	add	r1, sp, #44	; 0x2c
  3b1fac:	e58d1018 	str	r1, [sp, #24]
  3b1fb0:	e59f12e0 	ldr	r1, [pc, #736]	; 3b2298 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x460>
  3b1fb4:	e08f1001 	add	r1, pc, r1
  3b1fb8:	e58d1020 	str	r1, [sp, #32]
  3b1fbc:	e5961004 	ldr	r1, [r6, #4]
  3b1fc0:	e2824002 	add	r4, r2, #2	; 0x2
  3b1fc4:	e1540001 	cmp	r4, r1
  3b1fc8:	8a000003 	bhi	3b1fdc <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x1a4>
  3b1fcc:	e5960008 	ldr	r0, [r6, #8]
  3b1fd0:	e3500000 	cmp	r0, #0	; 0x0
  3b1fd4:	d59d1020 	ldrle	r1, [sp, #32]
  3b1fd8:	da000016 	ble	3b2038 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x200>
  3b1fdc:	e1530007 	cmp	r3, r7
  3b1fe0:	8a000028 	bhi	3b2088 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x250>
  3b1fe4:	e0830002 	add	r0, r3, r2
  3b1fe8:	e1500007 	cmp	r0, r7
  3b1fec:	3a000025 	bcc	3b2088 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x250>
  3b1ff0:	e1540001 	cmp	r4, r1
  3b1ff4:	e0633007 	rsb	r3, r3, r7
  3b1ff8:	0a000050 	beq	3b2140 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x308>
  3b1ffc:	e1540002 	cmp	r4, r2
  3b2000:	20622004 	rsbcs	r2, r2, r4
  3b2004:	30622002 	rsbcc	r2, r2, r2
  3b2008:	e59d1018 	ldr	r1, [sp, #24]
  3b200c:	e1a00006 	mov	r0, r6
  3b2010:	e58d3008 	str	r3, [sp, #8]
  3b2014:	eb016169 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  3b2018:	e59d1010 	ldr	r1, [sp, #16]
  3b201c:	e59d3008 	ldr	r3, [sp, #8]
  3b2020:	e1a05000 	mov	r5, r0
  3b2024:	e59d000c 	ldr	r0, [sp, #12]
  3b2028:	e7902001 	ldr	r2, [r0, r1]
  3b202c:	e1560002 	cmp	r6, r2
  3b2030:	1a00007f 	bne	3b2234 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x3fc>
  3b2034:	e0851003 	add	r1, r5, r3
  3b2038:	e515000c 	ldr	r0, [r5, #-12]
  3b203c:	e245600c 	sub	r6, r5, #12	; 0xc
  3b2040:	e2888001 	add	r8, r8, #1	; 0x1
  3b2044:	e3a02002 	mov	r2, #2	; 0x2
  3b2048:	e0850000 	add	r0, r5, r0
  3b204c:	ebfefbd8 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3b2050:	e0863004 	add	r3, r6, r4
  3b2054:	e158000b 	cmp	r8, fp
  3b2058:	e586a008 	str	sl, [r6, #8]
  3b205c:	e505400c 	str	r4, [r5, #-12]
  3b2060:	e5c3a00c 	strb	sl, [r3, #12]
  3b2064:	0a000017 	beq	3b20c8 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x290>
  3b2068:	e515200c 	ldr	r2, [r5, #-12]
  3b206c:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  3b2070:	e3433fff 	movt	r3, #16383	; 0x3fff
  3b2074:	e0623003 	rsb	r3, r2, r3
  3b2078:	e3530001 	cmp	r3, #1	; 0x1
  3b207c:	9a00005f 	bls	3b2200 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x3c8>
  3b2080:	e1a03005 	mov	r3, r5
  3b2084:	eaffffcc 	b	3b1fbc <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x184>
  3b2088:	e1540001 	cmp	r4, r1
  3b208c:	0a000026 	beq	3b212c <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x2f4>
  3b2090:	e1540002 	cmp	r4, r2
  3b2094:	20622004 	rsbcs	r2, r2, r4
  3b2098:	30622002 	rsbcc	r2, r2, r2
  3b209c:	e1a00006 	mov	r0, r6
  3b20a0:	e59d1018 	ldr	r1, [sp, #24]
  3b20a4:	eb016145 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  3b20a8:	e59d2010 	ldr	r2, [sp, #16]
  3b20ac:	e1a05000 	mov	r5, r0
  3b20b0:	e59d000c 	ldr	r0, [sp, #12]
  3b20b4:	e7903002 	ldr	r3, [r0, r2]
  3b20b8:	e1560003 	cmp	r6, r3
  3b20bc:	1a000052 	bne	3b220c <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x3d4>
  3b20c0:	e59d1014 	ldr	r1, [sp, #20]
  3b20c4:	eaffffdb 	b	3b2038 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x200>
  3b20c8:	e59d4024 	ldr	r4, [sp, #36]
  3b20cc:	e59d101c 	ldr	r1, [sp, #28]
  3b20d0:	e3510000 	cmp	r1, #0	; 0x0
  3b20d4:	0a00000c 	beq	3b210c <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x2d4>
  3b20d8:	e28bb001 	add	fp, fp, #1	; 0x1
  3b20dc:	e5b950dc 	ldr	r5, [r9, #220]!
  3b20e0:	ea000007 	b	3b2104 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x2cc>
  3b20e4:	e3550000 	cmp	r5, #0	; 0x0
  3b20e8:	e3a01001 	mov	r1, #1	; 0x1
  3b20ec:	01a00005 	moveq	r0, r5
  3b20f0:	12450004 	subne	r0, r5, #4	; 0x4
  3b20f4:	e1a0200b 	mov	r2, fp
  3b20f8:	ebffff4e 	bl	3b1e38 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi>
  3b20fc:	e5955000 	ldr	r5, [r5]
  3b2100:	e0844000 	add	r4, r4, r0
  3b2104:	e1590005 	cmp	r9, r5
  3b2108:	1afffff5 	bne	3b20e4 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x2ac>
  3b210c:	e59d000c 	ldr	r0, [sp, #12]
  3b2110:	e59d2010 	ldr	r2, [sp, #16]
  3b2114:	e7903002 	ldr	r3, [r0, r2]
  3b2118:	e1560003 	cmp	r6, r3
  3b211c:	1a00004f 	bne	3b2260 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x428>
  3b2120:	e1a00004 	mov	r0, r4
  3b2124:	e28dd034 	add	sp, sp, #52	; 0x34
  3b2128:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3b212c:	e5963008 	ldr	r3, [r6, #8]
  3b2130:	e3530000 	cmp	r3, #0	; 0x0
  3b2134:	caffffd5 	bgt	3b2090 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x258>
  3b2138:	e59d1014 	ldr	r1, [sp, #20]
  3b213c:	eaffffbd 	b	3b2038 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x200>
  3b2140:	e5961008 	ldr	r1, [r6, #8]
  3b2144:	e3510000 	cmp	r1, #0	; 0x0
  3b2148:	caffffab 	bgt	3b1ffc <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x1c4>
  3b214c:	eaffffb8 	b	3b2034 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x1fc>
  3b2150:	e5993000 	ldr	r3, [r9]
  3b2154:	e1a00009 	mov	r0, r9
  3b2158:	e1a0e00f 	mov	lr, pc
  3b215c:	e593f0c4 	ldr	pc, [r3, #196]
  3b2160:	e3063164 	movw	r3, #24932	; 0x6164
  3b2164:	e3463d65 	movt	r3, #28005	; 0x6d65
  3b2168:	e1500003 	cmp	r0, r3
  3b216c:	0affff77 	beq	3b1f50 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x118>
  3b2170:	e5993000 	ldr	r3, [r9]
  3b2174:	e1a00009 	mov	r0, r9
  3b2178:	e1a0e00f 	mov	lr, pc
  3b217c:	e593f0c4 	ldr	pc, [r3, #196]
  3b2180:	e3063164 	movw	r3, #24932	; 0x6164
  3b2184:	e3473365 	movt	r3, #29541	; 0x7365
  3b2188:	e1500003 	cmp	r0, r3
  3b218c:	0affff6f 	beq	3b1f50 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x118>
  3b2190:	e5993000 	ldr	r3, [r9]
  3b2194:	e1a00009 	mov	r0, r9
  3b2198:	e1a0e00f 	mov	lr, pc
  3b219c:	e593f0c4 	ldr	pc, [r3, #196]
  3b21a0:	e5993000 	ldr	r3, [r9]
  3b21a4:	e1a07000 	mov	r7, r0
  3b21a8:	e1a00009 	mov	r0, r9
  3b21ac:	e1a0e00f 	mov	lr, pc
  3b21b0:	e593f0c4 	ldr	pc, [r3, #196]
  3b21b4:	e5993000 	ldr	r3, [r9]
  3b21b8:	e1a06000 	mov	r6, r0
  3b21bc:	e1a00009 	mov	r0, r9
  3b21c0:	e1a0e00f 	mov	lr, pc
  3b21c4:	e593f0c4 	ldr	pc, [r3, #196]
  3b21c8:	e5993000 	ldr	r3, [r9]
  3b21cc:	e1a05000 	mov	r5, r0
  3b21d0:	e1a00009 	mov	r0, r9
  3b21d4:	e1a0e00f 	mov	lr, pc
  3b21d8:	e593f0c4 	ldr	pc, [r3, #196]
  3b21dc:	e6af1077 	sxtb	r1, r7
  3b21e0:	e7a72456 	sbfx	r2, r6, #8, #8
  3b21e4:	e7a73855 	sbfx	r3, r5, #16, #8
  3b21e8:	e1a0cc40 	asr	ip, r0, #24
  3b21ec:	e59f00a8 	ldr	r0, [pc, #168]	; 3b229c <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x464>
  3b21f0:	e58dc000 	str	ip, [sp]
  3b21f4:	e08f0000 	add	r0, pc, r0
  3b21f8:	eb154b42 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3b21fc:	eaffff53 	b	3b1f50 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x118>
  3b2200:	e59f0098 	ldr	r0, [pc, #152]	; 3b22a0 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x468>
  3b2204:	e08f0000 	add	r0, pc, r0
  3b2208:	eb221cc8 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3b220c:	e2860008 	add	r0, r6, #8	; 0x8
  3b2210:	e3e01000 	mvn	r1, #0	; 0x0
  3b2214:	eb234731 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b2218:	e3500000 	cmp	r0, #0	; 0x0
  3b221c:	caffffa7 	bgt	3b20c0 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x288>
  3b2220:	e3a01000 	mov	r1, #0	; 0x0
  3b2224:	e1a00006 	mov	r0, r6
  3b2228:	ebff6854 	bl	38c380 <_Z10CustomFreePvi>
  3b222c:	e59d1014 	ldr	r1, [sp, #20]
  3b2230:	eaffff80 	b	3b2038 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x200>
  3b2234:	e2860008 	add	r0, r6, #8	; 0x8
  3b2238:	e3e01000 	mvn	r1, #0	; 0x0
  3b223c:	eb234727 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b2240:	e59d3008 	ldr	r3, [sp, #8]
  3b2244:	e3500000 	cmp	r0, #0	; 0x0
  3b2248:	caffff79 	bgt	3b2034 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x1fc>
  3b224c:	e1a00006 	mov	r0, r6
  3b2250:	e3a01000 	mov	r1, #0	; 0x0
  3b2254:	ebff6849 	bl	38c380 <_Z10CustomFreePvi>
  3b2258:	e59d3008 	ldr	r3, [sp, #8]
  3b225c:	eaffff74 	b	3b2034 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x1fc>
  3b2260:	e2860008 	add	r0, r6, #8	; 0x8
  3b2264:	e3e01000 	mvn	r1, #0	; 0x0
  3b2268:	eb23471c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3b226c:	e3500000 	cmp	r0, #0	; 0x0
  3b2270:	caffffaa 	bgt	3b2120 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x2e8>
  3b2274:	e1a00006 	mov	r0, r6
  3b2278:	e3a01000 	mov	r1, #0	; 0x0
  3b227c:	ebff683f 	bl	38c380 <_Z10CustomFreePvi>
  3b2280:	eaffffa6 	b	3b2120 <_ZN9GS3DStuff19PrintNodePropertiesEPN6glitch5scene10ISceneNodeEbi+0x2e8>
  3b2284:	00ad3638 	.word	0x00ad3638
  3b2288:	0097ae60 	.word	0x0097ae60
  3b228c:	000041b8 	.word	0x000041b8
  3b2290:	0099e4f0 	.word	0x0099e4f0
  3b2294:	0099e4e4 	.word	0x0099e4e4
  3b2298:	0099e4d0 	.word	0x0099e4d0
  3b229c:	0097abac 	.word	0x0097abac
  3b22a0:	0097abac 	.word	0x0097abac

/* _ZN9PerfTweak10onSetValueERKSs
 * PerfTweak::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13859
 * Address: 0x003b4c28  Size: 0x290
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:PerfTweak
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13859
 * Status: analysis listing
 */

003b4c28 <_ZN9PerfTweak10onSetValueERKSs>:
  3b4c28:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3b4c2c:	e1a05001 	mov	r5, r1
  3b4c30:	e1a06000 	mov	r6, r0
  3b4c34:	e1a00001 	mov	r0, r1
  3b4c38:	e59f1240 	ldr	r1, [pc, #576]	; 3b4e80 <_ZN9PerfTweak10onSetValueERKSs+0x258>
  3b4c3c:	e59f4240 	ldr	r4, [pc, #576]	; 3b4e84 <_ZN9PerfTweak10onSetValueERKSs+0x25c>
  3b4c40:	e08f1001 	add	r1, pc, r1
  3b4c44:	eb22e68f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3b4c48:	e08f4004 	add	r4, pc, r4
  3b4c4c:	e3500000 	cmp	r0, #0	; 0x0
  3b4c50:	0a00004d 	beq	3b4d8c <_ZN9PerfTweak10onSetValueERKSs+0x164>
  3b4c54:	e59f122c 	ldr	r1, [pc, #556]	; 3b4e88 <_ZN9PerfTweak10onSetValueERKSs+0x260>
  3b4c58:	e1a00005 	mov	r0, r5
  3b4c5c:	e08f1001 	add	r1, pc, r1
  3b4c60:	eb22e688 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3b4c64:	e3500000 	cmp	r0, #0	; 0x0
  3b4c68:	059f321c 	ldreq	r3, [pc, #540]	; 3b4e8c <_ZN9PerfTweak10onSetValueERKSs+0x264>
  3b4c6c:	03a02001 	moveq	r2, #1	; 0x1
  3b4c70:	07943003 	ldreq	r3, [r4, r3]
  3b4c74:	05c32000 	strbeq	r2, [r3]
  3b4c78:	e59f1210 	ldr	r1, [pc, #528]	; 3b4e90 <_ZN9PerfTweak10onSetValueERKSs+0x268>
  3b4c7c:	e1a00005 	mov	r0, r5
  3b4c80:	e08f1001 	add	r1, pc, r1
  3b4c84:	eb22e67f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3b4c88:	e3500000 	cmp	r0, #0	; 0x0
  3b4c8c:	0a00003c 	beq	3b4d84 <_ZN9PerfTweak10onSetValueERKSs+0x15c>
  3b4c90:	e59f11fc 	ldr	r1, [pc, #508]	; 3b4e94 <_ZN9PerfTweak10onSetValueERKSs+0x26c>
  3b4c94:	e1a00005 	mov	r0, r5
  3b4c98:	e08f1001 	add	r1, pc, r1
  3b4c9c:	eb22e679 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3b4ca0:	e3500000 	cmp	r0, #0	; 0x0
  3b4ca4:	1a000010 	bne	3b4cec <_ZN9PerfTweak10onSetValueERKSs+0xc4>
  3b4ca8:	e59f31e8 	ldr	r3, [pc, #488]	; 3b4e98 <_ZN9PerfTweak10onSetValueERKSs+0x270>
  3b4cac:	e7946003 	ldr	r6, [r4, r3]
  3b4cb0:	e5963000 	ldr	r3, [r6]
  3b4cb4:	e3530000 	cmp	r3, #0	; 0x0
  3b4cb8:	0a00000b 	beq	3b4cec <_ZN9PerfTweak10onSetValueERKSs+0xc4>
  3b4cbc:	e5d3310e 	ldrb	r3, [r3, #270]
  3b4cc0:	e3530000 	cmp	r3, #0	; 0x0
  3b4cc4:	0a000008 	beq	3b4cec <_ZN9PerfTweak10onSetValueERKSs+0xc4>
  3b4cc8:	e59f31cc 	ldr	r3, [pc, #460]	; 3b4e9c <_ZN9PerfTweak10onSetValueERKSs+0x274>
  3b4ccc:	e7943003 	ldr	r3, [r4, r3]
  3b4cd0:	e5933000 	ldr	r3, [r3]
  3b4cd4:	e3530000 	cmp	r3, #0	; 0x0
  3b4cd8:	0a000054 	beq	3b4e30 <_ZN9PerfTweak10onSetValueERKSs+0x208>
  3b4cdc:	ebff6f4a 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b4ce0:	e5903090 	ldr	r3, [r0, #144]
  3b4ce4:	e3530000 	cmp	r3, #0	; 0x0
  3b4ce8:	0a000060 	beq	3b4e70 <_ZN9PerfTweak10onSetValueERKSs+0x248>
  3b4cec:	e59f11ac 	ldr	r1, [pc, #428]	; 3b4ea0 <_ZN9PerfTweak10onSetValueERKSs+0x278>
  3b4cf0:	e1a00005 	mov	r0, r5
  3b4cf4:	e08f1001 	add	r1, pc, r1
  3b4cf8:	eb22e662 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3b4cfc:	e3500000 	cmp	r0, #0	; 0x0
  3b4d00:	1a00000a 	bne	3b4d30 <_ZN9PerfTweak10onSetValueERKSs+0x108>
  3b4d04:	e59f318c 	ldr	r3, [pc, #396]	; 3b4e98 <_ZN9PerfTweak10onSetValueERKSs+0x270>
  3b4d08:	e7943003 	ldr	r3, [r4, r3]
  3b4d0c:	e5933000 	ldr	r3, [r3]
  3b4d10:	e3530000 	cmp	r3, #0	; 0x0
  3b4d14:	0a000002 	beq	3b4d24 <_ZN9PerfTweak10onSetValueERKSs+0xfc>
  3b4d18:	e5d3210e 	ldrb	r2, [r3, #270]
  3b4d1c:	e3520000 	cmp	r2, #0	; 0x0
  3b4d20:	0a00003d 	beq	3b4e1c <_ZN9PerfTweak10onSetValueERKSs+0x1f4>
  3b4d24:	ebffc690 	bl	3a676c <_ZN7DayTime3GetEv>
  3b4d28:	eb088e0e 	bl	5d8568 <_ZN7DayTime15UpdateLightZoneEv>
  3b4d2c:	eb0010eb 	bl	3b90e0 <_ZN9GS3DStuff17UpdateSpecFactorsEv>
  3b4d30:	e59f116c 	ldr	r1, [pc, #364]	; 3b4ea4 <_ZN9PerfTweak10onSetValueERKSs+0x27c>
  3b4d34:	e1a00005 	mov	r0, r5
  3b4d38:	e08f1001 	add	r1, pc, r1
  3b4d3c:	eb22e651 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3b4d40:	e3500000 	cmp	r0, #0	; 0x0
  3b4d44:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
  3b4d48:	e59f3148 	ldr	r3, [pc, #328]	; 3b4e98 <_ZN9PerfTweak10onSetValueERKSs+0x270>
  3b4d4c:	e7944003 	ldr	r4, [r4, r3]
  3b4d50:	e5945000 	ldr	r5, [r4]
  3b4d54:	ebffcbcc 	bl	3a7c8c <_Z24GetHiResFarPlaneDistancev>
  3b4d58:	eddf7a47 	flds	s15, [pc, #284]
  3b4d5c:	ee070a10 	fmsr	s14, r0
  3b4d60:	ee777a27 	fadds	s15, s14, s15
  3b4d64:	eefd7ae7 	ftosizs	s15, s15
  3b4d68:	edc57a35 	fsts	s15, [r5, #212]
  3b4d6c:	e5942000 	ldr	r2, [r4]
  3b4d70:	e59230d4 	ldr	r3, [r2, #212]
  3b4d74:	e2833d4e 	add	r3, r3, #4992	; 0x1380
  3b4d78:	e2833008 	add	r3, r3, #8	; 0x8
  3b4d7c:	e58230e4 	str	r3, [r2, #228]
  3b4d80:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3b4d84:	eb000dce 	bl	3b84c4 <_ZN9GS3DStuff18UpdateWaterShadersEv>
  3b4d88:	eaffffc0 	b	3b4c90 <_ZN9PerfTweak10onSetValueERKSs+0x68>
  3b4d8c:	e59f2114 	ldr	r2, [pc, #276]	; 3b4ea8 <_ZN9PerfTweak10onSetValueERKSs+0x280>
  3b4d90:	e59f1100 	ldr	r1, [pc, #256]	; 3b4e98 <_ZN9PerfTweak10onSetValueERKSs+0x270>
  3b4d94:	e5963058 	ldr	r3, [r6, #88]
  3b4d98:	e7942002 	ldr	r2, [r4, r2]
  3b4d9c:	e7947001 	ldr	r7, [r4, r1]
  3b4da0:	e59f1104 	ldr	r1, [pc, #260]	; 3b4eac <_ZN9PerfTweak10onSetValueERKSs+0x284>
  3b4da4:	e5922000 	ldr	r2, [r2]
  3b4da8:	e7940001 	ldr	r0, [r4, r1]
  3b4dac:	e3a01f49 	mov	r1, #292	; 0x124
  3b4db0:	e0232391 	mla	r3, r1, r3, r2
  3b4db4:	e2831078 	add	r1, r3, #120	; 0x78
  3b4db8:	e5873000 	str	r3, [r7]
  3b4dbc:	eb089919 	bl	5db228 <_ZN17GameObjectManager15OverrideLodDescERKSt6vectorIN7Structs12ALodOverrideE13GameAllocatorIS2_EE>
  3b4dc0:	e1a00006 	mov	r0, r6
  3b4dc4:	ebfffd84 	bl	3b43dc <_ZN9PerfTweak14registerValuesEv>
  3b4dc8:	e1a00006 	mov	r0, r6
  3b4dcc:	eb156a16 	bl	90f62c <_ZN3glf8debugger9Tweakable10SendValuesEv>
  3b4dd0:	e59f20b4 	ldr	r2, [pc, #180]	; 3b4e8c <_ZN9PerfTweak10onSetValueERKSs+0x264>
  3b4dd4:	e5973000 	ldr	r3, [r7]
  3b4dd8:	e3a01001 	mov	r1, #1	; 0x1
  3b4ddc:	e7942002 	ldr	r2, [r4, r2]
  3b4de0:	e3530000 	cmp	r3, #0	; 0x0
  3b4de4:	e5c21000 	strb	r1, [r2]
  3b4de8:	0a000007 	beq	3b4e0c <_ZN9PerfTweak10onSetValueERKSs+0x1e4>
  3b4dec:	e5d3310e 	ldrb	r3, [r3, #270]
  3b4df0:	e3530000 	cmp	r3, #0	; 0x0
  3b4df4:	0a000004 	beq	3b4e0c <_ZN9PerfTweak10onSetValueERKSs+0x1e4>
  3b4df8:	e59f309c 	ldr	r3, [pc, #156]	; 3b4e9c <_ZN9PerfTweak10onSetValueERKSs+0x274>
  3b4dfc:	e7943003 	ldr	r3, [r4, r3]
  3b4e00:	e5933000 	ldr	r3, [r3]
  3b4e04:	e3530000 	cmp	r3, #0	; 0x0
  3b4e08:	0a000013 	beq	3b4e5c <_ZN9PerfTweak10onSetValueERKSs+0x234>
  3b4e0c:	eb000dac 	bl	3b84c4 <_ZN9GS3DStuff18UpdateWaterShadersEv>
  3b4e10:	eb03da47 	bl	4ab734 <_ZN20NPCRoundRobinManager11getInstanceEv>
  3b4e14:	eb03da78 	bl	4ab7fc <_ZN20NPCRoundRobinManager16UpdatePropertiesEv>
  3b4e18:	eaffff8d 	b	3b4c54 <_ZN9PerfTweak10onSetValueERKSs+0x2c>
  3b4e1c:	e59f008c 	ldr	r0, [pc, #140]	; 3b4eb0 <_ZN9PerfTweak10onSetValueERKSs+0x288>
  3b4e20:	e5c3210d 	strb	r2, [r3, #269]
  3b4e24:	e08f0000 	add	r0, pc, r0
  3b4e28:	eb154036 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  3b4e2c:	eaffffbf 	b	3b4d30 <_ZN9PerfTweak10onSetValueERKSs+0x108>
  3b4e30:	e59f307c 	ldr	r3, [pc, #124]	; 3b4eb4 <_ZN9PerfTweak10onSetValueERKSs+0x28c>
  3b4e34:	e7943003 	ldr	r3, [r4, r3]
  3b4e38:	e5930000 	ldr	r0, [r3]
  3b4e3c:	ebff82fc 	bl	395a34 <_ZN11Application16InitRenderTargetEv>
  3b4e40:	e5963000 	ldr	r3, [r6]
  3b4e44:	e3530000 	cmp	r3, #0	; 0x0
  3b4e48:	0affffa7 	beq	3b4cec <_ZN9PerfTweak10onSetValueERKSs+0xc4>
  3b4e4c:	e5d3310e 	ldrb	r3, [r3, #270]
  3b4e50:	e3530000 	cmp	r3, #0	; 0x0
  3b4e54:	0affffa4 	beq	3b4cec <_ZN9PerfTweak10onSetValueERKSs+0xc4>
  3b4e58:	eaffff9f 	b	3b4cdc <_ZN9PerfTweak10onSetValueERKSs+0xb4>
  3b4e5c:	e59f3050 	ldr	r3, [pc, #80]	; 3b4eb4 <_ZN9PerfTweak10onSetValueERKSs+0x28c>
  3b4e60:	e7943003 	ldr	r3, [r4, r3]
  3b4e64:	e5930000 	ldr	r0, [r3]
  3b4e68:	ebff82f1 	bl	395a34 <_ZN11Application16InitRenderTargetEv>
  3b4e6c:	eaffffe6 	b	3b4e0c <_ZN9PerfTweak10onSetValueERKSs+0x1e4>
  3b4e70:	ebff6ee5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3b4e74:	eb083fe9 	bl	5c4e20 <_ZN7MenuMgr14InitPostEffectEv>
  3b4e78:	eaffff9b 	b	3b4cec <_ZN9PerfTweak10onSetValueERKSs+0xc4>
  3b4e7c:	44fa0000 	.word	0x44fa0000
  3b4e80:	009c18b0 	.word	0x009c18b0
  3b4e84:	00ad085c 	.word	0x00ad085c
  3b4e88:	00978228 	.word	0x00978228
  3b4e8c:	000015e4 	.word	0x000015e4
  3b4e90:	00978214 	.word	0x00978214
  3b4e94:	009781dc 	.word	0x009781dc
  3b4e98:	000019f8 	.word	0x000019f8
  3b4e9c:	00000848 	.word	0x00000848
  3b4ea0:	009781b4 	.word	0x009781b4
  3b4ea4:	009780b4 	.word	0x009780b4
  3b4ea8:	0000429c 	.word	0x0000429c
  3b4eac:	00003600 	.word	0x00003600
  3b4eb0:	00978294 	.word	0x00978294
  3b4eb4:	000047e0 	.word	0x000047e0
